--- 已见状态解锁器模块。

local log = require("klua.log"):new("kr_debug.hook_installer.slot_unlocker.seens")

---@class KrDebug.SeenUnlocker 已见状态解锁器
local SeenUnlocker = {}

---@type fun(slot: table<string, any>) : nil 解锁存档中的所有已见状态。
function SeenUnlocker.unlock_all(slot)
	log.debug("解锁存档中的所有已见状态中...")

	local constants = require("kr_debug.constants")
	local game_settings = require("game_settings")
	local map_data = require("data.map_data")

	---@type string[]
	local seen_names = {}
	if constants.IS_KR56 then
		for _, data in ipairs(game_settings.tower_order) do
			---@type string
			local name = data.name
			if name then
				for level = 1, 4 do
					table.insert(seen_names, string.format("%s_lvl%d", name, level))
				end
			end
		end
	else
		for _, data in ipairs(map_data.tower_data) do
			table.insert(seen_names, data.name)
		end
	end

	for _, data in ipairs(game_settings.encyclopedia_enemies) do
		table.insert(seen_names, data.name)
	end

	if constants.IS_KR6 then
		slot.progression.last_stars = game_settings.max_stars

		table.append(seen_names, map_data.hero_order_iap)
		table.append(seen_names, map_data.power_order_iap)
	end

	for _, name in ipairs(seen_names) do
		slot.seen[name] = true

		log.paranoid("已解锁已见状态: %s", name)
	end

	log.debug("已解锁存档中的所有已见状态")
end

return SeenUnlocker
