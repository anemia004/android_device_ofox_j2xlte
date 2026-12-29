export ALLOW_MISSING_DEPENDENCIES=true
export LC_ALL="C"

# OrangeFox Identity & Target
export FOX_BUILD_DEVICE="j2xlte"
export OF_MAINTAINER="anemia004"
export FOX_BUILD_TYPE="Unofficial"
export OF_TARGET_DEVICES="j2xlte,j2xltedd,j3xlte,j3xnlte"

# Compression & Size Trimming (keeps recovery.img under 20 MB)
export OF_USE_LZMA_COMPRESSION=1
export FOX_USE_LZMA_COMPRESSION=1
export FOX_DELETE_AROMAFM=1
export FOX_DELETE_INITD_ADDON=1
export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1

# Display & Non-Treble Legacy Samsung Config
export OF_SCREEN_H=1280
export OF_STATUS_H=60
export OF_STATUS_INDENT_LEFT=16
export OF_STATUS_INDENT_RIGHT=16
export OF_CLOCK_POS=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_USE_TWRP_RECOVERY_IMAGE_BUILDER=1
export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1
export OF_QUICK_BACKUP_LIST="/boot;/system;/data;/efs;"
export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1
