# kr_workspace

《Kingdom Rush》 系列五个版本（一代初代 / 二代前线 / 三代起源 / 五代联盟 / 六代新启程）的通用 VS Code 调试工作区。

## 功能

1. 支持用 VS Code 调试《Kingdom Rush》 系列五个版本。
2. 支持用 Luajit 调试单个 Lua 文件。
3. 支持创建新存档时自动解锁存档所有内容。

## 使用方法

1. 下载 GitHub 的 Release 中的工作区压缩包。
2. 解压工作区压缩包。
3. 将游戏本体 `.exe` 解压。
4. 将解压出来的文件放到工作区的 `src` 目录。
5. 运行工作区的 `config_src.bat` 配置游戏环境。
6. 用 VS Code 打开工作区的 `kr_workspace.code-workspace`。
7. 安装工作区推荐的扩展插件。
8. 在 ”运行和调试“ 中即可启动游戏。

## FAQ

Q: 我的游戏存档去哪了？
A: 为了避免污染环境，调试时的用户数据与原版进行了隔离，用户数据将会写入到 `src/.user_data` 目录。

## 目录说明

```text
kr_workspace            # 工作区根目录
├─.user_data            # 用户数据目录
├─.vscode               # VS Code 配置目录
├─bin                   # 二进制文件目录
├─kr_debug              # 调试工具目录
│  └─hooks              # 钩子目录
│      └─slot_unlock    # 存档解锁钩子目录
├─love                  # Love 游戏引擎目录
└─src                   # 游戏源代码目录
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

## 项目目录说明

```text
kr_workspace            # 工作区根目录
├─.github               # GitHub 配置目录
│  └─workflows          # GitHub 工作流目录
└─src                   # 源代码目录
```