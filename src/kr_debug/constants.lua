--- `KrDebug` 常量类模块。

---@class KrDebug.Constants `KrDebug` 常量类。
local Constants = {}

---@class KrDebug.Constants.KrVersion 游戏版本枚举。
Constants.KrVersion = {
    ---@type string 游戏版本: KR1 一代初代 Kingdom Rush。
    KR1 = "kr1",
    ---@type string 游戏版本: KR2 二代前线 Kingdom Rush Frontiers。
    KR2 = "kr2",
    ---@type string 游戏版本: KR3 三代起源 Kingdom Rush Origins。
    KR3 = "kr3",
    ---@type string 游戏版本: KR5 五代联盟 Kingdom Rush Alliance。
    KR5 = "kr5",
    ---@type string 游戏版本: KR6 六代新启程 Kingdom Rush Genesis。
    KR6 = "kr6",
}

local KrVersion = Constants.KrVersion
---@type boolean 是否是一代游戏。
Constants.IS_KR1 = KR_GAME == KrVersion.KR1
---@type boolean 是否是二代游戏。
Constants.IS_KR2 = KR_GAME == KrVersion.KR2
---@type boolean 是否是三代游戏。
Constants.IS_KR3 = KR_GAME == KrVersion.KR3
---@type boolean 是否是前三代游戏。
Constants.IS_KR123 = Constants.IS_KR1 or Constants.IS_KR2 or Constants.IS_KR3
---@type boolean 是否是五代游戏。
Constants.IS_KR5 = KR_GAME == KrVersion.KR5
---@type boolean 是否是六代游戏。
Constants.IS_KR6 = KR_GAME == KrVersion.KR6
---@type boolean 是否是五代或六代游戏。
Constants.IS_KR56 = Constants.IS_KR5 or Constants.IS_KR6

return Constants
