--- 解锁存档中的关卡的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.hooks.slot_unlock.levels")

--- 检查表是否包含指定值。
local function table_contains(list, value)
	if not list then
		return false
	end

	for _, item in ipairs(list) do
		if item == value then
			return true
		end
	end

	return false
end

--- 基础模式。
local BASE_MODES = {
	GAME_MODE_CAMPAIGN,
	GAME_MODE_HEROIC,
	GAME_MODE_IRON,
}
--- 最大星数。
local MAX_STARS = 3

local M = {}

--- 解锁存档中的所有关卡。
function M.unlock_all(slot)
	log.debug("解锁存档中的所有关卡中...")

	slot.levels = {}

	local game_settings = require("game_settings")
	for level_index = 1, game_settings.last_level do
		local level = {
			stars = MAX_STARS,
		}

		-- 五代和六代特有 campaign_only_levels
		if not table_contains(game_settings.campaign_only_levels, level_index) then
			-- 六代有除了钢铁和英雄模式以外的更多模式，同时特有 star_counting_modes
			for _, mode in ipairs(game_settings.star_counting_modes or BASE_MODES) do
				level[mode] = game_settings.max_difficulty
			end
		end

		slot.levels[level_index] = level
		log.paranoid("已解锁关卡: %d", level_index)
	end

	log.debug("已解锁存档中的所有关卡")
end

return M
