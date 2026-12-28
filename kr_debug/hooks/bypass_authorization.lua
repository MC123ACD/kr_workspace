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

	local features = require("features")
	local constants = require("kr_debug.constants")
	local KrGame = constants.KrGame
	if KR_GAME == KrGame.KR3 or KR_GAME == KrGame.KR2 or KR_GAME == KrGame.KR1 then
		features.platform_services = nil
		return
	end

	local platform_services = require("platform_services")
	function platform_services:update(dt)
		return true
	end

	local platform_services_steam = require("platform_services_steam")
	function platform_services_steam:get_dlcs(owned)
		local result = {}
		if self.dlcs then
			for _, dlc in pairs(self.dlcs) do
				table.insert(result, dlc.id)
			end
		end

		return result
	end

	local platform_services_utils = require("platform_services_utils")
	function platform_services_utils:get_library_path()
		if love.filesystem.isFused() then
			return ""
		end

		local osname = love.system.getOS()
		local path = love.filesystem.getSourceBaseDirectory() .. "/platform/bin"

		if osname == "Windows" then
			return ""
		elseif osname == "OS X" then
			return string.format("%s/macOS", path)
		elseif osname == "iOS" then
			return string.format("%s/iOS", path)
		elseif osname == "Linux" or osname == "Android" then
			return string.format("%s/%s", path, osname)
		else
			return ""
		end
	end

	function platform_services_utils:get_library_file(name)
		local osname = love.system.getOS()

		if love.filesystem.isFused() then
			if osname == "Windows" then
				return name .. ".dll"
			else
				return name
			end
		end

		local path = self:get_library_path()

		if osname == "Windows" then
			return name .. ".dll"
		elseif osname == "OS X" then
			return string.format("%s/lib%s.dylib", path, name)
		elseif osname == "iOS" then
			return string.format("%s/lib%s.a", path, name)
		elseif osname == "Linux" or osname == "Android" then
			return string.format("%s/lib%s.so", path, name)
		else
			return name
		end
	end

	log.info("已安装绕过平台验证钩子")
end

return M
