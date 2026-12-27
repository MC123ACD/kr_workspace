--- kr_workspace 运行时调试库。

require("main_globals")
local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug")
local authorization = require("kr_debug.authorization")
local compat = require("kr_debug.compat")
local manual_breakpoint = require("kr_debug.manual_breakpoint")

local M = {}

--- 安装 kr_debug 模块。
function M.install()
	log.info("初始化: kr=%s", KR_GAME)

	authorization.install()
	compat.install()
	manual_breakpoint.install()

	log.debug("就绪")
	return true
end

return M
