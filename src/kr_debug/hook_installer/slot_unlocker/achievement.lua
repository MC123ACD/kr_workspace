--- 成就解锁器模块。

local log = require("klua.log"):new("kr_debug.hook_installer.slot_unlocker.achievement")

---@class KrDebug.AchievementUnlocker 成就解锁器
local AchievementUnlocker = {}

---@type fun(slot: table<string, any>) : nil 解锁存档中的所有成就。
function AchievementUnlocker.unlock_all(slot)
	log.debug("解锁存档中的所有成就中...")

	local achievements_data = require("data.achievements_data")
	for _, achievement in ipairs(achievements_data) do
		slot.achievements[achievement.name] = true
		log.paranoid("已解锁成就: %s", achievement.name)
	end

	log.debug("已解锁存档中的所有成就")
end

return AchievementUnlocker
