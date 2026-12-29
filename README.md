# TWRP Device Tree for Samsung Galaxy J2 2016 (`j2xlte` / `SM-J210F`)

Device configuration for building **TWRP 3.7 (`twrp-9.0`)** for the Samsung Galaxy J2 2016 (`SM-J210F`, Spreadtrum SC8830), maintained by **anemia004**.

Based on the original [NullCode1337/TWRP_tree_j2xlte](https://github.com/NullCode1337/TWRP_tree_j2xlte) device tree and updated with fixes for modern TWRP 3.7 builds.

## What's Fixed & Improved
* **TWRP 3.7 (`twrp-9.0`) support** with an updated `3.10.100` kernel.
* **ADB working out of the box:** Enabled FunctionFS (`/dev/usb-ffs/adb`) and `sys.usb.ffs.aio_compat=1` in `init.recovery.usb.rc` to resolve the `adb offline` state on 3.10 kernels.
* **Single-touch fixed:** Added `TW_IGNORE_MAJOR_AXIS_0 := true` for `sec_touchscreen` and blacklisted `accelerometer_sensor` input noise.
* **Real AMOLED screen blanking:** Removed `TW_NO_SCREEN_BLANK` so the Power button and idle timeout turn the display completely off and wake cleanly.
* **Automated GitHub Actions releases:** Commits containing `:release` automatically build and publish `.img`, `.tar`, and `.tar.md5` (Odin) packages.

## Compatibility
Works independently of the installed OS—tested with **LineageOS 16.0**, **Viper OS (Android 7.1.2)**, and **Stock Samsung ROM**.

## Known Issues
* USB Mass Storage (UMS) does not work (MTP and ADB work).
* Samsung Stock `/data` encryption is not supported (requires **Format Data** on encrypted Stock ROMs).

---

## Flashing Instructions

### From an Existing TWRP
1. Copy the `.img` file to your device.
2. Go to **Install → Install Image → select `.img` → Recovery** and swipe to flash.
3. Go to **Reboot → Recovery**.

### Via Odin (Stock ROM / Download Mode)
1. Boot into Download Mode (**Volume Down + Home + Power**).
2. Load the `.tar` or `.tar.md5` file into the **AP** slot in Odin.
3. Uncheck **Auto Reboot**, click **Start**, and immediately hold **Volume Up + Home + Power** to boot straight into TWRP (prevents Stock ROM from overwriting recovery).

### Via Rooted ADB (`dd`)
```bash
adb root
adb push recovery.img /data/local/tmp/recovery.img
adb shell dd if=/data/local/tmp/recovery.img of=/dev/block/mmcblk0p21 bs=4096
adb shell sync
adb shell rm /data/local/tmp/recovery.img
adb reboot recovery
