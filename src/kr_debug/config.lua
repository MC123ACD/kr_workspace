--- `KrDebug` 配置文件。

---@class KrDebug.Config `KrDebug` 配置文件。
local Config = {
	---@type boolean 是否绕过平台验证。
	bypass_authorize = true,

	---@type boolean 是否启用调试模式新存档解锁所有内容。
	debug_new_slot_unlock_all = true,

	---@type boolean 是否启用错误断点。
	error_breakpoint_enabled = true,

	---@type boolean 是否启用手动断点。
	manual_breakpoint_enabled = true,
	---@type string 手动断点触发快捷键。
	manual_breakpoint_key = "0",
}

return Config