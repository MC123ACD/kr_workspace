--- 存档解锁器模块。
--- 
--- 用于解锁存档中的内容。

local config = require("kr_debug.config")
local log = require(config.log_module_path).new("kr_debug.fallback_modules.slot_unlocker.slot_unlocker")

--- 解锁模块名称列表。
local UNLOCK_MODULE_NAMES = {
	"achievements",
	"heroes",
	"items",
	"levels",
	"powers",
	"towers",
	"upgrades",
	"seens",
}

local M = {}

--- 解锁存档中的所有内容。
function M.unlock_all(slot)
	log.debug("开始解锁存档中的所有内容。")
	
	local game_settings = require("game_settings")
	slot.difficulty = game_settings.max_difficulty

	for _, module_name in ipairs(UNLOCK_MODULE_NAMES) do
		require("kr_debug.fallback_modules.slot_unlocker." .. module_name).unlock_all(slot)
	end

	log.info("已解锁存档中的所有内容")
end

return M
