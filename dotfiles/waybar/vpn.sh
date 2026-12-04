#!/bin/bash

text=""
class=$(networkctl status wg0 --json short | jq -r '.OnlineState')
alt=$class
tooltip=""
percentage=null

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
