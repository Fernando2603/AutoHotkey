from .base import Macro


class Re(Macro):
  def sequence(self, values: list[str]) -> str:  # noqa: PLR6301
    return "".join(values)
