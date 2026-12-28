--- kr_debug 的配置文件。

return {
	--- 日志模块路径。
	log_module_path = "klua.log",

	--- 是否绕过平台验证。
	bypass_authorize = true,

	--- 是否启用游戏缺少模块时使用 kr_debug 的兜底实现。
	fallback_missing_modules = true,
	
	--- 是否启用调试模式新存档解锁所有内容。
	debug_new_slot_unlock_all = true,

	--- 是否启用错误断点。
	error_breakpoint_enabled = true,
	
	--- 是否启用手动断点。
	manual_breakpoint_enabled = true,
	--- 手动断点触发快捷键。
	manual_breakpoint_key = "0",

}
