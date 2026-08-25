# Android device tree for OPPO CPH1920 (CPH1920)
Kernel source at https://github.com/oppo-source/A5S-8.1-kernel-source

<hr />
Modified from:https://github.com/ZG089/android_device_OPPO_CPH1909

<hr />
Data decryption is not working, but I've left behind some libraries; you might try fixing it yourself.
MTP now works — fixed by switching `recovery/root/init.recovery.usb.rc` from the old FunctionFS
path (`ffs.mtp`, manual `/dev/usb-ffs/mtp` mount) to ConfigFS-based MTP (`mtp.gs0`), and pointing
`TW_MTP_DEVICE`/mass storage lun path at the ConfigFS gadget in `BoardConfig.mk`.
About CPH1909 and CPH1920,they are same,but only one diffence is CPH1920 dosen't have fingerprint hardware.
 
<hr />
### Device specifications

| Device                  |         Oppo AX5S(CPH1920)                                    |
| ----------------------: | :------------------------------------------------------------ |
| SoC                     | MediaTek Helio P35 (MT6765)                                   |
| CPU                     | 4x 2.3 GHz ARM Cortex-A53, 4x 1.8 GHz ARM Cortex-A53          |
| GPU                     | PowerVR GE8320, 680 MHz                                       |
| Memory                  | 2 GB, 3 GB, 4 GB, 933 MHz                                     |
| Shipped Android version | 8.1                                                           |
| Storage                 | 32 GB, 64 GB                                                  |
| Battery                 | 4230 mAh, Li-Polymer                                          |
| Dimensions              | 74.3 mm x 156.7 mm x 8.8 mm                                   |
| Display                 | 6.2 in, IPS, 720 x 1520 pixels, 24 bit                        |
