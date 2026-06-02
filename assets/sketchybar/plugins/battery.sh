#!/bin/bash

source "$HOME/.config/sketchybar/icons.sh"
source "$HOME/.config/sketchybar/colors.sh"

BATTERY_STATUS=$(pmset -g batt)
PERCENTAGE=$(printf "%s\n" "$BATTERY_STATUS" | grep -Eo "[0-9]+%" | cut -d% -f1)
POWER_STATE=$(printf "%s\n" "$BATTERY_STATUS" | awk -F'; *' '/InternalBattery/ {print $2; exit}')

if [ "$PERCENTAGE" = "" ]; then
  exit 0
fi

DRAWING=on
COLOR=$WHITE
case ${PERCENTAGE} in
  9[0-9]|100) ICON=$BATTERY_100
  ;;
  [6-8][0-9]) ICON=$BATTERY_75
  ;;
  [3-5][0-9]) ICON=$BATTERY_50
  ;;
  [1-2][0-9]) ICON=$BATTERY_25; COLOR=$ORANGE
  ;;
  *) ICON=$BATTERY_0; COLOR=$RED
esac

if [ "$POWER_STATE" = "charging" ]; then
  ICON=$BATTERY_CHARGING
  COLOR=$GREEN
fi

sketchybar --set $NAME drawing=$DRAWING icon="$ICON" icon.color=$COLOR icon.width=25 label="${PERCENTAGE}%"
