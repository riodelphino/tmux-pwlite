# TODO

- [ ] **chore!:** Restructure variable names
- [ ] **feat:** Add color option `@pwlite_color_session_icon`
- [ ] Is `@pwlite_color_win_current_sep` unused ? separator not drawn ?
- [ ] **feat:** Change session title color when in visual-mode
- [ ] **fix:** Remove dedundant window name padding when `@...separator` is ``
- [ ] **fix:** Check if `tmux-battery` is installed
- [ ] **chore:** Remove some config from `set_config` (Should be changed by `.tmux.conf`)
- [ ] **feat:** Enable tmux-prefix-highlight with `#{prefix_highlight}`
- [ ] **feat:** Enable hostname
- [ ] **feat:** Add session num (with @show-session-num option)
- [ ] **docs:** Add some color variations for `@pwlite_color_primary/secondary/accent`
- [ ] Displaying `battery` or not depends on user (Should be modifiable)
- [ ] Make status modifiable? (e.g. Swap date & time position, Add some plugin, Remove tmux-battery)

## Colors structure

| Category   | Title                       | Internal Varriable | Tmux Variable                  | Note                                 |
| ---------- | --------------------------- | ------------------ | ------------------------------ | ------------------------------------ |
|  Main     | Background                  | C_BG               | @pwlite_color_bg               |                                      |
|  Main     | Foreground                  | C_FG               | @pwlite_color_fg               |                                      |
|  Session  | Session Background          | C_SES_BG           | @pwlite_color_session_bg       |                                      |
|  Session  | Session Icon                | C_SES_ICON         | @pwlite_color_session_icon     |                                      |
|  Session  | Session Index               | C_SES_ID           | @pwlite_color_session_id       |                                      |
|  Session  | Session Title               | C_SES_TITLE        | @pwlite_color_session_title    |                                      |
|  Window   | Window Background           | C_WIN_BG           | @pwlite_color_win_bg           |                                      |
|  Window   | Winows Icon                 | C_WIN_ICON         | @pwlite_color_win_icon         |                                      |
|  Window   | Window Index                | C_WIN_ID           | @pwlite_color_win_id           |                                      |
|  Window   | Window Title                | C_WIN_TITLE        | @pwlite_color_win_title        |                                      |
|  Window * | Window Active Background    | C_WIN_ACTIVE_BG    | @pwlite_color_win_active_bg    |                                      |
|  Window * | Window Active Icon          | C_WIN_ACTIVE_ICON  | @pwlite_color_win_active_icon  |                                      |
|  Window * | Window Active Index         | C_WIN_ACTIVE_ID    | @pwlite_color_win_active_id    |                                      |
|  Window * | Window Active Title         | C_WIN_ACTIVE_TITLE | @pwlite_color_win_active_title |                                      |
|  Widget   | Widget Background           | C_DTM_BG           | @pwlite_color_widget_bg        | = C_BG (default)                     |
|  Widget   | Widget Foreground           | C_DTM_FG           | @pwlite_color_widget_fg        | = C_FG (default)                     |
|  Widget   | Widget Separator Foreground | C_DTM_SEP_FG       | @pwlite_color_widget_separator | Grayish                              |
|  Time     | Time Foreground             | C_TM_FG            | @pwlite_color_time_fg          | = C_FG (default)                     |
|  Date     | Date Foreground             | C_DT_FG            | @pwlite_color_date_fg          | = C_FG (default)                     |

- [ ] Apply them into code.
- [ ] Apply them into `README.md`.
- [ ] How is `tmux-battery` background ?