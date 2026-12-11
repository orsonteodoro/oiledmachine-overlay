# Copyright 2022-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# This is a meta package
# D12, U22

CMAKE_MAKEFILE_GENERATOR="emake"

CHKL_TIMESTAMPS=(
	"dev-qt/qtbase-6.9999"
	"dev-qt/qtwebengine-6.9999"
)

inherit check-compiler-switch chkl cmake flag-o-matic secure-version xdg

S="${WORKDIR}/coolercontrol-${PV}/coolercontrol"
SRC_URI="
https://gitlab.com/coolercontrol/coolercontrol/-/archive/${PV}/coolercontrol-${PV}.tar.bz2
"

DESCRIPTION="A standalone desktop app for CoolerControl based on Qt6"
HOMEPAGE="
https://gitlab.com/coolercontrol/coolercontrol
https://gitlab.com/coolercontrol/coolercontrol/-/tree/main/coolercontrol
"
LICENSE="
	GPL-3+
"
KEYWORDS="~amd64"
SLOT="0/"$(ver_cut "1-2" "${PV}")
IUSE+=" wayland X ebuild_revision_1"
REQUIRED_USE="
	|| (
		wayland
		X
	)
"
RDEPEND+="
	>=dev-qt/qtbase-${QTBASE_6_PV}:6=[dbus,network,wayland?,widgets,X?]
	>=dev-qt/qtwebchannel-6:6=
	>=dev-qt/qtwebengine-${QTWEBENGINE_6_PV}:6=[widgets]
	~sys-apps/coolercontrold-${PV}:=
"
DEPEND+="
	${RDEPEND}
"
BDEPEND+="
	>=dev-build/cmake-3.19
	dev-build/automake
	dev-build/make
	sys-devel/gcc:=[cxx]
"

verify_qt_consistency() {
	local QT_SLOT="6"
	local QTCORE_PV=$(pkg-config --modversion "Qt${QT_SLOT}Core")

	local qt_pv_major=$(ver_cut 1 "${QTCORE_PV}")

	local L=(
		"Qt${QT_SLOT}DBus"
		"Qt${QT_SLOT}WebChannel"
		"Qt${QT_SLOT}WebEngine"
		"Qt${QT_SLOT}Widgets"
	)
	local QTPKG_PV
	local pkg_name
	for pkg_name in ${L[@]} ; do
		QTPKG_PV=$(pkg-config --modversion "${pkg_name}")
		if ver_test "${QTCORE_PV}" -ne "${QTPKG_PV}" ; then
eerror
eerror "Qt${QT_SLOT}Core is not the same version as ${pkg_name}."
eerror "Make them the same to continue."
eerror
eerror "Expected version (QtCore):\t\t${QTCORE_PV}"
eerror "Actual version (${pkg_name}):\t${QTPKG_PV}"
eerror
			die
		fi
	done
}

pkg_setup() {
ewarn "Do not emerge ${CATEGORY}/${PN} directly.  Emerge the sys-apps/coolercontrol metapackage instead."
	check-compiler-switch_start
}

src_configure() {
	chkl_check_many_timestamps
	export CC="${CHOST}-gcc"
	export CXX="${CHOST}-g++"
	export CPP="${CC} -E"

	check-compiler-switch_end
	if check-compiler-switch_is_flavor_slot_changed ; then
einfo "Detected compiler switch.  Removing LTO."
		filter-lto
	fi

	verify_qt_consistency
	cmake_src_configure
}

src_compile() {
	cmake_src_compile
}

src_install() {
	cmake_src_install
}

pkg_postinst() {
	xdg_pkg_postinst
}

pkg_postrm() {
	xdg_pkg_postrm
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
