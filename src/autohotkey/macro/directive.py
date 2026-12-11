from typing import Any

from pydantic import BaseModel

from .base import Macro


class DirectiveMapping(BaseModel):
  name: str | None = None
  match: str = r"{{{{space}}}}*(#)(?i:{name})(?={{{{space}}}}|$)"  # noqa: RUF027
  scope: str = "keyword.control.directive.ahk"
  meta: str = "meta-directive"
  push: str | list[str] | None = None


class Directive(Macro):
  def scalar(self, value: str) -> dict[str, Any]:
    return self.mapping(DirectiveMapping(name=value))

  def mapping(self, value: DirectiveMapping) -> dict[str, Any]:  # noqa: PLR6301
    return {
      "match": value.match if value.name is None else value.match.format(name=value.name),
      "scope": value.scope,
      "captures": {
        1: "punctuation.definition.directive.ahk",
      },
      "push": [value.meta] if value.push is None else [value.meta, value.push],
      "pop": 1,
    }
