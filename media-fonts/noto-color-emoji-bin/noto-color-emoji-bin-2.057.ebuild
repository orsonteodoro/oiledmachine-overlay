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
SLOT="0/$(ver_cut 1-2 ${PV})"
IUSE="+cbdt cbdt-emojicompat cbdt-flagsonly cbdt-noflags +cbdt-win +colrv1 colrv1-emojicompat colrv1-noflags"
REQUIRED_USE="
	|| (
		cbdt
		cbdt-emojicompat
		cbdt-flagsonly
		cbdt-noflags
		cbdt-win
		colrv1
		colrv1-emojicompat
		colrv1-noflags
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
GH_URI="https://github.com/googlefonts/noto-emoji/raw/${EGIT_COMMIT}/2D/fonts/"
SRC_URI="
	${GH_URI}/LICENSE -> ${P}.LICENSE
	cbdt? (
		${GH_URI}/NotoColorEmoji.ttf
			-> NotoColorEmoji.ttf.${EGIT_COMMIT:0:7}
	)
	cbdt-emojicompat? (
		${GH_URI}/NotoColorEmoji-emojicompat.ttf
			-> NotoColorEmoji-emojicompat.ttf.${EGIT_COMMIT:0:7}
	)
	cbdt-flagsonly? (
		${GH_URI}/NotoColorEmoji-flagsonly.ttf
			-> NotoColorEmoji-flagsonly.ttf.${EGIT_COMMIT:0:7}
	)
	cbdt-noflags? (
		${GH_URI}/NotoColorEmoji-noflags.ttf
			-> NotoColorEmoji-noflags.ttf.${EGIT_COMMIT:0:7}
	)
	cbdt-win? (
		${GH_URI}/NotoColorEmoji_WindowsCompatible.ttf
			-> NotoColorEmoji_WindowsCompatible.ttf.${EGIT_COMMIT:0:7}
	)
	colrv1? (
		${GH_URI}/Noto-COLRv1.ttf
			-> Noto-COLRv1.ttf.${EGIT_COMMIT:0:7}
	)
	colrv1-emojicompat? (
		${GH_URI}/Noto-COLRv1-emojicompat.ttf
			-> Noto-COLRv1-emojicompat.ttf.${EGIT_COMMIT:0:7}
	)
	colrv1-noflags? (
		${GH_URI}/Noto-COLRv1-noflags.ttf
			-> Noto-COLRv1-noflags.ttf.${EGIT_COMMIT:0:7}
	)
"
RESTRICT="mirror"
S="${WORKDIR}"
FONT_SUFFIX="ttf"
FONT_CONF=( )

src_unpack() {
	mkdir -p "${S}" || die
	cp "${DISTDIR}/${P}.LICENSE" "LICENSE" || die

	if use cbdt ; then
		cp "${DISTDIR}/NotoColorEmoji.ttf.${EGIT_COMMIT:0:7}" \
			"NotoColorEmoji.ttf" || die
	fi

	if use cbdt-emojicompat ; then
		cp "${DISTDIR}/NotoColorEmoji-emojicompat.ttf.${EGIT_COMMIT:0:7}" \
			"NotoColorEmoji-emojicompat.ttf" || die
	fi

	if use cbdt-flagsonly ; then
		cp "${DISTDIR}/NotoColorEmoji-flagsonly.ttf.${EGIT_COMMIT:0:7}" \
			"NotoColorEmoji-flagsonly.ttf" || die
	fi

	if use cbdt-noflags ; then
		cp "${DISTDIR}/NotoColorEmoji-noflags.ttf.${EGIT_COMMIT:0:7}" \
			"NotoColorEmoji-noflags.ttf" || die
	fi

	if use cbdt-win ; then
		cp "${DISTDIR}/NotoColorEmoji_WindowsCompatible.ttf.${EGIT_COMMIT:0:7}" \
			"NotoColorEmoji_WindowsCompatible.ttf" || die
	fi

	if use colrv1 ; then
		cp "${DISTDIR}/Noto-COLRv1.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-COLRv1.ttf" || die
	fi

	if use colrv1-emojicompat ; then
		cp "${DISTDIR}/Noto-COLRv1-emojicompat.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-COLRv1-emojicompat.ttf" || die
	fi

	if use colrv1-noflags ; then
		cp "${DISTDIR}/Noto-COLRv1-noflags.ttf.${EGIT_COMMIT:0:7}" \
			"Noto-COLRv1-noflags.ttf" || die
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
