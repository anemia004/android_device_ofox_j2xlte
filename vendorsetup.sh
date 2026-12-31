# OrangeFox R11.1 (fox_9.0) build vars for Samsung Galaxy J2 2016 (j2xlte / SM-J210F)

export ALLOW_MISSING_DEPENDENCIES=true
export LC_ALL="C"
export TW_DEFAULT_LANGUAGE="en"

# Maintainer & build metadata
export OF_MAINTAINER="anemia004"
export FOX_BUILD_TYPE="Unofficial"

# Display & hardware (720x1280, no notch, physical nav keys)
export OF_SCREEN_H=1280
export OF_ALLOW_DISABLE_NAVBAR=0
export OF_USE_GREEN_LED=0

# Core OrangeFox / Samsung j2xlte settings
export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1
export OF_USE_MAGISKBOOT=1
export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
export OF_TWRP_COMPATIBILITY_MODE=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_NO_MIUI_PATCH_WARNING=1
export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
export OF_VANILLA_BUILD=1
export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1
export OF_QUICK_BACKUP_LIST="/boot;/data;/system;/efs;"

# Trim heavy optional binaries to fit under 20 MB (20971520 bytes)
export FOX_ENABLE_APP_MANAGER=0
export FOX_REMOVE_AAPT=1
export FOX_REMOVE_BASH=1
export FOX_USE_BASH_SHELL=0
export FOX_ASH_IS_BASH=0
export FOX_REMOVE_ZIP_BINARY=1
export FOX_DELETE_AROMAFM=1
export FOX_USE_NANO_EDITOR=0
export FOX_USE_TAR_BINARY=0
export FOX_USE_SED_BINARY=0
export FOX_USE_XZ_UTILS=0

add_lunch_combo omni_j2xlte-eng
