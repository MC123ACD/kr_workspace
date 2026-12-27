--- 生成 DEBUG 模式下的全解锁新存档模板。

local config = require("kr_debug.config")
local base_slot = require("data.slot_template")
local slot = table.deepclone(base_slot)
if not config.debug_new_slot_unlock_all then
    return slot
end

local build = require("kr_debug.compat.slot_unlock.build")
build.unlock(slot)

return slot
