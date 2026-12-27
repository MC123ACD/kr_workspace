-- 启动参数
-- 如果游戏或改版没有 args.lua，配置脚本会把本文件复制过去；
-- 如果已经有 args.lua，脚本只会在文件开头追加 require("kr_debug").install()。
local args = {
	log_level = 5, -- 日志等级 5：调试控制台显示完整信息
	-- screen = "slots",   -- 跳过开屏 logo，与开局设置

	-- screen = "game_editor", -- 进入关卡编辑器
	-- custom = 1,  -- 要编辑的关卡
}

local cmd_args = {}
for key, value in pairs(args) do
	table.insert(cmd_args, "-" .. key)
	if value then
		table.insert(cmd_args, value)
	end
end

return cmd_args
