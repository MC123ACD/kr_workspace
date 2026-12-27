--- 解锁全部通关进度的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.compat.slot_unlock.levels")
local GS = require("game_settings")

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

--- 按游戏自身的难度/模式规则生成一个通关关卡。
local function completed_level(level_idx)
	local difficulty = DIFFICULTY_IMPOSSIBLE
	local level = {
		stars = 3,
		[GAME_MODE_CAMPAIGN] = difficulty
	}

	-- 五代和六代特有 campaign_only_levels
	if not table_contains(GS.campaign_only_levels, level_idx) then
		-- 六代有除了钢铁和英雄模式以外的更多模式，同时特有 star_counting_modes
		local modes = GS.star_counting_modes or {
			GAME_MODE_HEROIC,
			GAME_MODE_IRON
		}

		for _, mode in ipairs(modes) do
			level[mode] = difficulty
		end
	end

	return level
end

local M = {}

--- 解锁全部通关进度。
function M.unlock(slot)
	for level_idx, GS.last_level do
		slot.levels[level_idx] = completed_level(level_idx)
		log.paranoid("已解锁通关进度: %d", level_idx)
	end

	slot.difficulty = DIFFICULTY_IMPOSSIBLE
	
	log.debug("已解锁所有通关进度。")
end

return M
