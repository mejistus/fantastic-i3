#!/bin/bash

# The width of the text, 15 by default
window_length=${1:-15}
# (the first argument)
# The song that is playing, without the file extension
song=$(mpc current | sed -E 's/\.[a-zA-Z0-9]+$//')

# Nothing is playing: show a symbol
if [ -z "$song" ]; then
    echo "❖"
    exit 0
fi

# Length of the name
song_length=${#song}

# It fits: print it as it is
if [ $song_length -le $window_length ]; then
    echo "$song"
    exit 0
fi

# How far the song is, in seconds
current_position=$(mpc status | grep -oP '\d+:\d+/\d+:\d+' | cut -d '/' -f 1 | awk -F: '{ print ($1 * 60) + $2 }')

# The offset, starting at 0
offset=$(( current_position % (song_length + window_length / 2) ))

# The text that scrolls, with a gap of half the width
scroll_song="$song$(printf '%*s' $((window_length / 2)))"

# The part to show now
output="${scroll_song:offset:window_length}"

# Fill it up with spaces if it is too short
if [ ${#output} -lt $window_length ]; then
    output+="${scroll_song:0:window_length-${#output}}"
fi

# Print it for Polybar
echo "$output"

