# kr_debug_env

Kingdom Rush 王国保卫战系列五个版本（一代初代 / 二代前线 / 三代起源 / 五代联盟 / 六代新启程）的通用 VS Code 调试环境。

## 功能

1. 支持用 VS Code 调试游戏的系列的五个版本。
2. 支持用 Luajit 调试单个 Lua 文件。
3. 支持创建新存档时自动解锁存档所有内容。

## 使用方法

1. 下载 GitHub 的 Release 中的压缩包。
2. 解压压缩包。
3. 将游戏本体 `.exe` 解压。
4. 将解压出来的游戏本体文件放到 `src` 目录中。
5. 运行 `config_src.bat` 配置游戏环境。
6. 用 VS Code 打开调试环境文件夹。
7. 安装推荐的扩展插件。
8. 在 ”运行和调试“ 中即可启动游戏。

## FAQ

Q: 我的原版游戏存档在哪里？

A: 为了避免污染环境，调试时的用户数据与原版进行了隔离，用户数据将会写入和读取 `src/.user_data` 目录。

## 目录说明

```text
.                       # 根目录
├─.user_data            # 用户数据目录
├─.vscode               # VS Code 配置目录
├─bin                   # 二进制文件目录
├─kr_debug              # 调试工具目录
│  ├─hook_installer     # 钩子安装器目录
│  │  └─slot_unlocker   # 存档解锁器目录
│  │      └─upgrade     # 升级解锁器目录
│  └─utils              # 工具函数目录
├─love                  # Love 游戏引擎目录
└─src                   # 游戏源代码目录
```

## 配置文件

在 `kr_debug/config.lua` 中配置 kr_debug 的运行时行为。

| 配置key | 描述 | 类型 | 默认值 |
| --- | --- | --- | --- |
| `bypass_authorize` | 是否绕过平台验证 | `boolean` | `true` |
| `debug_new_slot_unlock_all` | 是否启用调试模式新存档解锁所有内容 | `boolean` | `true` |
| `error_breakpoint_enabled` | 是否启用错误断点 | `boolean` | `true` |
| `manual_breakpoint_enabled` | 是否启用手动断点 | `boolean` | `true` |
| `manual_breakpoint_key` | 手动断点触发快捷键 | `string` | `"0"` |

## 项目目录说明

```text
.                       # 项目根目录
├─.github               # GitHub 配置目录
│  └─workflows          # GitHub 工作流目录
└─src                   # 源代码目录
```