# SPDX-License-Identifier: Apache-2.0
DEVICE_PATH := device/oplus/ossi

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/ramdisk_stub.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

PRODUCT_USE_DYNAMIC_PARTITIONS := true
AB_OTA_UPDATER := true

PRODUCT_BUILD_VENDOR_BOOT_IMAGE := true
PRODUCT_BUILD_BOOT_IMAGE := false
PRODUCT_BUILD_RECOVERY_IMAGE := true
PRODUCT_BUILD_INIT_BOOT_IMAGE := false
PRODUCT_BUILD_VBMETA_IMAGE := false
PRODUCT_BUILD_DEBUG_BOOT_IMAGE := false
PRODUCT_BUILD_DEBUG_VENDOR_BOOT_IMAGE := false
PRODUCT_BUILD_SYSTEM_IMAGE := false
PRODUCT_BUILD_SYSTEM_EXT_IMAGE := false
PRODUCT_BUILD_PRODUCT_IMAGE := false
PRODUCT_BUILD_VENDOR_IMAGE := false
PRODUCT_BUILD_ODM_IMAGE := false
PRODUCT_BUILD_SYSTEM_DLKM_IMAGE := false
PRODUCT_BUILD_VENDOR_DLKM_IMAGE := false
PRODUCT_BUILD_ODM_DLKM_IMAGE := false

PRODUCT_PACKAGES += \
    android.hardware.fastboot-service.example_recovery \
    android.hardware.health-service.example_recovery \
    android.hardware.boot-V1-ndk.recovery \
    android.hardware.boot@1.1.recovery \
    fastbootd \
    hwservicemanager.recovery \
    libdl_android.recovery \
    snapuserd.recovery \
    update_engine_sideload

PRODUCT_PROPERTY_OVERRIDES += \
    ro.recovery.usb.vid=18D1 \
    ro.recovery.usb.adb.pid=D001 \
    ro.recovery.usb.fastboot.pid=4EE0

PRODUCT_SHIPPING_API_LEVEL := 36
BOARD_SHIPPING_API_LEVEL := 202404

# Encryption properties
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.gatekeeper=mitee \
    ro.vendor.mtk_mitee_support=1 \
    ro.vendor.mtk_tee_gp_support=1 \
    ro.crypto.volume.filenames_mode=aes-256-cts
