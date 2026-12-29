--- 存档解锁钩子模块。
---
--- 用于解锁存档中的内容。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.hooks.slot_unlock.slot_unlock")

--- 解锁模块名称列表。
local UNLOCK_MODULE_NAMES = {
	"achievements",
	"heroes",
	"levels",
	"powers",
	"seens",
}

local M = {}

--- 安装存档解锁钩子。
function M.install(slot)
	if not config.debug_new_slot_unlock_all then
		log.debug("未启用 DEBUG 模式下的全解锁新存档，跳过安装存档解锁钩子")
		return
	end
	log.debug("安装存档解锁钩子中...")

	local storage = require("storage")
	function storage:new_slot()
		local base_slot = require("data.slot_template")
		local slot = table.deepclone(base_slot)

		for _, module_name in ipairs(UNLOCK_MODULE_NAMES) do
			require("kr_debug.hooks.slot_unlock." .. module_name).unlock_all(slot)
		end

		return slot
	end

	log.info("已安装存档解锁钩子")
end

return M
