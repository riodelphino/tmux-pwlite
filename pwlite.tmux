#!/usr/bin/env bash

# set -x
# exec >>"/tmp/tmux-pwlite.log" 2>&1

# CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CURRENT_DIR="$(cd "$(dirname "$0")" && pwd)"

get_opt() {
    local name="$1"
    local default="$2"
    local value=$(tmux show-option -gqv "$name")
    echo "${value:-$default}"
}

set_opt() {
    local name="$1"
    local value="$2"
    tmux set -g "$name" "$value"
}

set_optw() {
    local name="$1"
    local value="$2"
    tmux setw -g "$name" "$value"
}

unset_vars() {
    # --- Icons ---
    unset ICO_SES

    # --- Separator ---
    unset SEP_SOLID_L
    unset SEP_SOLID_R
    unset SEP_THIN_L
    unset SEP_THIN_R

    # --- Format ---
    unset FMT_TIME
    unset FMT_DATE

    # --- Colors ---
    # Presets
    unset C_FG
    unset C_BG
    unset C_PRIMARY
    unset C_SECONDARY
    unset C_LIGHTER
    unset C_LIGHT
    unset C_DARK
    unset C_DARKER
    unset C_ACCENT
    unset C_ACCENT2

    # Window
    unset C_WIN_ID
    unset C_WIN_SEP
    unset C_WIN_NAME
    unset C_WIN_BG

    # Window (Current)
    unset C_WIN_CUR_ID
    unset C_WIN_CUR_SEP
    unset C_WIN_CUR_NAME
    unset C_WIN_CUR_BG

    # Session
    unset C_SES_BG
    unset C_SES_ICON
    unset C_SES_ID
    unset C_SES_NAME

    # Session (pane_in_mode)
    unset C_SES_MODE_BG
    unset C_SES_MODE_ICON
    unset C_SES_MODE_ID
    unset C_SES_MODE_NAME

    # Status
    unset C_STATUS_FG
    unset C_STATUS_BG

    # Pane Border
    unset C_PANE_BORDER_FG
    unset C_PANE_BORDER_ACTIVE_FG

    # Display Pane
    unset C_DISPLAY_PANES_FG
    unset C_DISPLAY_PANES_ACTIVE_FG

    # Prefix Highlight
    unset C_PREFIX_HIGHLIGHT_FG
    unset C_PREFIX_HIGHLIGHT_BG

    # Message
    unset C_MSG_FG
    unset C_MSG_BG
    unset C_MSG_COM_FG
    unset C_MSG_COM_BG

    # Mode
    unset C_MODE_FG
    unset C_MODE_BG

    # Clock Mode
    unset C_CLOCK_MODE

    # Date & Time
    unset C_DATE_FG
    unset C_TIME_FG

    # Theme
    unset PWLITE_THEME
}

# args:
#    direction: "L"|"R"
#    type     : "solid"|"thin"
#    fg       : e.g. colour31 or #eeeeee
#    bg       : e.g. colour31 or #555555
#    deco     : e.g. "nobold,noitalics,nounderscore"
sep() {
    local direction="${1:-L}"
    local type="${2:-thin}"
    local fg="$3"
    local bg="$4"
    local deco="${5:-nobold,noitalics,nounderscore}"

    local char

    if [[ "$type" == "solid" ]]; then
        [[ "$direction" == "L" ]] && char="$SEP_SOLID_L" || char="$SEP_SOLID_R"
    else
        [[ "$direction" == "L" ]] && char="$SEP_THIN_L" || char="$SEP_THIN_R"
    fi

    printf '#[fg=%s,bg=%s,%s]%s' "$fg" "$bg" "$deco" "$char"
}

# is_copy_mode() {
#     tmux display-message -p '#{pane_in_mode}'
# }

mode_color() {
    local color_normal="$1"
    local color_mode="$2"
    echo "#{?pane_in_mode,$color_mode,$color_normal}"
}

set_status() {
    # Left (session)
    local session_icon_fg="$(mode_color $C_SES_ICON $C_SES_MODE_ICON)"
    local session_icon_bg="$(mode_color $C_SES_BG $C_SES_MODE_BG)"
    local session_icon="#[fg=$session_icon_fg,bg=$session_icon_bg,bold] $ICO_SES"
    local session_name_fg="$(mode_color $C_SES_NAME $C_SES_MODE_NAME)"
    local session_name_bg="$(mode_color $C_SES_BG $C_SES_MODE_BG)"
    local session_name="#[fg=$session_name_fg,bg=$session_name_bg,bold]#S"
    local session_sep_fg="$(mode_color $C_SES_BG $C_SES_MODE_BG)"
    local session_sep_bg="$(mode_color $C_BG $C_BG)"
    local session_sep="$(sep R solid $session_sep_fg $session_sep_bg)"
    local session="$session_icon $session_name $session_sep"
    # echo "$session_sep" >>"$HOME/Projects/terminal/tmux/tmux-pwlite/log" # DEBUG:

    # Right (time, date, battery, hostname)
    # time="$(sep L thin $C_LIGHT $C_DARK)#[fg=$C_STATUS_FG,bg=$C_DARK] $TIME_FORMAT" # thin style on the leftmost
    local _time="$(sep L solid $C_DARK $C_DARKER)#[fg=$C_TIME_FG,bg=$C_DARK] $FMT_TIME" # solid style on the leftmost
    local _date="$(sep L thin $C_LIGHT $C_DARK)#[fg=$C_DATE_FG,bg=$C_DARK] $FMT_DATE"
    local battery="$(sep L thin $C_LIGHT $C_DARK)#[fg=$C_STATUS_FG,bg=$C_DARK] #{battery_color_charge_fg}#{battery_icon} #{battery_percentage}"
    local hostname_fg="$(mode_color $C_ACCENT $C_ACCENT)"
    local hostname_bg="$(mode_color $C_DARK $C_DARK)"
    # local _hostname="$(sep L thin $C_LIGHT $C_DARK)#[fg=$hostname_fg,bg=$hostname_bg] #H" # TODO: Add option `SHOW_HOSTNAME`

    # Set status
    set_opt "status-bg" "$C_STATUS_BG"
    set_opt "status-fg" "$C_STATUS_FG"
    set_opt "status-attr" "none"
    set_opt "status-left" "$session"
    set_opt "status-right" "#{prefix_highlight} $_time $_date $battery $_hostname"
}

set_window() {
    # Window
    local win_id="$(sep L solid $C_WIN_BG $C_DARKER)#[fg=$C_WIN_ID,bg=$C_WIN_BG,nobold] #I"
    local win_name="#[fg=$C_WIN_NAME,bg=$C_WIN_BG]#W $(sep R solid $C_WIN_BG $C_DARKER)"
    local win_cur_id="$(sep L solid $C_WIN_CUR_BG $C_DARKER)#[fg=$C_WIN_CUR_ID,bg=$C_WIN_CUR_BG,bold] #I"
    local win_cur_name="#[fg=$C_WIN_CUR_NAME,bg=$C_WIN_CUR_BG,bold]#W $(sep R solid $C_WIN_CUR_BG $C_DARKER)"
    set_opt "window-status-format" "$win_id $win_name"
    set_opt "window-status-current-format" "$win_cur_id $win_cur_name"
    set_opt "window-status-separator" ""
    set_optw "window-status-style" "fg=$C_WIN_NAME,bg=$C_WIN_BG"
    set_optw "window-status-current-style" "fg=$C_WIN_CUR_NAME,bg=$C_WIN_CUR_BG"
}

set_message() {
    # Messages
    set_opt "message-fg" "$C_MSG_FG"
    set_opt "message-bg" "$C_MSG_BG"
    set_opt "message-command-fg" "$C_MSG_COM_FG"
    set_opt "message-command-bg" "$C_MSG_COM_BG"
}

set_mode() {
    # Mode
    set_opt "mode-style" "bg=$C_MODE_BG,fg=$C_MODE_FG"
}

set_pane() {
    # Pane border
    set_opt "pane-border-style" "fg=$C_PANE_BORDER_FG"
    set_opt "pane-active-border-style" "fg=$C_PANE_BORDER_ACTIVE_FG"
    set_opt "display-panes-colour" "$C_DISPLAY_PANES_FG"               # TODO: Add to table in README.md
    set_opt "display-panes-active-colour" "$C_DISPLAY_PANES_ACTIVE_FG" # TODO: Add to table in README.md
}

# Plugin supports
set_plugin() {
    # tmux-prefix-highlight
    set_opt "@prefix_highlight_show_copy_mode" 'on'
    set_opt "@prefix_highlight_fg" "$C_PREFIX_HIGHLIGHT_FG"
    set_opt "@prefix_highlight_bg" "$C_PREFIX_HIGHLIGHT_BG"
}

set_config() {
    # General
    set_opt "status-interval" 5
    set_opt "status" "on"
    set_opt "status-right-length" 50
    set_opt "status-left-length" 20

    # Window status alignment
    set_opt "status-justify" "left"

    set_optw "window-status-activity-style" none

    # Clock mode
    set_optw "clock-mode-colour" "$C_CLOCK_MODE"

}

load_theme() {
    local theme="$(get_opt "@pwlite_theme" "default")"
    local theme_path

    if [[ -f "$theme" ]]; then
        theme_path="$theme"
    elif [[ -f "$XDG_CONFIG_HOME/tmux-pwlite/themes/$theme.sh" ]]; then
        theme_path="$XDG_CONFIG_HOME/tmux-pwlite/themes/$theme.sh"
    elif [[ -f "$CURRENT_DIR/themes/$theme.sh" ]]; then
        theme_path="$CURRENT_DIR/themes/$theme.sh"
    else
        theme_path="$CURRENT_DIR/themes/default.sh"
    fi

    source "$theme_path"
}

load_style() {
    local style="$(get_opt "@pwlite_style" "default")"
    local style_path

    if [[ -f "$style" ]]; then
        style_path="$style"
    elif [[ -f "$XDG_CONFIG_HOME/tmux-pwlite/styles/$style.sh" ]]; then
        style_path="$XDG_CONFIG_HOME/tmux-pwlite/styles/$style.sh"
    elif [[ -f "$CURRENT_DIR/styles/$style.sh" ]]; then
        style_path="$CURRENT_DIR/styles/$style.sh"
    else
        style_path="$CURRENT_DIR/styles/default.sh"
    fi

    source "$style_path"
}

main() {
    # source "$CURRENT_DIR/themes/default.sh"
    # display-message "$CURRENT_DIR"
    load_theme
    load_style
    set_status
    set_window
    set_pane
    set_message
    set_mode
    set_plugin
    set_config
    unset_vars
}

main
