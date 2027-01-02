--- 英雄解锁器模块。

local log = require("klua.log"):new("kr_debug.hook_installer.slot_unlocker.hero")

---@type integer 最大技能等级。
local MAX_SKILL_LEVEL = 3
---@type integer 三代最大大招技能等级。
local KR3_MAX_ULTIMATE_SKILL_LEVEL = 3
---@type integer 五代最大大招技能等级。
local KR5_MAX_ULTIMATE_SKILL_LEVEL = 4

---@class KrDebug.HeroUnlocker 英雄解锁器
local HeroUnlocker = {}

---@type fun(slot: table<string, any>) : nil 解锁存档中的所有英雄。
function HeroUnlocker.unlock_all(slot)
	local constants = require("kr_debug.constants")
	if constants.IS_KR1 then
		return
	end

	log.debug("解锁存档中的所有英雄中...")

	local entity_db
	if not constants.IS_KR6 then
		entity_db = require("entity_db")
		entity_db:load()
	end

	local map_data = require("data.map_data")

	for key, data in pairs(map_data.hero_data or map_data.hero_data_iap) do
		---@type string
		local name = data.name or key
		---@type table<string, table>
		local hero_status = slot.heroes.status[name]
		hero_status.xp = 100000000

		if not constants.IS_KR6 then
			---@type table<string, any>
			local hero_template = entity_db:get_template(name)

			for skill_name, _ in pairs(hero_template.hero.skills) do
				local skill_level
				if skill_name == "ultimate" then
					skill_level = constants.IS_KR3 and KR3_MAX_ULTIMATE_SKILL_LEVEL or KR5_MAX_ULTIMATE_SKILL_LEVEL
				else
					skill_level = MAX_SKILL_LEVEL
				end
				hero_status.skills[skill_name] = skill_level
			end
		end

		log.paranoid("已解锁英雄: %s", name)
	end

	log.debug("已解锁存档中的所有英雄")
end

return HeroUnlocker
