--- 解锁全部成就的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.compat.slot_unlock.achievements")
local achievements_data = require("data.achievements_data")

local M = {}

--- 解锁全部成就。
function M.unlock(slot)
	for _, achievement in ipairs(achievements_data) do
		slot.achievements[achievement.name] = true
		log.paranoid("已解锁成就: %s", achievement.name)
	end

	log.debug("已解锁所有成就。")
end

return M
