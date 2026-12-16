#
# SPDX-FileCopyrightText: 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

MIUICAMERA_PATH := vendor/xiaomi/miuicamera-gold

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    $(MIUICAMERA_PATH)/sepolicy/private/common

BOARD_VENDOR_SEPOLICY_DIRS += \
    $(MIUICAMERA_PATH)/sepolicy/vendor/common

ifeq ($(shell test $(or $(PLATFORM_SDK_VERSION),0) -ge 37 && echo true),true)
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    $(MIUICAMERA_PATH)/sepolicy/private/api37

BOARD_VENDOR_SEPOLICY_DIRS += \
    $(MIUICAMERA_PATH)/sepolicy/vendor/api37
endif
