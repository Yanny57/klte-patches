# LineageOS 24.0 (Android 17) Go for the Galaxy S5 (klte)

Unofficial LineageOS 24.0 Go for the Samsung Galaxy S5 (klte family, built and
tested on the T-Mobile SM-G900T, kltetmo).

## Sources

| Path | Repository | Branch |
| --- | --- | --- |
| device/samsung/klte | [Yanny57/device_samsung_klte](https://github.com/Yanny57/device_samsung_klte) | lineage-24.0 |
| device/samsung/msm8974-common | [Yanny57/device_samsung_msm8974-common](https://github.com/Yanny57/device_samsung_msm8974-common) | lineage-24.0 |
| kernel/samsung/msm8974 | [Yanny57/kernel_samsung_msm8974](https://github.com/Yanny57/kernel_samsung_msm8974) | lineage-24.0 |
| hardware/qcom-caf/msm8974/display | [Yanny57/android_hardware_qcom_display](https://github.com/Yanny57/android_hardware_qcom_display) | lineage-24.0 |

The full list, including the unchanged trees, is in
[LOS-24.0/klte.xml](LOS-24.0/klte.xml).

The platform patches are the
[Galaxy S2 LOS 24.0 patch set](https://github.com/rINanDO/galaxys2-patches)
(pinned to a known-good commit in `klte.xml`), followed by the klte patches in
[LOS-24.0/patches](LOS-24.0/patches).

## Build

```bash
mkdir -p ~/android/lineage-24.0 && cd ~/android/lineage-24.0
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
mkdir -p .repo/local_manifests
curl -L -o .repo/local_manifests/klte.xml \
    https://raw.githubusercontent.com/Yanny57/klte-patches/main/LOS-24.0/klte.xml
repo sync -c -j8
patches/klte-patches/LOS-24.0/apply.sh
. build/envsetup.sh
brunch lineage_klte-cp2a-userdebug
```

The zip ends up in `out/target/product/klte/`.

## Credits

- The samsung-msm8974 team for the klte device, common, kernel and vendor trees
- rINanDO for the Galaxy S2 LOS 24.0 patch set and hardware/samsung
- LineageOS-UL for the msm8974 CAF HALs and legacy sepolicy
- The LineageOS project
