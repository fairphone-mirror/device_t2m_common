
#+ Add property for MINI build. liquan.zhou.t2m. 20220715
ifeq ($(TARGET_BUILD_MMITEST),true)
PRODUCT_PROPERTY_OVERRIDES += dev.tct.MMITest=true
endif
#-

# Modify Begin by shaopan.tang 2023-11-28 FP5U-38 remove rmmet as it will block cetificate test or data call service
# please use hidden code *#*#2325#*#* to enable rmnet
#+set default usb config(9091), liquan.zhou.t2m, 20230209.
ifneq ($(TARGET_BUILD_VARIANT),user)
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.usb.config=diag,serial_cdev,serial_cdev_nmea,adb
endif
#-set default usb config(9091), liquan.zhou.t2m, 20230209.
# Modify End by shaopan.tang

ifeq ($(TARGET_BUILD_VARIANT),user)
#FP5U-524. disable subsystem ramdump. liquan.zhou.t2m. 20240514
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.ssr.restart_level=ALL_ENABLE
endif

#TCTD. liquan.zhou.t2m. 20220803
PRODUCT_PACKAGES += tctd mm-audio-ftm
PRODUCT_PACKAGES += tct_diag_service
PRODUCT_PACKAGES += diag_client
PRODUCT_PACKAGES += ftycmd genkb
PRODUCT_PACKAGES += tdc
PRODUCT_PACKAGES += trace_util

# FP5-787. Define screen density. The UI size of Recovery depends on it. liquan.zhou.t2m. 20230110
TARGET_SCREEN_DENSITY := xxxhdpi

# FP5-787. The text of the guidance message is not completely in Recovery mode. liquan.zhou.t2m. 20230110
TARGET_RECOVERY_UI_MARGIN_HEIGHT := 100

ifeq ($(TARGET_BUILD_MMITEST),true)
PRODUCT_PACKAGES += Robust \
     robustd \
     memtester \
     libwifi_robust_jni \
     libwifitestmodejni \
     TctWlanTestMode
endif


include device/t2m/common/sepolicy/SEPolicy_target.mk
include vendor/fingerprint/focaltech/sepolicy.mk

