--- 前三代升级解锁器模块。

local log = require("klua.log"):new("kr_debug.hook_installer.slot_unlocker.upgrade.kr123_upgrade")

---@@type integer 最大升级等级。
local MAX_UPGRADE_LEVEL = 5

---@class KrDebug.Kr123Upgrade 前三代升级解锁器
local Kr123Upgrade = {}

---@type fun(slot: table<string, any>) : nil 解锁前三代的所有升级。
function Kr123Upgrade.unlock_all(slot)
	local Upgrades = require("upgrades")

	for _, name in ipairs(Upgrades.display_order) do
		slot.upgrades[name] = MAX_UPGRADE_LEVEL
		log.paranoid("已解锁升级 %s", name)
	end
end

return Kr123Upgrade