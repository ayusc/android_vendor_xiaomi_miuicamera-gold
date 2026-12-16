# Redmi Note 13 5G / 13R Pro / POCO X6 Neo 5G (gold/iron) — HyperOS Camera Addon

Standalone, ROM-agnostic HyperOS Camera 6.1 (`com.android.camera`) addon with Leica camera modes, watermarks, filters, and MediaTek ISP/BGS/ATMS native support for AOSP-based ROMs on `gold` / `iron`.

## Features

- HyperOS Camera v6.1.000660.1 (`MiuiCamera`) packaged in `/system_ext/priv-app/MiuiCamera` (split cleanly in git and reassembled via Soong `genrule`, no Git LFS required)
- `miui-cameraopt.jar` framework extension + `public.libraries-xiaomi.txt` linker allowlist
- Full MediaTek camera HAL (`atms`, `isphal`, `bgservice`), `misys`, and JNI support libraries
- Source-built `libmiuicamera_shim.xiaomi` JNI symbol shim
- Device feature configs for both `gold` and `iron`
- Universal AOSP props (`PRODUCT_SYSTEM_EXT_PROPERTIES` / `PRODUCT_VENDOR_PROPERTIES`) and API-level-aware SELinux rules (supports Android 14 through Android 17+)
- Automatically replaces Aperture / Camera2 / Camera via `overrides` and `PRODUCT_NO_CAMERA := true`

## Integration

1. Add the repository to your local manifest:
   ```xml
   <project name="android_vendor_xiaomi_miuicamera-gold" path="vendor/xiaomi/miuicamera-gold" remote="github" revision="main" />
   ```
   *(Replace `remote="github"` with your `https://github.com/ayusc` remote.)*

2. Inherit `miuicamera.mk` in `device/xiaomi/gold/device.mk`:
   ```makefile
   # HyperOS Camera
   $(call inherit-product-if-exists, vendor/xiaomi/miuicamera-gold/miuicamera.mk)
   ```

3. Include `BoardConfigVendor.mk` in `device/xiaomi/gold/BoardConfig.mk`:
   ```makefile
   # HyperOS Camera
   -include vendor/xiaomi/miuicamera-gold/BoardConfigVendor.mk
   ```
