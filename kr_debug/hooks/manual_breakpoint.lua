--- 手动断点钩子模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.hooks.manual_breakpoint")

local M = {}

--- 安装手动断点钩子。
function M.install()
	if not config.manual_breakpoint_enabled then
		log.debug("未启用手动断点钩子，跳过安装手动断点钩子")
		return
	end
	log.debug("安装手动断点钩子中...")
	
	local original_love_keypressed = love.keypressed

	function love.keypressed(key, scancode, isrepeat)
		original_love_keypressed(key, scancode, isrepeat)

		if key == config.manual_breakpoint_key then
			require("lldebugger").start()
		end
	end

	log.info("已安装手动断点钩子: key=%s", config.manual_breakpoint_key)
end

return M
