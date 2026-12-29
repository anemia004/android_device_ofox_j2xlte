LOCAL_PATH := $(call my-dir)

$(INSTALLED_BOOTIMAGE_TARGET): $(MKBOOTIMG) $(INTERNAL_BOOTIMAGE_FILES)
	$(call pretty,"Target boot image: $@")
	$(hide) $(MKBOOTIMG) $(INTERNAL_BOOTIMAGE_ARGS) $(BOARD_MKBOOTIMG_ARGS) --output $@
	@echo -e ${CL_CYN}"Made boot image: $@"${CL_RST}

$(INSTALLED_RECOVERYIMAGE_TARGET): $(MKBOOTIMG) $(recovery_ramdisk) $(recovery_kernel) $(TARGET_PREBUILT_DTB)
	@echo -e ${CL_CYN}"----- Making recovery image ------"${CL_RST}
	$(hide) $(MKBOOTIMG) $(INTERNAL_RECOVERYIMAGE_ARGS) $(BOARD_MKBOOTIMG_ARGS) --output $@
	@echo -e ${CL_GRN}"----- Lying about SEAndroid state to Samsung bootloader ------"${CL_RST}
	$(hide) printf "SEANDROIDENFORCE" >> $@
	$(hide) IMG_SIZE=$$(stat -c%s $@); echo "Recovery image size: $$IMG_SIZE / $(BOARD_RECOVERYIMAGE_PARTITION_SIZE) bytes"; if [ -n "$(BOARD_RECOVERYIMAGE_PARTITION_SIZE)" ]; then test $$IMG_SIZE -le $(BOARD_RECOVERYIMAGE_PARTITION_SIZE); fi
	@echo -e ${CL_CYN}"Made recovery image: $@"${CL_RST}
