# Root AOSP source makefile
# su is built here, and 
LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

# The AOSP su in system/extras/su already owns the name su and the path
# /system/xbin/su, and the build defines install rules for every module.
# This one is lineage-su and installs as /system/bin/su, which comes
# first in PATH.
LOCAL_MODULE := lineage-su
LOCAL_MODULE_STEM := su
LOCAL_MODULE_TAGS := optional
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    liblog \

LOCAL_SRC_FILES := su.c daemon.c utils.c pts.c
LOCAL_SRC_FILES += binder/pm-wrapper.c
LOCAL_CFLAGS += -Werror -Wall

LOCAL_INIT_RC := superuser.rc

include $(BUILD_EXECUTABLE)
