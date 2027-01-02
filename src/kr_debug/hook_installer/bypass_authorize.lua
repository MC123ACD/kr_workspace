--- 绕过平台验证钩子模块。

local Config = require("kr_debug.config")
local log = require("klua.log"):new("kr_debug.hook_installer.bypass_authorize")

---@class KrDebug.BypassAuthorizeHook 绕过平台验证钩子
local BypassAuthorizeHook = {}

---@type fun() : nil 安装绕过平台验证钩子。
function BypassAuthorizeHook.install()
	if not Config.bypass_authorize then
		log.debug("未启用绕过平台验证钩子，跳过安装绕过平台验证钩子")
		return
	end
	log.debug("安装绕过平台验证钩子中...")

	local Features = require("features")
	local Constants = require("kr_debug.constants")

	if Constants.IS_KR5 or Constants.IS_KR6 then
		---@type table<string, table>
		local dlcs = Features.platform_services.iap.params.dlcs

		local PlatformServicesSteam = require("platform_services_steam")
		PlatformServicesSteam.offline = true

		function PlatformServicesSteam:get_dlcs(_owned)
			local result = {}
			for _, dlc in ipairs(dlcs) do
				table.insert(result, dlc.id)
			end
			return result
		end

		function PlatformServicesSteam:get_product(id, _reference)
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

		local PlatformServices = require("platform_services")
		PlatformServices.services.iap = PlatformServicesSteam
	end

	Features.platform_services = nil
	log.info("已安装绕过平台验证钩子")
end

return BypassAuthorizeHook
