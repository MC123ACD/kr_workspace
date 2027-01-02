--- 表格工具类模块。

---@class KrDebug.TableUtils 表格工具类
local TableUtils = {}

---@type fun(table: table, key: any, default_value: any) : any 如果表格中不存在给定键，则添加默认值并返回默认值，否则返回已存在的值。
function TableUtils.get_or_add(table, key, default_value)
    local value = table[key]
    if not value then
        table[key] = default_value
        return default_value
    end

    return value
end

return TableUtils
