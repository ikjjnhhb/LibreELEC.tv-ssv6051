# SPDX-License-Identifier: GPL-2.0-or-later
# Copyright (C) 2009-2016 Stephan Raue (stephan@openelec.tv)

PKG_NAME="wlan-firmware"
PKG_VERSION="c0ad2587a8037ca430fd887602bd739d769fdbc5"
PKG_SHA256="cd019a209f1dd0c76caa9cf382231e86ef07e4448ff3c81b3d1d76b6bde6ca67"
PKG_LICENSE="LicenseRef-Free-to-use"
PKG_SITE="https://github.com/LibreELEC/wlan-firmware"
PKG_URL="https://github.com/LibreELEC/wlan-firmware/archive/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_TARGET="toolchain"
PKG_LONGDESC="wlan-firmware: firmwares for various WLAN drivers"
PKG_TOOLCHAIN="manual"

SSV6051_FIRMWARE_REV="4f33a9c67bb8e6d4e7bb6ccb3adf39d56fcf84ab"
SSV6051_FIRMWARE_BASE="https://raw.githubusercontent.com/armbian/firmware/${SSV6051_FIRMWARE_REV}"
SSV6051_SW_SHA256="1885f3ea51a62b0773893f0eb86cab406bfec112976e230b9052449f457cb982"
SSV6051_CFG_SHA256="577deee45b88f49d447996053628d2033d02100bacf41654c62e83cca98777ec"

make_target() {
  mkdir -p "${PKG_BUILD}/ssv6051"

  curl -fL --retry 3 "${SSV6051_FIRMWARE_BASE}/ssv6051-sw.bin" \
    -o "${PKG_BUILD}/ssv6051/ssv6051-sw.bin"
  curl -fL --retry 3 "${SSV6051_FIRMWARE_BASE}/ssv6051-wifi.cfg" \
    -o "${PKG_BUILD}/ssv6051/ssv6051-wifi.cfg"

  (
    cd "${PKG_BUILD}/ssv6051"
    printf '%s  %s\n' \
      "${SSV6051_SW_SHA256}" "ssv6051-sw.bin" \
      "${SSV6051_CFG_SHA256}" "ssv6051-wifi.cfg" | sha256sum -c -
  )
}

makeinstall_target() {
  DESTDIR=${INSTALL}/$(get_kernel_overlay_dir) ./install
}

post_makeinstall_target() {
  FW_TARGET_DIR="${INSTALL}/$(get_full_firmware_dir)"

  mkdir -p "${FW_TARGET_DIR}"
  cp "${PKG_BUILD}/ssv6051/ssv6051-sw.bin" \
     "${PKG_BUILD}/ssv6051/ssv6051-wifi.cfg" \
     "${FW_TARGET_DIR}/"
}
