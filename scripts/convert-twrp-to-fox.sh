#!/usr/bin/env bash
set -euo pipefail

# Converte o device tree twrpdtgen para OrangeFox R14.1
FOX_SOURCE_DIR="${1:?Uso: $0 <fox_source_dir> <device_tree_url> <device_tree_branch> <overlay_dir>}"
DEVICE_TREE_URL="${2:?Informe a URL do device tree}"
DEVICE_TREE_BRANCH="${3:-fox_14.1}"
OVERLAY_DIR="${4:?Informe o diretório de overlays}"
DEVICE_CODENAME="${DEVICE_CODENAME:-a12s}"

TARGET_DIR="$FOX_SOURCE_DIR/device/samsung/$DEVICE_CODENAME"

echo "==> Clonando device tree base: $DEVICE_TREE_URL (branch: $DEVICE_TREE_BRANCH)"
rm -rf "$TARGET_DIR"
mkdir -p "$(dirname "$TARGET_DIR")"
git clone --depth=1 -b "$DEVICE_TREE_BRANCH" "$DEVICE_TREE_URL" "$TARGET_DIR"

echo "==> Aplicando arquivos OrangeFox R14.1"
cp "$OVERLAY_DIR/fox_${DEVICE_CODENAME}.mk" "$TARGET_DIR/fox_${DEVICE_CODENAME}.mk"
cp "$OVERLAY_DIR/AndroidProducts.mk" "$TARGET_DIR/AndroidProducts.mk"
cp "$OVERLAY_DIR/vendorsetup.sh" "$TARGET_DIR/vendorsetup.sh"
cp "$OVERLAY_DIR/BoardConfig.orangefox.mk" "$TARGET_DIR/BoardConfig.orangefox.mk"
chmod +x "$TARGET_DIR/vendorsetup.sh"

# Temperatura de arquivos de init/rc do overlay (ex.: symlinks by-name, USB configfs)
if [ -d "$OVERLAY_DIR/recovery" ]; then
  cp -r "$OVERLAY_DIR/recovery/." "$TARGET_DIR/recovery/"
fi

# Inclui o overlay OrangeFox no final do BoardConfig.mk original
if [ -f "$TARGET_DIR/BoardConfig.mk" ]; then
  if ! grep -q "BoardConfig.orangefox.mk" "$TARGET_DIR/BoardConfig.mk"; then
    {
      echo ""
      echo "# --- OrangeFox R14.1 Overlay ---"
      echo "-include device/samsung/$DEVICE_CODENAME/BoardConfig.orangefox.mk"
    } >> "$TARGET_DIR/BoardConfig.mk"
  fi
else
  cp "$OVERLAY_DIR/BoardConfig.orangefox.mk" "$TARGET_DIR/BoardConfig.mk"
fi

# Ajusta referências herdadas de twrp_<codename> ou omni_<codename> se presentes
for mk in twrp_${DEVICE_CODENAME}.mk omni_${DEVICE_CODENAME}.mk; do
  if [ -f "$TARGET_DIR/$mk" ]; then
    sed -i 's/vendor\/twrp\/config\/common.mk/vendor\/fox\/config\/common.mk/g; s/vendor\/omni\/config\/common.mk/vendor\/fox\/config\/common.mk/g' "$TARGET_DIR/$mk" || true
  fi
done

echo "==> Árvore convertida com sucesso em $TARGET_DIR"
ls -la "$TARGET_DIR"
