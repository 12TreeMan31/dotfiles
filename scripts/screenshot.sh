#!/bin/bash
FNAME="$(date +%Y-%m-%d_%H-%M-%S).png"

grim -l 0 - | imv -f - &
IMV_PID=$!

trap 'kill "$IMV_PID" 2>/dev/null' EXIT

GEOMETRY=$(slurp) || exit 0

if [ "$1" == "save" ]; then
    grim -g "$GEOMETRY" - | tee ~/Pictures/screenshots/$FNAME | wl-copy
    notify-send "Screenshot Saved" "$FNAME"
else
    grim -g "$GEOMETRY" - | tee /tmp/$FNAME | wl-copy
fi
