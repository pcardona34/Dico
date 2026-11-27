#
# GNUmakefile
#

include $(GNUSTEP_MAKEFILES)/common.make

#
# Application
#
VERSION = 0.3
PACKAGE_NAME = Dico
APP_NAME = Dico
Dico_APPLICATION_ICON = Dico.tiff

#
# Resource files
#
Dico_RESOURCE_FILES = \
Resources/Dico.tiff \
Resources/Search.tiff \
Resources/Menu-GNUstep.gsmarkup \
Resources/Menu-OSX.gsmarkup \
Resources/SearchWindow.gsmarkup \
Resources/TargetWindow.gsmarkup

#
# Header files
#
Dico_HEADER_FILES = \
MyDelegate.h

#
# Objective-C Class files
#
Dico_OBJC_FILES = \
MyDelegate.m

#
# Other sources
#
Dico_OBJC_FILES += \
Main.m

# Localization
Dico_LANGUAGES = English French
Dico_LOCALIZED_RESOURCE_FILES= \
InfoPlist.strings \
SearchWindow.strings \
Menu-GNUstep.strings \
TargetWindow.strings

#
#  Lib Renaissance
#
ifeq ($(FOUNDATION_LIB), apple)
  ADDITIONAL_INCLUDE_DIRS += -framework Renaissance
  ADDITIONAL_GUI_LIBS += -framework Renaissance
else
  ADDITIONAL_GUI_LIBS += -lRenaissance
endif

#
# Makefiles
#
include $(GNUSTEP_MAKEFILES)/application.make
