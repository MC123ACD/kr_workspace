--- 共享模块缺失时的兜底 loader。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.compat")

--- 兜底的模块。
local FALLBACKS = {
	["data.slot_template_debug"] = "kr_debug.compat.slot_template_debug",
	["args"] = "kr_debug.compat.args",
}

local M = {}

--- 安装兜底 loader。
function M.install()
	if not config.fallback_missing_modules then
		log.debug("fallback_missing_modules = false，跳过安装兜底 loader")
		return
	end

	local loaders = package.loaders

	for module_name, fallback_name in pairs(FALLBACKS) do
		local loader = function(name)
			if name ~= module_name then
				return
			end

			return function()
				log.debug(
					"模块未找到，使用兜底模块: module_name=%s fallback_name=%s", name, fallback_name
				)
				return require(fallback_name)
			end
		end

		table.insert(loaders, loader)
	end

	log.info("已安装兜底 loader。")
end

return M
