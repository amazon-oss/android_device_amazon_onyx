#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(TARGET_DEVICE),onyx)

LOCAL_PATH := hardware/interfaces/keymaster/3.0/default

include $(CLEAR_VARS)

LOCAL_MODULE := android.hardware.keymaster@3.0-service.onyx
LOCAL_FULL_INIT_RC := device/amazon/onyx/keymaster/android.hardware.keymaster@3.0-service.onyx.rc
LOCAL_MODULE_RELATIVE_PATH := hw
LOCAL_MULTILIB := 32
LOCAL_SRC_FILES := service.cpp
LOCAL_SHARED_LIBRARIES := \
    android.hardware.keymaster@3.0 \
    libbase \
    libcutils \
    libdl \
    libhardware \
    libhidlbase \
    liblog \
    libutils
LOCAL_VENDOR_MODULE := true

include $(BUILD_EXECUTABLE)

endif
