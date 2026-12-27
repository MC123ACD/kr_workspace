import subprocess

from . import config


def run_decompiler():
    if not config.DECOMPILER.exists():
        raise RuntimeError(f"找不到反编译器：{config.DECOMPILER}")

    print("🔧 反编译中请耐心等待")

    try:
        result = subprocess.run(
            [str(config.DECOMPILER), "src", "-s", "-f", "-o", "src"],
            cwd=config.ROOT,
            capture_output=True,
            text=True,
            encoding="utf-8",
            errors="replace",
        )
    except OSError as exc:
        raise RuntimeError(f"无法运行反编译器：{exc}") from exc

    if result.returncode != 0:
        print(f"⚠️ 反编译器返回 {result.returncode}，部分文件可能没有反编译成功")
        output = (result.stderr or result.stdout or "").strip()

        if output:
            print("\n".join(output.splitlines()[-15:]))
    else:
        print("🔧 反编译完成")
