#!/usr/bin/env bash

# -------------------------------------------------------------
# Dynamic Power & Refresh Rate Manager for Hyprland
# -------------------------------------------------------------

# Ensure runtime directory and socket are visible
export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"

MONITOR_NAME="eDP-1"
LAST_STATE=""

get_power_state() {
    if [ -f /sys/class/power_supply/ADP1/online ] && [ "$(cat /sys/class/power_supply/ADP1/online 2>/dev/null)" = "1" ]; then
        echo "AC"
        return
    fi
    if [ -f /sys/class/power_supply/BAT1/status ]; then
        local bat_status
        bat_status=$(cat /sys/class/power_supply/BAT1/status 2>/dev/null)
        if [ "$bat_status" = "Charging" ] || [ "$bat_status" = "Full" ]; then
            echo "AC"
            return
        fi
    fi
    echo "BATTERY"
}

apply_state() {
    local state="$1"
    if [ "$state" = "$LAST_STATE" ]; then
        return
    fi

    if [ "$state" = "BATTERY" ]; then
        hyprctl keyword monitor "${MONITOR_NAME},1920x1080@60,0x0,1" >/dev/null 2>&1
        powerprofilesctl set power-saver >/dev/null 2>&1
        notify-send -u normal -i battery-low-symbolic "🔋 Battery Saver Activated" "Display: 60Hz\nProfile: Power Saver" 2>/dev/null || true
        LAST_STATE="BATTERY"
    elif [ "$state" = "AC" ]; then
        hyprctl keyword monitor "${MONITOR_NAME},1920x1080@144,0x0,1" >/dev/null 2>&1
        powerprofilesctl set performance >/dev/null 2>&1
        notify-send -u normal -i ac-adapter-symbolic "⚡ High Performance Activated" "Display: 144Hz\nProfile: Performance" 2>/dev/null || true
        LAST_STATE="AC"
    fi
}

# Initial apply
apply_state "$(get_power_state)"

# Polling loop
while true; do
    sleep 2
    state=$(get_power_state)
    apply_state "$state"
done
