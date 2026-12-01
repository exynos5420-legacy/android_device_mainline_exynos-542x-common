#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Mainline Samsung Exynos5420/5422 (4x Cortex-A15 + 4x Cortex-A7, Mali-T628)
#

MAINLINE_EXYNOS542X_COMMON_PATH := device/mainline/exynos542x-common

include device/mainline/exynos-common/BoardConfigMainlineExynosCommon.mk

# Userspace is tuned for cortex-a9 on purpose: -mcpu only changes
# scheduling for ARMv7 and A9 code runs fine on the A15/A7, while Soong keys
# every native intermediate on the CPU variant.  Sharing the variant with
# exynos441x-common reuses the whole native build between the two families.
TARGET_CPU_VARIANT := cortex-a9
TARGET_BOARD_PLATFORM := exynos5

# RAM at 0x20000000; lk2nd forces the same kernel/ramdisk/tags addresses
# (ramdisk and tags above Samsung sboot's logs at 0x26000000-0x26440000)
BOARD_KERNEL_BASE := 0x20000000
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x08000000
BOARD_KERNEL_TAGS_OFFSET := 0x07f00000
BOARD_MKBOOTIMG_ARGS += \
    --header_version $(BOARD_BOOT_HEADER_VERSION) \
    --kernel_offset $(BOARD_KERNEL_OFFSET) \
    --ramdisk_offset $(BOARD_RAMDISK_OFFSET) \
    --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)

TARGET_KERNEL_CONFIG_EXT += \
    $(MAINLINE_EXYNOS542X_COMMON_PATH)/kconfigs/exynos542x-android.config

# Graphics: Mali-T628 via panfrost, display via exynos-drm (Mesa kmsro)
BOARD_MESA3D_GALLIUM_DRIVERS += panfrost

# Properties
TARGET_VENDOR_PROP += $(MAINLINE_EXYNOS542X_COMMON_PATH)/properties/vendor.prop
