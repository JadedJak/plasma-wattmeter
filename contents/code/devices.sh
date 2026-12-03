#!/bin/sh
# Watt Meter peripheral collector: prints a JSON array of batteries that UPower
# knows about but that don't power this computer (mice, keyboards, headsets,
# game controllers, phones...). Called by the widget every 30 seconds.

command -v upower >/dev/null 2>&1 || { echo '[]'; exit 0; }

printf '['
sep=
for d in $(upower -e 2>/dev/null); do
    case $d in *DisplayDevice|*line_power*) continue ;; esac
    info=$(upower -i "$d" 2>/dev/null)
    printf '%s\n' "$info" | grep -qE 'power supply:[[:space:]]+yes' && continue
    pct=$(printf '%s\n' "$info" | awk '/^ *percentage:/ { gsub("%", "", $2); if ($2 ~ /^[0-9.]+$/) print int($2 + 0.5); exit }')
    [ -n "$pct" ] || continue
    field() { printf '%s\n' "$info" | awk -F': *' -v k="$1" '$1 ~ "^ *" k "$" { print $2; exit }' | tr -d '"\\'"'"; }
    kind=$(printf '%s\n' "$info" | awk 'NR > 1 && /^  [a-z-]+$/ { gsub(/ /, ""); print; exit }')
    printf '%s{"model":"%s","vendor":"%s","kind":"%s","percent":%s,"state":"%s"}' \
        "$sep" "$(field model)" "$(field vendor)" "$kind" "$pct" "$(field state)"
    sep=,
done
printf ']\n'
