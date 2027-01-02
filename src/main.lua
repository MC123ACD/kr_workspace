IS_DEBUG = arg[2] == "debug"

if IS_DEBUG then
    require("lldebugger").start()

    require("version")
    version.build = "DEBUG"
end

require("game_main")

if IS_DEBUG then
    ---@type KrDebug 游戏调试包模块
    local KrDebug = lldebugger.call(require, false, "kr_debug.kr_debug")

    lldebugger.call(KrDebug.install)
end