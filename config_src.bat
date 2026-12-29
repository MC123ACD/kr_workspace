.\bin\luajit_decompiler_v2.exe src -s -f -o src

move /y src\main.lua src\game_main.lua
copy /y main.lua src\main.lua

pause