import sys
import traceback
from pathlib import Path

if __package__ in (None, ""):
    sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from kr_configor.app import main

if __name__ == "__main__":
    try:
        main()
    except RuntimeError as exc:
        print(f"❌ 配置失败：{exc}")
    except Exception:
        traceback.print_exc()

    input("程序运行完毕, 按回车键退出> ")
