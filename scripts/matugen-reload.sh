#!/bin/bash
# =============================================
# Matugen Reload - Versión Final para Arch
# =============================================

echo "=== Recargando tema con Matugen ==="

WALLPAPER="$HOME/Pictures/wallpapers/current.jpg"
CONFIG="$HOME/.config/matugen/config.toml"

# Verificaciones
if [ ! -f "$WALLPAPER" ]; then
    echo "❌ No se encontró el wallpaper:"
    echo "   $WALLPAPER"
    echo "   Colócalo allí y vuelve a ejecutar este script."
    exit 1
fi

if [ ! -f "$CONFIG" ]; then
    echo "❌ No se encontró config.toml en \~/.config/matugen/"
    exit 1
fi

echo "→ Generando colores desde: $(basename "$WALLPAPER")"

# Comando principal de Matugen
matugen image "$WALLPAPER" --config "$CONFIG"

echo "✓ Matugen completado"

# Recargas
hyprctl reload

if pgrep -x quickshell >/dev/null; then
    pkill -SIGUSR1 quickshell 2>/dev/null || true
fi

if command -v swaync-client >/dev/null; then
    swaync-client -rs
fi

echo "✅ Tema aplicado correctamente."