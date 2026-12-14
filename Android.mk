LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),arrow)
include $(call all-subdir-makefiles)
endif
