#!/bin/bash
if [[ "$1" == "status" ]]; then
    bluetoothctl show | grep -q "Powered: yes" && echo true || echo false
else
    if [[ "$SWAYNC_TOGGLE_STATE" == "true" ]]; then
        bluetoothctl power on
    else
        bluetoothctl power off
    fi
fi
