# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# U 22.04
# See MediaInfoLib/Project/GNU/libmediainfo.dsc

MY_PN="MediaInfo"

CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"

CHKL_TIMESTAMPS=(
	"dev-libs/glib-2.91.9999"
	"dev-libs/libxml2-9999"
	"media-libs/libzen-9999"
	"net-misc/curl-9999"
)

inherit autotools cflags-hardened check-compiler-switch chkl edos2unix flag-o-matic secure-version multilib-minimal

if [[ "${PV}" =~ "9999" ]] ; then
	INTERNAL_VERSION="26.10"
	SUBSLOT=$(ver_cut "1-2" "${INTERNAL_VERSION}")
	EGIT_BRANCH="master"
	EGIT_REPO_URI="https://github.com/MediaArea/MediaInfoLib.git"
	FALLBACK_COMMIT="b27f60adab01755456e008631d55d542d94081da"
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	inherit git-r3
	S="${WORKDIR}/${P}"
else
	SUBSLOT=$(ver_cut "1-2" "${PV}")
	S="${WORKDIR}/${MY_PN}Lib"
	SRC_URI="https://mediaarea.net/download/source/${PN}/${PV}/${P/-/_}.tar.xz"
fi

DESCRIPTION="MediaInfo libraries"
HOMEPAGE="
https://mediaarea.net/mediainfo/
https://github.com/MediaArea/MediaInfoLib
"
LICENSE="BSD-2"
KEYWORDS="~amd64 ~arm64"
# Tests try to fetch data from online sources.
RESTRICT="test"
SLOT="0/${SUBSLOT}"
IUSE+="
curl doc mms static-libs
ebuild_revision_1
"
DEPEND+="
	>=dev-libs/glib-${GLIB_PV}:=[${MULTILIB_USEDEP}]
	>=dev-libs/libxml2-${LIBXML2_PV}:=[${MULTILIB_USEDEP}]
	>=media-libs/libzen-${LIBZEN_PV}:=[${MULTILIB_USEDEP},static-libs=]
	>=virtual/zlib-${ZLIB_PV}:=[${MULTILIB_USEDEP}]
	curl? (
		>=net-misc/curl-${CURL_PV}:=[${MULTILIB_USEDEP}]
	)
	mms? (
		>=media-libs/libmms-0.6.4:=[${MULTILIB_USEDEP},static-libs=]
	)
"
RDEPEND+="
	${DEPEND}
"
BDEPEND+="
	>=app-text/tofrodos-1.7.13
	>=dev-util/pkgconf-1.8.0[${MULTILIB_USEDEP},pkg-config(+)]
	doc? (
		>=app-text/doxygen-1.9.1
	)
"

pkg_setup() {
	check-compiler-switch_start
}

src_unpack() {
	if [[ "${PV}" =~ "9999" ]] ; then
		if in_iuse fallback-commit && use fallback-commit ; then
			EGIT_COMMIT="${FALLBACK_COMMIT}"
		fi
		git-r3_src_unpack
	else
		unpack ${A}
	fi
	local a=$(grep "MediaInfoLib_MAJOR_VERSION" "${S}/Project/CMake/CMakeLists.txt" | head -n 1 | grep -E -o -e "[0-9]+")
	local b=$(grep "MediaInfoLib_MINOR_VERSION" "${S}/Project/CMake/CMakeLists.txt" | head -n 1 | grep -E -o -e "[0-9]+")
	local actual_subslot="${a}.${b}"
	local expected_subslot="${SUBSLOT}"
	if ver_test "${actual_subslot}" "-ne" "${expected_subslot}" ; then
eerror "QA:  Update INTERNAL_VERSION, PV"
eerror "Actual subslot:  ${actual_subslot}"
eerror "Expected subslot:  ${expected_subslot}"
		die
	fi
}

src_prepare() {
	cd "${S}/Project/GNU/Library" || die
	eapply_user

	sed -i 's:-O2::' "configure.ac" || die

	append-cppflags -DMEDIAINFO_LIBMMS_DESCRIBE_SUPPORT=0

	eautoreconf
	multilib_copy_sources
}

multilib_src_configure() {
	chkl_check_many_timestamps

	check-compiler-switch_end

	cflags-hardened_append

	if is-flagq "-flto*" && check-compiler-switch_is_lto_changed ; then
	# Prevent static-libs IR mismatch.
einfo "Detected compiler switch.  Disabling LTO."
		filter-lto
	fi

	cd "${BUILD_DIR}/Project/GNU/Library" || die
	eautoreconf
	econf \
		--enable-shared \
		--with-libtinyxml2 \
		$(use_with curl libcurl) \
		$(use_with mms libmms) \
		$(use_enable static-libs static) \
		$(use_enable static-libs staticlibs)
}

multilib_src_compile() {
	cd "${BUILD_DIR}/Project/GNU/Library" || die
	default

	if use doc; then
		cd "${WORKDIR}"/${MY_PN}Lib/Source/Doc
		doxygen Doxyfile || die
	fi
}

multilib_src_install() {
	cd "${BUILD_DIR}/Project/GNU/Library" || die
	if use doc; then
		local HTML_DOCS=(
			"${WORKDIR}"/${MY_PN}Lib/Doc/*.html
		)
	fi

	default

	edos2unix ${PN}.pc #414545
	insinto /usr/$(get_libdir)/pkgconfig
	doins ${PN}.pc

	for x in ./ Archive Audio Duplicate Export Image \
		Multiple Reader Tag Text Video; do
		insinto /usr/include/${MY_PN}/${x}
		doins "${WORKDIR}"/${MY_PN}Lib/Source/${MY_PN}/${x}/*.h
	done

	insinto /usr/include/${MY_PN}DLL
	doins "${WORKDIR}"/${MY_PN}Lib/Source/${MY_PN}DLL/*.h

	dodoc "${WORKDIR}"/${MY_PN}Lib/*.txt

	find "${ED}" -name '*.la' -delete || die
}
