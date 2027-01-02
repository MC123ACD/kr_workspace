--- 五代升级解锁器模块。

local log = require("klua.log"):new("kr_debug.hook_installer.slot_unlocker.upgrade.kr5_upgrade")

---@type fun(block_id_set: table<integer, boolean>, upgrade_dict: table<integer, table<string, any>>, block_ids: integer[]) : nil 递归传递阻塞升级的ID。
local function pass_blocks(block_id_set, upgrade_dict, block_ids)
	for _, block_id in ipairs(block_ids) do
		block_id_set[block_id] = true

		local blocked_upgrade = upgrade_dict[block_id]
		pass_blocks(block_id_set, upgrade_dict, blocked_upgrade.next)
	end
end

---@class KrDebug.Kr5Upgrade 五代升级解锁器
local Kr5Upgrade = {}

---@type fun(slot: table<string, any>) : nil 解锁五代的所有升级。
function Kr5Upgrade.unlock_all(slot)
	local Upgrades = require("upgrades")
	local TableUtils = require("kr_debug.utils.table_utils")

	---@type table<string, table<integer, table<string, any>>>
	local class_to_upgrade_dict_map = {}
	for _, upgrade in pairs(Upgrades.list) do
		local upgrade_dict = TableUtils.get_or_add(class_to_upgrade_dict_map, upgrade.class, {})
		upgrade_dict[upgrade.id] = upgrade
	end

	---@type table<string, table<integer, boolean>>
	local class_to_block_id_set_map = {}
	for class, upgrade_dict in pairs(class_to_upgrade_dict_map) do
		---@type table<integer, boolean>
		local block_id_set = TableUtils.get_or_add(class_to_block_id_set_map, class, {})

		for id, upgrade in pairs(upgrade_dict) do
			if block_id_set[id] then
				goto continue
			end

			if not upgrade.blocks then
				goto continue
			end

			pass_blocks(block_id_set, upgrade_dict, upgrade.blocks)

			::continue::
		end
	end

	---@type table<string, integer[]>
	local class_to_ids_map = {}
	for class, upgrade_dict in pairs(class_to_upgrade_dict_map) do
		local ids = TableUtils.get_or_add(class_to_ids_map, class, {})
		local block_id_set = class_to_block_id_set_map[class]

		for id, upgrade in pairs(upgrade_dict) do
			if block_id_set[id] then
				log.paranoid("升级 %s 已被阻塞", upgrade.name)
				goto continue
			end

			table.insert(ids, id)
			log.paranoid("已解锁升级 %s", upgrade.name)
			::continue::
		end
	end

	slot.upgrades = class_to_ids_map
end

return Kr5Upgrade
