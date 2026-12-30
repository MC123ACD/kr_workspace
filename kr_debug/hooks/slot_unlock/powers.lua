--- 解锁存档中的能力的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.hooks.slot_unlock.powers")

--- 最大能力等级。
local MAX_POWER_LEVEL = 5

local M = {}

--- 解锁存档中的所有能力。
function M.unlock_all(slot)
    if not slot.powers then
        return
    end

    log.debug("解锁存档中的所有能力中...")

    slot.powers = {
        status = {},
    }

    local map_data = require(config.map_data_module_path)
    for power_name, _data in pairs(map_data.power_data_iap) do
        slot.powers.status[power_name] = { xp = 100000000 }

        log.paranoid("已解锁能力: %s", power_name)
    end

    log.debug("已解锁存档中的所有能力")
end

return M
