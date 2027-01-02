--- 能力解锁器模块。

local log = require("klua.log"):new("kr_debug.hook_installer.slot_unlocker.power")

---@type integer 最大能力等级。
local MAX_POWER_LEVEL = 5

---@class KrDebug.PowerUnlocker 能力解锁器
local PowerUnlocker = {}

---@type fun(slot: table<string, any>) : nil 解锁存档中的所有能力。
function PowerUnlocker.unlock_all(slot)
    if not slot.powers then
        return
    end

    log.debug("解锁存档中的所有能力中...")

    local map_data = require("data.map_data")
    for power_name, _data in pairs(map_data.power_data_iap) do
        slot.powers.status[power_name].xp = 100000000

        log.paranoid("已解锁能力: %s", power_name)
    end

    log.debug("已解锁存档中的所有能力")
end

return PowerUnlocker
