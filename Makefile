TARGET := iphone:clang:latest:15.0
ARCHS := arm64 arm64e
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LockScreenGravity
LockScreenGravity_FILES = Tweak.x
LockScreenGravity_CFLAGS = -fobjc-arc
LockScreenGravity_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
