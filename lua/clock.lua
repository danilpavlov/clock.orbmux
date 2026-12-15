local clock = {}

function clock.setup(opts)
  assert(orb.ui.status_right and os and os.date,
    "clock.orbmux requires Orbmux with status callbacks and os.date")
  local format = opts.format or "%H:%M"
  assert(type(format) == "string" and #format > 0 and #format <= 128,
    "clock format must be a string of 1–128 bytes")

  orb.ui.status_right({
    position = opts.position or "top",
    interval_ms = 500,
    render = function()
      return os.date(format)
    end,
  })
end

return clock
