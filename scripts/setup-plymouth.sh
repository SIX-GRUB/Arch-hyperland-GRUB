#!/bin/bash
# =============================================
# Setup Plymouth Theme
# =============================================

echo "=== Configurando tema Plymouth ==="

THEME_NAME="simple"
PLYMOUTH_DIR="/usr/share/plymouth/themes/$THEME_NAME"

sudo mkdir -p "$PLYMOUTH_DIR"

# Copiar el tema completo
sudo cp -r ../system/plymouth/simple/* "$PLYMOUTH_DIR/"

# Instalar el tema
sudo plymouth-set-default-theme -R "$THEME_NAME"

echo "✓ Tema Plymouth instalado y configurado"
echo "   Reinicia para ver el nuevo splash screen"