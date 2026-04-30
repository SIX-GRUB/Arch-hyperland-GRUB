#!/bin/bash
# =============================================
# Install Fonts Script
# =============================================

echo "=== Instalando fuentes ==="

FONT_DIR="$HOME/.local/share/fonts"

mkdir -p "$FONT_DIR/JetBrainsMono"
mkdir -p "$FONT_DIR"

# Copiar fuentes desde el repo
cp -r ../config/fonts/JetBrainsMono/* "$FONT_DIR/JetBrainsMono/" 2>/dev/null || true
cp ../config/fonts/iosevka-nerd-font.ttf "$FONT_DIR/" 2>/dev/null || true

# Actualizar cache de fuentes
fc-cache -fv

echo "✓ Fuentes instaladas correctamente"