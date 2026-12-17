#!/bin/bash

KBD="/sys/class/leds/tpacpi::kbd_backlight/brightness"
DISP="/sys/class/backlight/intel_backlight/brightness"

MAX_DISP=$(cat /sys/class/backlight/intel_backlight/max_brightness)

ORIG_KBD=$(cat "$KBD")
ORIG_DISP=$(cat "$DISP")

# rnd flickering & stromabfall
#for i in 2 0 1 2 0 0 2 1 0 1 2 0 1 0 0 1 0; do
#    echo "$i" > "$KBD"
#    sleep "0.0$((3 + RANDOM % 11))"
#done

for i in {1..16}; do
          STUFE=$((RANDOM % 3))
          echo "$STUFE" > "$KBD"

          case $STUFE in
              0) echo 0 > "$DISP" ;;
              1) echo $((MAX_DISP / 10)) > "$DISP" ;;
              2) echo "$ORIG_DISP" > "$DISP" ;;
          esac
           sleep "0.0$((3 + RANDOM % 8))"
     done

# sync
for i in {1..5}; do
    echo 0 > "$KBD"
    sleep 0.06
    echo 2 > "$KBD"
    sleep 0.06
done

# done, get signal
sleep 0.5

# soft pulse
for i in {1..1}; do
    echo 1 > "$KBD"                     #
    echo $((MAX_DISP / 4))  > "$DISP"    # halblaut

    sleep 0.1

    echo 2 > "$KBD"                     #
    echo "$ORIG_DISP"       > "$DISP"         # ganzlaut

    sleep 0.3

    echo 1 > "$KBD"
    echo $((MAX_DISP / 50)) > "$DISP"

    sleep 0.1

    echo 0 > "$KBD"                     #
    echo $((MAX_DISP / 10)) > "$DISP"   # ganzleise

    sleep 0.2
done

# done
echo "$ORIG_KBD" > "$KBD"
echo "$ORIG_DISP" > "$DISP"
# echo 24242       > "$DISP"
