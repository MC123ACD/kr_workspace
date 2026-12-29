--- 解锁存档中的已见状态的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.hooks.slot_unlock.seens")

local M = {}

--- 解锁存档中的所有已见状态。
function M.unlock_all(slot)
	log.debug("解锁存档中的所有已见状态中...")

	slot.seen = {}

	local map_data = require("data.map_data")
	for key, data in pairs(map_data.tower_data or map_data.tower_data_iap) do
		local name = data.name or key
		slot.seen[name] = true

		log.paranoid("已解锁已见状态: %s", name)
	end

	local game_settings = require("game_settings")
	for _, data in ipairs(game_settings.encyclopedia_enemies) do
		local name = data.name
		slot.seen[name] = true

		log.paranoid("已解锁已见状态: %s", name)
	end

	log.debug("已解锁存档中的所有已见状态")
end

return M
