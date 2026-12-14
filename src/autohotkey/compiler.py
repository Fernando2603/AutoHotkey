import difflib
import json
import re
import tempfile
from collections.abc import Iterable, Mapping
from pathlib import Path
from typing import Any, cast

from pydantic import ValidationError

from autohotkey.config import BUILTIN_PATH, CONTEXT_PATH, OUTPUT_PATH, ROOT_FRAGMENT_PATH
from autohotkey.exceptions import (
  CircularIncludeError,
  DuplicateIncludeError,
  KeyClashError,
  ReservedContextError,
  ReservedVariableError,
  SyntaxFragmentError,
  SyntaxLintError,
)
from autohotkey.models import BaseFragment, BuiltIn, ChildFragment, RootFragment
from autohotkey.parser import dump_syntax, load_syntax

type _Ref = tuple[str, str]

_VARIABLE_REF_RE = re.compile(r"\{\{([A-Za-z0-9_]+)\}\}")


def _collect_rule(rule: Mapping[str, Any], refs: list[_Ref], patterns: list[str]) -> None:
  for key, value in rule.items():
    if key in {"match", "escape"} and isinstance(value, str):
      patterns.append(value)

    elif key in {"include", "embed"} and isinstance(value, str):
      refs.append((key, value))

    elif key in {"push", "set"}:
      _collect_context_ref(key, value, refs, patterns)

    elif key == "branch" and isinstance(value, list):
      refs.extend((key, item) for item in cast("list[Any]", value) if isinstance(item, str))

    elif key == "with_prototype" and isinstance(value, list):
      _collect_inline_rules(cast("list[Any]", value), refs, patterns)


def _collect_context_ref(
  kind: str,
  value: object,
  refs: list[_Ref],
  patterns: list[str],
) -> None:
  if isinstance(value, str):
    refs.append((kind, value))
    return

  if not isinstance(value, list):
    return

  items = cast("list[Any]", value)
  refs.extend((kind, item) for item in items if isinstance(item, str))
  _collect_inline_rules(items, refs, patterns)


def _collect_inline_rules(items: list[Any], refs: list[_Ref], patterns: list[str]) -> None:
  for item in items:
    if isinstance(item, Mapping):
      _collect_rule(cast("Mapping[str, Any]", item), refs, patterns)


def _hint(name: str, candidates: Iterable[str]) -> str:
  close = difflib.get_close_matches(name, list(candidates), n=1)
  return f" (did you mean {close[0]!r}?)" if close else ""


class SyntaxCompiler:
  """Compiles a root `.sublime-syntax-fragment` and its included fragments."""

  def __init__(self, root_path: str | Path) -> None:
    self.root_path = Path(root_path).resolve()
    self._variables: dict[str, str] = {}
    self._variable_sources: dict[str, Path] = {}
    self._contexts: dict[str, list[dict[str, Any]]] = {}
    self._context_sources: dict[str, Path] = {}
    self._included_by: dict[Path, Path] = {}
    self._active_stack: list[Path] = []
    self._builtin_variables: dict[str, str] = {}
    self._builtin_contexts: dict[str, list[dict[str, Any]]] = {}

    # analyze
    self._referenced_contexts: set[str] = set()
    self._used_variables: set[str] = set()
    self._warnings: list[str] = []
    self._errors: list[str] = []

  def compile(self) -> dict[str, Any]:
    self._reset()
    builtin = BuiltIn.load()
    self._builtin_variables = builtin.variables
    self._builtin_contexts = builtin.contexts
    self._variable_sources.update(dict.fromkeys(self._builtin_variables, BUILTIN_PATH))
    self._context_sources.update(dict.fromkeys(self._builtin_contexts, BUILTIN_PATH))
    root = self._load_fragment(self.root_path, RootFragment)

    self._included_by[self.root_path] = self.root_path
    self._active_stack.append(self.root_path)

    try:
      self._merge_fragment(root, self.root_path)

      for child_path in root.resolved_includes(self.root_path):
        self._resolve_child(child_path, includer=self.root_path)

    finally:
      self._active_stack.pop()

    if not self._contexts and (root.extends is None):
      msg = f"Compiled syntax from {self.root_path} has no 'contexts' defined."
      raise SyntaxFragmentError(msg)

    self._variables.update(self._builtin_variables)
    self._contexts.update(self._builtin_contexts)
    self._analyze(root)
    self._dump_context_references()

    merged = root.metadata_dict()

    if self._variables:
      merged["variables"] = dict(self._variables)

    if self._contexts:
      merged["contexts"] = dict(self._contexts)

    return merged

  def dump(self) -> str:
    return dump_syntax(self.compile())

  def build(self, output_path: str | Path) -> Path:
    rendered = self.dump()
    destination = Path(output_path).resolve()
    destination.parent.mkdir(parents=True, exist_ok=True)

    tmp_path: Path | None = None
    completed = False

    try:
      with tempfile.NamedTemporaryFile(
        mode="w",
        encoding="utf-8",
        newline="\n",
        dir=destination.parent,
        prefix=f".{destination.name}.",
        suffix=".tmp",
        delete=False,
      ) as handle:
        tmp_path = Path(handle.name)
        handle.write(rendered)

      tmp_path.replace(destination)
      completed = True
    finally:
      if not completed and tmp_path is not None:
        tmp_path.unlink(missing_ok=True)

    return destination

  def _reset(self) -> None:
    self._variables.clear()
    self._variable_sources.clear()
    self._contexts.clear()
    self._context_sources.clear()
    self._included_by.clear()
    self._active_stack.clear()
    self._builtin_variables.clear()
    self._builtin_contexts.clear()
    self._referenced_contexts.clear()
    self._used_variables.clear()
    self._warnings.clear()
    self._errors.clear()

  @staticmethod
  def _load_fragment[T: BaseFragment](path: Path, model_cls: type[T]) -> T:
    data = load_syntax(path)

    if not isinstance(data, Mapping):
      type_name = type(data).__name__
      msg = f"Expected top-level YAML mapping in {path}, got {type_name}."
      raise SyntaxFragmentError(msg)

    try:
      return model_cls.model_validate(data)
    except ValidationError as exc:
      msg = f"Invalid fragment schema in {path}: {exc}"
      raise SyntaxFragmentError(msg) from exc

  @staticmethod
  def _merge_entries[V](
    target: dict[str, V],
    sources: dict[str, Path],
    incoming: Mapping[str, V],
    section: str,
    source_path: Path,
  ) -> None:
    for key, value in incoming.items():
      if key in target:
        raise KeyClashError(section, key, sources[key], source_path)

      target[key] = value
      sources[key] = source_path

  def _merge_fragment(self, fragment: BaseFragment, source_path: Path) -> None:
    for name in fragment.contexts:
      if name in self._builtin_contexts:
        raise ReservedContextError(name, source_path)

    for name in fragment.variables:
      if name in self._builtin_variables:
        raise ReservedVariableError(name, source_path)

    self._merge_entries(
      self._variables,
      self._variable_sources,
      fragment.variables,
      section="variables",
      source_path=source_path,
    )

    self._merge_entries(
      self._contexts,
      self._context_sources,
      fragment.contexts,
      section="contexts",
      source_path=source_path,
    )

  def _resolve_child(self, child_path: Path, includer: Path) -> None:
    if child_path in self._active_stack:
      cycle_start = self._active_stack.index(child_path)
      raise CircularIncludeError([*self._active_stack[cycle_start:], child_path])

    if child_path in self._included_by:
      raise DuplicateIncludeError(child_path, self._included_by[child_path], includer)

    self._included_by[child_path] = includer
    self._active_stack.append(child_path)

    try:
      child = self._load_fragment(child_path, ChildFragment)
      self._merge_fragment(child, child_path)

      for nested_path in child.resolved_includes(child_path):
        self._resolve_child(nested_path, includer=child_path)

    finally:
      self._active_stack.pop()

  def _analyze(self, root: RootFragment) -> None:
    self._scan_contexts()
    self._scan_variables(root)

    if root.extends is not None:
      self._warnings.append(
        "Reference lint skipped: 'extends' is used, so parent definitions are unknown."
      )
      return

    if "main" not in self._contexts:
      self._errors.append("no 'main' context is defined")

    self._scan_unused()

    for warning in self._warnings:
      print(f"warning: {warning}")

    for error in self._errors:
      print(f"error: {error}")

    if self._errors:
      raise SyntaxLintError(self._errors)

  def _scan_contexts(self) -> None:
    for ctx_name, rules in self._contexts.items():
      owner = f"context {ctx_name!r} ({self._context_sources[ctx_name].name})"
      refs: list[_Ref] = []
      patterns: list[str] = []

      for rule in rules:
        _collect_rule(rule, refs, patterns)

      for kind, target in refs:
        if target.startswith(("scope:", "Packages/")):
          continue

        self._referenced_contexts.add(target)

        if target not in self._contexts:
          hint = _hint(target, self._contexts)
          self._errors.append(f"{owner}: '{kind}' references undefined context {target!r}{hint}")

      self._scan_patterns(owner, patterns)

  def _scan_variables(self, root: RootFragment) -> None:
    for name, value in self._variables.items():
      owner = f"variable {name!r} ({self._variable_sources[name].name})"
      self._scan_patterns(owner, [value])

    if root.first_line_match is not None:
      self._scan_patterns("first_line_match", [root.first_line_match])

  def _scan_patterns(self, owner: str, patterns: Iterable[str]) -> None:
    for pattern in patterns:
      for name in _VARIABLE_REF_RE.findall(pattern):
        self._used_variables.add(name)

        if name not in self._variables:
          hint = _hint(name, self._variables)
          self._errors.append(f"{owner}: undefined variable {{{{{name}}}}}{hint}")

  def _scan_unused(self) -> None:
    unused_contexts = set(self._contexts) - self._referenced_contexts - {"main", "prototype"}
    unused_variables = set(self._variables) - self._used_variables

    for name in sorted(unused_contexts):
      if name in self._builtin_contexts:
        del self._contexts[name]
        continue

      source = self._context_sources[name].name
      self._warnings.append(f"unused context {name!r} ({source})")

    for name in sorted(unused_variables):
      if name in self._builtin_variables:
        del self._variables[name]
        continue

      source = self._variable_sources[name].name
      self._warnings.append(f"unused variable {name!r} ({source})")

  def _dump_context_references(self) -> None:
    """LSP-YAML auto-completion on push, set or include."""
    context_list = [
      {"const": ctx, "description": self._context_sources[ctx].name}
      for ctx in sorted(set(self._contexts) - set(self._builtin_contexts))
    ]

    CONTEXT_PATH.write_text(json.dumps({"oneOf": context_list}, indent=2), encoding="utf-8")


def compile_syntax(root: str | Path) -> dict[str, Any]:
  return SyntaxCompiler(root).compile()


def build_syntax(root: str | Path = ROOT_FRAGMENT_PATH, output: str | Path = OUTPUT_PATH) -> Path:
  return SyntaxCompiler(root).build(output)
