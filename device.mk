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

#
# This file sets variables that control the way modules are built
# thorughout the system. It should not be used to conditionally
# disable makefiles (the proper mechanism to control what gets
# included in a build is to use PRODUCT_PACKAGES in a product
# definition file).
#

# GPIO/LDO vibrator motor (drivers/semc/ldo_vibrator) instead of QTI haptics
TARGET_USES_LDO_VIBRATOR := true

# Inherit from sony edo-common
$(call inherit-product, device/sony/edo-common/edo.mk)

# Boot animation
TARGET_SCREEN_HEIGHT := 2560
TARGET_SCREEN_WIDTH := 1440

# Device uses high-density artwork where available
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Device specific overlay
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay \
    $(LOCAL_PATH)/overlay-lineage

# HDR
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/libhdr_somc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/libhdr_somc.xml

# Init
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/init.pdx204.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.pdx204.rc

# Input
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/keylayout/gpio-keys.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/gpio-keys.kl

# Inherit from vendor blobs
$(call inherit-product, vendor/sony/pdx204/pdx204-vendor.mk)

# Sony product name, as on stock (read by nv_updater)
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.somc.syscore.product.name=pdx204

# XperiaParts charge profile: FG aging profiles 0 (4400 mV) .. 5 (4200 mV)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.vendor.xperiaparts.aging.node=/sys/class/power_supply/bms/batt_aging_level \
    ro.vendor.xperiaparts.aging.min=5 \
    ro.vendor.xperiaparts.aging.max_mv=4400 \
    ro.vendor.xperiaparts.aging.min_mv=4200 \
    ro.vendor.xperiaparts.stock_density=420 \
    ro.vendor.xperiaparts.extra_densities=300,340 \
    ro.vendor.recovery.usb.vid=0x0FCE \
    ro.vendor.recovery.usb.adb.pid=0x320F \
    ro.vendor.usb.pid_suffix=20F
