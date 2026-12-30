"""检查 src 目录中是否存在未反编译的文件。

用法:
    python check_src.py [目录]
"""

from __future__ import annotations

import sys
from pathlib import Path

# 文件头字节码特征
BYTECODE_MAGICS = (
    (b"\x1bLJ", "LuaJIT 字节码"),
    (b"\x1bLua", "Lua 字节码"),
)


def check_file(path: Path) -> str | None:
    """返回未反编译原因；已正常反编译则返回 None。"""
    try:
        data = path.read_bytes()
    except OSError as exc:
        return f"无法读取: {exc}"

    for magic, label in BYTECODE_MAGICS:
        if data.startswith(magic):
            return label

    if data.startswith(b"\x1b"):
        return "疑似字节码（未知文件头）"

    # .lua 文件正常应为 UTF-8 文本（反编译输出带 BOM），否则视为未反编译/异常
    if path.suffix.lower() == ".lua":
        if b"\x00" in data:
            return "包含 NUL 字节（疑似二进制）"
        try:
            data.decode("utf-8")
        except UnicodeDecodeError:
            return "不是有效的 UTF-8 文本"

    return None


def main() -> None:
    root = Path(sys.argv[1] if len(sys.argv) > 1 else "src/src")
    if not root.is_dir():
        print(f"目录不存在: {root}")
        return

    files = sorted(p for p in root.rglob("*") if p.is_file())
    bad: list[tuple[Path, str]] = []

    for path in files:
        reason = check_file(path)
        if reason is not None:
            bad.append((path, reason))

    lua_count = sum(1 for p in files if p.suffix.lower() == ".lua")
    print(f"扫描目录: {root}")
    print(f"共 {len(files)} 个文件，其中 .lua 文件 {lua_count} 个")

    if not bad:
        print("未发现未反编译的文件。")
        return

    print(f"发现 {len(bad)} 个未反编译/异常文件:")
    for path, reason in bad:
        print(f"  {path.relative_to(root)}  [{reason}]")

    return


if __name__ == "__main__":
    main()

    input("\n按任意键继续...")
