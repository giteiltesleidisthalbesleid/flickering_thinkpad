# flickering_thinkpad
simulates power/voltage fluctuation, for example when you  open the lid or  connect to a/c

# ThinkPad Blackout Lid & LED Tools

Kleine Bash-Skripte für ThinkPads unter Linux, um Tastaturbeleuchtung (`tpacpi::kbd_backlight`) und Display-Hintergrundbeleuchtung (`intel_backlight`) synchron im „Stromausfall“-Look flackern zu lassen oder Benachrichtigungen ohne Ton anzuzeigen. 

## Voraussetzungen

- Ein ThinkPad X13 Yoga Gen 1 (auf noch keiner anderen maschine getestet)

- Linux mit `bash` und `upower` (für das passive Aufklapp-Event via `lid_watcher.sh`)
- Schreibrechte auf `/sys/class/leds/tpacpi::kbd_backlight/brightness` und `/sys/class/backlight/intel_backlight/brightness` (z. B. per `systemd-tmpfiles` und `udev`-Regel)
- **Optional (für den passenden CRT-Fenstereffekt beim Öffnen/Schließen):** KDE mit **Plasma 6.5+** und dem KWin-Effekt *TV-Glitch*

## Enthaltene Skripte

- `thinkpad_blink.sh` – Lichtmuster (Flackern und Phase wieder finden)
- `lid_watcher.sh` – Lauscht passiv über `upower` auf das Aufklappen des Deckels (0 % CPU-Last)
