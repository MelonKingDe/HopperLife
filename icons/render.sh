#!/usr/bin/env bash
# Erzeugt die App-Icons (PNG) aus den SVG-Vorlagen. Braucht rsvg-convert (librsvg2-bin).
set -e
R=app/src/main/res
for d in mdpi:1 hdpi:1.5 xhdpi:2 xxhdpi:3 xxxhdpi:4; do
  n=${d%%:*}; f=${d##*:}
  mkdir -p $R/mipmap-$n
  s=$(python3 -c "print(int(48*$f))"); fg=$(python3 -c "print(int(108*$f))")
  rsvg-convert -w $s -h $s icons/legacy.svg -o $R/mipmap-$n/ic_launcher.png
  rsvg-convert -w $s -h $s icons/round.svg -o $R/mipmap-$n/ic_launcher_round.png
  rsvg-convert -w $fg -h $fg icons/foreground.svg -o $R/mipmap-$n/ic_launcher_foreground.png
done
