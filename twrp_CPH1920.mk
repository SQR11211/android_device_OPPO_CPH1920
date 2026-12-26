# Inherit from common AOSP config
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Inherit TWRP/OrangeFox common config
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit device config
$(call inherit-product, device/oppo/CPH1920/device.mk)

PRODUCT_DEVICE := CPH1920
PRODUCT_NAME := twrp_CPH1920
PRODUCT_BRAND := OPPO
PRODUCT_MODEL := CPH1920
PRODUCT_MANUFACTURER := OPPO

PRODUCT_GMS_CLIENTID_BASE := android-oppo
