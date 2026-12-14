# CM11 device tree for Nokia Lumia 820 (`arrow`)

Target: Nokia Lumia 820 (`RM-825` / `P5174` / `3VJ_03a`, MSM8960).

## Status
- Working: autonomous LK boot from FAT16 `EFIESP`, display (`mipi_ams391pj01`), touch + capacitive keys, Adreno 225 GL/HWC (`213 dpi`), Wi-Fi, audio (speaker + 3.5mm), vibrator, USB ADB, CWM recovery (`RGBX_8888`).
- Not working: Bluetooth, sensors, NFC. Out of scope: camera, modem/RIL.
- Quirks: `debug.hwc.fakevsync=1`, `androidboot.selinux=permissive`.

## Repos
- Bootloader (LK): `abobij/bootloader_msm8227` (`arrow`)
- Kernel: `abobij/android_kernel_samsung_d2` (`arrow`)
- Vendor blobs: `abobij/proprietary_vendor_nokia_arrow` (`cm-11.0`)

## Flash (from Release)
Requires unlocked bootloader (engineering SBL3) and stock WP8 GPT.

```sh
# 1. Flash custom LK to UEFI partition (via WP8/Thor2/edl/dd)
#    Image: emmc_appsboot.mbn

# 2. Boot into LK fastboot and switch tail GPT (#26-#28)
fastboot oem gpt-android
fastboot reboot-bootloader

# 3. Flash images (boot/recovery write directly into FAT16 EFIESP)
fastboot flash boot boot.img
fastboot flash recovery recovery.img
fastboot flash cache cache.img
fastboot flash system system.img
fastboot flash userdata userdata.img

# 4. Boot Android
fastboot oem boot-efiesp
```

Revert tail GPT anytime with `fastboot oem gpt-stock && fastboot reboot-bootloader` (`#1-#25` and `#29` are never touched).

## Build
```sh
source build/envsetup.sh
lunch cm_arrow-userdebug
make -j$(nproc) bootimage recoveryimage cacheimage systemimage userdataimage
```
