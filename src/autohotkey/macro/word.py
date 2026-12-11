import re
from typing import TYPE_CHECKING

from pydantic import BaseModel
from yaml.constructor import ConstructorError

from .base import Macro

if TYPE_CHECKING:
  from collections.abc import Iterable


class WordMapping(BaseModel):
  value: str | list[str] | None = None
  include: str | list[str] | None = None
  exclude: str | list[str] | None = None
  ignore_case: bool = True


class Word(Macro):
  def scalar(self, value: str) -> str:
    return self._build(self._collect(value.split(), ignore_case=True), ignore_case=True)

  def sequence(self, value: list[str]) -> str:
    return self._build(self._collect(value, ignore_case=True), ignore_case=True)

  def mapping(self, value: WordMapping) -> str:
    words: dict[str, str] = {}

    if value.value is not None:
      items = value.value.split() if isinstance(value.value, str) else value.value
      words.update(self._collect(items, ignore_case=value.ignore_case))

    if value.include is not None:
      words.update(self._read(value.include, ignore_case=value.ignore_case))

    if value.exclude is not None:
      for word in self._read(value.exclude, ignore_case=value.ignore_case):
        words.pop(word, None)

    return self._build(words, ignore_case=value.ignore_case)

  def _add(
    self,
    value: str,
    words: dict[str, str],
    *,
    ignore_case: bool,
    source: str = "",
  ) -> None:
    word = value.strip()

    if not word.isidentifier():
      raise ConstructorError(
        None,
        None,
        f"!word {source}'{word}' is not a valid identifier",
        self.node.start_mark,
      )

    words[word.lower() if ignore_case else word] = word

  def _collect(self, values: Iterable[str], *, ignore_case: bool) -> dict[str, str]:
    words: dict[str, str] = {}

    for value in values:
      self._add(value, words, ignore_case=ignore_case)

    return words

  def _read(self, files: str | list[str], *, ignore_case: bool) -> dict[str, str]:
    words: dict[str, str] = {}

    for file in [files] if isinstance(files, str) else files:
      path = (
        self.root / file.removeprefix("$").lstrip("/\\")
        if file.startswith("$")
        else self.path / file
      )

      if not path.is_file():
        raise ConstructorError(
          None,
          None,
          f"!word file not found: {path}",
          self.node.start_mark,
        )

      try:
        lines = path.read_text(encoding="utf-8").splitlines()
      except (OSError, UnicodeDecodeError) as exc:
        raise ConstructorError(
          None,
          None,
          f"!word failed to read {path}: {exc}",
          self.node.start_mark,
        ) from exc

      for number, line in enumerate(lines, 1):
        word = line.strip()

        if word and not word.startswith("#"):
          self._add(word, words, ignore_case=ignore_case, source=f"{path.name}:{number}: ")

    return words

  def _build(self, words: dict[str, str], *, ignore_case: bool) -> str:
    if not words:
      raise ConstructorError(None, None, "!word is empty", self.node.start_mark)

    ordered = sorted(words.values(), key=lambda x: (-len(x), x.lower()))
    body = "|".join(re.escape(word) for word in ordered)
    return f"(?{'i' if ignore_case else ''}:{body})"
