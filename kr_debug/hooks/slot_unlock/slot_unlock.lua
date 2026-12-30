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

--- 解锁存档中的所有内容。
local function unlock_slot(slot)
	for _, module_name in ipairs(UNLOCK_MODULE_NAMES) do
		require("kr_debug.hooks.slot_unlock." .. module_name).unlock_all(slot)
	end
end

--- 安装存档解锁钩子。
function M.install(slot)
	if not config.debug_new_slot_unlock_all then
		log.debug("未启用 DEBUG 模式下的全解锁新存档，跳过安装存档解锁钩子")
		return
	end
	log.debug("安装存档解锁钩子中...")

	local storage = require(config.storage_module_path)
	function storage:new_slot()
		local base_slot = require(config.slot_template_module_path)
		local slot = table.deepclone(base_slot)
		unlock_slot(slot)

		return slot
	end

	local constants = require("kr_debug.constants")
	local KrVersion = constants.KrVersion
	if KR_GAME == KrVersion.KR5 or KR_GAME == KrVersion.KR6 then
		local screen_slots = require(config.screen_slots_module_path)
		local signal = require(config.signal_module_path)

		-- 避免首次创建存档时进入第一关
		function screen_slots:handle_slot_button(slot_idx)
			signal.emit("ftue-step", "click_on_slot")

			if not storage:load_slot(slot_idx) then
				storage:create_slot(slot_idx)
			end

			storage:set_active_slot(slot_idx)
			self.done_callback({
				next_item_name = "map",
				slot_idx = slot_idx
			})
		end
	end

	log.info("已安装存档解锁钩子")
end

return M
