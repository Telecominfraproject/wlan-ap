include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/version.mk

PKG_NAME:=ath12k-wifi
PKG_RELEASE:=1
PKG_FLAGS:=nonshared

include $(INCLUDE_DIR)/package.mk

RSTRIP:=:
STRIP:=:

define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
endef

define Build/Compile
endef

#
# This is intended to be used on an interim basis until device-specific
# board data for new devices is available through the upstream compilation
#
# Please send a mail with your device-specific board files upstream.
# You can find instructions and examples on the linux-wireless wiki:
# <https://wireless.wiki.kernel.org/en/users/drivers/ath10k/boardfiles>
#

define Package/ath12k-wifi-default
  SUBMENU:=ath12k Board-Specific Overrides
  SECTION:=firmware
  CATEGORY:=Firmware
  TITLE:=Custom Board
endef

define Package/ath12k-wifi-cig-wf189
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for CIG WF-190
endef

define Package/ath12k-wifi-edgecore-eap105
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for EAP105
endef

define Package/ath12k-wifi-edgecore-oap105
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for OAP105
endef

define Package/ath12k-wifi-edgecore-eap106
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for EAP106
endef

define Package/ath12k-wifi-emplus-wap7635
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for WAP7635
endef

define Package/ath12k-wifi-indio-um-325be
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for UM-325BE
endef

define Package/ath12k-wifi-sonicfi-rap7110c-341x
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for RAP7710c_341x
endef

define Package/ath12k-wifi-sonicfi-rap7110w
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for RAP7110w
endef

define Package/ath12k-wifi-sonicfi-rap7220c
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for RAP7220c
endef

define Package/ath12k-wifi-sonicfi-rap750e-h
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for RAP750e_h
endef

define Package/ath12k-wifi-sonicfi-rap750e-s
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for RAP750E-S
endef

define Package/ath12k-wifi-sonicfi-rap750w-311a
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for RAP750W_311a
endef

define Package/ath12k-wifi-cig-wf189h
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for WF189H
endef

define Package/ath12k-wifi-cig-wf189w
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for WF189W
endef

define Package/ath12k-wifi-sercomm-ap72tip
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for AP72TIP
endef

define Package/ath12k-wifi-sercomm-ap72tip-v4
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for AP72TIP-v4
endef

define Package/ath12k-wifi-zyxel-nwa130be
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for NWA130BE
endef

define Package/ath12k-wifi-zyxel-nwa50be
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for NWA50BE
endef

define Package/ath12k-wifi-zyxel-nwa210be
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for NWA210BE
endef

define Package/ath12k-wifi-cig-wf672
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for WF672
endef

define Package/ath12k-wifi-asterfusion-ap7330
$(call Package/ath12k-wifi-default)
	TITLE:=board.bin for Asterfusion AP7330
endef

define Package/ath12k-wifi-cig-wf672b
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for WF672B
endef

define Package/ath12k-wifi-cig-wf197
$(call Package/ath12k-wifi-default)
    TITLE:=board-2.bin for WF197
endef

define Package/ath12k-wifi-cig-wf189/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.wf189-us.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin.US
	$(INSTALL_DATA) ./board-2.bin.wf189-us.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin.US
	$(INSTALL_DATA) ./board-2.bin.wf189-ca.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin.CA
	$(INSTALL_DATA) ./board-2.bin.wf189-ca.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin.CA
endef

define Package/ath12k-wifi-edgecore-eap105/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.eap105.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.eap105.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-edgecore-oap105/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.oap105.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.oap105.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-edgecore-eap106/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.eap106.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.eap106.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-emplus-wap7635/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.wap7635.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.wap7635.QCN6274 $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-sonicfi-rap7110c-341x/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.rap7110c_341x.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.rap7110c_341x.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-sonicfi-rap7110w/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.rap7110w.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.rap7110w.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-sonicfi-rap7220c/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.rap7220c.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.rap7220c.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-sonicfi-rap750e-h/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN6432/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.rap750e_h.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.rap750e_h.QCN6432 $(1)/lib/firmware/ath12k/QCN6432/hw1.0/board-2.bin
#	$(INSTALL_DATA) ./ipq5332_qcn6432.regdb $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/regdb.bin
	$(INSTALL_DATA) ./ipq5332_qcn6432.regdb $(1)/lib/firmware/ath12k/QCN6432/hw1.0/regdb.bin
endef

define Package/ath12k-wifi-sonicfi-rap750e-s/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN6432/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.rap750e_s.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.rap750e_s.QCN6432 $(1)/lib/firmware/ath12k/QCN6432/hw1.0/board-2.bin
#	$(INSTALL_DATA) ./ipq5332_qcn6432.regdb $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/regdb.bin
	$(INSTALL_DATA) ./ipq5332_qcn6432.regdb $(1)/lib/firmware/ath12k/QCN6432/hw1.0/regdb.bin
endef

define Package/ath12k-wifi-sonicfi-rap750w-311a/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN6432/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.rap750w_311a.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.rap750w_311a.QCN6432 $(1)/lib/firmware/ath12k/QCN6432/hw1.0/board-2.bin
#	$(INSTALL_DATA) ./ipq5332_qcn6432.regdb $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/regdb.bin
	$(INSTALL_DATA) ./ipq5332_qcn6432.regdb $(1)/lib/firmware/ath12k/QCN6432/hw1.0/regdb.bin
endef

define Package/ath12k-wifi-cig-wf189w/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN6432/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.189w-us.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin.US
	$(INSTALL_DATA) ./board-2.bin.189w-us.QCN6432 $(1)/lib/firmware/ath12k/QCN6432/hw1.0/board-2.bin.US
	$(INSTALL_DATA) ./board-2.bin.189w-ca.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin.CA
	$(INSTALL_DATA) ./board-2.bin.189w-ca.QCN6432 $(1)/lib/firmware/ath12k/QCN6432/hw1.0/board-2.bin.CA
	$(INSTALL_DATA) ./ipq5332_qcn6432.regdb $(1)/lib/firmware/ath12k/QCN6432/hw1.0/regdb.bin
endef


define Package/ath12k-wifi-cig-wf189h/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN6432/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.189h-us.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin.US
	$(INSTALL_DATA) ./board-2.bin.189h-us.QCN6432 $(1)/lib/firmware/ath12k/QCN6432/hw1.0/board-2.bin.US
	$(INSTALL_DATA) ./board-2.bin.189h-ca.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin.CA
	$(INSTALL_DATA) ./board-2.bin.189h-ca.QCN6432 $(1)/lib/firmware/ath12k/QCN6432/hw1.0/board-2.bin.CA
	$(INSTALL_DATA) ./ipq5332_qcn6432.regdb $(1)/lib/firmware/ath12k/QCN6432/hw1.0/regdb.bin
endef

define Package/ath12k-wifi-indio-um-325be/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.um-325be.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.um-325be.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-sercomm-ap72tip/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.ap72tip.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.ap72tip.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-sercomm-ap72tip-v4/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.ap72tip-v4.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.ap72tip-v4.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-zyxel-nwa130be/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.nwa130be.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.nwa130be.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-zyxel-nwa50be/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN6432/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.nwa50be.QCN6432 $(1)/lib/firmware/ath12k/QCN6432/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.nwa50be.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
	$(INSTALL_DATA) ./ipq5332_qcn6432.regdb $(1)/lib/firmware/ath12k/QCN6432/hw1.0/regdb.bin
endef

define Package/ath12k-wifi-zyxel-nwa210be/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.nwa210be.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.nwa210be.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-cig-wf672/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.wf672-us.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin.US
	$(INSTALL_DATA) ./board-2.bin.wf672-us.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin.US
endef

define Package/ath12k-wifi-asterfusion-ap7330/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.ap7330.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin
	$(INSTALL_DATA) ./board-2.bin.ap7330.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin
endef

define Package/ath12k-wifi-cig-wf672b/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.wf672b-us.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin.US
	$(INSTALL_DATA) ./board-2.bin.wf672b-us.IPQ5332 $(1)/lib/firmware/ath12k/IPQ5332/hw1.0/board-2.bin.US
endef

define Package/ath12k-wifi-cig-wf197/install
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/
	$(INSTALL_DIR) $(1)/lib/firmware/ath12k/IPQ5424/hw1.0/
	$(INSTALL_DATA) ./board-2.bin.wf197-us.QCN92XX $(1)/lib/firmware/ath12k/QCN92XX/hw1.0/board-2.bin.US
	$(INSTALL_DATA) ./board-2.bin.wf197-us.IPQ5424 $(1)/lib/firmware/ath12k/IPQ5424/hw1.0/board-2.bin.US
endef

$(eval $(call BuildPackage,ath12k-wifi-cig-wf189))
$(eval $(call BuildPackage,ath12k-wifi-edgecore-eap105))
$(eval $(call BuildPackage,ath12k-wifi-edgecore-oap105))
$(eval $(call BuildPackage,ath12k-wifi-edgecore-eap106))
$(eval $(call BuildPackage,ath12k-wifi-emplus-wap7635))
$(eval $(call BuildPackage,ath12k-wifi-indio-um-325be))
$(eval $(call BuildPackage,ath12k-wifi-sonicfi-rap7110c-341x))
$(eval $(call BuildPackage,ath12k-wifi-sonicfi-rap7110w))
$(eval $(call BuildPackage,ath12k-wifi-sonicfi-rap7220c))
$(eval $(call BuildPackage,ath12k-wifi-sonicfi-rap750e-h))
$(eval $(call BuildPackage,ath12k-wifi-sonicfi-rap750e-s))
$(eval $(call BuildPackage,ath12k-wifi-sonicfi-rap750w-311a))
$(eval $(call BuildPackage,ath12k-wifi-cig-wf189w))
$(eval $(call BuildPackage,ath12k-wifi-cig-wf189h))
$(eval $(call BuildPackage,ath12k-wifi-sercomm-ap72tip))
$(eval $(call BuildPackage,ath12k-wifi-sercomm-ap72tip-v4))
$(eval $(call BuildPackage,ath12k-wifi-zyxel-nwa130be))
$(eval $(call BuildPackage,ath12k-wifi-zyxel-nwa50be))
$(eval $(call BuildPackage,ath12k-wifi-zyxel-nwa210be))
$(eval $(call BuildPackage,ath12k-wifi-cig-wf672))
$(eval $(call BuildPackage,ath12k-wifi-asterfusion-ap7330))
$(eval $(call BuildPackage,ath12k-wifi-cig-wf672b))
$(eval $(call BuildPackage,ath12k-wifi-cig-wf197))
