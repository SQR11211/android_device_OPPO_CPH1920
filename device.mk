LOCAL_PATH := device/oppo/CPH1920

PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware=mt6765 \
    ro.board.platform=mt6765 \
    ro.adb.secure=0 \
    ro.secure=0 \
    ro.debuggable=1 \
    persist.sys.usb.config=adb \
    sys.usb.configfs=1 \
    sys.usb.ffs.aio_compat=1 \
    sys.usb.controller=musb-hdrc
