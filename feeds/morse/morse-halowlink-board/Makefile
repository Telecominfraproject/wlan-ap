# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=morse-halowlink-board
PKG_RELEASE:=1

PKG_LICENSE:=GPL-2.0-only
PKG_MAINTAINER:=Firas Shaari <firas.shaari@shaariconsultancy.com>

include $(INCLUDE_DIR)/package.mk

define Package/morse-halowlink-board
  SECTION:=base
  CATEGORY:=Base system
  TITLE:=Morse Micro HaLow Link 1/2 board files
  DEPENDS:=@TARGET_ramips_mt7621
  PKGARCH:=all
endef

define Package/morse-halowlink-board/description
  Defaults and LED handling for the Morse Micro HaLow Link 1 and HaLow
  Link 2. Kept in a package of its own so that only the images of these
  two boards carry the files.
endef

define Build/Compile
endef

define Package/morse-halowlink-board/install
	$(INSTALL_DIR) $(1)/etc/uci-defaults
	$(INSTALL_BIN) ./files/etc/uci-defaults/91-morse-halowlink $(1)/etc/uci-defaults/
	$(INSTALL_DIR) $(1)/etc/hotplug.d/net
	$(INSTALL_BIN) ./files/etc/hotplug.d/net/30-morse-halowlink-led $(1)/etc/hotplug.d/net/
	$(INSTALL_DIR) $(1)/usr/libexec/led-trigger
	$(INSTALL_DATA) ./files/usr/libexec/led-trigger/morse-halow $(1)/usr/libexec/led-trigger/
endef

$(eval $(call BuildPackage,morse-halowlink-board))
