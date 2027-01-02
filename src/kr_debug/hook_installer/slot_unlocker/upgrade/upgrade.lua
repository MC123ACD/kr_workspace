--- 升级解锁器模块。

local log = require("klua.log"):new("kr_debug.hook_installer.slot_unlocker.upgrade.upgrade")

---@class KrDebug.UpgradeUnlocker 升级解锁器
local UpgradeUnlocker = {}

---@type fun(slot: table<string, any>) : nil 解锁存档中的所有升级。
function UpgradeUnlocker.unlock_all(slot)
	log.debug("解锁存档中的所有升级中...")

	local Constants = require("kr_debug.constants")
	if Constants.IS_KR123 then
		require("kr_debug.hook_installer.slot_unlocker.upgrade.kr123_upgrade").unlock_all(slot)
	elseif Constants.IS_KR5 then
		require("kr_debug.hook_installer.slot_unlocker.upgrade.kr5_upgrade").unlock_all(slot)
	elseif Constants.IS_KR6 then
		require("kr_debug.hook_installer.slot_unlocker.upgrade.kr6_upgrade").unlock_all(slot)
	end

	log.debug("已解锁存档中的所有升级")
end

return UpgradeUnlocker
