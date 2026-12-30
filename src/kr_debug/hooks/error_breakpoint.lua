--- 错误断点钩子模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.hooks.error_breakpoint")

local M = {}

--- 安装错误断点钩子。
function M.install()
	if not config.error_breakpoint_enabled then
		log.debug("未启用错误断点钩子，跳过安装错误断点钩子")
		return
	end
	log.debug("安装错误断点钩子中...")

	local original_love_run = love.run
	function love.run()
		lldebugger.call(original_love_run)
	end

	local original_require = require
	function _G.require(module_name)
		return lldebugger.call(original_require, nil, module_name)
	end

	log.info("已安装错误断点钩子")
end

return M
