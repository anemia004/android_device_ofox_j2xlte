# TWRP 3.7 for Samsung Galaxy J2 2016 (`j2xlte` / `SM-J210F`)

Custom **TWRP 3.7** recovery and device configuration for the Samsung Galaxy J2 2016 (`SM-J210F`), maintained by **anemia004**.

Based on the original [NullCode1337/TWRP_tree_j2xlte](https://github.com/NullCode1337/TWRP_tree_j2xlte) device tree and updated for modern TWRP 3.7 builds.

## Highlights
* Updated to **TWRP 3.7** (`twrp-9.0`).
* Working **ADB** and **MTP** out of the box.
* Improved touch responsiveness and single-touch input.
* Working **AMOLED screen blanking** and Power button sleep/wake.
* Works independently of the installed OS — compatible with **Stock Samsung ROM**, **LineageOS**, **Viper OS**, and other custom ROMs.

## Known Issues
* **USB Mass Storage (UMS)** does not work (MTP and ADB work normally).
* **Samsung Stock `/data` encryption** is not supported (requires **Wipe → Format Data** on encrypted Stock ROMs).

---

## Flashing Instructions

### Method 1: From an Existing Custom Recovery (`.img`)
1. Download the `.img` file and copy it to your phone's internal storage or SD card.
2. Boot into your current TWRP recovery (**Volume Up + Home + Power**).
3. Tap **Install**, then tap **Install Image** in the bottom-right corner.
4. Select the downloaded `.img` file.
5. Choose the **Recovery** partition and swipe to confirm flash.
6. Go to **Reboot → Recovery** to boot into the updated TWRP.

### Method 2: Via Odin on PC (`.tar` / `.tar.md5`)
1. If you are on Stock ROM, enable **OEM Unlock** under **Settings → Developer Options**.
2. Power off the phone completely, then boot into **Download Mode** by holding **Volume Down + Home + Power** and pressing **Volume Up** to confirm.
3. Open **Odin** on your PC and connect the phone via USB (wait for the `Added!!` log and COM port box).
4. Click the **AP** slot and select the downloaded `.tar` or `.tar.md5` file.
5. Go to the **Options** tab in Odin and **uncheck Auto Reboot**.
6. Click **Start** and wait until Odin shows **`PASS!`**.
7. Disconnect the USB cable. Hold **Volume Down + Power** to force a reboot, and the instant the screen turns black, immediately switch to holding **Volume Up + Home + Power** until TWRP appears.
   > **Note (Stock ROM):** Do not let Stock ROM boot before entering TWRP for the first time, or it will overwrite TWRP with stock recovery.

---

## Credits
* **[@NullCode](https://github.com/NullCode1337)** (`@NullCode` on XDA) — Original `j2xlte` TWRP device tree ([TWRP_tree_j2xlte](https://github.com/NullCode1337/TWRP_tree_j2xlte))
* **Aditya KR** — Original device configuration properties
* **TeamWin** — TWRP
* **anemia004** — TWRP 3.7 bring-up and fixes

## License
Licensed under the **GNU General Public License v3.0 (GPL-3.0)**. See the `LICENSE` file for details.
