#
# Copyright (C) 2024 The Evolution X Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Force this ROM to be debuggable + unsecured-ADB at boot (the same
# mechanism as the infinity/pixelos e3q products: the product
# partition loads last and wins at runtime).
WITH_ADB_INSECURE := 1
PRODUCT_PRODUCT_PROPERTIES += \
    ro.adb.secure=0 \
    ro.debuggable=1

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/samsung/e3q/device.mk)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit some common Evolution X stuff
TARGET_DISABLE_EPPE := true

PRODUCT_NAME := evolutionx_e3q
PRODUCT_DEVICE := e3q
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-S928B
PRODUCT_MANUFACTURER := Samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung
# Sign the build with the release (platform) keys. The build
# flavor stays userdebug.
PRODUCT_DEFAULT_DEV_CERTIFICATE := vendor/evolution-priv/platform

# The evo base soong kati export misses the adsprpc rc prebuilt module
# (it is in the soong graph + installed via audioadsprpcd required).
# Bypass the kati missing-required check for this product.
BUILD_BROKEN_MISSING_REQUIRED_MODULES := true
