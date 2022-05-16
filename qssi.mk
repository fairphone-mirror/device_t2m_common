

#### sepolicy in /system_ext
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
	device/t2m/common/sepolicy/public

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
	device/t2m/common/sepolicy/private


#### sepolicy in /product
PRODUCT_PUBLIC_SEPOLICY_DIRS += \
	device/t2m/common/sepolicy/product/public

PRODUCT_PRIVATE_POLICY += \
	device/t2m/common/sepolicy/product/private


#### sepolicy in /vendor
BOARD_SEPOLICY_DIRS += \
	device/t2m/common/sepolicy/product/vendor
