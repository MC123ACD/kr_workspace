--- 解锁英雄等级和技能的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.compat.slot_unlock.heroes")
local GS = require("game_settings")

--- 最大技能等级。
local MAX_SKILL_LEVEL = 3

--- 获取最大英雄经验。
local function max_hero_xp()
	local thresholds = GS.hero_xp_thresholds
	return thresholds[#thresholds]
end

local M = {}

--- 解锁英雄等级和技能。
function M.unlock(slot)
	local heroes = slot.heroes
	heroes.selected = GS.default_hero

	local max_xp = max_hero_xp()
	for hero_name, hero_status in pairs(heroes.status) do
		log.paranoid("已解锁英雄等级: %s", hero_name)
		hero_status.xp = max_xp

		local skills = hero_status.skills
		for skill_name, skill_value in pairs(skills) do
			log.paranoid("已解锁英雄技能: %s", skill_name)
			skills[skill_name] = MAX_SKILL_LEVEL
		end
	end

	log.debug("已解锁所有英雄等级和技能。")
end

return M
