--- 解锁存档中的防御塔的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.fallback_modules.slot_unlocker.towers")

--- 最大防御塔等级。
local MAX_TOWER_LEVEL = 5

local M = {}

--- 解锁存档中的所有防御塔。
function M.unlock(slot)
    log.debug("解锁存档中的所有防御塔中...")
    
    local utils = require("kr_debug.fallback_modules.slot_unlocker.utils")
    local game_settings = require("game_settings")
    utils.apply_entities_max_xp(slot.towers.status, game_settings.power_xp_thresholds)

    log.debug("已解锁存档中的所有防御塔")
end

return M
