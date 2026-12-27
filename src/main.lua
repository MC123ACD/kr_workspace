if arg[2] == "debug" then
	LLDEBUGGER = require("lldebugger")
	LLDEBUGGER.start()
end

require("kr_debug").install()

require("src.main")