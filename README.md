# Meizu M5c (m5c)

Device tree for the Meizu M5c for LineageOS 20.0.

## Specifications

| | |
| --- | --- |
| SoC | MediaTek MT6737M |
| CPU / GPU | Cortex-A53 (arm64) / Mali |
| Display | 720 x 1280 |
| Kernel | Linux 4.9, `m5c_defconfig` |
| Codenames | m5c, M710H |

## Status

Latest build: [2026-12-20](https://github.com/ReMeizu/remeizu-releases/releases/tag/m5c-lineage-20.0-20261220).

- Display and touch: working. The kernel supports both touch controllers used in this phone, Goodix GT9xx and FocalTech
- Cameras: rear and front take photos
- Mobile network: LTE data, SMS sending, USSD and outgoing calls working; SMS receiving and incoming calls untested
- VoLTE: off until the IMS stack starts on its own (with the IMS properties on and IMS not running, the MediaTek RIL blocks every request)
- Wi-Fi: scanning works; association untested. Bluetooth: turns on; the 2026-12-20 build enables the profiles and fixes a crash during pairing; audio untested
- Sensors (20 registered), Power HAL and thermal HAL: working; GPS fix untested
- Audio: output partially working, listening untested; microphone recording not working
- SELinux: enforcing in this tree, not yet validated on the device; deep suspend and battery life: not measured

## Building

```sh
repo init -u https://github.com/LineageOS/android.git -b lineage-20.0 --git-lfs
mkdir -p .repo/local_manifests
curl -fsSL -o .repo/local_manifests/meizu_m5c.xml \
  https://raw.githubusercontent.com/ReMeizu/android_local_manifests_meizu/lineage-20.0/meizu_m5c.xml
repo sync -c
source build/envsetup.sh
breakfast m5c
brunch m5c
```

Also required:

- Vendor blobs: [android_vendor_meizu_m5c](https://github.com/ReMeizu/android_vendor_meizu_m5c) `lineage-20.0` at `vendor/meizu/m5c`.
- Kernel: [android_kernel_meizu_m5c](https://github.com/ReMeizu/android_kernel_meizu_m5c) `lineage-20.0` at `kernel/meizu/m5c`, built with `m5c_defconfig`.
  A boot image with this kernel was tested on the phone.
- Platform patches: `device/meizu/common` (android_device_meizu_common) applies them on `source build/envsetup.sh`.
- IMS service: provided by `device/meizu/common/ims` (`MtkImsService`) in [android_device_meizu_common](https://github.com/ReMeizu/android_device_meizu_common).

Restricted vendor libraries and firmware are separate inputs with their own licenses.

## License

Based on Android, CyanogenMod / LineageOS and MediaTek device support; contributors are retained in Git history.
Original copyright and license notices are kept.

## Shared Android 13 sources

Sync [device/meizu/common](https://github.com/ReMeizu/android_device_meizu_common/tree/lineage-20.0)
with this product. Power HAL code and the standard audio policy includes
live there. The board keeps its own `configs/power/fleet_power.json`,
hardware paths and audio policy. The service is built in this device's
Soong namespace.

## Radio service

The [HIDL 1.0 module rules and daemon](https://github.com/ReMeizu/android_device_meizu_common/tree/lineage-20.0/ril/mtk)
are shared by M5c and M3 Note. Sync the matching common tree. Each
product keeps its own modem headers, vendor libraries and callback layout.
