import sys
from pathlib import Path

PACKAGE_DIR = Path(__file__).resolve().parent


def _is_workspace_root(path):
    return (
        (path / "src").is_dir()
        and (path / "kr_debug").is_dir()
        and (path / "templates").is_dir()
    )


def _find_workspace_root():
    starts = []
    argv0 = sys.argv[0] if sys.argv else ""

    if argv0:
        starts.append(Path(argv0).resolve().parent)

    starts.append(PACKAGE_DIR.parent)

    for start in starts:
        for base in (start, *start.parents):
            for candidate in (base, base / "src"):
                if _is_workspace_root(candidate):
                    return candidate

    return PACKAGE_DIR.parent


ROOT = _find_workspace_root()
GAME_DIR = ROOT / "src"
OVERLAY_DIR = ROOT / "overlay"
KR_DEBUG_DIR = ROOT / "kr_debug"
TEMPLATES_DIR = ROOT / "templates"
BACKUP_DIR = ROOT / "backup"


def _find_decompiler():
    argv_dir = Path(sys.argv[0]).resolve().parent if sys.argv else PACKAGE_DIR
    candidates = (
        ROOT / "kr_configor" / "luajit-decompiler-v2.exe",
        PACKAGE_DIR / "luajit-decompiler-v2.exe",
        argv_dir / "luajit-decompiler-v2.exe",
        argv_dir / "kr_configor" / "luajit-decompiler-v2.exe",
    )

    for candidate in candidates:
        if candidate.is_file():
            return candidate

    return PACKAGE_DIR / "luajit-decompiler-v2.exe"


DECOMPILER = _find_decompiler()

LUA_BYTECODE_HEADER = b"\x1bLJ"
KR_DEBUG_REQUIRE_LINE = 'require("kr_debug").install()'

# 这些文件由脚本自己生成或打补丁，不允许出现在 overlay 里
RESERVED_OVERLAY_FILES = {
    "args.lua",
    "version.lua",
    "conf.lua",
    "main.lua",
    "all/systems.lua",
}


def rel(path):
    try:
        return path.resolve().relative_to(ROOT.resolve()).as_posix()
    except ValueError:
        return str(path)
