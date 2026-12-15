-- Run from the plugin root with lua tests/clock.lua.
package.path = "./lua/?.lua;" .. package.path
local status
orb = { ui = { status_right = function(opts) status = opts end } }

local date = os.date
local now = os.time({ year = 2026, month = 1, day = 15, hour = 23, min = 59, sec = 59 })
os.date = function(format) return date(format, now) end

dofile("plugin/clock.lua")
assert(status.position == "top" and status.interval_ms <= 1000)
assert(status.render() == "23:59")
now = now + 1
assert(status.render() == "00:00")

local clock = require("clock")
clock.setup({ format = "%H:%M:%S", position = "bottom" })
assert(status.position == "bottom")
assert(status.render() == "00:00:00")
now = now + 1
assert(status.render() == "00:00:01")
assert(not pcall(clock.setup, { format = "" }))
assert(not pcall(clock.setup, { format = string.rep("x", 129) }))
