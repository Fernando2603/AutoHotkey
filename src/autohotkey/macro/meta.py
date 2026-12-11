from typing import Any

from pydantic import BaseModel, Field

from .base import Macro


class MetaMapping(BaseModel):
  scope: str
  prototype: bool = False
  extend: list[dict[str, Any]] = Field(default_factory=lambda: [{"include": "immediately-pop"}])


class Meta(Macro):
  def scalar(self, value: str) -> list[Any]:
    return self.mapping(MetaMapping(scope=value))

  def mapping(self, value: MetaMapping) -> list[Any]:  # noqa: PLR6301
    return [
      {"meta_include_prototype": value.prototype},
      {"meta_scope": value.scope},
      *value.extend,
    ]
