#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from uws6152_1h10_go device
$(call inherit-product, device/sprd/uws6152_1h10_go/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_DEVICE := uws6152_1h10_go
PRODUCT_NAME := lineage_uws6152_1h10_go
PRODUCT_BRAND := XinTaiQi
PRODUCT_MODEL := XTQ_Watch
PRODUCT_MANUFACTURER := sprd

PRODUCT_GMS_CLIENTID_BASE := android-sprd

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="uws6152_1h10_gofu_project-user 9 PPR1.180610.011 03120 dev-keys" \
    BuildFingerprint=XinTaiQi/uws6152_1h10_gofu_project/uws6152_1h10_go:9/PPR1.180610.011/02305:user/dev-keys
