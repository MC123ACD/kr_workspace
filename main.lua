require("lldebugger").start()

require("version")
version.build = "DEBUG"

require("game_main")

local kr_debug = lldebugger.call(require, false, "kr_debug.kr_debug")

lldebugger.call(kr_debug.install)
