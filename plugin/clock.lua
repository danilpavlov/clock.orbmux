-- Optional adapter for earlier Orbmux builds with status callbacks.
-- Plug sources this file before calling setup again with user options.
local clock = require("clock")

function clock.setup(opts)
  assert(orb.ui.status_right and os and os.date,
    "This client has no status callback. Use clock.lua in tmux status-right.")
  orb.ui.status_right({
    position = opts.position or "top",
    interval_ms = 500,
    render = function() return clock.render(opts.format) end,
  })
end

clock.setup({})
