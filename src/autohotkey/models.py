import re
from typing import TYPE_CHECKING, Any, Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator

from autohotkey.config import BUILTIN_PATH

if TYPE_CHECKING:
  from pathlib import Path

_VARIABLE_NAME_RE = re.compile(r"^[_a-zA-Z][a-zA-Z0-9_]*$")
_CONTEXT_NAME_RE = re.compile(r"^[_a-zA-Z][a-zA-Z0-9_-]*$")
_SCOPE_NAME_RE = r"^[_a-zA-Z][a-zA-Z0-9._ -]*$"


class BuiltIn(BaseModel):
  definitions: dict[str, Any]
  variables: dict[str, str]
  contexts: dict[str, list[dict[str, Any]]]

  @classmethod
  def load(cls) -> BuiltIn:
    if not BUILTIN_PATH.exists():
      return cls(definitions={}, variables={}, contexts={})

    return cls.model_validate_json(BUILTIN_PATH.read_text(encoding="utf-8"))


class BaseFragment(BaseModel):
  """Shared schema for root and child `.sublime-syntax-fragment` files."""

  model_config = ConfigDict(extra="forbid")

  include: str | list[str] | None = None
  variables: dict[str, str] = Field(default_factory=dict)
  contexts: dict[str, list[dict[str, Any]]] = Field(default_factory=dict)

  @field_validator("include")
  @classmethod
  def _validate_include(cls, value: str | list[str] | None) -> str | list[str] | None:
    if value is None:
      return None

    if isinstance(value, str):
      if not value.strip():
        msg = "'include' entry must not be empty."
        raise ValueError(msg)

      return value

    if not value:
      msg = "'include' list must not be empty."
      raise ValueError(msg)

    for entry in value:
      if not entry.strip():
        msg = "'include' list entries must not be empty."
        raise ValueError(msg)

    return value

  @field_validator("variables")
  @classmethod
  def _validate_variables(cls, value: dict[str, str]) -> dict[str, str]:
    for name in value:
      if not _VARIABLE_NAME_RE.match(name):
        msg = f"Invalid variable name: {name!r}."
        raise ValueError(msg)

    return value

  @field_validator("contexts")
  @classmethod
  def _validate_contexts(
    cls, value: dict[str, list[dict[str, Any]]]
  ) -> dict[str, list[dict[str, Any]]]:
    for name, patterns in value.items():
      if not _CONTEXT_NAME_RE.match(name):
        msg = f"Invalid context name: {name!r}."
        raise ValueError(msg)

      if not patterns:
        msg = f"Context {name!r} must contain at least one pattern."
        raise ValueError(msg)

    return value

  def resolved_includes(self, source_path: Path) -> list[Path]:
    if self.include is None:
      return []

    entries = [self.include] if isinstance(self.include, str) else self.include
    return [(source_path.parent / entry).resolve() for entry in entries]


class ChildFragment(BaseFragment):
  """Schema for included child `.sublime-syntax-fragment` files."""


class RootFragment(BaseFragment):
  """Schema for the root `.sublime-syntax-fragment` file."""

  name: str | None = None
  scope: str | None = Field(default=None, pattern=_SCOPE_NAME_RE)
  version: Literal[1, 2] | None = None
  file_extensions: list[str] | None = Field(default=None, min_length=1)
  hidden_file_extensions: list[str] | None = Field(default=None, min_length=1)
  first_line_match: str | None = None
  extends: str | list[str] | None = None
  hidden: bool | None = None

  def metadata_dict(self) -> dict[str, Any]:
    return self.model_dump(exclude={"include", "variables", "contexts"}, exclude_none=True)
