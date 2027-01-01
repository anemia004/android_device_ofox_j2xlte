#
# OrangeFox Recovery R11.1 build configuration for Samsung Galaxy J2 2016 (j2xlte / SM-J210F)
#

FDEVICE="j2xlte"

if [ "$1" = "$FDEVICE" ] || [ "$FOX_BUILD_DEVICE" = "$FDEVICE" ] || [ -z "$FOX_BUILD_DEVICE" ]; then
    # Required by OrangeFox.sh to build recovery.img + flashable .zip
    export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1
    export FOX_R11=1

    # Maintainer & build metadata
    export OF_MAINTAINER="anemia004"
    export FOX_VERSION="R11.1"
    export FOX_BUILD_TYPE="Unofficial"
    export OF_DEFAULT_TIMEZONE="IST-5:30"
    export TW_DEFAULT_LANGUAGE="en"

    # Partition paths (Spreadtrum SC8830 / j2xlte)
    export FOX_RECOVERY_INSTALL_PARTITION="/dev/block/mmcblk0p21"
    export FOX_RECOVERY_BOOT_PARTITION="/dev/block/platform/sdio_emmc/by-name/BOOT"
    export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/platform/sdio_emmc/by-name/SYSTEM"

    # 16:9 screen scaling (720x1280 panel mapped from 1080x1920 theme canvas)
    export OF_SCREEN_H=1920
    export OF_STATUS_H=80
    export OF_STATUS_INDENT_LEFT=48
    export OF_STATUS_INDENT_RIGHT=48
    export OF_HIDE_NOTCH=1
    export OF_ALLOW_DISABLE_NAVBAR=0
    export OF_USE_GREEN_LED=0

    # Disable App Manager (prebuilt /sbin/aapt in fox_9.0 is 64-bit ELF; j2xlte is 32-bit ARM)
    export FOX_ENABLE_APP_MANAGER=0
    export FOX_REMOVE_AAPT=1

    # Recovery tools & features (fits cleanly under 20 MB with aapt removed)
    export FOX_DELETE_AROMAFM=0
    export FOX_USE_BASH_SHELL=1
    export FOX_ASH_IS_BASH=1
    export FOX_USE_TAR_BINARY=1
    export FOX_USE_ZIP_BINARY=1
    export FOX_USE_SED_BINARY=1
    export FOX_USE_XZ_UTILS=1
    export FOX_REPLACE_BUSYBOX_PS=1
    export FOX_USE_NANO_EDITOR=1
    export OF_FLASHLIGHT_ENABLE=1
    export OF_FL_PATH1="/sys/class/leds/movie"
    export FOX_ADVANCED_SECURITY=1

    # Magiskboot & legacy Samsung/Android 7-9 compatibility
    export OF_USE_MAGISKBOOT=1
    export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
    export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
    export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
    export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
    export OF_TWRP_COMPATIBILITY_MODE=1
    export OF_PATCH_AVB20=0
    export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1
    export OF_QUICK_BACKUP_LIST="/boot;/data;/system;"
fi

add_lunch_combo omni_j2xlte-eng
add_lunch_combo omni_j2xlte-userdebug
