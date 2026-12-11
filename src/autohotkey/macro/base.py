import inspect
from functools import cache
from typing import TYPE_CHECKING, Any, ClassVar, get_type_hints

from pydantic import TypeAdapter, ValidationError
from yaml import MappingNode, Node, ScalarNode, SequenceNode
from yaml.constructor import ConstructorError

from autohotkey.config import ROOT

if TYPE_CHECKING:
  from collections.abc import Callable
  from pathlib import Path

  from autohotkey.parser import SyntaxLoader

type _Handler[T] = Callable[..., T]


@cache
def _adapter(func: Callable[..., Any]) -> TypeAdapter[Any] | None:
  name = list(inspect.signature(func).parameters)[1]
  hint = get_type_hints(func).get(name)
  return None if hint is None else TypeAdapter(hint)


class Macro:
  _handlers: ClassVar = {
    ScalarNode: ("scalar", "construct_scalar"),
    SequenceNode: ("sequence", "construct_sequence"),
    MappingNode: ("mapping", "construct_mapping"),
  }

  root: ClassVar = ROOT
  path: Path
  node: Node

  @classmethod
  def construct(cls, loader: SyntaxLoader, node: Node) -> Any:  # noqa: ANN401
    return cls()(loader, node)

  def __call__(self, loader: SyntaxLoader, node: Node) -> Any:  # noqa: ANN401
    self.path = loader.path
    self.node = node

    for node_type, (method, constructor) in self._handlers.items():
      if not isinstance(node, node_type):
        continue

      handler = getattr(self, method, None)

      if handler is None:
        msg = f"{method} is not implemented for {node.tag}."
        raise ConstructorError(None, None, msg, node.start_mark)

      return getattr(self, constructor)(loader, node, handler)

    msg = f"Unsupported macro node {node!r}"
    raise ConstructorError(None, None, msg, node.start_mark)

  def _convert(self, handler: _Handler[Any], value: object) -> object:
    adapter = _adapter(getattr(handler, "__func__", handler))

    if adapter is None:
      return value

    try:
      return adapter.validate_python(value)
    except ValidationError as exc:
      details = "; ".join(
        f"{'.'.join(str(part) for part in error['loc']) or 'value'}: {error['msg']}"
        for error in exc.errors()
      )
      msg = f"{self.node.tag} {details}"
      raise ConstructorError(None, None, msg, self.node.start_mark) from exc

  def construct_scalar[T](self, loader: SyntaxLoader, node: ScalarNode, handler: _Handler[T]) -> T:
    return handler(self._convert(handler, loader.construct_scalar(node)))

  def construct_sequence[T](
    self,
    loader: SyntaxLoader,
    node: SequenceNode,
    handler: _Handler[T],
  ) -> T:
    return handler(self._convert(handler, loader.construct_sequence(node, deep=True)))

  def construct_mapping[T](
    self,
    loader: SyntaxLoader,
    node: MappingNode,
    handler: _Handler[T],
  ) -> T:
    return handler(self._convert(handler, loader.construct_mapping(node, deep=True)))
