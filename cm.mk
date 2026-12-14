$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/nokia/arrow/device.mk)
$(call inherit-product, vendor/cm/config/common_mini_phone.mk)

PRODUCT_NAME := cm_arrow
PRODUCT_DEVICE := arrow
PRODUCT_BRAND := Nokia
PRODUCT_MODEL := Lumia 820
PRODUCT_MANUFACTURER := Nokia
PRODUCT_RELEASE_NAME := Lumia 820

TARGET_SCREEN_WIDTH := 480
TARGET_SCREEN_HEIGHT := 800
