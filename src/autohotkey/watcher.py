import argparse
import sys
from datetime import datetime
from pathlib import Path
from typing import TYPE_CHECKING, Protocol, override

from watchfiles import Change, DefaultFilter, watch

from autohotkey.compiler import SyntaxCompiler
from autohotkey.config import FRAGMENT_DIR, FRAGMENT_SUFFIX, OUTPUT_PATH, ROOT, ROOT_FRAGMENT_PATH
from autohotkey.exceptions import SyntaxFragmentError, SyntaxLintError

if TYPE_CHECKING:
  from collections.abc import Sequence


class _StopEvent(Protocol):
  def is_set(self) -> bool: ...


class FragmentFilter(DefaultFilter):
  """Accept only `.sublime-syntax-fragment` file changes."""

  @override
  def __call__(self, change: Change, path: str) -> bool:
    if not super().__call__(change, path):
      return False

    return Path(path).suffix == FRAGMENT_SUFFIX


def _timestamp() -> str:
  return datetime.now().astimezone().strftime("%H:%M:%S")


class SyntaxWatcher:
  """Watches a fragment directory and rebuilds the `.sublime-syntax` file on change."""

  def __init__(
    self,
    watch_dir: str | Path = FRAGMENT_DIR,
    root_path: str | Path = ROOT_FRAGMENT_PATH,
    output_path: str | Path = OUTPUT_PATH,
    *,
    debounce_ms: int = 300,
  ) -> None:
    self.watch_dir = Path(watch_dir).resolve()
    self.root_path = Path(root_path).resolve()
    self.output_path = Path(output_path).resolve()
    self.debounce_ms = debounce_ms
    self._compiler = SyntaxCompiler(self.root_path)

  def build_once(self) -> bool:
    try:
      written = self._compiler.build(self.output_path)
    except (SyntaxFragmentError, SyntaxLintError) as exc:
      print(
        f"[{_timestamp()}] Build failed (existing output preserved): {exc}",
        file=sys.stderr,
      )
      return False

    print(f"[{_timestamp()}] Built {written}")
    return True

  def watch(
    self,
    *,
    build_on_start: bool = True,
    stop_event: _StopEvent | None = None,
    force_polling: bool | None = None,
  ) -> None:
    if not self.watch_dir.is_dir():
      msg = f"Watch directory does not exist: {self.watch_dir}"
      raise NotADirectoryError(msg)

    print(f"[{_timestamp()}] Watching {self.watch_dir} -> {self.output_path}")

    if build_on_start:
      self.build_once()

    for changes in watch(
      self.watch_dir,
      watch_filter=FragmentFilter(),
      debounce=self.debounce_ms,
      stop_event=stop_event,
      raise_interrupt=False,
      force_polling=force_polling,
      poll_delay_ms=50,
    ):
      summary = ", ".join(
        f"{change.name}:{Path(changed_path).name}" for change, changed_path in sorted(changes)
      )

      print(f"[{_timestamp()}] Change detected ({summary})")
      self.build_once()


def watch_syntax(
  watch_dir: str | Path = FRAGMENT_DIR,
  root_path: str | Path = ROOT_FRAGMENT_PATH,
  output_path: str | Path = OUTPUT_PATH,
  *,
  debounce_ms: int = 300,
  stop_event: _StopEvent | None = None,
) -> None:
  """Watch `watch_dir` and rebuild `output_path` from `root_path` on fragment changes."""
  watcher = SyntaxWatcher(
    watch_dir=watch_dir,
    root_path=root_path,
    output_path=output_path,
    debounce_ms=debounce_ms,
  )
  watcher.watch(stop_event=stop_event)


def _build_parser() -> argparse.ArgumentParser:
  parser = argparse.ArgumentParser(
    prog="watch",
    description=f"Watch {FRAGMENT_SUFFIX} files and rebuild {OUTPUT_PATH.name}.",
  )

  parser.add_argument(
    "--dir",
    dest="watch_dir",
    default=str(FRAGMENT_DIR),
    help=(
      f"Directory to watch for {FRAGMENT_SUFFIX} changes "
      f"(default: {FRAGMENT_DIR.relative_to(ROOT).as_posix()})."
    ),
  )

  parser.add_argument(
    "--root",
    dest="root_path",
    default=str(ROOT_FRAGMENT_PATH),
    help=(
      f"Root {FRAGMENT_SUFFIX} file (default: {ROOT_FRAGMENT_PATH.relative_to(ROOT).as_posix()})."
    ),
  )

  parser.add_argument(
    "--output",
    dest="output_path",
    default=str(OUTPUT_PATH),
    help=f"Output {FRAGMENT_SUFFIX} (default: {OUTPUT_PATH.name}).",
  )

  parser.add_argument(
    "--debounce",
    type=int,
    default=300,
    help="Debounce duration in milliseconds (default: 300).",
  )

  parser.add_argument(
    "--no-initial-build",
    action="store_true",
    help="Skip the initial build before waiting for file changes.",
  )

  return parser


def main(argv: Sequence[str] | None = None) -> int:
  args = _build_parser().parse_args(argv)
  watcher = SyntaxWatcher(
    watch_dir=str(args.watch_dir),
    root_path=str(args.root_path),
    output_path=str(args.output_path),
    debounce_ms=int(args.debounce),
  )
  watcher.watch(build_on_start=not bool(args.no_initial_build))
  return 0
