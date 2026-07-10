#!/usr/bin/env bash
# Script: ~/.config/eww/scripts/toggle_wifi.sh
status=$(nmcli radio wifi)
if [ "$status" = "enabled" ]; then
    nmcli radio wifi off
else
    nmcli radio wifi on
fi
