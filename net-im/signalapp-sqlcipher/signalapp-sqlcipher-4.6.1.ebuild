# Copyright 2024-2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PN="sqlcipher"

CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"

FLAVOR="-f_barrierfsync"

inherit cflags-hardened

if [[ "${PV}" =~ "9999" ]] ; then
	FALLBACK_COMMIT="cded2fc0258340b6586c92fa73d80bde268cf40f"
	EGIT_BRANCH="master"
	EGIT_CHECKOUT_DIR="${WORKDIR}/${MY_PN}-${PV}${FLAVOR}"
	EGIT_REPO_URI="https://github.com/signalapp/sqlcipher.git"
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	S="${WORKDIR}/${P}"
	inherit git-r3
else
	KEYWORDS="~amd64"
	S="${WORKDIR}/${MY_PN}-${PV}${FLAVOR}"
	SRC_URI="
https://github.com/signalapp/sqlcipher/archive/refs/tags/v${PV}${FLAVOR}.tar.gz
	-> ${P}${FLAVOR}.tar.gz
	"
fi

DESCRIPTION="SQLCipher is a standalone fork of the SQLite database library that adds 256 bit AES database encryption, on-the-fly (OTF) encryption, tamper detection, memory sanitization, strong key derivation"
HOMEPAGE="
	https://github.com/signalapp/sqlcipher
"
LICENSE="
	BSD
"
RESTRICT="mirror"
SLOT="0/"$(ver_cut "1-2" "${PV}")
IUSE+=" libtomcrypt nss openssl"
REQUIRED_USE="
	^^ (
		libtomcrypt
		nss
		openssl
	)
"
RDEPEND+="
"
DEPEND+="
	${RDEPEND}
"
BDEPEND+="
"
DOCS=( "CHANGELOG.md" "README.md" )

src_unpack() {
	if [[ "${PV}" =~ "9999" ]] ; then
		use fallback-commit && EGIT_COMMIT="${FALLBACK_COMMIT}"
		git-r3_fetch
		git-r3_checkout
	else
		unpack ${A}
	fi
}

src_configure() {
	cflags-hardened_append

	append-cflags -DSQLITE_HAS_CODEC

	# See
	# https://github.com/signalapp/sqlcipher/blob/v4.6.1-f_barrierfsync/Makefile.in#L81
	# https://github.com/signalapp/sqlcipher/blob/v4.6.1-f_barrierfsync/src/main.c#L2636
	append-cflags -DSQLITE_TEMP_STORE=${SQLITE_TEMP_STORE_LEVEL:-2} # 2=Memory


	if use libtomcrypt ; then
		append-ldflags $(pkg-config --libs libtomcrypt)
	elif use nss ; then
		append-ldflags $(pkg-config --libs nss)
	elif use openssl ; then
		append-ldflags $(pkg-config --libs openssl)
	fi

	local myopts=(
		--prefix="/usr/lib/signal/sqlcipher"
		--enable-tempstore=yes
	)
	econf \
		${myopts[@]} \
		TCLLIBDIR="/usr/lib/signal/sqlcipher/$(get_libdir)/tcl8.6/sqlite3"
}

src_compile() {
	emake
}

src_install() {
	emake DESTDIR="${D}" install
	docinto "licenses"
	dodoc "LICENSE.md"
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
