#!/bin/bash

pidof -o %PPID -x "lid_watcher.sh" >/dev/null && exit 0

upower --monitor-detail | grep --line-buffered "lid-is-closed:" | while read -r line; do
    if echo "$line" | grep -q "no"; then
        ~/thinkpad_blink.sh # debug-text auskommentiert
    fi
done
