# kr_workspace

《Kingdom Rush》 系列五个版本（一代初代 / 二代前线 / 三代起源 / 五代联盟 / 六代新启程）的通用 VS Code 调试工作区。

## 使用方法

1. 将游戏本体 `.exe` 解压。
2. 将解压出来的文件放进 `src` 目录。
3. 运行 `config_src.bat` 配置游戏环境。
4. 用 VS Code 打开 `kr_workspace.code-workspace`。
5. 在 ”运行和调试“ 中启动游戏。

## 说明

为了避免污染用户目录，用户数据将会写入到 `.love_save\LOVE` 目录中。

## 目录说明

```text
kr_workspace    # 工作区根目录
│  .gitignore
│  check_src.py
│  config_src.bat
│  kr_workspace.code-workspace
│  main.lua
│  README.md
│
├─.vscode    # VS Code 配置目录
│      launch.json
│
├─bin    # 二进制文件目录
│      lua51.dll
│      luajit.exe
│      luajit_decompiler_v2.exe
│
├─kr_debug    # kr_debug 模块目录
│  │  config.lua
│  │  constants.lua
│  │  kr_debug.lua
│  │
│  └─hooks    # 钩子目录
│      │  bypass_authorize.lua
│      │  error_breakpoint.lua
│      │  installer.lua
│      │  manual_breakpoint.lua
│      │
│      └─slot_unlock    # 存档解锁模块目录
│              achievements.lua
│              heroes.lua
│              levels.lua
│              powers.lua
│              seens.lua
│              slot_unlock.lua
│
├─love    # Love 游戏引擎目录
│      game.ico
│      khttps.dll
│      ksystem.dll
│      libcurl-x64.dll
│      love.dll
│      love.exe
│      love.ico
│      lovec.exe
│      lua51.dll
│      mpg123.dll
│      msvcp120.dll
│      msvcr120.dll
│      OpenAL32.dll
│      SDL2.dll
│      steam_api.dll
│      steam_appid.txt
│
└─src
```

## 配置文件

在 `kr_debug/config.lua` 中配置 kr_debug 的运行时行为。

| 配置key | 描述 | 类型 | 默认值 |
| --- | --- | --- | --- |
| `log_module_path` | 日志模块路径 | `string` | `"klua.log"` |
| `game_settings_module_path` | 游戏设置模块路径 | `string` | `"game_settings"` |
| `map_data_module_path` | 地图数据模块路径 | `string` | `"data.map_data"` |
| `achievements_data_module_path` | 成就数据模块路径 | `string` | `"data.achievements_data"` |
| `storage_module_path` | 存档模块路径 | `string` | `"storage"` |
| `slot_template_module_path` | 存档模板模块路径 | `string` | `"data.slot_template"` |
| `screen_slots_module_path` | 存档选择界面模块路径 | `string` | `"screen_slots"` |
| `signal_module_path` | 信号模块路径 | `string` | `"hump.signal"` |
| `features_module_path` | 特性模块路径 | `string` | `"features"` |
| `platform_services_module_path` | 平台服务模块路径 | `string` | `"platform_services"` |
| `platform_services_steam_module_path` | Steam 平台服务模块路径 | `string` | `"platform_services_steam"` |
| `bypass_authorize` | 是否绕过平台验证 | `boolean` | `true` |
| `fallback_missing_modules` | 是否启用游戏缺少模块时使用 kr_debug 的兜底实现 | `boolean` | `true` |
| `debug_new_slot_unlock_all` | 是否启用调试模式新存档解锁所有内容 | `boolean` | `true` |
| `error_breakpoint_enabled` | 是否启用错误断点 | `boolean` | `true` |
| `manual_breakpoint_enabled` | 是否启用手动断点 | `boolean` | `true` |
| `manual_breakpoint_key` | 手动断点触发快捷键 | `string` | `"0"` |
