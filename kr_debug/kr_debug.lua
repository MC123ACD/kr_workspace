--- kr_workspace 运行时调试包。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug")

local M = {}

--- 安装 kr_debug。
function M.install()
	log.info("安装 kr_debug: kr_version=%s", KR_GAME)

	require("src.kr_debug.hooks.installer").install_all()
	
	require("src.kr_debug.fallback_modules.installer").install()

	return true
end

return M
