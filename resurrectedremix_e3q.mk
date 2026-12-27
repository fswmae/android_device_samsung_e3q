#
# Copyright (C) 2026 The e3q project
#
# SPDX-License-Identifier: Apache-2.0
#

# RR maintainer (version.mk reads it before the vendor/rr inherit).
RR_MAINTAINER := fswmae

# Force this ROM to be debuggable + unsecured-ADB at boot (the same
# mechanism as the infinity/pixelos/evo e3q products: the product
# partition loads last and wins at runtime).
WITH_ADB_INSECURE := 1
PRODUCT_PRODUCT_PROPERTIES += \
    ro.adb.secure=0 \
    ro.debuggable=1

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/samsung/e3q/device.mk)
$(call inherit-product, vendor/rr/config/common_full_phone.mk)

TARGET_DISABLE_EPPE := true

PRODUCT_NAME := resurrectedremix_e3q
PRODUCT_DEVICE := e3q
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-S928B
PRODUCT_MANUFACTURER := Samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung
# Sign the build with the release (platform) keys. The build
# flavor stays userdebug. The recipe copies the cert set to
# vendor/rr-priv (rrfix.py).
PRODUCT_DEFAULT_DEV_CERTIFICATE := vendor/rr-priv/platform
