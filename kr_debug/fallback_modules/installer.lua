--- 兜底 loader 安装器模块。
--- 
--- 用于安装兜底 loader。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.fallback_modules.installer")

local M = {}

--- 安装兜底 loader。
function M.install()
	if not config.fallback_missing_modules then
		log.debug("未启用兜底模块，跳过安装兜底 loader")
		return
	end
	log.debug("安装兜底 loader 中...")
		
	for module_name, fallback_name in pairs(FALLBACK_MODULES) do
		local loader = function(name)
			if name ~= module_name then
				return nil
			end

			return function()
				log.debug(
					"模块未找到，使用兜底模块: module_name=%s fallback_name=%s", name, fallback_name
				)
				return require("kr_debug.fallback_modules." .. fallback_name)
			end
		end

		table.insert(package.loaders, loader)
	end

	log.info("已安装兜底 loader")
end

return M
