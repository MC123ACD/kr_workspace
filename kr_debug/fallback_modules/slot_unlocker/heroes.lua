--- 解锁存档中的英雄的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.fallback_modules.slot_unlocker.heroes")

--- 最大技能等级。
local MAX_SKILL_LEVEL = 3

local M = {}

--- 解锁存档中的所有英雄。
function M.unlock_all(slot)
	log.debug("解锁存档中的所有英雄中...")
	
	local utils = require("kr_debug.fallback_modules.slot_unlocker.utils")
	local game_settings = require("game_settings")
	for hero_name, hero_status in pairs(slot.heroes.status) do
		utils.apply_entities_max_xp(hero_status, game_settings.hero_xp_thresholds)

		local skills = hero_status.skills
		for skill_name, skill_value in pairs(skills) do
			skills[skill_name] = MAX_SKILL_LEVEL
		end

		log.paranoid("已解锁英雄: %s", hero_name)
	end

	log.debug("已解锁存档中的所有英雄")
end

return M
