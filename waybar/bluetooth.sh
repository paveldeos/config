#!/bin/bash

STATUS=$(bluetoothctl show | grep "Powered: yes")
CONNECTED=$(bluetoothctl info | grep "Connected: yes")

if [[ -n "$CONNECTED" ]]; then
    echo '{"text": "󰂯 BT: Connected", "class": "connected"}'
elif [[ -n "$STATUS" ]]; then
    echo '{"text": "󰂯 BT: On", "class": "on"}'
else
    echo '{"text": "󰂲 BT: Off", "class": "off"}'
fi
