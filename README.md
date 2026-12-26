# OrangeFox Recovery R12.0 Device Tree for OPPO AX5s (`CPH1920`)

Official-standard OrangeFox Recovery (`fox_12.1` / `R12.0`) device tree for **OPPO AX5s (`CPH1920`, MediaTek MT6765 / Helio P35)**, paired with [PixelExperience Plus 11](https://github.com/SQR11211/android_device_oppo_CPH1920_pe11) and [android_kernel_oppo_mt6765](https://github.com/SQR11211/android_kernel_oppo_mt6765).

## Verified Features (Official Checklist)
- **Display & Layout**: 720x1520 (19:9) exact 1:1 theme scaling (`OF_SCREEN_H=2280`, `0.666667x`), waterdrop notch & rounded corner clearance (`OF_STATUS_H=88`, `OF_STATUS_INDENT_LEFT/RIGHT=48`, `OF_CLOCK_POS=1`), screen timeout & dim-before-sleep enabled.
- **Brightness**: Hardware backlight `/sys/class/leds/lcd-backlight/brightness` (`max=2047`), default set to **70%** (`TW_DEFAULT_BRIGHTNESS=1433`), slider verified live.
- **Hardware FDE Decryption**: Automatic & passphrase-protected FDE decryption via Trustonic TEE (`mcDriverDaemon`) + native Android 12.1 `android.hardware.keymaster@3.0-service` + `android.hardware.gatekeeper@1.0-service` + `keystore2` -> `/dev/block/dm-0` mounted on `/data` and `/sdcard`.
- **USB / MTP / ADB / Sideload / Fastbootd**: FunctionFS `ffs.mtp` + `ffs.adb` + `ffs.fastboot` over ConfigFS `musb-hdrc` with Windows MSFT100 OS Descriptor (verified live in Windows WPD as `CPH1920`).
- **Backup & Restore**: Verified bit-exact SHA256 backup + digest to decrypted `/sdcard/Fox/BACKUPS/`.
- **Partitions & Reboot**: Standard Android v2 `recovery.fstab` + `twrp.flags` (`/misc` -> `para` working natively for `adb reboot recovery` / Reboot menu; empty `/odm` removed; raw FDE `/metadata` set to `emmc`).
- **Sensors & Tools**: CPU temperature (`thermal_zone1` `mtktscpu`), battery percentage/status, vibrator (`leds/vibrator`), touchscreen (`touchpanel-input`), and full OrangeFox toolset (`bash`, `nano`, `tar`, `sed`, `xz`, `zstd`, `grep`, `magiskboot`, `resetprop`, `mke2fs`, `e2fsck`, `make_f2fs`, `mount.ntfs`, `exfat-fuse`, `sgdisk`, `zip`, `unzip`, `fastbootd`, `logcat`).

## Build Instructions
```bash
source build/envsetup.sh
lunch twrp_CPH1920-eng
mka recoveryimage
```
