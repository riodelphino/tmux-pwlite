# TODO

- [ ] **feat:** Support separator style (split it from themes)
- [ ] **feat:** Add `solid/thin` switching option to separator
- [ ] **feat:** Add `window-status-separator` into theme file
- [ ] **feat:** Add mode-style color via `set_opt "mode-style" "bg=$C_SES_COPY_BG,fg=$C_SES_COPY_FG"`
- [ ] **feat:** Add divider between window id and name
- [ ] Is `@pwlite_color_win_current_sep` unused ? separator not drawn ?
- [ ] **fix:** Remove dedundant window name padding when `@...separator` is ``
- [ ] **fix:** Check if `tmux-battery` is installed
- [ ] **chore:** Remove some config from `set_config` (Should be changed by `.tmux.conf`)
- [ ] **feat:** Enable tmux-prefix-highlight with `#{prefix_highlight}`
- [ ] **feat:** Enable hostname
- [ ] **feat:** Add session num (with @show-session-num option)
- [ ] Displaying `battery` or not depends on user (Should be modifiable)
- [ ] Make status modifiable? (e.g. Swap date & time position, Add some plugin, Remove tmux-battery)
- [ ] Check `tmux-battery` background working?

## Note

```sh
SEP_SOLID_L=""
SEP_SOLID_R=""
SEP_THIN_L=""
SEP_THIN_R=""
```

### Formats

| Option Name         | Default  |
| ------------------- | -------- |
| @pwlite_time_format | %H:%M    |
| @pwlite_date_format | %Y-%m-%d |

### onedark color

```bash
black="#282c34"
blue="#61afef"
yellow="#e5c07b"
red="#e06c75"
white="#aab2bf"
green="#98c379"
visual_grey="#3e4452"
comment_grey="#5c6370"
```