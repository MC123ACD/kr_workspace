--- 六代升级树解锁器模块。

local log = require("klua.log"):new("kr_debug.hook_installer.slot_unlocker.upgrade.kr6_upgrade")

---@type string 升级树布局定义文件路径。
local TREE_LAYOUT_PATH = "/data/kui_templates/balance_hex.tsv"

---@type fun(graph: table<string, any>) : string[][] 从升级树图中提取互斥分支的节点选项。
local function get_decision_options(graph)
	---@type string[][]
	local decision_options = {}

	for node_id, node in pairs(graph) do
		if node_id:sub(1, 1) == "?" then
			---@type number 决策节点用于选择分支的列坐标。
			local decision_x = math.huge

			for _, edge in ipairs(node) do
				if edge.coord_x >= node.coord_x then
					decision_x = math.min(decision_x, edge.coord_x)
				end
			end

			if decision_x ~= math.huge then
				---@type string[]
				local options = {}
				---@type table<string, boolean>
				local option_set = {}

				for _, edge in ipairs(node) do
					if edge.coord_x == decision_x and not option_set[edge.to] then
						option_set[edge.to] = true
						table.insert(options, edge.to)
					end
				end

				table.sort(options)
				table.insert(decision_options, options)
			end
		end
	end

	return decision_options
end

---@type fun() : table<string, string[][]> 获取所有升级树的互斥分支选项。
local function get_tree_to_decision_options()
	---@type table<string, string[][]>
	local tree_to_decision_options = {}

	local upgrade_trees = KGraph:new_from(TREE_LAYOUT_PATH)

	for tree_name, graph in pairs(upgrade_trees.graphs) do
		tree_to_decision_options[tree_name] = get_decision_options(graph)
	end

	return tree_to_decision_options
end

---@type fun(class: string) : boolean 判断该升级树是否为六代可正常解锁的升级树。
local function is_unlockable_class(class)
	-- 六代当前禁用了单体防御塔的升级树界面，`tower_*` 在合法存档中始终为空。
	return not string.match(class, "^tower_")
end

---@type fun(upgrade_tree: table<string, any>, decision_options: string[][]) : table<string, boolean> 获取需要排除的互斥分支节点。
local function get_excluded_node_id_set(upgrade_tree, decision_options)
	---@type table<string, boolean>
	local excluded_id_set = {}

	---@type fun(node_id: string) : nil
	local function exclude_sub_decisions(node_id)
		---@type table<string, any>?
		local node_data = upgrade_tree[node_id]

		if not node_data or not node_data.sub_decisions then
			return
		end

		for _, sub_node_id in ipairs(node_data.sub_decisions) do
			if not excluded_id_set[sub_node_id] then
				excluded_id_set[sub_node_id] = true
				exclude_sub_decisions(sub_node_id)
			end
		end
	end

	for _, options in ipairs(decision_options) do
		---@type string[]
		local existing_options = {}

		for _, node_id in ipairs(options) do
			if upgrade_tree[node_id] then
				table.insert(existing_options, node_id)
			end
		end

		-- 保留排序后的第一个分支，其余分支以及它们后续绑定的子分支全部排除。
		for i = 2, #existing_options do
			local node_id = existing_options[i]

			if not excluded_id_set[node_id] then
				excluded_id_set[node_id] = true
				exclude_sub_decisions(node_id)
			end
		end
	end

	return excluded_id_set
end

---@class KrDebug.Kr6Upgrade 六代升级树解锁器
local Kr6Upgrade = {}

---@type fun(slot: table<string, any>) : nil 解锁六代存档中的所有满级升级树。
function Kr6Upgrade.unlock_all(slot)
	local map_data = require("data.map_data")
	local decision_options_map = get_tree_to_decision_options()

	local upgrades_trees = slot.upgrades_trees

	---@type table<string, table<string, boolean>>
	local class_to_node_id_set = {}

	-- 以界面升级树数据为准收集节点；`origin` 是根节点，不是可解锁的升级。
	for class, upgrade_tree in pairs(map_data.data_upgrades) do
		if is_unlockable_class(class) then
			---@type table<string, boolean>
			local node_id_set = {}

			for node_id, node_data in pairs(upgrade_tree) do
				if node_id ~= "origin" and type(node_data) == "table" then
					node_id_set[node_id] = true
				end
			end

			class_to_node_id_set[class] = node_id_set
		end
	end

	for class, node_id_set in pairs(class_to_node_id_set) do
		local upgrade_tree = map_data.data_upgrades[class]
		local excluded_id_set = get_excluded_node_id_set(upgrade_tree, decision_options_map[class] or {})

		for node_id in pairs(excluded_id_set) do
			node_id_set[node_id] = nil
		end

		---@type string[]
		local node_ids = {}

		for node_id in pairs(node_id_set) do
			table.insert(node_ids, node_id)
		end

		table.sort(node_ids)
		upgrades_trees[class] = node_ids

		log.paranoid("已解锁升级树: %s（%d 个节点）", class, #node_ids)
	end
end

return Kr6Upgrade
