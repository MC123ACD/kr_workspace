import filecmp
import shutil

from . import config
from .patches import is_bytecode, read_text


def copy_owned(source_dir, target_dir, backup, label):
    if not source_dir.exists():
        raise RuntimeError(f"找不到目录：{source_dir}")

    added = 0
    replaced = 0
    unchanged = 0

    for source in sorted(source_dir.rglob("*")):
        if not source.is_file():
            continue

        target = target_dir / source.relative_to(source_dir)
        target.parent.mkdir(parents=True, exist_ok=True)

        if target.exists():
            if filecmp.cmp(source, target, shallow=False):
                unchanged += 1
                continue

            backup.save(target)
            shutil.copy2(source, target)
            replaced += 1
            print(f"🔧 覆盖：{config.rel(target)}")
        else:
            shutil.copy2(source, target)
            added += 1
            print(f"➕ 添加：{config.rel(target)}")

    print(f"📦 {label}：新增 {added}，覆盖 {replaced}，未变 {unchanged}")


def check_game_dir():
    if not config.GAME_DIR.exists():
        raise RuntimeError("找不到 src/src 目录，请先创建。")

    required = ["main.lua", "version.lua", "conf.lua", "all/systems.lua"]
    missing = [name for name in required if not (config.GAME_DIR / name).exists()]

    if missing:
        raise RuntimeError(
            "src/src 里还没有完整的游戏文件，缺少："
            + "、".join(missing)
            + "。请先把游戏本体放进 src/src，再运行本脚本。"
        )


def check_overlay():
    if not config.OVERLAY_DIR.exists():
        print("ℹ️ 未找到 overlay 目录，跳过调试功能覆盖层")
        return False

    for path in config.OVERLAY_DIR.rglob("*"):
        if not path.is_file():
            continue

        name = path.relative_to(config.OVERLAY_DIR).as_posix()

        if name in config.RESERVED_OVERLAY_FILES:
            raise RuntimeError(f"overlay 不能包含由脚本生成或打补丁的文件：{name}")

    return True


def ensure_args(backup):
    target = config.GAME_DIR / "args.lua"
    template = config.TEMPLATES_DIR / "args.lua"

    if not template.exists():
        raise RuntimeError(f"缺少模板：{template}")

    if not target.exists():
        shutil.copy2(template, target)
        print("🔧 注入 args.lua 模板")
        return

    if is_bytecode(target):
        print("⚠️ args.lua 仍是字节码，无法注入 kr_debug，跳过")
        return

    text = read_text(target)

    if text is None:
        print("⚠️ args.lua 不是 UTF-8 文本，无法注入 kr_debug，跳过")
        return

    if config.KR_DEBUG_REQUIRE_LINE in text:
        print("ℹ️ args.lua 已包含 kr_debug 入口")
        return

    backup.save(target)
    injected = (
        "-- kr_workspace debug bootstrap\n"
        f"{config.KR_DEBUG_REQUIRE_LINE}\n\n"
        + text
    )
    target.write_text(injected, encoding="utf-8")
    print("🔧 已向 args.lua 开头追加 kr_debug 入口")
