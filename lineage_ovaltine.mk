#
# Copyright (C) 2021-2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
TARGET_SUPPORTS_OMX_SERVICE := false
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
    BuildDesc="qssi-user 15 AP3A.240617.008 1739112128374 release-keys" \
    BuildFingerprint=OnePlus/CPH2417/OP5552L1:13/SKQ1.221119.001/S.1c7164e-38952_3dec:user/release-keys \
    DeviceName=OP5552L1 \
    DeviceProduct=CPH2417 \
    SystemName=OP5552L1 \
    SystemDevice=CPH2417
