# Redmi Note 13 5G / 13R Pro / POCO X6 Neo 5G (gold/iron) HyperOS Camera Addon

Prebuilt HyperOS Camera (`com.android.camera` v6.1.000660.1) for Xiaomi Redmi Note 13 5G / 13R Pro / POCO X6 Neo 5G (`gold` / `iron`).

## Requirements

- AOSP-based ROM
- `device/mediatek/sepolicy_vndr` included in the device tree

## Integration

1. Clone this repository to `vendor/xiaomi/miuicamera-gold` (or add it to your local manifest):

   ```xml
   <project name="android_vendor_xiaomi_miuicamera-gold" path="vendor/xiaomi/miuicamera-gold" remote="github" revision="main" />
   ```

2. Inherit `miuicamera.mk` in `device/xiaomi/gold/device.mk`:

   ```makefile
   $(call inherit-product-if-exists, vendor/xiaomi/miuicamera-gold/miuicamera.mk)
   ```

3. Include `BoardConfigVendor.mk` in `device/xiaomi/gold/BoardConfig.mk`:

   ```makefile
   -include vendor/xiaomi/miuicamera-gold/BoardConfigVendor.mk
   ```

## Notes

- `MiuiCamera.apk` is stored as gzip-compressed chunks under `proprietary/system_ext/priv-app/MiuiCamera/` and reassembled at build time via Soong `genrule`.
- `PRODUCT_NO_CAMERA := true` and `overrides` are set automatically to replace Aperture / Camera2.
