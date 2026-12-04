#!/usr/bin/env bash
SRC="$HOME/.local/share/berserk-brand.txt"
OUT="/tmp/berserk-brand-grad-$UID.ans"

python3 - "$SRC" "$OUT" << 'PY'
import sys

src, dst = sys.argv[1], sys.argv[2]
with open(src, "r", encoding="utf-8") as f:
    lines = [line.rstrip("\n") for line in f if line.strip()]

stops = [
    (255, 65, 65),
    (255, 125, 45),
    (255, 195, 75),
]

def lerp(a, b, t):
    return int(round(a + (b - a) * t))

n = max(1, len(lines) - 1)
colored = []
for i, line in enumerate(lines):
    pos = (i / n) * (len(stops) - 1)
    seg = min(int(pos), len(stops) - 2)
    t = pos - seg
    r = lerp(stops[seg][0], stops[seg + 1][0], t)
    g = lerp(stops[seg][1], stops[seg + 1][1], t)
    b = lerp(stops[seg][2], stops[seg + 1][2], t)
    colored.append(f"\033[38;2;{r};{g};{b}m{line}\033[0m")

with open(dst, "w", encoding="utf-8") as f:
    f.write("\n".join(colored) + "\n")
PY

if command -v fastfetch >/dev/null 2>&1; then
  fastfetch --logo "$OUT" --logo-type file-raw --logo-padding-right 3
else
  cat "$OUT"
fi
