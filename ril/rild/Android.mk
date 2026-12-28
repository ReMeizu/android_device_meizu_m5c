# SPDX-License-Identifier: Apache-2.0
# M5c uses RIL_InitSocket.
ifeq ($(TARGET_DEVICE),m5c)
ifeq ($(ENABLE_VENDOR_RIL_SERVICE),true)
LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)
include device/meizu/common/ril/mtk/rild.mk
include $(BUILD_EXECUTABLE)
endif
endif
