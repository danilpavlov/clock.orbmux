-- Run from the repository root with lua tests/clock.lua.
package.path = "./lua/?.lua;" .. package.path
local clock = require("clock")
local date = os.date
local now = os.time({ year = 2026, month = 1, day = 15, hour = 23, min = 59, sec = 59 })
os.date = function(format) return date(format, now) end

-- Rendering has no Orbmux or tmux dependency.
assert(orb == nil)
assert(clock.render() == "23:59")
now = now + 1
assert(clock.render() == "00:00")
assert(clock.render("%H:%M:%S") == "00:00:00")
now = now + 1
assert(clock.render("%H:%M:%S") == "00:00:01")
for _, invalid in ipairs({ "", string.rep("x", 129), "*t", "a\nb", "\027[2J" }) do
  assert(not pcall(clock.render, invalid))
end

-- Clients that already have a status callback can use the same renderer.
local status
orb = { ui = { status_right = function(opts) status = opts end } }
dofile("plugin/clock.lua")
assert(status.position == "top" and status.interval_ms <= 1000)
assert(status.render() == "00:00")
clock.setup({ format = "%H:%M:%S", position = "bottom" })
assert(status.position == "bottom")
assert(status.render() == "00:00:01")
