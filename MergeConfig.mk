#T2M QSSI merge config files
ifeq ($(ENABLE_AB), true)
    # Handle Case for QSSI-Dynamic Partition
    ifeq ($(BOARD_DYNAMIC_PARTITION_ENABLE), true)
        $(call dist-for-goals,droidcore,device/t2m/common/ota_merge_configs/dynamic_partition/ab/t2m_merge_config_system_misc_info_keys)
        $(call dist-for-goals,droidcore,device/t2m/common/ota_merge_configs/dynamic_partition/ab/t2m_merge_config_other_item_list)
        $(call dist-for-goals,droidcore,device/t2m/common/ota_merge_configs/dynamic_partition/ab/t2m_merge_config_system_item_list)
    endif
endif
