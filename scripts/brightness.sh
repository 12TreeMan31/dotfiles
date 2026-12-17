#!/bin/bash
# brightness.sh <amd|intel> <up|down>
declare -A brand=(
    ['amd']="amdgpu_bl1"
    ['intel']="intel_backlight"
)
BACKLIGHT="/sys/class/backlight/${brand["$1"]}"
CURRENT=$(cat $BACKLIGHT/brightness)
MAX=$(cat $BACKLIGHT/max_brightness)

LIMIT=$(( MAX - MAX % 50))
if [[ "$2" == "up" && $CURRENT -lt $LIMIT ]]; then
    CURRENT=$(( $CURRENT + 50))
elif [[ "$2" == "down" && $CURRENT -gt 0 ]]; then
    CURRENT=$(( $CURRENT - 50))
fi

echo $CURRENT > $BACKLIGHT/brightness
