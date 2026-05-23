#!/usr/bin/env bash

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

get_opt() {
    local name="$1"
    local default="$2"
    local value
    value=$(tmux show-option -gqv "$name")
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

set_vars() {
    # --- Icons ---
    ICON_SESSION=$(get_opt "@pwlite_icon_session" "")

    # --- Separator ---
    SEP_SOLID_L=$(get_opt "@pwlite_separator_solid_l" "")
    SEP_SOLID_R=$(get_opt "@pwlite_separator_solid_r" "")
    SEP_THIN_L=$(get_opt "@pwlite_separator_thin_l" "")
    SEP_THIN_R=$(get_opt "@pwlite_separator_thin_r" "")

    # --- Format ---
    TIME_FORMAT=$(get_opt "@pwlite_time_format" "%H:%M")
    DATE_FORMAT=$(get_opt "@pwlite_date_format" "%Y-%m-%d")

    # --- Colors ---
    # Presets
    C_FG=$(get_opt "@pwlite_color_fg" "colour254")
    C_BG=$(get_opt "@pwlite_color_bg" "colour236")
    C_PRIMARY=$(get_opt "@pwlite_color_primary" "colour31")
    C_SECONDARY=$(get_opt "@pwlite_color_secondary" "colour81")
    C_LIGHTER=$(get_opt "@pwlite_color_lighter" "colour231")
    C_LIGHT=$(get_opt "@pwlite_color_light" "colour244")
    C_DARK=$(get_opt "@pwlite_color_dark" "colour237")
    C_DARKER=$(get_opt "@pwlite_color_darker" "colour235")
    C_ACCENT=$(get_opt "@pwlite_color_accent" "colour39")
    C_ACCENT2=$(get_opt "@pwlite_color_accent2" "colour3")

    # Window
    C_WIN_ID=$(get_opt "@pwlite_color_win_id" "$C_LIGHT")
    C_WIN_SEP=$(get_opt "@pwlite_color_win_sep" "$C_LIGHTER")
    C_WIN_NAME=$(get_opt "@pwlite_color_win_name" "$C_LIGHTER")
    C_WIN_BG=$(get_opt "@pwlite_color_win_bg" "$C_DARK")

    # Window (Active)
    C_WIN_ACTIVE_ID=$(get_opt "@pwlite_color_win_active_id" "$C_SECONDARY")
    C_WIN_ACTIVE_SEP=$(get_opt "@pwlite_color_win_active_sep" "$C_SECONDARY")
    C_WIN_ACTIVE_NAME=$(get_opt "@pwlite_color_win_active_name" "$C_LIGHTER")
    C_WIN_ACTIVE_BG=$(get_opt "@pwlite_color_win_active_bg" "$C_PRIMARY")

    # Session
    C_SES_BG=$(get_opt "@pwlite_color_session_bg" "$C_DARK")
    C_SES_ICON=$(get_opt "@pwlite_color_session_icon" "$C_ACCENT")
    C_SES_ID=$(get_opt "@pwlite_color_session_id" "$C_ACCENT")
    C_SES_NAME=$(get_opt "@pwlite_color_session_name" "$C_ACCENT")

    # Session (pane_in_mode)
    C_SES_MODE_BG=$(get_opt "@pwlite_color_session_mode_bg" "$C_ACCENT2")
    C_SES_MODE_ICON=$(get_opt "@pwlite_color_session_mode_icon" "$C_DARKER")
    C_SES_MODE_ID=$(get_opt "@pwlite_color_session_mode_id" "$C_DARKER")
    C_SES_MODE_NAME=$(get_opt "@pwlite_color_session_mode_name" "$C_DARKER")

    # Status
    C_STATUS_FG=$(get_opt "@pwlite_color_status_fg" "$C_LIGHTER")
    C_STATUS_BG=$(get_opt "@pwlite_color_status_bg" "$C_DARKER")

    # Pane Border
    C_PANE_BORDER_FG=$(get_opt "@pwlite_color_pane_border_normal_fg" "$C_DARKER")
    C_PANE_BORDER_ACTIVE_FG=$(get_opt "@pwlite_color_pane_active_border_fg" "$C_PRIMARY")

    # Display Pane
    C_DISPLAY_PANES_FG=$(get_opt "@pwlite_color_display_panes_normal_fg" "$C_FG")
    C_DISPLAY_PANES_ACTIVE_FG=$(get_opt "@pwlite_color_display_active_panes_fg" "$C_PRIMARY")

    # Prefix Highlight
    C_PREFIX_HIGHLIGHT_FG=$(get_opt "@pwlite_color_prefix_highlight_fg" "$C_LIGHTER")
    C_PREFIX_HIGHLIGHT_BG=$(get_opt "@pwlite_color_prefix_highlight_bg" "$C_PRIMARY")

    # Message
    C_MSG_FG=$(get_opt "@pwlite_color_message_fg" "$C_LIGHTER")
    C_MSG_BG=$(get_opt "@pwlite_color_message_bg" "$C_DARKER")
    C_MSG_COM_FG=$(get_opt "@pwlite_color_message_command_fg" "$C_PRIMARY")
    C_MSG_COM_BG=$(get_opt "@pwlite_color_message_command_bg" "$C_DARKER")

    # Clock Mode
    C_CLOCK_MODE=$(get_opt "@pwlite_color_clock_mode" "$C_PRIMARY")

    # Date & Time
    C_DATE_FG=$(get_opt "@pwlite_color_date_fg" "$C_LIGHTER")
    C_TIME_FG=$(get_opt "@pwlite_color_time_fg" "$C_LIGHTER")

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
    color_normal="$1"
    color_mode="$2"
    echo "#{?pane_in_mode,$color_mode,$color_normal}"
}

set_status() {
    # Left (session)
    session_icon_fg="$(mode_color $C_SES_ICON $C_SES_MODE_ICON)"
    session_icon_bg="$(mode_color $C_SES_BG $C_SES_MODE_BG)"
    session_icon="#[fg=$session_icon_fg,bg=$session_icon_bg,bold] $ICON_SESSION"
    session_name_fg="$(mode_color $C_SES_NAME $C_SES_MODE_NAME)"
    session_name_bg="$(mode_color $C_SES_BG $C_SES_MODE_BG)"
    session_name="#[fg=$session_name_fg,bg=$session_name_bg,bold]#S"
    session_sep_fg="$(mode_color $C_SES_BG $C_SES_MODE_BG)"
    session_sep_bg="$(mode_color $C_BG $C_BG)"
    session_sep="$(sep R solid $session_sep_fg $session_sep_bg)"
    session="$session_icon $session_name $session_sep"
    # echo "$session_sep" >>/Users/rio/Projects/terminal/tmux/tmux-pwlite-theme/log # DEBUG:

    # Right (time, date, battery, hostname)
    # time="$(sep L thin $C_LIGHT $C_DARK)#[fg=$C_STATUS_FG,bg=$C_DARK] $TIME_FORMAT" # thin style on the leftmost
    time="$(sep L solid $C_DARK $C_DARKER)#[fg=$C_TIME_FG,bg=$C_DARK] $TIME_FORMAT" # solid style on the leftmost
    date="$(sep L thin $C_LIGHT $C_DARK)#[fg=$C_DATE_FG,bg=$C_DARK] $DATE_FORMAT"
    battery="$(sep L thin $C_LIGHT $C_DARK)#[fg=$C_STATUS_FG,bg=$C_DARK] #{battery_color_charge_fg}#{battery_icon} #{battery_percentage}"
    hostname_fg="$(mode_color $C_ACCENT $C_ACCENT)"
    hostname_bg="$(mode_color $C_DARK $C_DARK)"
    # hostname="$(sep L solid $C_DARK $C_DARK)#[fg=$hostname_fg,bg=$hostname_bg]#H" # TODO: Unused

    # Set status
    set_opt "status-bg" "$C_STATUS_BG"
    set_opt "status-fg" "$C_STATUS_FG"
    set_opt "status-attr" "none"
    set_opt "status-left" "$session"
    set_opt "status-right" "#{prefix_highlight} $time $date $battery $hostname"
}

set_window() {
    # Window
    win_id="$(sep R solid $C_DARKER $C_WIN_BG) #[fg=$C_WIN_ID,bg=$C_WIN_BG,nobold]#I"
    win_name="#[fg=$C_WIN_NAME,bg=$C_WIN_BG]#W $(sep R solid $C_WIN_BG $C_DARKER)"
    win_active_id="$(sep R solid $C_DARKER $C_WIN_ACTIVE_BG) #[fg=$C_WIN_ACTIVE_ID,bg=$C_WIN_ACTIVE_BG,bold]#I"
    win_active_name="#[fg=$C_WIN_ACTIVE_NAME,bg=$C_WIN_ACTIVE_BG,bold]#W $(sep R solid $C_WIN_ACTIVE_BG $C_DARKER)"
    set_opt "window-status-format" "$win_id $win_name"
    set_opt "window-status-active-format" "$win_active_id $win_active_name"
    set_opt "window-status-separator" ""
    set_optw "window-status-style" "fg=$C_WIN_NAME,bg=$C_WIN_BG"
    set_optw "window-status-active-style" "fg=$C_WIN_ACTIVE_NAME,bg=$C_WIN_ACTIVE_BG"
}

set_message() {
    # Messages
    set_opt "message-fg" "$C_MSG_FG"
    set_opt "message-bg" "$C_MSG_BG"
    set_opt "message-command-fg" "$C_MSG_COM_FG"
    set_opt "message-command-bg" "$C_MSG_COM_BG"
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

main() {
    set_vars
    set_status
    set_window
    set_pane
    set_message
    set_plugin
    set_config
}

main
