--- 钩子安装器模块。
---
--- 用于安装钩子。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.hooks.installer")

--- 钩子模块名称列表。
local HOOKS_MODULE_NAMES = {
	"bypass_authorize",
	"manual_breakpoint",
	"error_breakpoint",
	"slot_unlock.slot_unlock",
}

local M = {}

--- 安装所有钩子。
function M.install_all()
	log.debug("安装所有钩子中...")

	for _, hook_module_name in ipairs(HOOKS_MODULE_NAMES) do
		require("kr_debug.hooks." .. hook_module_name).install()
	end

	log.info("已安装所有钩子")
end

return M
