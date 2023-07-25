
#Disable selinux check on MINI build. liquan.zhou.t2m. 20220715
ifeq ($(TARGET_BUILD_MMITEST),true)
BOARD_KERNEL_CMDLINE += androidboot.selinux=permissive

#FP5-281. Disable ramdump on mini releases. liquan.zhou.t2m. 20230213.
T2M_DISABLE_RAMDUMP := true

endif


