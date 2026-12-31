# OrangeFox R11.1 for Samsung Galaxy J2 2016 (`j2xlte` / `SM-J210F`)

Unofficial **OrangeFox R11.1** (`fox_9.0`) recovery and device configuration for the Samsung Galaxy J2 2016 (`SM-J210F`), maintained by **anemia004**.

## Highlights
* Based on **OrangeFox R11.1** (`fox_9.0`) with the default **Dark / AMOLED** theme (`720x1280`).
* Retains core TWRP features: Wipe, Format Data, partition repair/change, Mount, Nandroid backup/restore, Install Image, ADB Sideload, and Terminal.
* Extras included: built-in **File Manager**, **App Manager**, **Magisk Manager**, and quick backup presets (`/boot`, `/data`, `/system`, `/efs`).
* Working **ADB** and **MTP** out of the box.
* Improved touch responsiveness and single-touch input (`TW_IGNORE_MAJOR_AXIS_0`).
* Working **AMOLED screen blanking** and Power button sleep/wake.
* Trimmed unused components (extra languages, AromaFM, NTFS-3G, `lpdump`, MIUI/Treble/FBE flags) to fit under the **20 MB** (`20971520` bytes) `mmcblk0p21` limit.
* Works independently of the installed OS — compatible with **Stock Samsung ROM**, **LineageOS**, **Viper OS**, and other custom ROMs.

## Known Issues
* **USB Mass Storage (UMS)** does not work (MTP and ADB work normally).
* **Samsung Stock `/data` encryption** is not supported (requires **Wipe → Format Data** on encrypted Stock ROMs).
* **English only** (extra UI languages trimmed for partition size).

---

## Flashing Instructions

### Method 1: From an Existing Custom Recovery (`.zip` / `.img`)
1. Download the `OrangeFox-*.zip` (recommended) or `.img` file and copy it to your phone's internal storage or SD card.
2. Boot into your current TWRP recovery (**Volume Up + Home + Power**).
3. If flashing the **`.zip`**: tap **Install**, select `OrangeFox-*.zip`, and swipe to flash (it will reboot into OrangeFox automatically).
4. If flashing the **`.img`**: tap **Install → Install Image**, select the `.img` file, choose the **Recovery** partition, swipe to confirm, and go to **Reboot → Recovery**.

### Method 2: Via Odin on PC (`.tar` / `.tar.md5`)
1. If you are on Stock ROM, enable **OEM Unlock** under **Settings → Developer Options**.
2. Power off the phone completely, then boot into **Download Mode** by holding **Volume Down + Home + Power** and pressing **Volume Up** to confirm.
3. Open **Odin** on your PC and connect the phone via USB (wait for the `Added!!` log and COM port box).
4. Click the **AP** slot and select the downloaded `.tar` or `.tar.md5` file.
5. Go to the **Options** tab in Odin and **uncheck Auto Reboot**.
6. Click **Start** and wait until Odin shows **`PASS!`**.
7. Disconnect the USB cable. Hold **Volume Down + Power** to force a reboot, and the instant the screen turns black, immediately switch to holding **Volume Up + Home + Power** until OrangeFox appears.
   > **Note (Stock ROM):** Do not let Stock ROM boot before entering OrangeFox for the first time, or it will overwrite it with stock recovery.

---

## Credits
* **[@anemia004](https://github.com/anemia004)** — OrangeFox R11.1 device tree, CI build & release pipeline, size trimming, and `j2xlte` fixes
* **[@NullCode](https://github.com/NullCode1337)** — Original `j2xlte` TWRP reference ([android_device_twrp_j2xlte](https://github.com/NullCode1337/android_device_twrp_j2xlte))


## License
Licensed under the **GNU General Public License v3.0 (GPL-3.0)**. See the `LICENSE` file for details.
