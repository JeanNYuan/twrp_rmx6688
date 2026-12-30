# SPDX-License-Identifier: Apache-2.0
DEVICE_PATH := device/oplus/ossi

$(call inherit-product, $(DEVICE_PATH)/device.mk)

PRODUCT_DEVICE := ossi
PRODUCT_NAME := twrp_ossi
PRODUCT_BRAND := realme
PRODUCT_MODEL := RMX6688
PRODUCT_MANUFACTURER := realme
PRODUCT_RELEASE_NAME := RMX6688
TARGET_OTA_ASSERT_DEVICE := RMX6688
