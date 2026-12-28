require("lldebugger").start()

require("src.version")
version.build = "DEBUG"

require("src.main")

require("kr_debug.kr_debug").install()
