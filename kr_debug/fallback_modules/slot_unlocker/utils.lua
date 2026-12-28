--- slot_unlocker 的工具函数模块。

local M = {}

--- 应用实体最大经验。
---@param entities table 实体状态表。
---@param xp_thresholds table 经验阈值表。
function M.apply_entities_max_xp(entities, xp_thresholds)
    local max_xp = xp_thresholds[#xp_thresholds]
    if entities.hp then
        entities.hp = max_xp
        return
    end

    for _entity_name, entity_status in pairs(entities) do
        entity_status.xp = max_xp
    end
end

return M
