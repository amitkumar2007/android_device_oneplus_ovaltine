#
# Copyright (C) 2021-2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from ovaltine device
$(call inherit-product, device/oneplus/ovaltine/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_ovaltine
PRODUCT_DEVICE := ovaltine
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := CPH2417

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

UPDATER_URI ?= https://gitlab.com/lordsheapshyt/lineage/-/raw/master/ota/ovaltine.json
PRODUCT_SYSTEM_PROPERTIES += \
    lineage.updater.uri=$(UPDATER_URI)

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi-user 14 UKQ1.230924.001 1733893446584 release-keys" \
    BuildFingerprint=OnePlus/CPH2417/OP5552L1:13/SKQ1.221119.001/S.1b719a4-88ff-603b8:user/release-keys \
    DeviceName=OnePlus10T \
    DeviceProduct=OnePlus10T \
    SystemName=CPH2417 \
    SystemDevice=OP5552L1
