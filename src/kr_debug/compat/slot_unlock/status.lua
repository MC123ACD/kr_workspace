--- 处理道具、能力/塔的经验、进度和已见标记。

local GS = require("game_settings")

local M = {}

function M.apply_unit_xp(status, thresholds)
	if type(status) ~= "table" or type(thresholds) ~= "table" or #thresholds == 0 then
		return
	end

	local max_xp = thresholds[#thresholds]

	for _, unit in pairs(status) do
		if type(unit) == "table" then
			unit.xp = max_xp
		end
	end
end

return M
