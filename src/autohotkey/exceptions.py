from typing import TYPE_CHECKING

if TYPE_CHECKING:
  from collections.abc import Sequence
  from pathlib import Path


class SyntaxFragmentError(Exception):
  """Base exception raised when loading or compiling syntax fragments fails."""


class CircularIncludeError(SyntaxFragmentError):
  """Raised when an include chain forms a cycle."""

  def __init__(self, cycle: Sequence[Path]) -> None:
    chain = " -> ".join(str(path) for path in cycle)
    super().__init__(f"Circular include detected: {chain}")


class DuplicateIncludeError(SyntaxFragmentError):
  """Raised when the same syntax fragment is included more than once."""

  def __init__(self, target: Path, first_includer: Path, second_includer: Path) -> None:
    super().__init__(
      f"Fragment {target} was already included by {first_includer} "
      f"(duplicate include in {second_includer})."
    )


class KeyClashError(SyntaxFragmentError):
  """Raised when a variable or context name is defined in multiple fragments."""

  def __init__(
    self,
    section: str,
    key: str,
    original_source: Path,
    conflict_source: Path,
  ) -> None:
    label = section.removesuffix("s")
    super().__init__(
      f"Duplicate {label} {key!r} in {conflict_source} (already defined in {original_source})."
    )


class ReservedVariableError(SyntaxFragmentError):
  """Raised when a fragment defines a variable that the compiler provides."""

  def __init__(self, name: str, source: Path) -> None:
    super().__init__(
      f"Variable {name!r} in {source} is built in; remove it from the fragment "
      "(it is added to the output when referenced)."
    )


class ReservedContextError(SyntaxFragmentError):
  """Raised when a fragment defines a context that the compiler provides."""

  def __init__(self, name: str, source: Path) -> None:
    super().__init__(
      f"Context {name!r} in {source} is built in; remove it from the fragment "
      "(it is added to the output when referenced)."
    )


class SyntaxLintError(SyntaxFragmentError):
  """Raised when the merged syntax references undefined contexts or variables."""

  def __init__(self, errors: Sequence[str]) -> None:
    self.errors = list(errors)
    listing = "\n".join(f"  - {error}" for error in self.errors)
    super().__init__(f"Syntax lint found {len(self.errors)} error(s):\n{listing}")
