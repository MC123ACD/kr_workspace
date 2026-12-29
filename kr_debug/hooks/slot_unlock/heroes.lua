--- 解锁存档中的英雄的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.hooks.slot_unlock.heroes")

--- 最大技能等级。
local MAX_SKILL_LEVEL = 3

local M = {}

--- 解锁存档中的所有英雄。
function M.unlock_all(slot)
	log.debug("解锁存档中的所有英雄中...")

	slot.heroes = {
		status = {},
	}

	local map_data = require("data.map_data")
	for key, data in pairs(map_data.hero_data or map_data.hero_data_iap) do
		local name = data.name or key
		slot.heroes.status[name] = { xp = 100000000 }

		log.paranoid("已解锁英雄: %s", name)
	end

	log.debug("已解锁存档中的所有英雄")
end

return M
