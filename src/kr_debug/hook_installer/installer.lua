--- 钩子安装器模块。

local log = require("klua.log"):new("kr_debug.hook_installer.installer")

---@type string[] 钩子模块名称列表。
local HOOKS_MODULE_NAMES = {
	"bypass_authorize",
	"manual_breakpoint",
	"error_breakpoint",
	"slot_unlocker.slot_unlocker",
}

---@class KrDebug.HookInstaller 钩子安装器
local HookInstaller = {}

---@type fun() : nil 安装所有钩子。
function HookInstaller.install_all()
	log.debug("安装所有钩子中...")

	for _, hook_module_name in ipairs(HOOKS_MODULE_NAMES) do
		require("kr_debug.hook_installer." .. hook_module_name).install()
	end

	log.info("已安装所有钩子")
end

return HookInstaller
