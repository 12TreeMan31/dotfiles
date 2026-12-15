#!/bin/bash

text=""
# class=$(networkctl status wg0 --json short | jq -r '.OnlineState')
tooltip=""
percentage=null

if ping -c 1 -W 1 10.0.1.1 &>/dev/null; then 
    class="online"
else
    class="offline"
fi

alt=$class

jq -nc \
    --arg text "$text" \
    --arg alt "$alt" \
    --arg tooltip "$tooltip" \
    --arg class "$class" \
    --argjson percentage "$percentage" \
    '{
        text: $text,
        alt: $alt,
        tooltip: $tooltip,
        class: $class,
        percentage: $percentage
    }'
