# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Versioning:
# <tagged release>_p<date in NotoColorEmoji.tmpl.ttx.tmpl>_p<tagged data or commit date>

# See NotoColorEmoji.tmpl.ttx.tmpl for versioning at col = 2 (0-based index)
# <namerecord nameID="5" platformID="3" platEncID="1" langID="0x409">

CHKL_TIMESTAMPS=(
	"media-libs/fontconfig-9999"
	"media-libs/freetype-9999"
	"x11-libs/cairo-9999"
)

inherit chkl font secure-version

DESCRIPTION="A prebuilt font for colored emojis"
HOMEPAGE="https://www.google.com/get/noto/#emoji-qaae-color"
LICENSE="OFL-1.1"
KEYWORDS="~amd64"
SLOT="3/$(ver_cut 1-2 ${PV})"
IUSE="128-dpi 128-dpi-flagsonly 128-dpi-noflags +192-dpi 192-dpi-flagsonly 192-dpi-noflags watch watch-flagsonly watch-noflags"
REQUIRED_USE="
	|| (
		128-dpi
		128-dpi-flagsonly
		128-dpi-noflags

		192-dpi
		192-dpi-flagsonly
		192-dpi-noflags

		watch
		watch-flagsonly
		watch-noflags
	)
"
RDEPEND="
	>=media-libs/fontconfig-${FONTCONFIG_PV}
	>=media-libs/freetype-${FREETYPE_PV}[png]
        >=x11-libs/cairo-${CAIRO_PV}
"
DEPEND="
        ${RDEPEND}
	dev-python/fonttools
"
EGIT_COMMIT="e20cbc2bbec1926686be9f9bee7d1d2cfa1fea0e"
GH_URI="https://github.com/googlefonts/noto-emoji/raw/${EGIT_COMMIT}/3D/fonts/"
SRC_URI="
	${GH_URI}/LICENSE -> ${P}.LICENSE
	128-dpi? (
		${GH_URI}/Noto-3D-128.ttf
			-> Noto-3D-128.ttf.${EGIT_COMMIT:0:7}
	)
	128-dpi-flagsonly? (
		${GH_URI}/Noto-3D-128-flagsonly.ttf
			-> Noto-3D-128-flagsonly.ttf.${EGIT_COMMIT:0:7}
	)
	128-dpi-noflags? (
		${GH_URI}/Noto-3D-128-noflags.ttf
			-> Noto-3D-128-noflags.ttf.${EGIT_COMMIT:0:7}
	)

	192-dpi? (
		${GH_URI}/Noto-3D-192.ttf
			-> Noto-3D-192.ttf.${EGIT_COMMIT:0:7}
	)
	192-dpi-flagsonly? (
		${GH_URI}/Noto-3D-192-flagsonly.ttf
			-> Noto-3D-192-flagsonly.ttf.${EGIT_COMMIT:0:7}
	)
	192-dpi-noflags? (
		${GH_URI}/Noto-3D-192-noflags.ttf
			-> Noto-3D-192-noflags.ttf.${EGIT_COMMIT:0:7}
	)

	watch? (
		${GH_URI}/Noto-3D-watch.ttf
			-> Noto-3D-watch.ttf.${EGIT_COMMIT:0:7}
	)
	watch-flagsonly? (
		${GH_URI}/Noto-3D-watch-flagsonly.ttf
			-> Noto-3D-watch-flagsonly.ttf.${EGIT_COMMIT:0:7}
	)
	watch-noflags? (
		${GH_URI}/Noto-3D-watch-noflags.ttf
			-> Noto-3D-watch-noflags.ttf.${EGIT_COMMIT:0:7}
	)
"
RESTRICT="mirror"
S="${WORKDIR}"
FONT_SUFFIX="ttf"
FONT_CONF=( )

src_unpack() {
	mkdir -p "${S}" || die
	cp "${DISTDIR}/${P}.LICENSE" "LICENSE" || die

	if use 128-dpi ; then
		cp "${DISTDIR}/Noto-3D-128.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-3D-128.ttf" || die
	fi

	if use 128-dpi-flagsonly ; then
		cp "${DISTDIR}/Noto-3D-128-flagsonly.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-3D-128-flagsonly.ttf" || die
	fi

	if use 128-dpi-noflags ; then
		cp "${DISTDIR}/Noto-3D-128-noflags.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-3D-128-noflags.ttf" || die
	fi

	if use 192-dpi ; then
		cp "${DISTDIR}/Noto-3D-192.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-3D-192.ttf" || die
	fi

	if use 192-dpi-flagsonly ; then
		cp "${DISTDIR}/Noto-3D-192-flagsonly.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-3D-192-flagsonly.ttf" || die
	fi

	if use 192-dpi-noflags ; then
		cp "${DISTDIR}/Noto-3D-192-noflags.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-3D-192-noflags.ttf" || die
	fi

	if use watch ; then
		cp "${DISTDIR}/Noto-3D-watch.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-3D-watch.ttf" || die
	fi

	if use watch-flagsonly ; then
		cp "${DISTDIR}/Noto-3D-watch-flagsonly.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-3D-watch-flagsonly.ttf" || die
	fi

	if use watch-noflags ; then
		cp "${DISTDIR}/Noto-3D-watch-noflags.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-3D-watch-noflags.ttf" || die
	fi

}

src_configure() {
	chkl_check_many_timestamps
}

src_install() {
	font_src_install
	docinto "licenses"
	dodoc "LICENSE"
}

pkg_postinst() {
	font_pkg_postinst
ewarn
ewarn "To see emojis in your x11-term you need to switch to a .utf8 suffixed"
ewarn "locale via \`eselect locale\`."
ewarn
ewarn "Try manually running \`fc-cache -fv\` on the non-root user account and"
ewarn "logging off all accounts to get X to work."
ewarn
ewarn "\`emerge noto-color-emoji-config\` from ebuild from oiledmachine-overlay"
ewarn "to get noto color emojis to display properly on firefox, google-chrome,"
ewarn "etc systemwide."
ewarn
einfo
einfo "TIP:  The following can correctly show 1 ZWJ emoji instead of the"
einfo "incorrectly rendered 2 emojis:"
einfo
einfo "gui-apps/contour"
einfo "gui-terms/foot"
einfo "gui-terms/ghostty"
einfo "x11-terms/rio"
einfo "x11-terms/wezterm"
einfo
ewarn
ewarn "The following may incorrectly render 2 emojis instead of 1 ZWJ emoji:"
ewarn
ewarn "gui-terms/alacritty"
ewarn "kde-apps/konsole"
ewarn "x11-terms/gnome-terminal"
ewarn "x11-terms/guake"
ewarn "x11-terms/kitty"
ewarn "x11-terms/st"
ewarn "x11-terms/tilix"
ewarn "x11-terms/xfce4-terminal"
ewarn "x11-terms/xterm"
ewarn
}
