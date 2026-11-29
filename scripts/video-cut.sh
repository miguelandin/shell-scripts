#!/bin/bash

if [ $# -lt 3 ]; then
    echo "args: %int, %path %path, seconds, in-video, out-video"
    exit 2
fi

dur=$(ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=$1 entrada.mp4)
ffmpeg -i $2 -t "$(echo "$dur - 1" | bc)" -c copy $3 
exit 0
