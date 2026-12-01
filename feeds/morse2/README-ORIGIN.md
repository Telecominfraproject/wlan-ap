# Origin of this feed

Morse Micro's 2.0.0 HaLow (802.11ah) stack, imported from Morse Micro's public
`morse-feed` repository, branch `3.1-dev`
(https://github.com/MorseMicro/morse-feed/tree/3.1-dev): the `essentials/`
packages, `include/` and the LICENSE. `include/morse_version.mk` selects the
`mm8108-2.0.0` release (numeric 2.0.0) for the driver, firmware, board
configuration, `morse_cli` and `hostapd_s1g`. The same driver line drives the
MM8108 and the MM6108; MM6108 builds take their firmware from the
`mm6108-2.0.1` tag.

It sits next to `feeds/morse` (Morse 1.17.8, used for USB HaLow). Both feeds
provide the same package names, so a profile includes only one of them.

## Changes made for wlan-ap's build system

* `PKG_VERSION := $(MORSE_FEED_NUMERIC_VERSION)` with
  `PKG_SOURCE_VERSION := $(MORSE_FEED_SOURCE_VERSION)`: apk needs numeric
  package versions, the sources are still fetched at Morse's tag.
* `PKG_SOURCE_MIRROR := 0` removed feed-wide: on wlan-ap's `download.mk` it
  renders an empty git download command.
* `PKG_MIRROR_HASH := skip` on git-sourced packages.
* `include/morse_driver_common.mk`: `EXTRA_CFLAGS += -Wno-error=missing-prototypes`
  (kernel 6.8 and later enable `-Wmissing-prototypes`; Morse builds with `-Werror`).
* `morse-regdb` 2.7.0 builds from the cached `channels.csv` (the upstream
  source is a private repository).
* An SPDX `BSD-3-Clause` header line on the five hostapd ubus / build-feature
  source files `hostapd_s1g` carries (hostapd's own BSD licence), as wlan-ap's
  C style check requires on new C files.

## Changes to Morse's code

* `morse_driver` patch `019-sdio-guard-host-enable_sdio_irq-before-calling-it`:
  the SDIO power-save path calls the optional `enable_sdio_irq` host callback
  without checking it. The MT7621 SDIO host does not implement it, so a
  station oopses on its first power-save transition after associating.

## Using it

Package names: `kmod-morse`, `morse-fw-8108` / `morse-fw-6108`,
`morse-board-config`, `morsecli`, `hostapd_s1g`, `wpa_supplicant_s1g`,
`morse-regdb`, `netifd-morse`. `profiles/halow-morse2.yml` adds the feed and
the common packages; a board profile adds its firmware package and the bus
selection, e.g. `CONFIG_MORSE_SDIO=y` (and `CONFIG_MORSE_CHIP_MM61X=y` for an
MM6108).
