--- 手动断点钩子。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.manual_breakpoint")

local M = {}

--- 安装手动断点钩子。
function M.install()
	if not config.manual_breakpoint_enabled then
		log.debug("manual_breakpoint_enabled = false，跳过手动断点钩子")
		return
	end

	local original_love_keypressed = love.keypressed

	function love.keypressed(key, scancode, isrepeat)
		original_love_keypressed(key, scancode, isrepeat)

		if key == config.manual_breakpoint_key then
			LLDEBUGGER.start()
		end
	end

	log.info("已安装手动断点钩子: key=%s", config.manual_breakpoint_key)
end

return M
