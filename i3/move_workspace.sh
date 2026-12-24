#!/usr/bin/bash

# The direction, next by default
direction=${1:-next}

# Up or down?
if [[ $direction == "prev" ]]; then
    operator="-"
else
    operator="+"
fi

i3-msg workspace $(python -c "print(($(~/.config/i3/i3-next-available-workspace.py )${operator}1)%10)")
