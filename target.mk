
#+ Add property for MINI build. liquan.zhou.t2m. 20220715
ifeq ($(TARGET_BUILD_MMITEST),true)
PRODUCT_PROPERTY_OVERRIDES += dev.tct.MMITest=true
endif
#-

#TCTD. liquan.zhou.t2m. 20220803
PRODUCT_PACKAGES += tctd mm-audio-ftm
PRODUCT_PACKAGES += tct_diag_service
PRODUCT_PACKAGES += diag_client
PRODUCT_PACKAGES += ftycmd genkb
PRODUCT_PACKAGES += tdc


include device/t2m/common/sepolicy/SEPolicy_target.mk

