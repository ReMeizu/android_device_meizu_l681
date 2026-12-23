# Meizu M3 Note (l681)

Device tree for the Meizu M3 Note (L681 board revision) for LineageOS 20.0.

## Specifications

| | |
| --- | --- |
| Codename | l681 (L681H, L91) |
| SoC | MediaTek MT6755 (Helio P10) |
| CPU | ARM Cortex-A53 (arm64) |
| GPU | Mali-T860 MP2 |
| Display | 1080 x 1920 |
| Android | 13 |

## Status

- Treble product configuration: present
- Kernel: prebuilt 3.10.72; not validated with this branch
- Display, touch, Wi-Fi, Bluetooth: untested
- SIM, LTE, calls: untested
- Camera, audio, sensors, fingerprint: untested
- GPS: untested
- SELinux: permissive

## Building

Project members can use [meizu_l681.xml](https://github.com/ReMeizu/android_local_manifests_meizu/blob/lineage-20.0/meizu_l681.xml).
It includes private repositories, so for a public checkout place this branch at
`device/meizu/l681` in a LineageOS 20.0 tree and supply the dependencies below.

Required inputs:

- `vendor/meizu/m681` vendor tree for this branch
- `kernel/meizu/m681` (kernel headers only)
- Prebuilt kernel at `device/meizu/l681/prebuilt/Image.gz-dtb` (checked against `prebuilt/SHA256SUMS`)
- Platform adaptations for legacy MediaTek blobs

```sh
source build/envsetup.sh
breakfast l681
brunch l681
```

Related device, common and kernel trees are listed in the
[ReMeizu source index](https://github.com/ReMeizu).
