#!/bin/bash
declare -A name=(
    ['usb_connect']="USB Device Connected"
    ['usb_disconnect']="USB Device Disconnected"
)

title="${name["$1"]}"
device="$2"

user=treeman
uid=$(id -u $user)

sudo -u $user DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$uid/bus notify-send "$title" "$device"
