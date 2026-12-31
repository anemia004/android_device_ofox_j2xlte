#
# OrangeFox R11.1 (fox_9.0) build vars for Samsung Galaxy J2 2016 (j2xlte / SM-J210F)
#

FDEVICE="j2xlte"

fox_get_target_device() {
    local chkdev=$(echo "$BASH_SOURCE" | grep -w $FDEVICE)
    if [ -n "$chkdev" ]; then
        FOX_BUILD_DEVICE="$FDEVICE"
    else
        chkdev=$(set | grep BASH_ARGV | grep -w $FDEVICE)
        [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
    fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
    fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
    export TW_DEFAULT_LANGUAGE="en"
    export LC_ALL="C"
    export ALLOW_MISSING_DEPENDENCIES=true
    export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1

    # Build info
    export OF_MAINTAINER="anemia004"
    export FOX_VERSION="R11.1"
    export FOX_BUILD_TYPE="Unofficial"
    export OF_TARGET_DEVICES="j2xlte,j2xltedd,j3xlte,j3xnlte,SM-J210F"
    export TARGET_DEVICE_ALT="SM-J210F"

    # Display & hardware (720x1280 HD Super AMOLED, no notch, physical nav keys)
    export OF_SCREEN_H=1280
    export OF_STATUS_H=48
    export OF_ALLOW_DISABLE_NAVBAR=0
    export OF_USE_GREEN_LED=0

    # Core OrangeFox / Samsung j2xlte settings
    export OF_USE_MAGISKBOOT=1
    export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
    export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
    export OF_SKIP_FBE_DECRYPTION=1
    export OF_TWRP_COMPATIBILITY_MODE=1
    export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
    export OF_NO_MIUI_PATCH_WARNING=1
    export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
    export OF_VANILLA_BUILD=1
    export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1
    export OF_QUICK_BACKUP_LIST="/boot;/data;/system;/efs;"

    # Trim heavy optional binaries to fit under 20 MB (20971520 bytes)
    # export FOX_ENABLE_APP_MANAGER=1   # disabled (bundles aapt)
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

    # Fallback ONLY if recovery.img still exceeds 20 MB after pigz -11:
    # export FOX_DRASTIC_SIZE_REDUCTION=1
fi

add_lunch_combo omni_j2xlte-eng
