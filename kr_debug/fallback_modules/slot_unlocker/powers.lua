--- 解锁存档中的能力的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.fallback_modules.slot_unlocker.powers")

--- 最大能力等级。
local MAX_POWER_LEVEL = 5

local M = {}

--- 解锁存档中的所有能力。
function M.unlock_all(slot)
    log.debug("解锁存档中的所有能力中...")
    
    local utils = require("kr_debug.fallback_modules.slot_unlocker.utils")
    local game_settings = require("game_settings")
    utils.apply_entities_max_xp(slot.powers.status, game_settings.power_xp_thresholds)

    log.debug("已解锁存档中的所有能力")
end

return M
