from pathlib import Path

ROOT = Path(__file__).parents[2]

OUTPUT_PATH = Path(ROOT, "AutoHotkey.sublime-syntax")

SCHEMA_PATH = Path(ROOT, "src/schema")
BUILTIN_PATH = Path(SCHEMA_PATH, "builtin.json")
CONTEXT_PATH = Path(SCHEMA_PATH, "contexts.json")

FRAGMENT_SUFFIX = ".sublime-syntax-fragment"

FRAGMENT_DIR = Path(ROOT, "src", "syntax")
ROOT_FRAGMENT_PATH = Path(FRAGMENT_DIR, "root.sublime-syntax-fragment")
