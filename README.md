# tmux-pwlite

A light weight & easy config powerline-styled theme plugin for tmux.

Originally forked from [cryptomilk/tmux-cryptomilk-theme](https://github.com/cryptomilk/tmux-cryptomilk-theme), but has since been heavily rewritten.  
Colors are inspired by [tmux-dark-plus-theme](https://github.com/khanghh/tmux-dark-plus-theme)


## 🚀 Features

- Light weight (Low CPU consumption)
- Support builtin/custom themes
- Support builtin/custom styles

## 🖼️ Screenshots

![Screenshot](./screenshots/tmux-pwlite-screenshot-01.png)

Includes:
- [tmux-battery](https://github.com/tmux-plugins/tmux-battery) on `status_right`

## ⚠️ Breaking Changes

- v1.2.0
    - Change repogitory name
    - Add builtin/custom theme support
    - Add builtin/custom style support
    - Deprecate almost `@pwlite_*` variables
- v1.1.1
    - Restructure color variables

## ⚙️ Installation

### Installation with [TPM](https://github.com/tmux-plugins/tpm)

1. Add plugin to the list of TPM plugins in `tmux.conf`:
```bash
set -g @plugin 'riodelphino/tmux-pwlite'
```

2. Hit `prefix + I` to fetch the plugin and source it. The theme should now be working.

### Manual Installation

1. Clone repo to local machine:
```bash
git clone https://github.com/riodelphino/tmux-pwlite ~/.config/tmux/plugins/tmux-pwlite
```

2. Add this line to the bottom of your `tmux.conf`:
```bash
run-shell "~/.config/tmux/plugins/tmux-pwlite/pwlite.tmux"
```

3. Reload your `tmux.conf`:
```bash
tmux source-file ~/.config/tmux/tmux.conf
```

If you use the legacy `~/.tmux` directory, replace `~/.config/tmux` with `~/.tmux`.


## 🛠️ Configuration

Set following options in `tmux.conf`

### Change color theme
```tmux
# Set a builtin theme
set -g @pwlite_theme "default" # Builtins: default|onedark
# Set a user-defined theme `$XDG_COFIG_HOME/tmux-pwlite/themes/my-custom-theme.sh`
set -g @pwlite_theme "my-custom-theme"
```
### Change separator style
```tmux
# Set a biltin style
set -g @pwlite_style "default" # Buitins: default|arrow|sharp|sharp_rev|slant|slant_rev|rounded|block|block_gap
# Set a user-defined style `$XDG_COFIG_HOME/tmux-pwlite/styles/my-custom-style.sh`
set -g @pwlite_style "my-custom-style"

```
### Unset the options
```tmux
# Use default theme & style
set -gu @pwlite_theme
set -gu @pwlite_style
```


## Themes

### Builtin Themes

- default
- onedark (Still need improvement)

Stored in `$XDG_COFIG_HOME/tmux/tpm/plugins/tmux-pwlite/themes/*.sh`

### Add Custom Themes

To customize your own theme, copy one of builtin theme into custom theme directory:
```bash
mkdir -r ~/.config/tmux-pwlite/themes
cd ~/.config/tmux-pwlite/themes
cp ~/.config/tmux/tpm/plugins/tmux-pwlite/themes/default.sh ./my-custom-theme.sh
```
Then, edit it.

### Theme Variables
| Category                 | Variable                | Description                           |
| ------------------------ | ----------------------- | ------------------------------------- |
| ● Base                   |                         |                                       |
|                          | C_FG                    | Forground                             |
|                          | C_BG                    | Background                            |
|                          | C_PRIMARY               | Primary                               |
|                          | C_SECONDARY             | Secondary                             |
|                          | C_LIGHTER               | Lighter                               |
|                          | C_LIGHT                 | Light                                 |
|                          | C_DARK                  | Dark                                  |
|                          | C_DARKER                | Darker                                |
|                          | C_ACCENT                | Accent                                |
|                          | C_ACCENT2               | Accent2 (pane_in_mode)                |
| 󱂩 Status                 |                         |                                       |
|                          | C_STATUS_FG             | Status Foreground (?)                 |
|                          | C_STATUS_BG             | Status Background (?)                 |
|  Session                |                         |                                       |
|                          | C_SES_ICON              | Session Icon                          |
|                          | C_SES_ID                | Session Index                         |
|                          | C_SES_NAME              | Session Name                          |
|                          | C_SES_BG                | Session Background                    |
|  Session (pane_in_mode) |                         |                                       |
|                          | C_SES_MODE_ICON         | pane_in_mode Session Icon             |
|                          | C_SES_MODE_ID           | pane_in_mode Session Index            |
|                          | C_SES_MODE_NAME         | pane_in_mode Session Name             |
|                          | C_SES_MODE_BG           | pane_in_mode Session Background       |
|  Window                 |                         |                                       |
|                          | C_WIN_ID                | Window Index                          |
|                          | C_WIN_SEP               | Window Separator (FIX: Unused)        |
|                          | C_WIN_NAME              | Window Name                           |
|                          | C_WIN_BG                | Window Background                     |
|  Window (Active)        |                         |                                       |
|                          | C_WIN_ACTIVE_ID         | Active Window Index                   |
|                          | C_WIN_ACTIVE_SEP        | Active Window Separator (FIX: Unused) |
|                          | C_WIN_ACTIVE_NAME       | Active Window Name                    |
|                          | C_WIN_ACTIVE_BG         | Active  Window Background             |
|  Pane Border            |                         |                                       |
|                          | C_PANE_BORDER_FG        | Pane Border Foreground                |
|                          | C_PANE_BORDER_ACTIVE_FG | Active Pane Border Foreground         |
|  Display Panes          |                         |                                       |
|                          | C_DISP_PANES_FG         | Display Panes Foreground (?)          |
|                          | C_DISP_PANES_ACTIVE_FG  | Active Display Panes Foreground (?)   |
| 󰍪 Message                |                         |                                       |
|                          | C_MSG_FG                | Message Foreground                    |
|                          | C_MSG_BG                | Message Background                    |
| 󰍪 Message (Command)      |                         |                                       |
|                          | C_MSG_COM_FG            | Command Message Foreground            |
|                          | C_MSG_COM_BG            | Command Message Background            |
| 󰒉 Mode                   |                         |                                       |
|                          | C_MODE_FG               | pane_in_mode Foreground               |
|                          | C_MODE_BG               | pane_in_mode Background               |
|  Widget                 |                         |                                       |
|                          | C_DTM_FG                | Datetime Foreground                   |
|                          | C_DTM_BG                | Datetime Background                   |
|                          | C_DTM_SEP_FG            | Datetime Separator Foreground         |
|  Clock Mode             |                         |                                       |
|                          | C_CLOCK_MODE            | Clock Mode                            |
|  Time                   |                         |                                       |
|                          | C_TM_FG                 | Time Foreground                       |
|  Date                   |                         |                                       |
|                          | C_DT_FG                 | Date Foreground                       |

### Plugins Support

> [!warning]
> NOT IMPLEMENTED

| Plugin Name           | Option Name                       | Default               | Internal Variable     |
| --------------------- | --------------------------------- | --------------------- | --------------------- |
| tmux-prefix-highlight |                                   |                       |                       |
|                       | @pwlite_color_prefix_highlight_fg | @pwlite_color_lighter | C_PREFIX_HIGHLIGHT_FG |
|                       | @pwlite_color_prefix_highlight_bg | @pwlite_color_primary | C_PREFIX_HIGHLIGHT_BG |

## Styles

### Builtin Styles

- default (=arrow)
- arrow
- sharp
- sharp_rev
- slant
- slant_rev
- block
- block_gap
- flat (Not ready)

Stored in `$XDG_COFIG_HOME/tmux/tpm/plugins/tmux-pwlite/styles/*.sh`

### Add Custom Styles

To customize your own style, copy one of builtin style into custom style directory:
```bash
mkdir -r ~/.config/tmux-pwlite/styles
cd ~/.config/tmux-pwlite/styles
cp ~/.config/tmux/tpm/plugins/tmux-pwlite/styles/default.sh ./my-custom-style.sh
```
Then, edit it.

### Style Variables
| Category | Variable    | Description           |
| -------- | ----------- | --------------------- |
|          | SEP_SOLID_L | Separator Solid Left  |
|          | SEP_SOLID_R | Separator Solid Right |
|          | SEP_THIN_L  | Separator Thin Left   |
|          | SEP_THIN_R  | Separator Thin Right  |
* The variable names will be changed in future version.

## 🪪 License

MIT License. See [LICENSE](./LICENSE)