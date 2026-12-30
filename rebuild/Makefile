# Reconstructed Theos project for alivcffmpeg.dylib (iOS 15+, arm64/arm64e).
# Build on macOS/Linux with a working Theos toolchain:
#   export THEOS=~/theos ; make package
TARGET := iphone:clang:latest:15.0
ARCHS := arm64 arm64e

TWEAK_NAME := alivcffmpeg
$(TWEAK_NAME)_FILES := Tweak.xm $(wildcard src/*.m)
$(TWEAK_NAME)_FRAMEWORKS := Foundation UIKit MapKit CoreLocation Security AVFAudio JavaScriptCore
$(TWEAK_NAME)_PRIVATE_FRAMEWORKS :=
$(TWEAK_NAME)_LIBRARIES := substrate
$(TWEAK_NAME)_CFLAGS := -fobjc-arc -Wno-unused-variable -Wno-deprecated-declarations -Iinclude

include $(THEOS)/makefiles/common.mk
include $(THEOS_MAKE_PATH)/tweak.mk

after-install::
	install.exec "killall -9 SpringBoard || true"
