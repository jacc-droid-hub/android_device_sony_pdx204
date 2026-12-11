#
# Copyright (C) 2018 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# GPIO/LDO vibrator motor instead of QTI haptics (selects the HAL manifest in edo-common)
TARGET_USES_LDO_VIBRATOR := true

# Inherit from sony edo-common
-include device/sony/edo-common/BoardConfigCommon.mk

DEVICE_PATH := device/sony/pdx204

# Display: 320 dpi, the same physical UI size as the XA2 at 320 and the XZ2C at 360 (about
# 0.75 x ppi). The 6.5" 4K panel runs at 1096x2560 (~428 ppi) by default, as on stock (420).
TARGET_SCREEN_DENSITY := 320

BOARD_KERNEL_CMDLINE += buildproduct=pdx204
TARGET_KERNEL_CONFIG := pdx204_defconfig

BOARD_MKBOOTIMG_ARGS += --base $(BOARD_KERNEL_BASE)
BOARD_MKBOOTIMG_ARGS += --pagesize $(BOARD_KERNEL_PAGESIZE)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS += --second_offset $(BOARD_KERNEL_SECOND_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb_offset $(BOARD_DTB_OFFSET)
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Props
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Inherit from the proprietary version
-include vendor/sony/pdx204/BoardConfigVendor.mk


# Recovery at the stock density bucket (stock 420 dpi; Android itself runs lower, which made
# recovery small)
TARGET_RECOVERY_DENSITY := xxhdpi
