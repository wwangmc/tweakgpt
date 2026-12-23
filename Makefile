THEOS_DEVICE_IP=localhost
THEOS_DEVICE_PORT=2222
DEBUG = 0
FINALPACKAGE = 1

# 定义打包模式常量
ROOTFULL = 0
ROOTLESS = 1
ROOTHIDE = 2

# 默认使用 rootfull (0)，可通过命令行覆盖，如 `make TYPE=1` 选择 rootless
TYPE ?= $(ROOTFULL)

TARGET = iphone:clang:latest:15.0
ifeq ($(TYPE), $(ROOTLESS))
    THEOS_PACKAGE_SCHEME = rootless
else ifeq ($(TYPE), $(ROOTHIDE))
    THEOS_PACKAGE_SCHEME = roothide
else 
	TARGET = iphone:clang:latest:13.0
endif
INSTALL_TARGET_PROCESSES = SpringBoard


include $(THEOS)/makefiles/common.mk

TWEAK_NAME = tweakgpt
# 寻找当前目录下所有.x或.xm的文件 $(wildcard GCDWebServer/**/*.m)
$(TWEAK_NAME)_FILES = $(wildcard *.x*)
$(TWEAK_NAME)_CFLAGS = -Wno-error -Wno-module-import-in-extern-c -fobjc-arc
$(TWEAK_NAME)_PRIVATE_FRAMEWORKS = IOKit CFNetwork
$(TWEAK_NAME)_FRAMEWORKS = UIKit AssetsLibrary CoreMedia  IOSurface
# 定义需要包含的目录（可自由增删）
# SEARCH_DIRS := GCDWebServer
# 自动查找所有目录并添加 -I 前缀
# $(TWEAK_NAME)_CFLAGS += $(shell find $(SEARCH_DIRS) -type d -exec sh -c 'find {} -name "*.h" -print -quit | grep -q .' \; -print | sed 's/^/-I/')

include $(THEOS_MAKE_PATH)/tweak.mk
