
#Disable selinux check on MINI build. liquan.zhou.t2m. 20220715
ifeq ($(TARGET_BUILD_MMITEST),true)
BOARD_KERNEL_CMDLINE += androidboot.selinux=permissive

#FP5-281. Disable ramdump on mini releases. liquan.zhou.t2m. 20230213.
T2M_DISABLE_RAMDUMP := true

endif

ifeq ($(TARGET_BUILD_VARIANT),user)
#FP5-1198. Disable ramdump on user releases for MP. liquan.zhou.t2m. 20230621.
T2M_DISABLE_RAMDUMP := true
endif
