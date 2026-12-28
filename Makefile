TARGET := iphone:clang:latest:14.0
ARCHS = arm64
DEBUG = 0
FINALPACKAGE = 1
FOR_RELEASE = 1

VERSION = 1.0.0
include $(THEOS)/makefiles/common.mk

IMGUI_SRC = $(wildcard load/*.mm) $(wildcard load/*.m)
crypto_src = $(wildcard crypto/*.c)

TWEAK_NAME = Venom
Venom_FRAMEWORKS = UIKit Foundation SystemConfiguration SafariServices IOKit CoreFoundation
Venom_CCFLAGS = -std=c++14 -fno-rtti -fno-exceptions -DNDEBUG -fexceptions
Venom_CFLAGS = -fobjc-arc -Wno-return-type -Wno-deprecated-declarations -Wno-unused-variable -Wno-unused-value -Wno-unused-function -I.
Venom_LDFLAGS += libdobby.a curl/curl -lz
Venom_FILES = freefire.mm Esp_Full.mm menu.mm AppLanguage.cpp AppLanguage.mm \
              $(wildcard LIB/IMGUI/*.mm) $(wildcard LIB/IMGUI/*.cpp) \
              $(wildcard fishhook/*.c) $(wildcard fishhook/*.mm) \
              $(IMGUI_SRC) $(crypto_src) RequireESP/Offsets.cpp

include $(THEOS_MAKE_PATH)/tweak.mk
