# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# This file is partly AI generated.

MY_PV="${PV}"

CHKL_TIMESTAMPS=(
	"media-libs/fontconfig-9999"
	"media-libs/freetype-9999"
	"x11-libs/cairo-9999"
)

FONT_VARIANTS=(
	128-dpi
	192-dpi
	bw
	cbdt
	colrv1
)

inherit chkl font secure-version

DESCRIPTION="A minimal config for using Noto colored emojis"
LICENSE="CC-PD"
KEYWORDS="~amd64"
IUSE="
${FONT_VARIANTS[@]}
ebuild_revision_4
"
REQUIRED_USE="
	^^ (
		${FONT_VARIANTS[@]}
	)
"
SLOT="0"
RDEPEND="
	>=media-libs/fontconfig-${FONTCONFIG_PV}
	>=media-libs/freetype-${FREETYPE_PV}[png]
	>=x11-libs/cairo-${CAIRO_PV}
	128-dpi? (
		|| (
			>=media-fonts/noto-color-emoji-3.054:3[128-dpi?]
			>=media-fonts/noto-color-emoji-bin-3.054:3[128-dpi?]
		)
	)
	192-dpi? (
		|| (
			>=media-fonts/noto-color-emoji-3.054:3[192-dpi?]
			>=media-fonts/noto-color-emoji-bin-3.054:3[192-dpi?]
		)
	)
	bw? (
		|| (
			<media-fonts/noto-color-emoji-2.038:0[bw?]
			<media-fonts/noto-color-emoji-bin-2.038:0[bw?]
		)
	)
	cbdt? (
		|| (
			<media-fonts/noto-color-emoji-3.054:0[cbdt?]
			<media-fonts/noto-color-emoji-bin-3.054:0[cbdt?]
		)
	)
	colrv1? (
		|| (
			>=media-fonts/noto-color-emoji-2.038:0[colrv1?]
			>=media-fonts/noto-color-emoji-bin-2.038:0[colrv1?]
		)
	)
"
DEPEND="${RDEPEND}"
SRC_URI=""
S="${WORKDIR}/${PN}-${PV}"
RESTRICT="nofetch"
FONT_CONF=(
	"${S}/61-noto.conf"
)

pkg_setup() {
	font_pkg_setup
}

src_unpack() {
	mkdir -p "${S}" || die
	cat "${FILESDIR}/61-noto-${MY_PV}.conf" > "${S}/61-noto.conf" || die

	local path="/usr/share/fonts/noto-color-emoji-bin"
	local emoji_family="Noto Color Emoji"

	if use 128-dpi ; then
		emoji_family="Noto 3D (128 DPI)"
	elif use 192-dpi ; then
		emoji_family="Noto 3D (192 DPI)"
	elif use bw ; then
		emoji_family="Noto Emoji Regular"
	elif use cbdt ; then
		emoji_family="Noto Color Emoji"
	elif use colrv1 ; then
		emoji_family="Noto COLRv1"
	fi

einfo "Making ${emoji_family} the preferred variant, followed by high fidelity variants, followed by lower fidelity variants."

	sed -i \
		-e "s|@NOTO_COLOR_EMOJI_PATH@|${path}|g" \
		-e "s|@EMOJI_FAMILY@|${emoji_family}|g" \
		"${S}/61-noto.conf" \
		|| die
}

src_configure() {
	chkl_check_many_timestamps
}

src_install() {
	font_src_install
	rm -rf "${ED}/usr/share/fonts" || die
}

pkg_postinst() {
	eselect "fontconfig" "enable" "61-noto.conf"
	font_pkg_postinst
ewarn
ewarn "To see emojis in your x11-term you need to switch to a utf8 locale."
ewarn "Try manually running \`fc-cache -fv\` on the non-root user account and"
ewarn "logging off all accounts to get X to work."
ewarn
}

pkg_postrm() {
einfo "Errors immediately below are okay."
	eselect "fontconfig" "disable" "61-noto.conf"
	font_pkg_postrm
}
