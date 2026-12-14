LOCAL_PATH := $(call my-dir)

# Provide pre-installed 3.4.104 UAPI headers expected by QCOM CAF HALs
$(TARGET_OUT_INTERMEDIATES)/KERNEL_OBJ/usr:
	@mkdir -p $(dir $@)
	@rm -rf $@
	cp -a $(LOCAL_PATH)/prebuilt/kernel-usr $@
