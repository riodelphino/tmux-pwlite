# tmux-pwlite-theme

Light weight & easy config powerline-styled theme plugin for tmux.

Forked from [cryptomilk/tmux-cryptomilk-theme](https://github.com/cryptomilk/tmux-cryptomilk-theme).  
Inspired by [tmux-dark-plus-theme](https://github.com/khanghh/tmux-dark-plus-theme).


## 🚀 Features

- Light weight (Low CPU consumption)
- Easy config (via tmux @options)

## 🖼️ Screenshots

![Screenshot](./screenshots/tmux-pwlite-theme-screenshot-01.png)

Includes:
- [tmux-battery](https://github.com/tmux-plugins/tmux-battery) on `status_right`

## ⚠️ Breaking Changes

- v1.2.0
    - Restructure tmux variable names
- v1.1.1
    - Restructure color variables

## ⚙️ Installation

### Install using [Tmux Plugin Manager](https://github.com/tmux-plugins/tpm)

1. Add plugin to the list of TPM plugins in `.tmux.conf`:

        set -g @plugin 'riodelphino/tmux-pwlite-theme'

2. Hit `prefix + I` to fetch the plugin and source it. The theme should now be working.

### Install manually

1. Clone repo to local machine:

        git clone https://github.com/riodelphino/tmux-pwlite-theme \
            ~/.config/tmux/themes/tmux-pwlite-theme

2. Add this line to the bottom of your `~/.tmux.conf`:

        run-shell "~/.config/tmux/themes/tmux-pwlite-theme/pwlite.tmux"

3. Reload your `~/.tmux.conf`:

        tmux source-file ~/.tmux.conf

## 🛠️ Configuration

Set option:
```tmux
# Set color name
set -g @pwlite_color_win_bg "colour237"
# Set RGB color code
set -g @pwlite_color_win_bg "#3a3a3a"
```
Unset the option:
```tmux
# Use default value
set -gu @pwlite_color_win_bg
```

### Icons

| Option Name          | Default |
| -------------------- | ------- |
| @pwlite_icon_session |        |


### Separators

| Option Name               | Default |
| ------------------------- | ------- |
| @pwlite_separator_solid_l |        |
| @pwlite_separator_solid_r |        |
| @pwlite_separator_thin_l  |        |
| @pwlite_separator_thin_r  |        |

### Formats

| Option Name         | Default  |
| ------------------- | -------- |
| @pwlite_time_format | %H:%M    |
| @pwlite_date_format | %Y-%m-%d |

### Colors

Color options
| Category                 | Option Name                           | Default               | Internal Variable       |
| ------------------------ | ------------------------------------- | --------------------- | ----------------------- |
| ● Base                   |                                       |                       |                         |
|                          | @pwlite_color_fg                      | colour253             | C_FG                    |
|                          | @pwlite_color_bg                      | colour236             | C_BG                    |
|                          | @pwlite_color_primary                 | colour31              | C_PRIMARY               |
|                          | @pwlite_color_secondary               | colour81              | C_SECONDARY             |
|                          | @pwlite_color_lighter                 | colour231             | C_LIGHTER               |
|                          | @pwlite_color_light                   | colour244             | C_LIGHT                 |
|                          | @pwlite_color_dark                    | colour237             | C_DARK                  |
|                          | @pwlite_color_darker                  | colour235             | C_DARKER                |
|                          | @pwlite_color_accent                  | colour208             | C_ACCENT                |
|                          | @pwlite_color_accent2                 | colour3               | C_ACCENT2               |
| 󱂩 Status                 |                                       |                       |                         |
|                          | @pwlite_color_status_fg               | @pwlite_color_lighter | C_STATUS_FG             |
|                          | @pwlite_color_status_bg               | @pwlite_color_darker  | C_STATUS_BG             |
|  Session                |                                       |                       |                         |
|                          | @pwlite_color_session_icon            | @pwlite_color_accent  | C_SES_ICON              |
|                          | @pwlite_color_session_id              | @pwlite_color_accent  | C_SES_ID                |
|                          | @pwlite_color_session_name            | @pwlite_color_accent  | C_SES_NAME              |
|                          | @pwlite_color_session_bg              | @pwlite_color_bg      | C_SES_BG                |
|  Session (pane_in_mode) |                                       |                       |                         |
|                          | @pwlite_color_session_mode_icon       | @pwlite_color_darker  | C_SES_MODE_ICON         |
|                          | @pwlite_color_session_mode_id         | @pwlite_color_darker  | C_SES_MODE_ID           |
|                          | @pwlite_color_session_mode_name       | @pwlite_color_darker  | C_SES_MODE_NAME         |
|                          | @pwlite_color_session_mode_bg         | @pwlite_color_accent2 | C_SES_MODE_BG           |
|  Window                 |                                       |                       |                         |
|                          | @pwlite_color_win_id                  | @pwlite_color_light   | C_WIN_ID                |
|                          | @pwlite_color_win_sep                 | @pwlite_color_lighter | C_WIN_SEP               |
|                          | @pwlite_color_win_name                | @pwlite_color_lighter | C_WIN_NAME              |
|                          | @pwlite_color_win_bg                  | @pwlite_color_dark    | C_WIN_BG                |
|  Window (Active)        |                                       |                       |                         |
|                          | @pwlite_color_win_active_id           | @pwlite_color_primary | C_WIN_ACTIVE_ID         |
|                          | @pwlite_color_win_active_sep          | @pwlite_color_primary | C_WIN_ACTIVE_SEP        |
|                          | @pwlite_color_win_active_name         | @pwlite_color_lighter | C_WIN_ACTIVE_NAME       |
|                          | @pwlite_color_win_active_bg           | @pwlite_color_primary | C_WIN_ACTIVE_BG         |
|  Pane Border            |                                       |                       |                         |
|                          | @pwlite_color_pane_border_fg          | @pwlite_color_darker  | C_PANE_BORDER_FG        |
|                          | @pwlite_color_pane_border_fg_active   | @pwlite_color_primary | C_PANE_BORDER_ACTIVE_FG |
|  Display Panes          |                                       |                       |                         |
|                          | @pwlite_color_display_panes_fg        | @pwlite_color_fg      | C_DISP_PANES_FG         |
|                          | @pwlite_color_display_panes_active_fg | @pwlite_color_primary | C_DISP_PANES_ACTIVE_FG  |
| 󰍪 Message                |                                       |                       |                         |
|                          | @pwlite_color_message_fg              | @pwlite_color_lighter | C_MSG_FG                |
|                          | @pwlite_color_message_bg              | @pwlite_color_darker  | C_MSG_BG                |
| 󰍪 Message (Command)      |                                       |                       |                         |
|                          | @pwlite_color_message_command_fg      | @pwlite_color_primary | C_MSG_COM_FG            |
|                          | @pwlite_color_message_command_bg      | @pwlite_color_darker  | C_MSG_COM_FG            |
|  Widget                 |                                       |                       |                         |
|                          | @pwlite_color_widget_bg               |                       | C_DTM_BG                |
|                          | @pwlite_color_widget_fg               |                       | C_DTM_FG                |
|                          | @pwlite_color_widget_separator        |                       | C_DTM_SEP_FG            |
|  Clock Mode             |                                       |                       |                         |
|                          | @pwlite_color_clock_mode              | @pwlite_color_primary | C_CLOCK_MODE            |
|  Time                   |                                       |                       |                         |
|                          | @pwlite_color_time_fg                 |                       | C_TM_FG                 |
|  Date                   |                                       |                       |                         |
|                          | @pwlite_color_date_fg                 |                       | C_DT_FG                 |

### Plugins Support

| Plugin Name           | Option Name                       | Default               | Internal Variable     |
| --------------------- | --------------------------------- | --------------------- | --------------------- |
| tmux-prefix-highlight |                                   |                       |                       |
|                       | @pwlite_color_prefix_highlight_fg | @pwlite_color_lighter | C_PREFIX_HIGHLIGHT_FG |
|                       | @pwlite_color_prefix_highlight_bg | @pwlite_color_primary | C_PREFIX_HIGHLIGHT_BG |


## 🪪 License

MIT License. See [LICENSE](./LICENSE)