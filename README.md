# clock.orbmux

Show local time in the tmux status line while using [Orbmux](https://github.com/orbmux/orbmux) in a pane. The clock runs as a standalone Lua command. It works with an unmodified Orbmux build and requires no changes to your Orbmux config.

## Install

You need tmux and a Lua interpreter on the machine running the tmux server. Clone the repository and check the clock from a shell.

```sh
git clone https://github.com/danilpavlov/clock.orbmux.git ~/.config/tmux/clock.orbmux
lua ~/.config/tmux/clock.orbmux/clock.lua
```

Add the following to `~/.tmux.conf` for a 24-hour clock at the top right. These settings apply to all tmux sessions using the global defaults. If you have a custom `status-right`, add the `#(...)` expression to your existing format to keep the other items.

```tmux
set -g status-position top
set -g status-interval 1
set -g status-right '#(lua "$HOME/.config/tmux/clock.orbmux/clock.lua")'
```

Reload with `tmux source-file ~/.tmux.conf`, then run `orbmux dashboard` inside a tmux pane. The clock stays visible when you open a thread. Set `status-position` to `bottom` to move the line.

### Where it appears

tmux draws the clock. Standalone Orbmux and the default `prefix a` handoff run outside tmux, so they cannot display this status line. To keep the clock visible, run the dashboard in a tmux window.

## Format

The default is `%H:%M`. Add this to `~/.tmux.conf` for seconds, or use `%I:%M %p` for a 12-hour clock.

```tmux
set-environment -g ORBMUX_CLOCK_FORMAT '%H:%M:%S'
```

[The renderer](lua/clock.lua) uses Lua’s `os.date` in the tmux server’s time zone. You can also pass a format directly when running the command.

```sh
lua ~/.config/tmux/clock.orbmux/clock.lua '%a %H:%M'
```

## Migrating from the experimental Plug version

Stock Orbmux has no Lua status-line callback. If you previously added `danilpavlov/clock.orbmux` to Plug, remove that entry from your Orbmux `init.lua`. If you copied the old personal script, move it out of the Orbmux `plugin/` directory. Run `:Plug reload` and use the tmux configuration above. The optional [Plug adapter](plugin/clock.lua) remains available for clients that already support status callbacks.

## Test

Run `lua tests/clock.lua` from the plugin root to check midnight rollover, format validation and the optional adapter.

## License

[Apache 2.0](LICENSE)
