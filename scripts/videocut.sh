#!/bin/bash

if [ $# -lt 3 ]; then
    echo "Usage: $(basename "$0") <seconds> <in-video> <out-video>"
    exit 2
fi

SECONDS_TO_CUT="$1"
IN_VIDEO="$2"
OUT_VIDEO="$3"

dur=$(ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "$IN_VIDEO")

if [ -z "$dur" ]; then
    echo "Error: couldn't read video duration '$IN_VIDEO'"
    exit 1
fi

new_dur=$(awk "BEGIN {print $dur - $SECONDS_TO_CUT}")

ffmpeg -i "$IN_VIDEO" -t "$new_dur" -c copy "$OUT_VIDEO"
