import re
from typing import TYPE_CHECKING, Any, Final, Protocol, cast, override, runtime_checkable

import yaml

from autohotkey.exceptions import SyntaxFragmentError
from autohotkey.macro import macros

if TYPE_CHECKING:
  from collections.abc import Hashable, Iterable, Mapping
  from pathlib import Path


YAML_HEADER = "%YAML 1.2\n---\n"

_HEADER_GROUP_KEYS = ("name", "scope", "version")
_SECTION_SPECIAL_KEYS = frozenset({*_HEADER_GROUP_KEYS, "variables", "contexts"})


class SyntaxLoader(yaml.SafeLoader):
  """SafeLoader that rejects duplicate keys."""

  path: Path

  @override
  def construct_mapping(self, node: yaml.MappingNode, deep: bool = False) -> dict[Hashable, Any]:
    seen: set[object] = set()

    for key_node, _ in node.value:
      key: object = self.construct_object(key_node, deep=True)  # pyright: ignore[reportUnknownMemberType]

      if key in seen:
        msg = f"duplicate key {key!r}"
        raise yaml.constructor.ConstructorError(None, None, msg, key_node.start_mark)

      seen.add(key)

    return super().construct_mapping(node, deep)


SyntaxLoader.yaml_implicit_resolvers = {
  first_char: [(tag, regexp) for tag, regexp in resolvers if tag != "tag:yaml.org,2002:bool"]
  for first_char, resolvers in yaml.SafeLoader.yaml_implicit_resolvers.items()
}

SyntaxLoader.add_implicit_resolver(  # pyright: ignore[reportUnknownMemberType]
  "tag:yaml.org,2002:bool",
  re.compile(r"^(?:true|True|TRUE|false|False|FALSE)$"),
  list("tTfF"),
)

for tag, macro in macros.items():
  SyntaxLoader.add_constructor(tag=f"!{tag}", constructor=macro.construct)


def load_syntax(path: Path) -> object:
  if not path.is_file():
    msg = f"Fragment file not found: {path}"
    raise SyntaxFragmentError(msg)

  try:
    content = path.read_text(encoding="utf-8")
  except OSError as exc:
    msg = f"Failed to read fragment file {path}: {exc}"
    raise SyntaxFragmentError(msg) from exc

  loader = SyntaxLoader(content)
  loader.path = path.resolve()

  try:
    data: object = loader.get_single_data()
  except yaml.YAMLError as exc:
    msg = f"Invalid YAML in {path}: {exc}"
    raise SyntaxFragmentError(msg) from exc
  finally:
    loader.dispose()

  return data or {}


class PushSet:
  """sublime-syntax push and set style handler."""

  MAX_LENGTH: Final[int] = 80

  def __init__(self, value: object) -> None:
    if not isinstance(value, (str, list)):
      msg = f"Invalid type for PushSet expected str | list[str], got {type(value)}"
      raise TypeError(msg)

    self.value = value

    if isinstance(value, list) and (len(value) == 1) and isinstance(value[0], str):
      self.value = value[0]

    if isinstance(self.value, str) and (len(self.value) > self.MAX_LENGTH):
      self.value = [value]

  @classmethod
  def represent(cls, dumper: SyntaxDumper, data: PushSet) -> yaml.ScalarNode | yaml.SequenceNode:
    value = data.value

    if isinstance(value, str):
      return yaml.ScalarNode("tag:yaml.org,2002:str", value)

    return dumper.represent_sequence(
      "tag:yaml.org,2002:seq",
      value,
      flow_style=all(isinstance(x, str) for x in value) and (len(str(value)) < cls.MAX_LENGTH),
    )


@runtime_checkable
class SupportsItems[K, V](Protocol):
  def items(self) -> Iterable[tuple[K, V]]: ...


class SyntaxDumper(yaml.SafeDumper):
  """YAML SafeDumper that formats multiline strings as literal block scalars."""

  @override
  def increase_indent(self, flow: bool = False, indentless: bool = False) -> None:
    super().increase_indent(flow=flow, indentless=False)

  @override
  def represent_mapping(
    self,
    tag: str,
    mapping: SupportsItems[Any, Any] | Iterable[tuple[Any, Any]],
    flow_style: bool | None = None,
  ) -> yaml.MappingNode:
    items = {
      k: (PushSet(v) if k in {"push", "set"} else v)
      for k, v in (mapping.items() if isinstance(mapping, SupportsItems) else mapping)
    }

    return super().represent_mapping(tag, items, flow_style)

  @override
  def represent_str(self, data: str) -> yaml.ScalarNode:
    style = "|" if "\n" in data else None
    return yaml.ScalarNode("tag:yaml.org,2002:str", data, style=style)


SyntaxDumper.add_representer(str, SyntaxDumper.represent_str)
SyntaxDumper.add_representer(PushSet, PushSet.represent)


def _dump_mapping(mapping: Mapping[str, Any]) -> str:
  return yaml.dump(  # pyright: ignore[reportUnknownMemberType]
    dict(mapping),
    Dumper=SyntaxDumper,
    sort_keys=False,
    allow_unicode=True,
    default_flow_style=False,
    width=1000,
  ).rstrip("\n")


def _indent_block(block: str, spaces: int = 2) -> str:
  prefix = " " * spaces
  return "\n".join(f"{prefix}{line}" if line else "" for line in block.splitlines())


def dump_syntax(data: Mapping[str, Any]) -> str:
  sections: list[str] = []

  header_group = {key: data[key] for key in _HEADER_GROUP_KEYS if key in data}

  if header_group:
    sections.append(_dump_mapping(header_group))

  for key, value in data.items():
    if key not in _SECTION_SPECIAL_KEYS:
      sections.append(_dump_mapping({key: value}))

  if data.get("variables"):
    sections.append(_dump_mapping({"variables": data["variables"]}))

  if data.get("contexts"):
    ctx_mapping = cast("Mapping[str, Any]", data["contexts"])
    context_blocks = [
      _indent_block(_dump_mapping({ctx_name: patterns}))
      for ctx_name, patterns in ctx_mapping.items()
    ]
    sections.append("contexts:\n" + "\n\n".join(context_blocks))

  if not sections:
    return YAML_HEADER

  body = "\n\n".join(sections)
  return f"{YAML_HEADER}{body}\n"
