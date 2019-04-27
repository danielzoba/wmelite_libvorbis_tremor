LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := vorbisidec

LOCAL_C_INCLUDES += $(LOCAL_PATH) $(LOCAL_PATH)/../libogg/include/

LOCAL_SHARED_LIBRARIES := ogg

ifeq ($(TARGET_ARCH_ABI),armeabi)
	LOCAL_CFLAGS += -D_ARM_ASSEM_
endif
ifeq ($(TARGET_ARCH_ABI),armeabi-v7a)
	LOCAL_CFLAGS += -D_ARM_ASSEM_
endif
ifeq ($(TARGET_ARCH_ABI),armeabi-v7a-hard)
	LOCAL_CFLAGS += -D_ARM_ASSEM_
endif
ifeq ($(TARGET_ARCH_ABI),arm64-v8a_DISABLED)
	LOCAL_CFLAGS += -D_ARM_ASSEM_
endif

LOCAL_SRC_FILES += \
        $(LOCAL_PATH)/mdct.c \
        $(LOCAL_PATH)/block.c \
        $(LOCAL_PATH)/window.c \
        $(LOCAL_PATH)/synthesis.c \
        $(LOCAL_PATH)/info.c \
        $(LOCAL_PATH)/floor1.c \
        $(LOCAL_PATH)/floor0.c \
        $(LOCAL_PATH)/vorbisfile.c \
        $(LOCAL_PATH)/res012.c \
        $(LOCAL_PATH)/mapping0.c \
        $(LOCAL_PATH)/registry.c \
        $(LOCAL_PATH)/codebook.c \
        $(LOCAL_PATH)/sharedbook.c \

LOCAL_CFLAGS += -Wall -Wextra -Wcast-align -Wno-unused-label -Wno-unused-function -Wno-unused-parameter -Wno-unused-variable -Wno-unused-but-set-variable -Wno-sign-compare -Wno-main -Wno-parentheses -Wno-switch -Wno-array-bounds -Wno-narrowing -Wno-maybe-uninitialized -Wno-format -Wno-write-strings -Wno-unused-value

include $(BUILD_SHARED_LIBRARY)
