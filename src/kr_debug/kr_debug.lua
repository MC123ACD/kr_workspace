--- 游戏调试类模块。

local log = require("klua.log"):new("kr_debug.kr_debug")

---@class KrDebug 游戏调试类
local KrDebug = {}

---@type fun() : nil 安装 `KrDebug` 类。
function KrDebug.install()
	log.info("安装 KrDebug 类: kr_version=%s", KR_GAME)

	require("kr_debug.hook_installer.installer").install_all()

	return true
end

return KrDebug
