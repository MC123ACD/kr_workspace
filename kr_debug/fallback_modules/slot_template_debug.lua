--- 生成 DEBUG 模式下的全解锁新存档的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.fallback_modules.slot_template_debug")
local base_slot = require("data.slot_template")

local slot = table.deepclone(base_slot)
if not config.debug_new_slot_unlock_all then
	log.debug("未启用 DEBUG 模式下的全解锁新存档，跳过生成 DEBUG 模式下的全解锁新存档")
	return slot
end

local slot_unlocker = require("kr_debug.fallback_modules.slot_unlocker.slot_unlocker")
slot_unlocker.unlock_all(slot)

return slot
