--- kr_debug 的配置文件。

return {
	--- 日志模块路径。
	log_module_path = "klua.log",
	--- 游戏设置模块路径。
	game_settings_module_path = "game_settings",
	--- 地图数据模块路径。
	map_data_module_path = "data.map_data",
	--- 成就数据模块路径。
	achievements_data_module_path = "data.achievements_data",
	--- 存档模块路径。
	storage_module_path = "storage",
	--- 存档模板模块路径。
	slot_template_module_path = "data.slot_template",
	--- 存档选择界面模块路径。
	screen_slots_module_path = "screen_slots",
	--- 信号模块路径。
	signal_module_path = "hump.signal",
	--- 特性模块路径。
	features_module_path = "features",
	--- 平台服务模块路径。
	platform_services_module_path = "platform_services",
	--- Steam 平台服务模块路径。
	platform_services_steam_module_path = "platform_services_steam",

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
