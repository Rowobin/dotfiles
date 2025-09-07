#!/usr/bin/env bash

FOCUSED_WORKSPACE=$(aerospace list-workspaces --focused)

# Loop through all workspaces and highlight the focused one
for sid in $(aerospace list-workspaces --all); do
  if [ "$sid" = "$FOCUSED_WORKSPACE" ]; then
    sketchybar --set space.$sid icon.color=0xFF000000 \
                                background.color=0xFFB8BB26
  else
    sketchybar --set space.$sid icon.color=0xFFB8BB26 \
                                background.color=0xFF282828
  fi
done
