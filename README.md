# clock.orbmux

Show local time in the top-right corner of [Orbmux](https://github.com/orbmux/orbmux). The clock follows the client’s time zone, even when you open a remote thread.

```text
[project]  orbmux*                                 laptop  09:41
```

## Install

Use an Orbmux build with Plug API v1, `orb.ui.status_right` render callbacks and Lua’s `os.date`. Earlier builds that accept only a `format` field need an update.

Git is required for installation and updates. The clock has no plugin dependencies.

Add this to `~/.config/orbmux/init.lua` (or `$XDG_CONFIG_HOME/orbmux/init.lua`). If you already call `setup`, add the repository name to your existing list.

```lua
require("plug").setup({ "danilpavlov/clock.orbmux" })
```

Run `:Plug install` in the dashboard, review the revision and press `y` to confirm. The clock starts automatically. If you already use a personal `plugin/clock.lua`, move it out of the plugin directory before installing so only one copy registers the clock.

## Configure

The default is a 24-hour clock at the top. To show seconds at the bottom, use this declaration instead.

```lua
require("plug").setup({
  {
    "danilpavlov/clock.orbmux",
    opts = { format = "%H:%M:%S", position = "bottom" },
  },
})
```

| Option | Default | Effect |
| --- | --- | --- |
| `format` | `"%H:%M"` | Local time format for Lua’s `os.date`. Try `"%I:%M %p"` for a 12-hour clock or `"%a %H:%M"` for the weekday and time. |
| `position` | `"top"` | Moves the entire Orbmux status line to the top or bottom. |

Run `:Plug reload` after changing the options. The plugin reads the client’s local time twice a second and returns the formatted text to Orbmux. Both the format and the resulting single line of text must fit in 128 bytes.

## Where the clock appears

The clock appears in standalone Orbmux and when you switch from tmux with `prefix a`. Inside a regular tmux pane, tmux draws its own status line. Orbmux hides the clock when it cannot fit in the right half of the pane.

If the clock is missing, check `:Plug health`. Only the first plugin to register `status_right` controls that space. If the client lacks render callbacks or `os.date`, update Orbmux and restart the client.

## Test

Run `lua tests/clock.lua` from the plugin root to check the default display, midnight rollover and custom settings without starting Orbmux.

## License

[Apache 2.0](LICENSE)
