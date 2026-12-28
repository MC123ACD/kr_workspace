# kr_workspace

《Kingdom Rush》 系列五个版本（一代初代 / 二代前线 / 三代起源 / 五代联盟 / 六代新启程）的通用 VS Code 调试工作区。

## 使用方法

1. 将游戏本体 `.exe` 解压。
2. 将解压出来的文件放进 `game`。
3. 运行 `run_luajit_decompiler.bat` 反编译。
4. 用 VS Code 打开 `kr_workspace.code-workspace`。
5. 在 ”运行和调试“ 中启动游戏。

## 目录说明

```text
kr_workspace
│  .gitignore
│  kr_workspace.code-workspace
│  main.lua
│  README.md
│  run_luajit_decompiler.bat
├─bin
│      luajit.exe
│      luajit_decompiler_v2.exe
│      lua51.dll
├─game
├─kr_debug
│  │  config.lua
│  │  constants.lua
│  │  init.lua
│  │
│  ├─fallback_modules
│  │  │  installer.lua
│  │  │  slot_template_debug.lua
│  │  │
│  │  └─slot_unlocker
│  │          achievements.lua
│  │          heroes.lua
│  │          items.lua
│  │          levels.lua
│  │          powers.lua
│  │          seens.lua
│  │          slot_unlocker.lua
│  │          towers.lua
│  │          upgrades.lua
│  │          utils.lua
│  │
│  └─hooks
│          bypass_authorization.lua
│          error_breakpoint.lua
│          installer.lua
│          manual_breakpoint.lua
│
└─love
        game.ico
        khttps.dll
        ksystem.dll
        libcurl-x64.dll
        love.dll
        love.exe
        love.ico
        lovec.exe
        lua51.dll
        mpg123.dll
        msvcp120.dll
        msvcr120.dll
        OpenAL32.dll
        SDL2.dll
        steam_api.dll
        steam_appid.txt
```

## 配置文件

在 `kr_debug/config.lua` 中配置 kr_debug 的运行时行为。

当前开关：
    log_module_path: string = "klua.log" 			-- 日志模块路径
    bypass_authorize: boolean = true 					-- 是否绕过平台验证

    fallback_missing_modules: boolean = true 	-- 是否启用游戏缺少模块时使用 kr_debug 的兜底实现
    
    debug_new_slot_unlock_all: boolean = true -- 是否启用调试模式新存档解锁所有内容

    error_breakpoint_enabled: boolean = true 	-- 是否启用错误断点

    manual_breakpoint_enabled: boolean = true -- 是否启用手动断点
    manual_breakpoint_key: string = "0" 			-- 手动断点触发快捷键

## 全解锁存档

调试模式创建新存档时，`data.slot_template_debug` 会由 `kr_debug` 兜底加载，并动态生成全解锁存档，数据来自当前版本的模板、成就和升级定义。