#!/usr/bin/env bash
# Quick keybind cheat sheet for the current gbbarcelos/dotfiles-based setup

if pidof yad > /dev/null; then
  pkill yad
  exit 0
fi

GDK_BACKEND=wayland yad \
    --center \
    --title="Keybind Cheat Sheet" \
    --no-buttons \
    --list \
    --column=Key: \
    --column=Description: \
    --timeout-indicator=bottom \
    " Q" "Open terminal (kitty)" \
    " A" "Close active window" \
    " Shift A" "Force-kill active window" \
    " E" "Floating file manager (yazi)" \
    " W" "App launcher (wofi)" \
    " S" "Toggle notification center" \
    " B" "Lock screen" \
    " V" "Toggle floating" \
    " F" "Bring window to top" \
    " C" "Network settings" \
    " N" "Open Neovim (kitty)" \
    " Shift R" "Restart waybar" \
    " arrows" "Move focus" \
    " Shift arrows" "Resize active window" \
    " drag LMB/RMB" "Move / resize window" \
    " 1-0" "Switch workspace" \
    " Shift 1-0" "Move window to workspace" \
    "Print" "Screenshot full output" \
    "Shift Print" "Screenshot region" \
    " Print" "Record full output" \
    " Shift Print" "Record region" \
    " X" "Stop recording" \
    " H" "Show this cheat sheet"
