--- 解锁存档中的实体已见状态的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.fallback_modules.slot_unlocker.seens")

--- 存档键列表。
local SEEN_KEYS = {
	"heroes",
	"towers",
	"items",
	"powers",
}

local M = {}

--- 解锁存档中的所有实体的已见状态。
function M.unlock_all(slot)
	log.debug("解锁存档中的所有实体的已见状态中...")

	for _, key in ipairs(SEEN_KEYS) do
		local type_table = slot[key]
		if not type_table then
			return
		end

		for name, _ in pairs(type_table.status) do
			slot.seen[name] = true
			log.paranoid("已解锁已见实体: %s", name)
		end
	end

	local game_settings = require("game_settings")
	for _, enemy in ipairs(game_settings.encyclopedia_enemies) do
		slot.seen[enemy.name] = true
		log.paranoid("已解锁已见敌人: %s", enemy.name)
	end

	log.debug("已解锁存档中的所有实体的已见状态")
end

return M
