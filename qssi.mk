
#mfg_util, liquan.zhou.t2m,
PRODUCT_PACKAGES += mfg_util
PRODUCT_PACKAGES += mfg_utild

DEVICE_PACKAGE_OVERLAYS += device/t2m/common/overlay


include device/t2m/common/sepolicy/SEPolicy_qssi.mk

# Dex props
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    dalvik.vm.restore-dex2oat-threads=2 \
    dalvik.vm.restore-dex2oat-cpu-set=0,1 \
    dalvik.vm.background-dex2oat-threads=2 \
    dalvik.vm.background-dex2oat-cpu-set=0,1 \
    dalvik.vm.dex2oat-threads=2 \
    dalvik.vm.dex2oat-cpu-set=0,1

