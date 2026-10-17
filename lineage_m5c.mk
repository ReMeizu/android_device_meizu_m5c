#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0

# Launch API level 23 (Marshmallow): with no level set, Android 13 OMXStore
# drops the MTK OMX components with codec roles.
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_m.mk)

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from m5c device
$(call inherit-product, device/meizu/m5c/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# IMS service (com.mediatek.ims), built for the Marshmallow vendor
# (IMS_VENDOR_GEN in BoardConfig.mk). device/meizu/common/ims must be a real
# directory: soong's finder skips symlinked directories.
ifeq ($(wildcard device/meizu/common/ims/ims.mk),)
  $(error m5c: device/meizu/common/ims is missing; sync device/meizu/common)
endif
ifneq ($(shell readlink -f device/meizu/common/ims),$(shell readlink -f .)/device/meizu/common/ims)
  $(error m5c: device/meizu/common/ims is or sits under a symlink; soong's finder skips symlinked directories, so MtkImsService would silently vanish. Use a real clone)
endif
# Without the Marshmallow variant the IMS requests would be numbered for
# Nougat, which means different requests on this rild-ims.
ifeq ($(wildcard device/meizu/common/ims/src-m/com/mediatek/ims/VendorGen.java),)
  $(error m5c: device/meizu/common/ims has no src-m (Marshmallow vendor); update device/meizu/common)
endif
$(call inherit-product, device/meizu/common/ims/ims.mk)

PRODUCT_NAME := lineage_m5c
PRODUCT_DEVICE := m5c
PRODUCT_BRAND := Meizu
PRODUCT_MANUFACTURER := Meizu
PRODUCT_MODEL := M5c

PRODUCT_GMS_CLIENTID_BASE := android-meizu

# 720x1280 panel -> 720p boot animation.
TARGET_BOOT_ANIMATION_RES := 720

# Device and product names in the generated build properties (the stock
# identity strings the blobs read, ro.mediatek.* / ro.product.flyme.model,
# are in vendor.prop).
PRODUCT_BUILD_PROP_OVERRIDES += \
    TARGET_DEVICE=m5c \
    PRODUCT_NAME=m5c
