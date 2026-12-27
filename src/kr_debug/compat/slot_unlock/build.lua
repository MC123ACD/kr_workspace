--- 组合各解锁步骤，生成全解锁存档的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path).new("kr_debug.compat.slot_unlock.build")
local constants = require("kr_debug.constants")
local GS = require("game_settings")


local M = {}

--- 解锁全部内容。
function M.unlock(slot)
	log.debug("开始解锁全部内容。")
	
	local function apply_unlock_module(module)
		return require("kr_debug.compat.slot_unlock." .. module).unlock(slot)
	end
	
	apply_unlock_module("achievements")
	apply_unlock_module("heroes")
	apply_unlock_module("items")
	apply_unlock_module("levels")
	if KR_GAME == constants.KrGame.KR6 then
		apply_unlock_module("towers")
	end
	apply_unlock_module("status")
	apply_unlock_module("seens")
	apply_unlock_module("status_items")

	local upgrade_data = upgrades.load()

	if KR_GAME == constants.KrGame.KR6 then
		upgrades.unlock_tree(slot, upgrade_data, "upgrades_trees")
		status.unlock_unit_xp(slot.powers and slot.powers.status, GS.powers_xp_thresholds)
		status.unlock_unit_xp(slot.towers and slot.towers.status, GS.towers_xp_thresholds)
		status.unlock_progression(slot)
	elseif KR_GAME == constants.KrGame.KR5 then
		upgrades.unlock_tree(slot, upgrade_data, "upgrades")
	else
		upgrades.unlock_simple(slot, upgrade_data)
	end

	log.info("已解锁全部内容。")
end

return M
