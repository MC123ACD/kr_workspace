from . import config
from .backup import Backup
from .decompiler import run_decompiler
from .files import check_game_dir, check_overlay, copy_owned, ensure_args
from .patches import has_bytecode_lua, patch_conf, patch_main, patch_systems, patch_version


def main():
    check_game_dir()
    has_overlay = check_overlay()
    backup = Backup()

    if has_bytecode_lua():
        run_decompiler()
    else:
        print("🔧 没有发现字节码 Lua，跳过反编译")

    patch_version(config.GAME_DIR / "version.lua", backup)
    patch_conf(config.GAME_DIR / "conf.lua", backup)
    patch_main(config.GAME_DIR / "main.lua", backup)
    patch_systems(config.GAME_DIR / "all" / "systems.lua", backup)

    if has_overlay:
        copy_owned(config.OVERLAY_DIR, config.GAME_DIR, backup, "调试功能覆盖层")

    copy_owned(config.KR_DEBUG_DIR, config.GAME_DIR / "kr_debug", backup, "kr_debug 运行时")

    ensure_args(backup)

    if backup.root is not None:
        print(f"📁 被覆盖的原文件已备份到：{config.rel(backup.root)}")
    else:
        print("📁 没有文件需要备份")

    print("✅ 配置完成，可以用 VS Code 的 Debug / Release 启动配置运行了")
