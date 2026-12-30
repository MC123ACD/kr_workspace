--- 解锁存档中的已见状态的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.hooks.slot_unlock.seens")

local M = {}

--- 解锁存档中的所有已见状态。
function M.unlock_all(slot)
	log.debug("解锁存档中的所有已见状态中...")

	slot.seen = {}

	local constants = require("kr_debug.constants")
	local game_settings = require(config.game_settings_module_path)

	local KrVersion = constants.KrVersion
	local towers = {}
	if KR_GAME == KrVersion.KR5 or KR_GAME == KrVersion.KR6 then
		for _, data in ipairs(game_settings.tower_order) do
			for level = 1, 4 do
				table.insert(towers, string.format("%s_lvl%d", data.name, level))
			end
		end
	else
		local map_data = require(config.map_data_module_path)
		for _, data in ipairs(map_data.tower_data) do
			table.insert(towers, data.name)
		end
	end

	for _, name in ipairs(towers) do
		slot.seen[name] = true

		log.paranoid("已解锁已见状态: %s", name)
	end

	for _, data in ipairs(game_settings.encyclopedia_enemies) do
		local name = data.name
		slot.seen[name] = true

		log.paranoid("已解锁已见状态: %s", name)
	end

	log.debug("已解锁存档中的所有已见状态")
end

return M
