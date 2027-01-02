--- 关卡解锁器模块。

local log = require("klua.log"):new("kr_debug.hook_installer.slot_unlocker.level")

---@type integer[] 基础模式。
local BASE_MODES = {
	GAME_MODE_CAMPAIGN,
	GAME_MODE_HEROIC,
	GAME_MODE_IRON,
}
---@type integer 最大星数。
local MAX_STARS = 3

---@class KrDebug.LevelUnlocker 关卡解锁器
local LevelUnlocker = {}

---@type fun(slot: table<string, any>) : nil 解锁存档中的所有关卡。
function LevelUnlocker.unlock_all(slot)
	log.debug("解锁存档中的所有关卡中...")

	local constants = require("kr_debug.constants")
	local game_settings = require("game_settings")
	for level_index = 1, game_settings.last_level do
		---@type table<string | integer, number>
		local level = {
			stars = MAX_STARS,
		}
		---@type integer
		local max_difficulty = game_settings.max_difficulty
		for _, mode in ipairs(BASE_MODES) do
			level[mode] = max_difficulty
		end

		if constants.IS_KR6 then
			for _, mode in ipairs(game_settings.star_counting_modes) do
				level[mode] = max_difficulty
			end
		end

		slot.levels[level_index] = level
		log.paranoid("已解锁关卡: %d", level_index)
	end

	log.debug("已解锁存档中的所有关卡")
end

return LevelUnlocker
