#!/usr/bin/env bash

# File untuk menyimpan status
STATUS_FILE="/tmp/night_mode_status"

# Cek status saat ini
if [ -f "$STATUS_FILE" ] && [ "$(cat $STATUS_FILE)" = "on" ]; then
    # Matikan night mode — reset gamma to default
    xrandr --output "$(xrandr --query | grep ' connected' | head -1 | cut -d' ' -f1)" --gamma 1:1:1 --brightness 1.0
    echo "off" > "$STATUS_FILE"
else
    # Nyalakan night mode — warm tint (similar to redshift 3400K)
    xrandr --output "$(xrandr --query | grep ' connected' | head -1 | cut -d' ' -f1)" --gamma 1:0.85:0.7 --brightness 0.9
    echo "on" > "$STATUS_FILE"
fi
