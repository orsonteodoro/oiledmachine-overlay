# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CFLAGS_HARDENED_CI_SANITIZERS="asan"
CFLAGS_HARDENED_CI_SANITIZERS_GCC_COMPAT="9" # F31
CFLAGS_HARDENED_LANGS="c-lang"
CFLAGS_HARDENED_USE_CASES="network security-critical sensitive-data untrusted-data"
CFLAGS_HARDENED_VULNERABILITY_HISTORY="CE DOS IO IU NPD OOBR SO UAF"

FALLBACK_COMMIT="a320c105a94dfb5e050e9cbda8f1450ec12632fd"
EGIT_BRANCH="master"

CHKL_TIMESTAMPS=(
	"app-arch/brotli-9999"
	"dev-db/sqlite-9999"
	"dev-libs/glib-2.91.9999"
	"net-fs/samba-9999"
	"net-libs/gnutls-3.8.9999"
	"net-libs/nghttp2-9999"
)

inherit cflags-hardened chkl gnome.org meson-multilib secure-version vala xdg

DESCRIPTION="HTTP client/server library for GNOME"
HOMEPAGE="https://libsoup.gnome.org"

LICENSE="LGPL-2.1+"
API_VERSION="3.0"
SLOT="${API_VERSION}"

KEYWORDS="~alpha ~amd64 ~arm ~arm64 ~hppa ~loong ~mips ~ppc ~ppc64 ~riscv ~s390 ~sparc ~x86"
IUSE+="
+brotli gssapi gtk-doc +introspection samba ssl sysprof test +vala
ebuild_revision_15
"
REQUIRED_USE="vala? ( introspection )"
RESTRICT="!test? ( test )"

DEPEND="
	>=dev-db/sqlite-${SQLITE_PV}:3=[${MULTILIB_USEDEP}]
	>=dev-libs/glib-${GLIB_PV}:2=[${MULTILIB_USEDEP}]
	>=net-libs/libpsl-${LIBPSL_PV}:=[${MULTILIB_USEDEP}]
	>=net-libs/nghttp2-${NGHTTP2_PV}:=[${MULTILIB_USEDEP}]
	>=virtual/zlib-${ZLIB_PV}:=
	brotli? (
		>=app-arch/brotli-${BROTLI_PV}:=[${MULTILIB_USEDEP}]
	)
	gssapi? (
		virtual/krb5:*[${MULTILIB_USEDEP}]
	)
	introspection? (
		>=dev-libs/gobject-introspection-${GOBJECT_INTROSPECTION_PV}:=
	)
	samba? (
		>=net-fs/samba-${SAMBA_PV}:=
	)
	sysprof? (
		>=dev-util/sysprof-capture-3.40.1:4=[${MULTILIB_USEDEP}]
	)
"
RDEPEND="${DEPEND}
	>=net-libs/glib-networking-2.70_alpha[ssl?,${MULTILIB_USEDEP}]
"
BDEPEND="
	>=dev-libs/glib-${GLIB_PV}
	>=sys-devel/gettext-0.19.8
	dev-util/glib-utils
	virtual/pkgconfig
	gtk-doc? (
		>=dev-util/gi-docgen-2021.1
		app-text/docbook-xml-dtd:4.1.2
	)
	vala? (
		$(vala_depend)
	)
	test? (
		>=net-libs/gnutls-${GNUTLS_PV}[pkcs11]
	)
"
#	test? (	www-servers/apache[ssl,apache2_modules_auth_digest,apache2_modules_alias,apache2_modules_auth_basic,
#		apache2_modules_authn_file,apache2_modules_authz_host,apache2_modules_authz_user,apache2_modules_dir,
#		apache2_modules_mime,apache2_modules_proxy,apache2_modules_proxy_http,apache2_modules_proxy_connect]
#		dev-lang/php[apache2,xmlrpc]
#		net-misc/curl
#		net-libs/glib-networking[ssl])"

PATCHES=(
	# Disable apache tests until they are usable on Gentoo, bug #326957
	"${FILESDIR}"/disable-apache-tests.patch
)

src_unpack() {
	if [[ "${PV}" =~ "9999" ]] ; then
		if in_iuse fallback-commit && use fallback-commit ; then
			EGIT_COMMIT="${FALLBACK_COMMIT}"
		fi
		git-r3_fetch
		git-r3_checkout
	else
		unpack ${A}
	fi
	local actual_api_version=$(grep -E -e "apiversion = '[0-9.]+'" "${S}/meson.build" | cut -f 2 -d "'")
	local expected_api_version="${API_VERSION}"
	if ver_test "${actual_api_version}" "-ne" "${expected_api_version}" ; then
eerror "QA:  Update API_VERSION in the ebuild."
eerror "Actual API_VERSION:  ${actual_api_version}"
eerror "Expected API_VERSION:  ${expected_api_version}"
		die
	fi
}

src_prepare() {
	default
	use vala && vala_setup
	xdg_environment_reset
	# https://gitlab.gnome.org/GNOME/libsoup/issues/159 - could work with libnss-myhostname
	sed -e '/hsts/d' -i tests/meson.build || die
}

src_configure() {
	chkl_check_many_timestamps
	cflags-hardened_append
	# FIXME: we need addpredict to workaround bug #324779 until
	# root cause (bug #249496) is solved
	# But unnecessary while apache tests are disabled
	#addpredict /usr/share/snmp/mibs/.index

	multilib-minimal_src_configure
}

multilib_src_configure() {
	local emesonargs=(
		# Avoid auto-magic, built-in feature of meson
		-Dauto_features=enabled

		$(meson_feature gssapi)
		$(meson_feature samba ntlm)
		$(meson_feature brotli)
		-Dntlm_auth="${EPREFIX}/usr/bin/ntlm_auth"
		-Dtls_check=false # disables check, we still rdep on glib-networking
		$(meson_native_use_feature introspection)
		$(meson_native_use_feature vala vapi)
		$(meson_native_use_feature gtk-doc docs)
		-Ddoc_tests=false
		$(meson_use test tests)
		-Dautobahn=disabled
		-Dinstalled_tests=false
		$(meson_feature sysprof)
		$(meson_feature test pkcs11_tests)
	)
	meson_src_configure
}

multilib_src_install_all() {
	if use gtk-doc; then
		mkdir -p "${ED}"/usr/share/gtk-doc/html/ || die
		mv "${ED}"/usr/share/doc/libsoup-3.0 "${ED}"/usr/share/gtk-doc/html/ || die
	fi
}
