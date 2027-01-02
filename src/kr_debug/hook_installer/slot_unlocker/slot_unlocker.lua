--- 存档解锁器钩子模块。

local Config = require("kr_debug.config")
local log = require("klua.log"):new("kr_debug.hook_installer.slot_unlocker.slot_unlocker")

---@type string[] 解锁器模块名称列表。
local UNLOCKER_MODULE_NAMES = {
	"achievement",
	"hero",
	"level",
	"power",
	"seen",
	"upgrade.upgrade",
}

---@type fun(slot: table<string, any>) : nil 解锁存档中的所有内容。
local function unlock_slot(slot)
	for _, module_name in ipairs(UNLOCKER_MODULE_NAMES) do
		require("kr_debug.hook_installer.slot_unlocker." .. module_name).unlock_all(slot)
	end
end

---@type table<string, any> 已解锁所有内容的存档模板缓存。`storage:load_slot` 每次加载存档都会调用 `storage:new_slot` 以补齐缺失字段，若每次都重新解锁会重复执行大量解锁逻辑并输出大量日志，因此此处只解锁一次。
local unlocked_slot_template

---@type fun() : table<string, any> 获取全解锁存档模板的副本。
local function get_unlocked_slot_template()
	if not unlocked_slot_template then
		local base_slot = require("data.slot_template")
		unlocked_slot_template = table.deepclone(base_slot)
		unlock_slot(unlocked_slot_template)
	end

	return table.deepclone(unlocked_slot_template)
end

---@class KrDebug.SlotUnlockerHook 存档解锁器钩子
local SlotUnlockerHook = {}

---@type fun() : nil 安装存档解锁器钩子。
function SlotUnlockerHook.install()
	if not Config.debug_new_slot_unlock_all then
		log.debug("未启用 DEBUG 模式下的全解锁新存档，跳过安装存档解锁器钩子")
		return
	end
	log.debug("安装存档解锁器钩子中...")

	---@type fun(arg: string[]) : nil
	local original_love_load = love.load
	-- 在游戏加载完毕后再安装存档解锁器钩子，避免访问到未初始化变量
	function love.load(arg)
		original_love_load(arg)

		local Storage = require("storage")
		function Storage:new_slot(_idx)
			return get_unlocked_slot_template()
		end

		local Constants = require("kr_debug.constants")
		if Constants.IS_KR123 then
			return
		end

		local ScreenSlots = require("screen_slots")
		local Signal = require("hump.signal")

		-- 重写 `screen_slots:handle_slot_button`，避免首次创建存档时进入第一关
		function ScreenSlots:handle_slot_button(slot_idx)
			Signal.emit("ftue-step", "click_on_slot")

			if not Storage:load_slot(slot_idx) then
				Storage:create_slot(slot_idx)
			end

			Storage:set_active_slot(slot_idx)
			self.done_callback({
				next_item_name = "map",
				slot_idx = slot_idx
			})
		end
	end

	log.info("已安装存档解锁器钩子")
end

return SlotUnlockerHook
