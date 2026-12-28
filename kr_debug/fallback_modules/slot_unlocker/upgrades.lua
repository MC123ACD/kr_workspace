--- 解锁存档中的升级的模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.fallback_modules.slot_unlocker.upgrades")

--- 最大升级等级。
local MAX_UPGRADE_LEVEL = 5

--- 解锁前三代的所有升级。
local function unlock_all_kr123_upgrades(slot)
	for name, _ in pairs(slot.upgrades) do
		slot.upgrades[name] = MAX_UPGRADE_LEVEL
		log.debug("已解锁升级 %s", name)
	end
end

--- 解锁五代的所有升级。
local function unlock_all_kr5_upgrades(slot)
	local upgrades = require("upgrades")

	local class_to_next_id_map = {}
	local class_to_ids_map = {}

	for name, upgrade in pairs(upgrades.list) do
		local class = upgrade.class
		local id = upgrade.id
		local upgrade_next = upgrade.next
		local next_id = #upgrade_next > 0 and upgrade_next[1] or nil

		local ids = class_to_ids_map[class]
		if not ids then
			class_to_ids_map[class] = { id }
		elseif id == class_to_next_id_map[class] then
			table.insert(ids, id)
		end

		class_to_next_id_map[class] = next_id
		log.debug("已解锁升级 %s", name)
	end

	slot.upgrades = class_to_ids_map
end

local M = {}

--- 解锁存档中的所有升级。
function M.unlock_all(slot)
	log.debug("解锁存档中的所有升级中...")

	local constants = require("kr_debug.constants")
	local KrGame = constants.KrGame
	if KR_GAME == KrGame.KR1 or KR_GAME == KrGame.KR2 or KR_GAME == KrGame.KR3 then
		unlock_all_kr123_upgrades(slot)
	elseif KR_GAME == KrGame.KR5 then
		unlock_all_kr5_upgrades(slot)
	end

	log.debug("已解锁存档中的所有升级")
end

return M
