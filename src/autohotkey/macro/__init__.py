from .directive import Directive
from .meta import Meta
from .re import Re
from .word import Word

macros = {  # ruff: ignore[non-empty-init-module]
  "directive": Directive,
  "meta": Meta,
  "re": Re,
  "word": Word,
}

__all__ = ("macros",)
