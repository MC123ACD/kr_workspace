--- 错误断点钩子模块。

local Config = require("kr_debug.config")
local log = require("klua.log"):new("kr_debug.hook_installer.error_breakpoint")

---@class KrDebug.ErrorBreakpointHook 错误断点钩子
local ErrorBreakpointHook = {}

---@type fun() : nil 安装错误断点钩子。
function ErrorBreakpointHook.install()
	if not Config.error_breakpoint_enabled then
		log.debug("未启用错误断点钩子，跳过安装错误断点钩子")
		return
	end
	log.debug("安装错误断点钩子中...")

	---@type fun() : nil
	local original_love_run = love.run
	function love.run()
		lldebugger.call(original_love_run)
	end

	---@type fun(module_name: string) : any
	local original_require = require
	function _G.require(module_name)
		return lldebugger.call(original_require, nil, module_name)
	end

	log.info("已安装错误断点钩子")
end

return ErrorBreakpointHook
