#!/usr/bin/env bash

if [ "$(hostname)" = "northblue" ]; then
    LINE_HEIGHT="32"
else
    LINE_HEIGHT="20"
fi

BEMENU_ARGS=(
    --tb "$COLOR_BLACK"
    --tf "$COLOR_BRIGHT_WHITE"
    --fb "$COLOR_BACKGROUND"
    --ff "$COLOR_FOREGROUND"
    --nb "$COLOR_BACKGROUND"
    --nf "$COLOR_FOREGROUND"
    --ab "$COLOR_BACKGROUND"
    --af "$COLOR_FOREGROUND"
    --hb "$COLOR_ACCENT"
    --hf "$COLOR_BLACK"
    --sb "$COLOR_ACCENT"
    --sf "$COLOR_BLACK"
    --fn "$FONT_PANGO"
    --hp 6
    --line-height "$LINE_HEIGHT"
)
