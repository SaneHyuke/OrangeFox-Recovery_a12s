#
# Copyright (C) 2026 The OrangeFox Recovery Project
# Configuração de Produto OrangeFox R14.1 — samsung/m12
# Derivado de https://github.com/twrpdtgen/android_device_samsung_m12.git
#

# Herda configuração base
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/base.mk)

# Herda árvore do dispositivo gerada pelo twrpdtgen
$(call inherit-product, device/samsung/m12/device.mk)

# Herda configurações comuns do OrangeFox / TWRP conforme disponibilidade no manifest
$(call inherit-product-if-exists, vendor/fox/config/common.mk)
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)

# Identificação do Produto
PRODUCT_DEVICE := m12
PRODUCT_NAME := fox_m12
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-M127F
PRODUCT_MANUFACTURER := samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung

# Flags de compatibilidade OrangeFox R14.1
PRODUCT_PROPERTY_OVERRIDES += \
    ro.orangefox.version=R14.1 \
    ro.orangefox.maintainer=SaneHyuke
