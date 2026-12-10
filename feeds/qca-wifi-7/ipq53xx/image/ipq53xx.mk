KERNEL_LOADADDR := 0x40000000

define Device/cig_wf189
  DEVICE_TITLE := CIG WF189
  DEVICE_DTS := ipq5332-cig-wf189
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-cig-wf189 ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += cig_wf189

define Device/sercomm_ap72tip
  DEVICE_TITLE := Sercomm AP72TIP
  DEVICE_DTS := ipq5332-sercomm-ap72tip
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-sercomm-ap72tip ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += sercomm_ap72tip

define Device/sercomm_ap72tip-v4
  DEVICE_TITLE := Sercomm AP72TIP-v4
  DEVICE_DTS := ipq5332-sercomm-ap72tip-v4
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-sercomm-ap72tip-v4 ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += sercomm_ap72tip-v4

define Device/cambium_x7_35x
  # The Cambium U-Boot cannot start a kernel loaded at the base of DRAM.
  KERNEL_LOADADDR := 0x41000000
  DEVICE_TITLE := Cambium X7-35X
  DEVICE_DTS := ipq5332-cambium-x7-35x
  DEVICE_DTS_DIR := ../dts
  # U-Boot selects the FIT configuration by board name.
  DEVICE_DTS_CONFIG := config@mi01.6-acadia
  # The default derived from the device name would be cambium,x7,35x.
  SUPPORTED_DEVICES := cambium,x7-35x
  IMAGES := sysupgrade.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.ubi := append-ubi
  KERNEL_INITRAMFS = kernel-bin | lzma | fit lzma $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb
  KERNEL = kernel-bin | lzma | fit lzma $$(KDIR)/image-$$(firstword $$(DEVICE_DTS)).dtb
  DEVICE_PACKAGES := ath12k-wifi-edgecore-eap105 ath12k-firmware-qcn92xx ath12k-firmware-ipq5332 uboot-envtools
endef
TARGET_DEVICES += cambium_x7_35x

define Device/edgecore_eap105
  DEVICE_TITLE := Edgecore EAP105
  DEVICE_DTS := ipq5332-edgecore-eap105
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-edgecore-eap105 ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += edgecore_eap105

define Device/edgecore_oap105
  DEVICE_TITLE := Edgecore OAP105
  DEVICE_DTS := ipq5332-edgecore-oap105
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@rdp472
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-edgecore-oap105 ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += edgecore_oap105

define Device/edgecore_eap106
  DEVICE_TITLE := Edgecore EAP106
  DEVICE_DTS := ipq5332-edgecore-eap106
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@rdp441-qca81xx
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  BLOCKSIZE := 256k
  PAGESIZE := 4096
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-edgecore-eap106 ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += edgecore_eap106

define Device/emplus_wap7635
  DEVICE_TITLE := EMPLUS WAP7635
  DEVICE_DTS := ipq5332-emplus-wap7635
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-emplus-wap7635 ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += emplus_wap7635

define Device/sonicfi_rap7110c_341x
  DEVICE_TITLE := SONICFI RAP7110C-341X
  DEVICE_DTS := ipq5332-sonicfi-rap7110c-341x
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  SUPPORTED_DEVICES := sonicfi,rap7110c-341x
  IMAGES := sysupgrade.bin mmc-factory.bin
  IMAGE/mmc-factory.bin := append-ubi | qsdk-ipq-factory-mmc
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  DEVICE_PACKAGES := ath12k-wifi-sonicfi-rap7110c-341x ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += sonicfi_rap7110c_341x

define Device/sonicfi_rap7110w
  DEVICE_TITLE := SONICFI RAP7110W
  DEVICE_DTS := ipq5332-sonicfi-rap7110w
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  SUPPORTED_DEVICES := sonicfi,rap7110w
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-sonicfi-rap7110w ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += sonicfi_rap7110w

define Device/sonicfi_rap7220c
  DEVICE_TITLE := SONICFI RAP7220C
  DEVICE_DTS := ipq5332-sonicfi-rap7220c
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.2
  SUPPORTED_DEVICES := sonicfi,rap7220c
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-sonicfi-rap7220c ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += sonicfi_rap7220c

define Device/sonicfi_rap750e_h
  DEVICE_TITLE := SONICFI RAP750E-H
  DEVICE_DTS := ipq5332-sonicfi-rap750e-h
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.3-c2
  SUPPORTED_DEVICES := sonicfi,rap750e-h
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-sonicfi-rap750e-h ath12k-firmware-ipq5332-peb -ath12k-firmware-qcn92xx
endef
TARGET_DEVICES += sonicfi_rap750e_h

define Device/sonicfi_rap750e_s
  DEVICE_TITLE := SONICFI RAP750E-S
  DEVICE_DTS := ipq5332-sonicfi-rap750e-s
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.3-c2
  SUPPORTED_DEVICES := sonicfi,rap750e-s
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-sonicfi-rap750e-s ath12k-firmware-ipq5332-peb -ath12k-firmware-qcn92xx
endef
TARGET_DEVICES += sonicfi_rap750e_s

define Device/sonicfi_rap750w_311a
  DEVICE_TITLE := SONICFI RAP750W-311A
  DEVICE_DTS := ipq5332-sonicfi-rap750w-311a
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.3-c2
  SUPPORTED_DEVICES := sonicfi,rap750w-311a
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-sonicfi-rap750w-311a ath12k-firmware-ipq5332-peb -ath12k-firmware-qcn92xx
endef
TARGET_DEVICES += sonicfi_rap750w_311a

define Device/cig_wf189w
  DEVICE_TITLE := CIG WF189W
  DEVICE_DTS := ipq5332-cig-wf189w
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi04.1
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-cig-wf189w ath12k-firmware-ipq5332-peb-peb
endef
TARGET_DEVICES += cig_wf189w


define Device/cig_wf189h
  DEVICE_TITLE := CIG WF189H
  DEVICE_DTS := ipq5332-cig-wf189h
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi04.1
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-cig-wf189h ath12k-firmware-ipq5332-peb-peb
endef
TARGET_DEVICES += cig_wf189h

define Device/zyxel_nwa130be
  DEVICE_TITLE := Zyxel NWA130BE
  DEVICE_DTS := ipq5332-zyxel-nwa130be
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  IMAGES := sysupgrade.bin nand-factory.bin nand-factory.ubi
  BLOCKSIZE := 256k
  PAGESIZE := 4096
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-zyxel-nwa130be ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += zyxel_nwa130be


define Device/zyxel_nwa50be
  DEVICE_TITLE := Zyxel NWA50BE
  DEVICE_DTS := ipq5332-zyxel-nwa50be
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.3
  IMAGES := sysupgrade.tar nand-factory.bin nand-factory.ubi
  BLOCKSIZE := 128k
  PAGESIZE := 2048
  IMAGE/sysupgrade.tar := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-zyxel-nwa50be ath12k-firmware-ipq5332-peb-peb -ath12k-firmware-qcn92xx
endef
TARGET_DEVICES += zyxel_nwa50be

define Device/zyxel_nwa210be
  DEVICE_TITLE := Zyxel NWA210BE
  DEVICE_DTS := ipq5332-zyxel-nwa210be
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  IMAGES := sysupgrade.tar nand-factory.bin nand-factory.ubi
  BLOCKSIZE := 128k
  PAGESIZE := 2048
  IMAGE/sysupgrade.tar := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-zyxel-nwa210be ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += zyxel_nwa210be

define Device/cig_wf672
  DEVICE_TITLE := CIG WF672
  DEVICE_DTS := ipq5332-cig-wf672
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  IMAGES := sysupgrade.bin mmc-factory.bin
  IMAGE/mmc-factory.bin := append-ubi | qsdk-ipq-factory-mmc
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  DEVICE_PACKAGES := ath12k-wifi-cig-wf672 ath12k-firmware-ipq5332 ath12k-firmware-qcn92xx
endef
TARGET_DEVICES += cig_wf672

define Device/asterfusion_ap7330
  DEVICE_TITLE := Asterfusion AP7330
  DEVICE_DTS := ipq5332-asterfusion-ap7330
  DEVICE_DTS_CONFIG := config@mi01.6
  DEVICE_DTS_DIR := ../dts
  SUPPORTED_DEVICES := asterfusion,AP7330 AP7330
  IMAGE/sysupgrade.tar := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-asterfusion-ap7330 ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += asterfusion_ap7330

define Device/cig_wf672b
  DEVICE_TITLE := CIG WF672B
  DEVICE_DTS := ipq5332-cig-wf672b
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  IMAGES := sysupgrade.tar mmc-factory.bin
  IMAGE/mmc-factory.bin := append-ubi | qsdk-ipq-factory-mmc
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  DEVICE_PACKAGES := ath12k-wifi-cig-wf672b ath12k-firmware-ipq5332 ath12k-firmware-qcn92xx
endef
TARGET_DEVICES += cig_wf672b

define Device/indio_um-325be
  DEVICE_TITLE := Indio UM-325BE
  DEVICE_DTS := ipq5332-indio-um-325be
  DEVICE_DTS_DIR := ../dts
  DEVICE_DTS_CONFIG := config@mi01.6
  IMAGES := sysupgrade.tar nand-factory.bin nand-factory.ubi
  IMAGE/sysupgrade.tar := sysupgrade-tar | append-metadata
  IMAGE/nand-factory.bin := append-ubi | qsdk-ipq-factory-nand
  IMAGE/nand-factory.ubi := append-ubi
  DEVICE_PACKAGES := ath12k-wifi-indio-um-325be ath12k-firmware-qcn92xx ath12k-firmware-ipq5332
endef
TARGET_DEVICES += indio_um-325be
