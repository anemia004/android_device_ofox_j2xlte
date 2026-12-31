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

    # Build info & timezone
    export OF_MAINTAINER="anemia004"
    export FOX_VERSION="R11.1"
    export FOX_BUILD_TYPE="Unofficial"
    export OF_DEFAULT_TIMEZONE="IST-5:30"
    export OF_TARGET_DEVICES="j2xlte,j2xltedd,j3xlte,j3xnlte,SM-J210F"
    export TARGET_DEVICE_ALT="SM-J210F"

    # Display & hardware (native 16:9 0.666667x scaling — OF_SCREEN_H & OF_STATUS_H intentionally unset)
    export OF_ALLOW_DISABLE_NAVBAR=0
    export OF_USE_GREEN_LED=0

    # Keep all useful features (App Manager, zip, bash, Magisk, AromaFM)
    export FOX_ENABLE_APP_MANAGER=1
    export OF_USE_MAGISKBOOT=1
    export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
    export OF_QUICK_BACKUP_LIST="/boot;/data;/system;/efs;"

    # Cut only dead weight that doesn't apply to j2xlte
    export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
    export OF_SKIP_FBE_DECRYPTION=1
    export OF_TWRP_COMPATIBILITY_MODE=1
    export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
    export OF_NO_MIUI_PATCH_WARNING=1
    export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
    export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1
fi

add_lunch_combo omni_j2xlte-eng
