
#Disable selinux check on MINI build. liquan.zhou.t2m. 20220715
ifeq ($(TARGET_BUILD_MMITEST),true)
BOARD_KERNEL_CMDLINE += androidboot.selinux=permissive
endif


