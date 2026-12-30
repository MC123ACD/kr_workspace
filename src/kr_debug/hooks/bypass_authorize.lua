--- 绕过平台验证钩子模块。

local config = require("kr_debug.config")
local log = require(config.log_module_path):new("kr_debug.hooks.bypass_authorize")

local M = {}

--- 安装绕过平台验证钩子。
function M.install()
	if not config.bypass_authorize then
		log.debug("未启用绕过平台验证钩子，跳过安装绕过平台验证钩子")
		return
	end
	log.debug("安装绕过平台验证钩子中...")

	local features = require(config.features_module_path)
	local constants = require("kr_debug.constants")

	local KrVersion = constants.KrVersion
	if KR_GAME == KrVersion.KR5 or KR_GAME == KrVersion.KR6 then
		local dlcs = features.platform_services.iap.params.dlcs

		local platform_services_steam = require(config.platform_services_steam_module_path)
		platform_services_steam.offline = true

		function platform_services_steam:get_dlcs(owned)
			local result = {}
			for _, dlc in ipairs(dlcs) do
				table.insert(result, dlc.id)
			end
			return result
		end

		function platform_services_steam:get_product(id, _reference)
			for _, dlc in ipairs(dlcs) do
				if id == dlc.id then
					return {
						id = id,
						owned = true,
						includes = dlc.includes and table.deepclone(dlc.includes)
					}
				end
			end

			return nil
		end

		local platform_services = require(config.platform_services_module_path)
		platform_services.services.iap = platform_services_steam
	end

	features.platform_services = nil
	log.info("已安装绕过平台验证钩子")
end

return M
