#!/bin/bash
set -u

LOG="${1:-/var/log/dpkg.log}"
DATE="$(date +%Y-%m-%d)"
OUT="$HOME/piaskownica/raport-dpkg-$DATE.txt"

if [ ! -r "$LOG" ]; then
  echo "Błąd: brak czytelnego pliku $LOG" >&2
  exit 1
fi

mkdir -p "$HOME/piaskownica"

if [ -e "$OUT" ]; then
  echo "Raport $OUT już istnieje, nie nadpisuję." >&2
  exit 1
fi

{
  echo "Raport z $LOG"
  echo "Wygenerowano: $(date '+%Y-%m-%d %H:%M:%S')"
  echo "Wszystkie operacje: $(wc -l < "$LOG")"
  echo "Operacje instalacji: $(grep -c ' install ' "$LOG")"
  echo "Pierwszy wpis: $(head -1 "$LOG" | cut -d' ' -f1)"
  echo "Ostatni wpis: $(tail -1 "$LOG" | cut -d' ' -f1)"
  echo "Top 10 pakietów:"
  grep ' install ' "$LOG" | cut -d' ' -f4 | cut -d: -f1 | sort | uniq -c | sort -rn | head -10
} | tee "$OUT"

[ -s "$OUT" ] && echo "Sukces: raport zapisany w $OUT" || echo "Błąd: raport nie powstał lub jest pusty" >&2
