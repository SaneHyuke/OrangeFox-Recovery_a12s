#!/usr/bin/env bash
set -euo pipefail

# Converte o device tree twrpdtgen (a12s) para OrangeFox R17.0
FOX_SOURCE_DIR="${1:?Uso: $0 <fox_source_dir> <device_tree_url> <device_tree_branch> <overlay_dir>}"
DEVICE_TREE_URL="${2:?Informe a URL do device tree}"
DEVICE_TREE_BRANCH="${3:-a12snsxx-user-13-TP1A.220624.014-A127FXXSBDWL4-release-keys}"
OVERLAY_DIR="${4:?Informe o diretório de overlays}"

TARGET_DIR="$FOX_SOURCE_DIR/device/samsung/a12s"

echo "==> Clonando device tree base: $DEVICE_TREE_URL (branch: $DEVICE_TREE_BRANCH)"
rm -rf "$TARGET_DIR"
mkdir -p "$(dirname "$TARGET_DIR")"
git clone --depth=1 -b "$DEVICE_TREE_BRANCH" "$DEVICE_TREE_URL" "$TARGET_DIR"

echo "==> Aplicando arquivos OrangeFox R17.0"
cp "$OVERLAY_DIR/fox_a12s.mk" "$TARGET_DIR/fox_a12s.mk"
cp "$OVERLAY_DIR/AndroidProducts.mk" "$TARGET_DIR/AndroidProducts.mk"
cp "$OVERLAY_DIR/vendorsetup.sh" "$TARGET_DIR/vendorsetup.sh"
cp "$OVERLAY_DIR/BoardConfig.orangefox.mk" "$TARGET_DIR/BoardConfig.orangefox.mk"
chmod +x "$TARGET_DIR/vendorsetup.sh"

# Inclui o overlay OrangeFox no final do BoardConfig.mk original
if [ -f "$TARGET_DIR/BoardConfig.mk" ]; then
  if ! grep -q "BoardConfig.orangefox.mk" "$TARGET_DIR/BoardConfig.mk"; then
    {
      echo ""
      echo "# --- OrangeFox R17.0 Overlay ---"
      echo "-include device/samsung/a12s/BoardConfig.orangefox.mk"
    } >> "$TARGET_DIR/BoardConfig.mk"
  fi
else
  cp "$OVERLAY_DIR/BoardConfig.orangefox.mk" "$TARGET_DIR/BoardConfig.mk"
fi

# Ajusta referências herdadas de twrp_a12s ou omni_a12s se presentes
if [ -f "$TARGET_DIR/twrp_a12s.mk" ]; then
  sed -i 's/vendor\/twrp\/config\/common.mk/vendor\/fox\/config\/common.mk/g' "$TARGET_DIR/twrp_a12s.mk" || true
fi
if [ -f "$TARGET_DIR/omni_a12s.mk" ]; then
  sed -i 's/vendor\/omni\/config\/common.mk/vendor\/fox\/config\/common.mk/g' "$TARGET_DIR/omni_a12s.mk" || true
fi

echo "==> Árvore convertida com sucesso em $TARGET_DIR"
ls -la "$TARGET_DIR"
