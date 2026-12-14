# CM11 device tree for Nokia Lumia 820 (`arrow`)

Target hardware: Nokia Lumia 820 (`RM-825` / `P5174` / `3VJ_03a`, MSM8960).

## Status
- Boots autonomously via custom LK from FAT16 `EFIESP` (`BOOT.IMG` / `RECOVERY.IMG`).
- Expects Android GPT tail layout (`#26 cache` 192 MiB, `#27 system` 768 MiB, `#28 userdata` 6.2 GiB).
- Display, touch + capacitive keys, Adreno 225 GL/HWC, Wi-Fi, audio (speaker + 3.5mm), vibrator, USB ADB, CWM recovery (`RGBX_8888`) work.
- Bluetooth, sensors, NFC not brought up yet. Camera and modem/RIL out of scope.

## Notes
- `ro.sf.lcd_density=213`
- `debug.hwc.fakevsync=1` (no hardware TE yet)
- `androidboot.selinux=permissive`
- Requires proprietary blobs in `vendor/nokia/arrow` and split WP8 PIL firmware (`wcnss`, `q6`).

## Build
```sh
source build/envsetup.sh
lunch cm_arrow-userdebug
make -j$(nproc) bootimage recoveryimage cacheimage systemimage userdataimage
```
