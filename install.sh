#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "[1/4] Actualizando sistema e instalando herramientas base..."
sudo apt update
sudo apt install -y git curl wget flatpak plasma-discover-backend-flatpak

echo "[2/4] Instalando paquetes APT..."
if [[ -s "$REPO_DIR/packages/apt-packages.txt" ]]; then
  while IFS= read -r pkg; do
    [[ -z "$pkg" || "$pkg" =~ ^# ]] && continue
    if apt-cache show "$pkg" >/dev/null 2>&1; then
      sudo apt install -y "$pkg" || echo "Saltando $pkg..."
    fi
  done < "$REPO_DIR/packages/apt-packages.txt"
fi

echo "[3/4] Instalando aplicaciones Flatpak..."
if [[ -s "$REPO_DIR/packages/flatpak-packages.txt" ]]; then
  flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
  while IFS= read -r app; do
    [[ -z "$app" || "$app" =~ ^# ]] && continue
    flatpak install -y --noninteractive flathub "$app" || echo "Saltando Flatpak $app..."
  done < "$REPO_DIR/packages/flatpak-packages.txt"
fi

echo "[4/4] Restaurando entorno visual y dotfiles..."
mkdir -p "$HOME/.config" "$HOME/.local/share"
cp -f "$REPO_DIR/home/.bashrc" "$HOME/.bashrc"
[[ -d "$REPO_DIR/home/.local/bin" ]] && cp -rf "$REPO_DIR/home/.local/bin" "$HOME/.local/"
cp -rf "$REPO_DIR/home/.config/." "$HOME/.config/"
cp -rf "$REPO_DIR/home/.local/share/." "$HOME/.local/share/"
chmod +x "$HOME/.local/bin/"* 2>/dev/null || true

echo "Listo. Reinicia la sesión para aplicar todos los cambios de Plasma."
