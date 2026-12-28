--- 解锁存档中的道具的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.fallback_modules.slot_unlocker.items")

local M = {}

--- 解锁存档中的所有道具。
function M.unlock_all(slot)
    log.debug("解锁存档中的所有道具中...")

    for name in pairs(slot.items.status) do
        slot.items.status[name] = 999999
        log.paranoid("已解锁道具: %s", name)
    end
    
    log.debug("已解锁存档中的所有道具")
end

return M
