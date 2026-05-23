# TODO

- [ ] Add divider between window id and name
- [ ] Add mode-style color via `set_opt "mode-style" "bg=$C_SES_COPY_BG,fg=$C_SES_COPY_FG"`
- [ ] Is `@pwlite_color_win_current_sep` unused ? separator not drawn ?
- [ ] **fix:** Remove dedundant window name padding when `@...separator` is ``
- [ ] **fix:** Check if `tmux-battery` is installed
- [ ] **chore:** Remove some config from `set_config` (Should be changed by `.tmux.conf`)
- [ ] **feat:** Enable tmux-prefix-highlight with `#{prefix_highlight}`
- [ ] **feat:** Enable hostname
- [ ] **feat:** Add session num (with @show-session-num option)
- [ ] Displaying `battery` or not depends on user (Should be modifiable)
- [ ] Make status modifiable? (e.g. Swap date & time position, Add some plugin, Remove tmux-battery)

## Colors structure

| Category                 | Title                       | Internal Varriable      | Tmux Variable                       | Note             |              |
| ------------------------ | --------------------------- | ----------------------- | ----------------------------------- | ---------------- | ------------ |
|  Main                   | Accent                      | C_ACCENT                | @pwlite_color_accent                |                  | * Add others |
|  Main                   | Accent2                     | C_ACCENT2               | @pwlite_color_accent2               |                  |              |
|  Main                   | Background                  | C_BG                    | @pwlite_color_bg                    |                  |              |
|  Main                   | Foreground                  | C_FG                    | @pwlite_color_fg                    |                  |              |
|  Session                | Session Background          | C_SES_BG                | @pwlite_color_session_bg            |                  |              |
|  Session                | Session Icon                | C_SES_ICON              | @pwlite_color_session_icon          |                  |              |
|  Session                | Session Index               | C_SES_ID                | @pwlite_color_session_id            |                  |              |
|  Session                | Session Name                | C_SES_NAME              | @pwlite_color_session_name          |                  |              |
|  Session (pane_in_mode) | Session Background          | C_SES_BG_MODE           | @pwlite_color_session_bg_mode       |                  |              |
|  Session (pane_in_mode) | Session Icon                | C_SES_ICON_MODE         | @pwlite_color_session_icon_mode     |                  |              |
|  Session (pane_in_mode) | Session Index               | C_SES_ID_MODE           | @pwlite_color_session_id_mode       |                  |              |
|  Session (pane_in_mode) | Session Name                | C_SES_NAME_MODE         | @pwlite_color_session_name_mode     |                  |              |
|  Window                 | Window Background           | C_WIN_BG                | @pwlite_color_win_bg                |                  |              |
|  Window                 | Winows Icon                 | C_WIN_ICON              | @pwlite_color_win_icon              |                  |              |
|  Window                 | Window Index                | C_WIN_ID                | @pwlite_color_win_id                |                  |              |
|  Window                 | Window Name                 | C_WIN_NAME              | @pwlite_color_win_name              |                  |              |
|  Window (Active)        | Window Background           | C_WIN_ACTIVE_BG         | @pwlite_color_win_active_bg         |                  |              |
|  Window (Active)        | Window Icon                 | C_WIN_ACTIVE_ICON       | @pwlite_color_win_active_icon       |                  |              |
|  Window (Active)        | Window Index                | C_WIN_ACTIVE_ID         | @pwlite_color_win_active_id         |                  |              |
|  Window (Active)        | Window Name                 | C_WIN_ACTIVE_NAME       | @pwlite_color_win_active_name       |                  |              |
|  Pane                   | Pane Border Foreground      | C_PANE_BORDER_FG        | @pwlite_color_pane_border_fg        |                  |              |
|  Pane (Active)          | Pane Border Foreground      | C_PANE_BORDER_ACTIVE_FG | @pwlite_color_pane_border_active_fg |                  |              |
|  Widget                 | Widget Background           | C_DTM_BG                | @pwlite_color_widget_bg             | = C_BG (default) |              |
|  Widget                 | Widget Foreground           | C_DTM_FG                | @pwlite_color_widget_fg             | = C_FG (default) |              |
|  Widget                 | Widget Separator Foreground | C_DTM_SEP_FG            | @pwlite_color_widget_separator      | Grayish          |              |
|  Time                   | Time Foreground             | C_TM_FG                 | @pwlite_color_time_fg               | = C_FG (default) |              |
|  Date                   | Date Foreground             | C_DT_FG                 | @pwlite_color_date_fg               | = C_FG (default) |              |

- [ ] Apply them into code.
- [ ] Apply them into `README.md`.
- [ ] How is `tmux-battery` background ?