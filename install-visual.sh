#!/bin/bash
# =============================================
# Arch Hyprland Visual Rice Installer - Versión Final
# =============================================

set -e

echo "=================================================="
echo "   Instalador Hyprland + Quickshell + Matugen"
echo "=================================================="
echo ""

# 1. Actualizar sistema
echo "→ Actualizando sistema..."
sudo pacman -Syu --noconfirm

# 2. Instalar paquetes
echo "→ Instalando paquetes oficiales..."
sudo pacman -S --needed --noconfirm - < packages/system-packages.txt

echo "→ Instalando paquetes AUR..."
if command -v yay >/dev/null; then
    yay -S --needed --noconfirm - < packages/aur-packages.txt
elif command -v paru >/dev/null; then
    paru -S --needed --noconfirm - < packages/aur-packages.txt
else
    echo "→ Instalando matugen-bin manualmente..."
    yay -S --noconfirm matugen-bin || true
fi

# 3. Fuentes
echo "→ Instalando fuentes..."
./scripts/install-fonts.sh

# 4. Symlinks
echo "→ Creando enlaces simbólicos..."
./scripts/symlink-dotfiles.sh

# 5. Plymouth
echo "→ Configurando Plymouth..."
./scripts/setup-plymouth.sh

# 6. Directorios
echo "→ Creando directorios necesarios..."
mkdir -p \~/.cache/quickshell/schedule
mkdir -p \~/.config/vesktop/themes
mkdir -p \~/.mozilla/firefox/zawmoi9h.default-release/chrome
mkdir -p \~/.config/qt5ct/{colors,qss}
mkdir -p \~/.config/qt6ct/{colors,qss}
mkdir -p \~/Pictures/wallpapers

# 7. Primer Matugen
echo "→ Generando tema inicial con Matugen..."
if [ -f \~/Pictures/wallpapers/current.jpg ]; then
    ./scripts/matugen-reload.sh
else
    echo "⚠️  Coloca un wallpaper como 'current.jpg' en \~/Pictures/wallpapers/"
    echo "   y ejecuta './scripts/matugen-reload.sh' después."
fi

echo ""
echo "=================================================="
echo "¡Instalación terminada!"
echo ""
echo "Reinicia y selecciona Hyprland."
echo "Para cambiar tema después: ./scripts/matugen-reload.sh"
echo "=================================================="