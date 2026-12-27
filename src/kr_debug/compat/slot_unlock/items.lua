local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.compat.slot_unlock.items")

local M = {}

--- 解锁所有道具。
function M.unlock(slot)
    local items = slot.items

    for name in pairs(items.status) do
        items.status[name] = 999999
        log.paranoid("已解锁道具: %s", name)
    end
    
    log.debug("已解锁所有道具。")
end

return M
