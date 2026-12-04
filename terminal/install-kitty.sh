#!/usr/bin/env bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p ~/.config/kitty ~/.config/fastfetch ~/.config/neofetch
cp -r "$SCRIPT_DIR/kitty/"* ~/.config/kitty/
[ -f "$SCRIPT_DIR/fastfetch/config.jsonc" ] && cp "$SCRIPT_DIR/fastfetch/config.jsonc" ~/.config/fastfetch/
[ -d "$SCRIPT_DIR/neofetch" ] && cp -r "$SCRIPT_DIR/neofetch/"* ~/.config/neofetch/

if [ -f ~/.config/fastfetch/config.jsonc ]; then
  python3 -c '
from pathlib import Path
p = Path.home() / ".config/fastfetch/config.jsonc"
txt = p.read_text().replace("~/.config/neofetch/berserk_brand.txt", str(Path.home() / ".config/neofetch/berserk_brand.txt"))
p.write_text(txt)
'
fi

if [ "$(uname -s)" = "Darwin" ]; then
  RC_FILE="$HOME/.zshrc"
  PROMPT_LINE='PROMPT="%B%F{cyan}┌──(%F{white}%n@%m%F{cyan})-[%f%~%F{cyan}]"$'\''\n'\''"└─❯ %f%b"'
else
  RC_FILE="$HOME/.bashrc"
  PROMPT_LINE='PS1="\[\e[1;36m\]┌──(\[\e[1;37m\]\u@\h\[\e[1;36m\])-[\[\e[0;37m\]\w\[\e[1;36m\]]\n\[\e[1;36m\]└─❯ \[\e[0m\]"'
fi

touch "$RC_FILE"
grep -q "KALI_HYPR_FETCH_PS1" "$RC_FILE" || cat << EOB >> "$RC_FILE"

# KALI_HYPR_FETCH_PS1
if command -v fastfetch >/dev/null 2>&1; then
  fastfetch
elif command -v neofetch >/dev/null 2>&1; then
  neofetch
fi
$PROMPT_LINE
EOB

echo "Instalación completada. Reinicia Kitty para aplicar los cambios."
