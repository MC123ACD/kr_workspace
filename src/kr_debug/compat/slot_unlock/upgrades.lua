--- 解锁游戏升级。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.compat.slot_unlock.upgrades")

local M = {}

local function sorted_ids(id_set)
	local ids = {}

	for id in pairs(id_set) do
		table.insert(ids, id)
	end

	table.sort(ids, function(left, right)
		if type(left) == type(right) and type(left) == "number" then
			return left < right
		end

		return tostring(left) < tostring(right)
	end)

	return ids
end

function M.load()
	local ok, upgrades = pcall(require, "upgrades")

	if not ok then
		log.warning("加载 upgrades 模块失败，本次不会自动解锁升级: %s", tostring(upgrades))

		return nil
	end

	if type(upgrades.list) ~= "table" then
		log.warning("upgrades.list 不可用，本次不会自动解锁升级")

		return nil
	end

	return upgrades
end

--- KR1-3 的升级保存的是各分类等级。
function M.apply_simple(slot, upgrades)
	if type(slot.upgrades) ~= "table" then
		return
	end

	local max_level_by_class = {}
	local upgrade_list = upgrades and upgrades.list

	if type(upgrade_list) == "table" then
		for _, upgrade in pairs(upgrade_list) do
			if upgrade.class and upgrade.level then
				local current = max_level_by_class[upgrade.class] or 0

				if upgrade.level > current then
					max_level_by_class[upgrade.class] = upgrade.level
				end
			end
		end
	end

	for class, level in pairs(slot.upgrades) do
		if type(level) == "number" then
			slot.upgrades[class] = max_level_by_class[class] or 5
		end
	end
end

--- KR5/KR6 的升级保存的是各升级树已购买的节点 id 列表。
function M.apply_tree(slot, upgrades, field)
	local target = slot[field]

	if type(target) ~= "table" then
		return
	end

	local upgrade_list = upgrades and upgrades.list

	if type(upgrade_list) ~= "table" then
		return
	end

	local ids_by_class = {}

	for key, upgrade in pairs(upgrade_list) do
		if upgrade.class and target[upgrade.class] ~= nil then
			local id = upgrade.id

			if id == nil then
				id = key
			end

			local ids = ids_by_class[upgrade.class]

			if not ids then
				ids = {}
				ids_by_class[upgrade.class] = ids
			end

			ids[id] = true
		end
	end

	for class in pairs(target) do
		local ids = ids_by_class[class]

		if ids then
			target[class] = sorted_ids(ids)
		end
	end
end

return M
