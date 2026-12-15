-- tmux runs this script in its own process for each status refresh.
local directory = arg[0]:match("^(.*[/])") or "./"
local clock = dofile(directory .. "lua/clock.lua")
print(clock.render(arg[1] or os.getenv("ORBMUX_CLOCK_FORMAT")))
