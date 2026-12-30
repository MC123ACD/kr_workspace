--- 解锁存档中的成就的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.hooks.slot_unlock.achievements")

local M = {}

--- 解锁存档中的所有成就。
function M.unlock_all(slot)
	log.debug("解锁存档中的所有成就中...")

	slot.achievements = {}

	local achievements_data = require(config.achievements_data_module_path)
	for _, achievement in ipairs(achievements_data) do
		slot.achievements[achievement.name] = true
		log.paranoid("已解锁成就: %s", achievement.name)
	end

	log.debug("已解锁存档中的所有成就")
end

return M
