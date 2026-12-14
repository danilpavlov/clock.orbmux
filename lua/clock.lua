local clock = {}

function clock.setup(opts)
  assert(orb.ui.status_right, "clock.orbmux requires Orbmux with orb.ui.status_right")
  orb.ui.status_right({
    format = opts.format or "%H:%M",
    position = opts.position or "top",
  })
end

return clock
