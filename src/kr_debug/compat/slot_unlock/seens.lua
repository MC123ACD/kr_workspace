--- 解锁所有实体的已见状态的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.compat.slot_unlock.seens")
local constants = require("kr_debug.constants")
local GS = require("game_settings")

local M = {}

--- 解锁所有实体的已见状态。
function M.unlock(slot)
	local function mark(names)
		for name in pairs(names) do
			slot.seen[name] = true
			log.paranoid("已解锁已见实体: %s", name)
		end
	end

	mark(slot.heroes.status)
	mark(slot.towers.status)

	if KR_GAME == constants.KrGame.KR5 then
		mark(slot.items.status)

	if KR_GAME == constants.KrGame.KR6 then
		mark(slot.items.status)
		mark(slot.powers.status)
	end

	for _, enemy in ipairs(GS.encyclopedia_enemies) do
		slot.seen[enemy.name] = true
		log.paranoid("已解锁已见敌人: %s", enemy.name)
	end

	log.debug("已解锁所有实体的已见状态。")
end

return M
