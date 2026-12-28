# SPDX-License-Identifier: Apache-2.0
# The vendor socket interface omits roamingProtocol in RIL_InitialAttachApn.
# libm5cshim_legacy provides symbols imported by the stock radio libraries.
ifeq ($(TARGET_DEVICE),m5c)
ifeq ($(BOARD_PROVIDES_LIBRIL),true)
LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)
include device/meizu/common/ril/mtk/libril.mk
LOCAL_CFLAGS += -DMTK_RIL_IAA_NO_ROAMING_PROTOCOL
LOCAL_SHARED_LIBRARIES := \
    liblog \
    libutils \
    libcutils \
    libhardware_legacy \
    libbinder \
    librilmtk \
    librilutils \
    mtk-ril \
    android.hardware.radio@1.0 \
    android.hardware.radio.deprecated@1.0 \
    libhidlbase \
    libm5cshim_legacy
include $(BUILD_SHARED_LIBRARY)
endif
endif
