#!/bin/bash

if [ $# -lt 1 ]; then
    echo "Usage: $(basename "$0") <in-video> [out-gif]"
    exit 2
fi

IN_VIDEO="$1"
OUT_GIF="${2:-${IN_VIDEO%.*}.gif}"

if [ ! -f "$IN_VIDEO" ]; then
    echo "Error: file '$IN_VIDEO' not found"
    exit 1
fi

ffmpeg -i "$IN_VIDEO" \
    -vf "split[s0][s1];[s0]palettegen=max_colors=256:stats_mode=diff[p];[s1][p]paletteuse=dither=none" \
    -loop 0 "$OUT_GIF"
