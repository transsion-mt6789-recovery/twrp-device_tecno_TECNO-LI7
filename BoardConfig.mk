#
# Copyright (C) 2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/tecno/TECNO-LI7

# Inherit from mt6789-common
include device/transsion/mt6789-common/BoardConfigCommon.mk

# Assert
TARGET_OTA_ASSERT_DEVICE := TECNO-LI7

# ============================================================
# Android 14.1 base build (minimal-manifest-twrp android-14.1)
# Fix "unable to decrypt" on ROMs based on Android 16/17:
# the recovery must report the SAME OS version as the installed
# ROM, otherwise KeyMint TA returns KEY_REQUIRES_UPGRADE and
# rejects the key. See: fotlim/TWRP-device_xiaomi_sm8475_thor
# docs/DECRYPT-A17.md
# ============================================================
# Override the fake "99.87.36" version hack from
# mt6789-common BoardConfigCommon.mk (that hack only works for
# A13-A15 ROMs). Set this to the Android version of the ROM
# you are going to boot (17 for Android 17-based ROMs).
PLATFORM_VERSION := 17
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
PLATFORM_VERSION_KNOWN_CODENAMES := $(PLATFORM_VERSION)

# Decryption overrides (must come AFTER the mt6789-common include)
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_USE_FSCRYPT_POLICY := 2
# Let KeyMint version be auto-detected instead of forced
TW_FORCE_KEYMASTER_VER := false

# Init
TARGET_INIT_VENDOR_LIB := libinit_TECNO-LI7
TARGET_RECOVERY_DEVICE_MODULES := libinit_TECNO-LI7

# TWRP Configs
TW_DEVICE_VERSION := LI7_by_rama982

# Brightness
override TW_DEFAULT_BRIGHTNESS := 2047
override TW_MAX_BRIGHTNESS := 5119
