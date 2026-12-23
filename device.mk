#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# API levels
PRODUCT_SHIPPING_API_LEVEL := 28

# Health
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-impl.recovery \
    android.hardware.health@2.1-service

# Overlays
PRODUCT_ENFORCE_RRO_TARGETS := *

# Product characteristics
PRODUCT_CHARACTERISTICS := watch

# Rootdir
PRODUCT_PACKAGES += \
    log_to_csv.sh \
    loading.sh \
    para.sh \
    total.sh \

PRODUCT_PACKAGES += \
    fstab.enableswap \
    fstab.uws6152_1h10_go \
    init.common.rc \
    init.ram.rc \
    init.storage.rc \
    init.uws6152_1h10_go.rc \
    init.uws6152_1h10_go.usb.rc \
    init.rc \
    init.recovery.uws6152_1h10_go.rc \
    ueventd.rc \
    ueventd.uws6152_1h10_go.rc \

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit the proprietary files
$(call inherit-product, vendor/sprd/uws6152_1h10_go/uws6152_1h10_go-vendor.mk)
