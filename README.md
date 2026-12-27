# kr_workspace

Kingdom Rush 系列五个版本（初代 / 前线 / 起源 / 联盟 / Genesis）的通用 VS Code 调试工作区。

## 使用方法

1. 将游戏本体 `.exe` 解压。
2. 将解压出来的文件放进 `src/src`（建议先清空该目录，再放游戏本体）。
3. 运行 `src/配置游戏项目.exe`。

也可以从 `src` 目录运行 `python -m kr_configor.main`。配置工具源码在 `src/kr_configor/`。

脚本会自动完成：

- 发现字节码 Lua 时调用反编译器（没有字节码则跳过）；
- 给 `version.lua`、`conf.lua`、`main.lua`、`all/systems.lua` 打调试补丁；
- 如果存在 `src/overlay`，把覆盖文件复制进 `src/src`，不存在则跳过；
- 把 `src/kr_debug` 复制到 `src/src/kr_debug`；
- 若没有 `args.lua` 则放入模板，若已有则只在开头追加 `require("kr_debug").install()`。

被覆盖的原文件会备份到 `src/backup/<时间>/`，重复运行是安全的。

## 目录说明

- `src/src/`：游戏工作目录，放入游戏本体。脚本生成的文件也写在这里。
- `src/kr_configor/`：配置工具源码和反编译器 `luajit-decompiler-v2.exe`。
  - `main.py`：入口；
  - `app.py`：主流程；
  - `config.py`：路径和常量；
  - `backup.py`：备份；
  - `patches.py`：Lua 文本补丁；
  - `files.py`：文件复制、目录检查和 `args.lua` 注入；
  - `decompiler.py`：反编译调用。
- `src/kr_debug/`：运行时调试模块。
  - `authorization.lua`：平台验证 / DLC；
  - `compat/`：缺失模块的兜底加载；
  - `compat/slot_unlock/`：全解锁存档的生成逻辑。
- `src/overlay/`：可选的功能覆盖层（关卡编辑器等）。
- `src/templates/args.lua`：没有 `args.lua` 时使用的模板。
- `src/shortcuts/save_paths/`：全解锁存档等快捷文件。
- `src/backup/`：被覆盖文件的备份，不参与分发。

## 调试开关

编辑 `src/kr_debug/config.lua`，然后重新运行配置脚本。当前开关：

- `bypass_platform_authorization`：关闭 / 绕过平台验证；
- `fallback_missing_modules`：启用缺失模块的兜底；
- `manual_breakpoint_enabled`：手动断点；
- `manual_breakpoint_key`：手动断点按键；
- `log_module_path`：日志模块。

## 全解锁存档

调试模式创建新存档时，`data.slot_template_debug` 会由 `kr_debug` 兜底加载，并动态生成全解锁存档，数据来自当前版本的模板、成就和升级定义，不需要在游戏更新后手工维护。

`src/shortcuts/save_paths/kr6_unlock/slot_1.lua` 是用同一套逻辑生成的 Genesis 静态快照；旧的 `kr1_unlock` 等静态存档仍然保留，但调试新存档流程已不依赖它们。

## 运行

用 VS Code 打开 `src/kr.code-workspace`，选择 `Debug` 或 `Release` 启动配置。

根目录下的五份反编译源码仅用于本地对照，已写入 `.gitignore`，本工作区的分发与运行都不依赖它们。

## 重新打包 exe

在 `src` 目录执行（需要 Nuitka 和 MSVC，当前环境使用 MSVC 14.3）：

```powershell
python -m nuitka --msvc=14.3 --onefile --assume-yes-for-downloads --remove-output `
  --windows-console-mode=force --output-dir=. --output-filename=配置游戏项目.exe `
  --include-data-files=kr_configor/luajit-decompiler-v2.exe=kr_configor/luajit-decompiler-v2.exe `
  kr_configor/main.py
```
