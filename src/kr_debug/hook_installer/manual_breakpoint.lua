--- 手动断点钩子模块。

local Config = require("kr_debug.config")
local log = require("klua.log"):new("kr_debug.hook_installer.manual_breakpoint")

---@class KrDebug.ManualBreakpointHook 手动断点钩子
local ManualBreakpointHook = {}

---@type fun() : nil 安装手动断点钩子。
function ManualBreakpointHook.install()
	if not Config.manual_breakpoint_enabled then
		log.debug("未启用手动断点钩子，跳过安装手动断点钩子")
		return
	end
	log.debug("安装手动断点钩子中...")

	local manual_breakpoint_key = Config.manual_breakpoint_key

	---@type fun(key: string, scancode: string, isrepeat: boolean) : nil
	local original_love_keypressed = love.keypressed
	function love.keypressed(key, scancode, isrepeat)
		original_love_keypressed(key, scancode, isrepeat)

		if key == manual_breakpoint_key then
			lldebugger.start()
		end
	end

	log.info("已安装手动断点钩子: key=%s", manual_breakpoint_key)
end

return ManualBreakpointHook
