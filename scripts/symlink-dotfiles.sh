#!/bin/bash
# =============================================
# Symlink Dotfiles - Arch Hyprland Rice
# =============================================

echo "=== Creando enlaces simbólicos de configuración ==="

CONFIG_DIR="$HOME/.config"
SCRIPT_DIR="\( (cd " \)(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$CONFIG_DIR"

# ==================== Hyprland ====================
echo "→ Enlazando Hyprland..."
ln -sf "$SCRIPT_DIR/../config/sessions/hyprland" "$CONFIG_DIR/hypr"

# ==================== Programas ====================
echo "→ Enlazando programas..."

ln -sf "$SCRIPT_DIR/../config/programs/kitty" "$CONFIG_DIR/kitty"
ln -sf "$SCRIPT_DIR/../config/programs/rofi" "$CONFIG_DIR/rofi"
ln -sf "$SCRIPT_DIR/../config/programs/cava" "$CONFIG_DIR/cava"

# Neovim
mkdir -p "$CONFIG_DIR/nvim"
ln -sf "$SCRIPT_DIR/../config/programs/neovim/nvim/"* "$CONFIG_DIR/nvim/" 2>/dev/null || true

# Matugen (config + toda la carpeta templates)
echo "→ Enlazando Matugen..."
mkdir -p "$CONFIG_DIR/matugen"
ln -sf "$SCRIPT_DIR/../config/programs/matugen/config.toml" "$CONFIG_DIR/matugen/config.toml"
ln -sf "$SCRIPT_DIR/../config/programs/matugen/templates" "$CONFIG_DIR/matugen/templates"

# Swaync (si existe)
if [ -d "$SCRIPT_DIR/../config/swaync" ]; then
    ln -sf "$SCRIPT_DIR/../config/swaync" "$CONFIG_DIR/swaync"
fi

# ==================== Permisos de ejecución ====================
echo "→ Dando permisos de ejecución a scripts..."
chmod +x "$CONFIG_DIR/hypr/scripts/"*.sh 2>/dev/null || true
chmod +x "$CONFIG_DIR/hypr/scripts/quickshell/"**/*.sh 2>/dev/null || true
chmod +x "$CONFIG_DIR/hypr/scripts/quickshell/"**/*.py 2>/dev/null || true

echo "✓ Enlaces simbólicos creados correctamente"
echo "   • Hyprland"
echo "   • Kitty, Rofi, Cava, Neovim"
echo "   • Matugen (config + templates)"
echo ""