# Copyright 2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

S="${WORKDIR}"

DESCRIPTION="Virtual for coreutils implementations"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="
ebuild_revision_7
"

src_install() {
	exeinto "/"
	doexe "${FILESDIR}/switch-coreutils"
}

pkg_postinst() {
einfo
einfo "The switch-coreutils muxer has been installed."
einfo "You must use it to set up symlinks to uutils coreutils from either"
einfo "SystemRescue, Minimal Installation CD, or a rescue partition (containing"
einfo "SystemRescue, Minimal Installation CD, or stage3).  See also"
einfo "https://wiki.gentoo.org/wiki/LiveUSB"
einfo "https://www.system-rescue.org/"
einfo
einfo
einfo "To switch, use one of the following with one of the boot disks:"
einfo
einfo "/mnt/gentoo/switch-coreutils gnu /mnt/gentoo"
einfo "/mnt/gentoo/switch-coreutils uutils /mnt/gentoo"
einfo "/mnt/gentoo/switch-coreutils uutils-bin /mnt/gentoo"
einfo
einfo "Before switching or unemerging sys-apps/coreutils make a backup of"
einfo "/bin, /usr/bin to /lib/coreutils-backup or use the backup USE flag"
einfo "with the sys-apps/coreutils ebuild."
einfo
einfo "To satisfy sys-apps/coreutils for @system without uninstalling conflicts:"
einfo
einfo "mkdir -p /etc/portage/profile"
einfo "echo \"sys-apps/coreutils-9.5\" >> /etc/portage/profile/package.provided"
einfo
einfo "To fix the sys-apps/coreutils re-install clobber, see the"
einfo "/etc/portage/bashrc postinst hook script at"
einfo
einfo "https://github.com/orsonteodoro/oiledmachine-overlay/blob/master/metadata/news/2026-12-06-uutils-coreutils-ready/2026-12-06-uutils-coreutils-ready.txt"
einfo
}

# OILEDMACHINE-OVERLAY-TEST:  PASSED (20261206, INTERACTIVE)
