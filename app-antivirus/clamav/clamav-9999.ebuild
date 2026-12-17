# Copyright 2023-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# D12, U24

# This ebuild fork uses AI interfence for security fix.

# The lockfile should be updated once a week for security reasons.

# Upstream are working on updating clamav's LLVM bytecode interpreter to work
# with later versions of LLVM, but it's not ready yet. See:
# https://github.com/Cisco-Talos/clamav/issues/581
# This does not impact the ability of the package to build with llvm/clang otherwise.

# LLVM 14 support is complete.
# LLVM 15 support is a Work In Progress (WIP)
# LLVM 16 support is a Work In Progress (WIP)

# Require acct-{user,group}/clamav at build time so that we can set
# the permissions on /var/lib/clamav in src_install rather than in
# pkg_postinst; calling "chown" on the live filesystem scares me.

# OpenSSL-3 required for license compatibility
# The dev-libs/libmspack version has been lowered in this ebuild.

# rust-bin < 1.71 has an executable stack
# which is not supported on selinux #911589

# TODO:
# Manually bump flate2 = "1" to flate2 = "1.1.2" in files/1.4.3/libclamav_rust/Cargo.toml

# EOL status:  https://docs.clamav.net/faq/faq-eol.html

MY_P="${P//_/-}"

inherit secure-version

CFLAGS_HARDENED_ASSEMBLERS="inline nasm"
CFLAGS_HARDENED_AUTO_SANITIZE_EXCLUDE="asan msan ubsan"
CFLAGS_HARDENED_BUILDFILES_SANITIZERS="asan msan ubsan"
CFLAGS_HARDENED_LANGS="asm c-lang cxx"
#CFLAGS_HARDENED_SANITIZERS="address"
#CFLAGS_HARDENED_SANITIZERS="undefined" # with llvm all unit test fail for both asan, ubsan
#CFLAGS_HARDENED_SANITIZERS_COMPAT="gcc"
CFLAGS_HARDENED_TOLERANCE="4.0"
CFLAGS_HARDENED_TRAPV=0
CFLAGS_HARDENED_USE_CASES="jit network security-critical sensitive-data untrusted-data"
# Sanitizers are broken during tests
CFLAGS_HARDENED_VTABLE_VERIFY=1
CFLAGS_HARDENED_VULNERABILITY_HISTORY="BO CE DF HO UAF"
GENERATE_LOCKFILE=0
MITIGATION_DATE="Jun 18, 2025"
MITIGATION_URI="https://blog.clamav.net/2025/06/clamav-143-and-109-security-patch.html"
PYTHON_COMPAT=( "python3_"{12,13} ) # CI versions
RUST_MAX_VER="${RUST_LLVM_22_PV}"
RUST_MIN_VER="${RUST_LLVM_22_PV}"
RUST_PV="${RUST_MAX_VER}"
RUSTFLAGS_HARDENED_USE_CASES="jit network security-critical sensitive-data untrusted-data"
RUSTFLAGS_HARDENED_TOLERANCE="4.0"

PYTEST_PV="7.2.0"

VULNERABILITIES_FIXED=(
)

# QA:  When updating the lockfiles
# Fix for CVE-2026-46671 (GHSA-4j5m-wc25-pvh7)
# 1. Edit libclamav_rust/Cargo.toml
# 2. Change to onenote_parser = "1.1.1"
# 3. cd libclamav_rust
# 4. cargo update -p onenote_parser
# 5. cd ..
# 6. cargo generate-lockfile
# 7. cargo audit
declare -A GIT_CRATES=(
# QA: Manually remove ?tag=1.2.4
[clam-sigutil]="https://github.com/Cisco-Talos/clamav-signature-util;7cfeb7f630ce472239f5b0a794b62df7f592acc7;clamav-signature-util-%commit%" # 1.2.4
)

# From "./convert-cargo-lock.sh 9999 9999" \
CRATES="
adler2-2.0.1
aho-corasick-1.1.5
aligned-0.4.3
aligned-vec-0.6.4
android_system_properties-0.1.6
anstream-1.0.0
anstyle-1.0.14
anstyle-parse-1.0.0
anstyle-query-1.1.5
anstyle-wincon-3.0.11
anyhow-1.0.104
arbitrary-1.5.0
arg_enum_proc_macro-0.3.4
arrayvec-0.7.8
as-slice-0.2.1
autocfg-1.5.1
av1-grain-0.2.5
avif-serialize-0.8.9
av-scenechange-0.14.1
base64-0.21.7
bindgen-0.65.1
bit_field-0.10.4
bitflags-1.3.2
bitflags-2.13.2
bit-set-0.5.3
bitstream-io-4.10.0
bit-vec-0.6.3
block-buffer-0.10.4
built-0.8.1
bumpalo-3.20.4
bytemuck-1.25.2
byteorder-1.5.0
byteorder-lite-0.1.0
bytes-1.12.2
bzip2-rs-0.1.2
cbindgen-0.25.0
cc-1.11.2
cexpr-0.6.0
cfg-if-1.0.5
change-case-0.2.0
chrono-0.4.45
clang-sys-1.9.1
clap-4.6.9
clap_builder-4.6.7
clap_derive-4.6.9
clap_lex-1.1.2
colorchoice-1.0.5
color_quant-1.1.0
core_detect-1.0.0
core-foundation-sys-0.8.7
cpufeatures-0.2.17
crc32fast-1.5.5
crossbeam-deque-0.8.8
crossbeam-epoch-0.9.21
crossbeam-utils-0.8.23
crunchy-0.2.4
crypto-common-0.1.7
delharc-0.6.2
digest-0.10.7
displaydoc-0.2.7
downcast-rs-2.0.2
either-1.19.0
either_n-0.2.0
encoding_rs-0.8.44
enumflags2-0.7.12
enumflags2_derive-0.7.12
enum-primitive-derive-0.3.0
enum-variants-strings-0.3.0
enum-variants-strings-derive-0.3.0
equator-0.4.2
equator-macro-0.4.2
equivalent-1.0.3
errno-0.3.15
exr-1.74.3
fancy-regex-0.3.5
fastrand-2.5.0
fax-0.2.7
fdeflate-0.3.7
filetime-0.2.30
find-msvc-tools-0.1.15
flate2-1.1.11
flexi_logger-0.30.2
foreign-types-0.3.2
foreign-types-shared-0.1.1
form_urlencoded-1.2.2
futures-core-0.3.34
futures-task-0.3.34
futures-util-0.3.34
generic-array-0.14.7
getrandom-0.3.4
getrandom-0.4.3
gif-0.14.2
glob-0.3.4
half-2.7.1
hashbrown-0.12.3
hashbrown-0.17.1
heck-0.4.1
heck-0.5.0
hex-0.4.3
hex-literal-0.4.1
hex-literal-1.1.0
home-0.5.12
humantime-2.4.0
iana-time-zone-0.1.65
iana-time-zone-haiku-0.1.2
icu_collections-2.4.0
icu_locale_core-2.4.0
icu_normalizer-2.4.0
icu_normalizer_data-2.4.0
icu_properties-2.4.0
icu_properties_data-2.4.0
icu_provider-2.4.0
idna-1.1.0
idna_adapter-1.2.2
image-0.25.10
image-webp-0.2.4
imgref-1.12.3
indexmap-1.9.3
indexmap-2.14.2
interpolate_name-0.2.4
is_terminal_polyfill-1.70.2
itertools-0.14.0
itoa-1.0.19
jobserver-0.1.35
js-sys-0.3.107
lazycell-1.3.0
lazy_static-1.5.1
lebe-0.5.3
libc-0.2.191
libfuzzer-sys-0.4.13
libloading-0.8.9
linux-raw-sys-0.12.1
linux-raw-sys-0.4.15
litemap-0.8.3
log-0.4.35
loop9-0.1.5
maybe-rayon-0.1.1
md5-0.7.0
memchr-2.8.3
minimal-lexical-0.2.1
miniz_oxide-0.8.9
miniz_oxide-0.9.1
moxcms-0.8.1
multiversion-0.8.1
multiversion-macros-0.8.1
multiversion_no_op-1.0.0
new_debug_unreachable-1.0.6
nom-7.1.3
nom-8.0.0
noop_proc_macro-0.3.0
no_std_io2-0.9.4
nu-ansi-term-0.50.3
num-bigint-0.4.8
num-complex-0.4.6
num-derive-0.4.2
num-integer-0.1.47
num-rational-0.4.2
num-traits-0.2.19
once_cell-1.21.4
once_cell_polyfill-1.70.2
onenote_parser-1.1.1
openssl-0.10.82
openssl-macros-0.1.1
openssl-sys-0.9.118
paste-1.0.15
pastey-0.1.1
peeking_take_while-0.1.2
percent-encoding-2.3.2
pin-project-lite-0.2.18
pkg-config-0.3.34
png-0.18.1
potential_utf-0.1.6
ppv-lite86-0.2.21
prettyplease-0.2.37
primal-check-0.3.4
proc-macro2-1.0.107
profiling-1.0.18
profiling-procmacros-1.0.18
pxfm-0.1.30
qoi-0.4.1
quick-error-2.0.1
quote-1.0.47
rand-0.9.5
rand_chacha-0.9.0
rand_core-0.9.5
rav1e-0.8.1
ravif-0.13.0
rayon-1.12.0
rayon-core-1.13.0
r-efi-5.3.0
r-efi-6.0.0
regex-1.13.2
regex-automata-0.4.19
regex-syntax-0.8.12
rgb-0.8.53
rustc-hash-1.1.0
rustdct-0.7.1
rustfft-6.4.1
rustix-0.38.44
rustix-1.1.6
rustversion-1.0.23
ruzstd-0.8.3
sanitise-file-name-1.0.0
scopeguard-1.2.0
serde-1.0.229
serde_core-1.0.229
serde_derive-1.0.229
serde_json-1.0.154
sha1-0.10.7
sha2-0.10.9
shlex-1.3.0
shlex-2.0.1
simd-adler32-0.3.10
simd_helpers-0.1.0
simdutf8-0.1.5
slab-0.4.12
smallvec-1.16.6
stable_deref_trait-1.2.1
strength_reduce-0.2.4
string-cases-0.2.0
strsim-0.11.1
strum-0.27.2
strum_macros-0.27.2
syn-1.0.109
syn-2.0.119
syn-3.0.10
synstructure-0.14.0
tar-0.4.46
target-features-0.1.6
tempfile-3.27.0
thiserror-1.0.69
thiserror-2.0.21
thiserror-impl-1.0.69
thiserror-impl-2.0.21
tiff-0.11.3
tinystr-0.8.5
tinyvec-1.13.3
toml-0.5.11
transpose-0.2.3
twox-hash-2.1.5
typenum-1.20.1
unicode-ident-1.0.27
unicode-segmentation-1.13.3
url-2.5.8
utf8_iter-1.1.0
utf8parse-0.2.2
utf_types-1.0.0
uuid-1.29.3
vcpkg-0.2.15
version_check-0.9.5
v_frame-0.3.9
wasip2-1.0.4+wasi-0.2.12
wasm-bindgen-0.2.130
wasm-bindgen-macro-0.2.130
wasm-bindgen-macro-support-0.2.130
wasm-bindgen-shared-0.2.130
weezl-0.1.12
which-4.4.2
widestring-1.2.1
windows_aarch64_gnullvm-0.52.6
windows_aarch64_msvc-0.52.6
windows-core-0.62.2
windows_i686_gnu-0.52.6
windows_i686_gnullvm-0.52.6
windows_i686_msvc-0.52.6
windows-implement-0.60.2
windows-interface-0.59.3
windows-link-0.2.1
windows-result-0.4.1
windows-strings-0.5.1
windows-sys-0.59.0
windows-sys-0.61.2
windows-targets-0.52.6
windows_x86_64_gnu-0.52.6
windows_x86_64_gnullvm-0.52.6
windows_x86_64_msvc-0.52.6
wit-bindgen-0.57.1
writeable-0.6.4
xattr-1.7.0
y4m-0.8.0
yoke-0.8.4
yoke-derive-0.8.4
zerocopy-0.8.63
zerocopy-derive-0.8.63
zerofrom-0.1.8
zerofrom-derive-0.1.8
zerotrie-0.2.5
zerovec-0.11.9
zerovec-derive-0.11.7
zlib-rs-0.6.8
zmij-1.0.23
zune-core-0.5.3
zune-inflate-0.2.54
zune-jpeg-0.5.15
"

CHKL_TIMESTAMPS=(
	"app-arch/bzip2-9999"
	"dev-libs/json-c-9999"
	"dev-libs/libmspack-9999"
	"dev-libs/libpcre2-9999"
	"dev-libs/libxml2-9999"
	"dev-libs/openssl-4.1.9999"
	"dev-libs/openssl-4.0.9999"
	"dev-libs/openssl-3.5.9999"
	"net-misc/curl-9999"
)

inherit cargo cflags-hardened chkl cmake eapi9-ver flag-o-matic lcnr llvm optfeature
inherit python-any-r1 rustflags-hardened sandbox-changes systemd tmpfiles toolchain-funcs vf

if [[ "${PV}" =~ "9999" ]] ; then
	FALLBACK_COMMIT="fc11d725ccc7c9900ab1add88d790b4e7ae7debf"
	EGIT_BRANCH="main"
	EGIT_CHECKOUT_DIR="${WORKDIR}/clamav-${MY_P}"
	EGIT_REPO_URI="https://github.com/Cisco-Talos/clamav.git"
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	inherit git-r3
else
	if ! [[ "${PV}" =~ "_rc" ]] ; then
		KEYWORDS="~amd64 ~arm64 ~arm64-macos"
	fi
	SRC_URI+="
https://github.com/Cisco-Talos/clamav/archive/refs/tags/${MY_P}.tar.gz
	"
fi
S="${WORKDIR}/clamav-${MY_P}"
SRC_URI+="
$(cargo_crate_uris ${CRATES})
"

DESCRIPTION="Clam Anti-Virus Scanner"
HOMEPAGE="https://www.clamav.net/"
THIRD_PARTY_LICENSES+="
	0BSD
	Apache-2.0
	Boost-1.0
	BSD
	BSD-2
	BZIP2
	CC-BY-3.0
	curl
	GPL-2
	ISC
	LGPL-2.1
	MIT
	MPL-2.0
	public-domain
	unRAR
	Unicode-DFS-2016
	Unlicense
	UoI-NCSA
	ZLIB
	|| (
		MIT
		Unlicense
	)
	|| (
		Apache-2.0
		MIT
	)
"
LICENSE="
	${THIRD_PARTY_LICENSES}
	GPL-2
	LGPL-2.1
"
# 0BSD - cargo_home/gentoo/adler-1.0.2/LICENSE-0BSD
# Apache-2.0 - cargo_home/gentoo/glob-0.3.0/LICENSE-APACHE
# Boost-1.0 - cargo_home/gentoo/ryu-1.0.11/LICENSE-BOOST
# BSD - cargo_home/gentoo/instant-0.1.12/LICENSE
# BSD-2 - COPYING/COPYING.file
# BZIP2 - COPYING/COPYING.bzip2
# CC-BY-3.0 - cargo_home/gentoo/crossbeam-channel-0.5.6/LICENSE-THIRD-PARTY
# curl - COPYING/COPYING.curl
# GPL-2 - unit_tests/input/COPYING
# ISC - cargo_home/gentoo/libloading-0.7.4/LICENSE
# LGPL-2.1 - libclammspack/COPYING.LIB
# MIT - clamonacc/c-thread-pool/LICENSE
# MPL-2.0 - cargo_home/gentoo/cbindgen-0.20.0/LICENSE
# public-domain - libclamav/tomsfastmath/LICENSE
# public-domain - COPYING/COPYING.lzma
# unRAR - libclamunrar/license.txt
# Unlicense - cargo_home/gentoo/byteorder-1.4.3/UNLICENSE
# UoI-NCSA - COPYING/COPYING.llvm
# ZLIB - cargo_home/gentoo/miniz_oxide-0.6.2/LICENSE-ZLIB.md
# Unicode-DFS-2016 - cargo_home/gentoo/regex-syntax-0.6.28/src/unicode_tables/LICENSE-UNICODE
# || ( Unlicense MIT ) - cargo_home/gentoo/byteorder-1.4.3/COPYING
# || ( MIT Apache-2.0 ) - cargo_home/gentoo/half-2.1.0/LICENSE

#
RESTRICT="
	mirror
" # Speed up downloads
#RESTRICT="
#	!test? (
#		test
#	)
#"
SLOT="0/live" # sts or lts or live
IUSE+="
doc clamonacc +clamapp custom-cflags experimental jit libclamav-only man milter rar
selinux +system-mspack systemd test valgrind
ebuild_revision_60
"
REQUIRED_USE="
	clamonacc? (
		clamapp
	)
	libclamav-only? (
		!clamapp
		!clamonacc
		!milter
	)
	milter? (
		clamapp
	)
	test? (
		!libclamav-only
	)
"
CDEPEND="
	!libclamav-only? (
		>=net-misc/curl-${CURL_PV}:=
	)
	>=app-arch/bzip2-${BZIP2_PV}
	$(secure-version_gen_openssl_depends)
	>=dev-libs/json-c-${JSON_C_PV}:=
	>=dev-libs/libltdl-2.4.6:=
	>=dev-libs/libpcre2-${LIBPCRE2_PV}:=
	>=dev-libs/libxml2-${LIBXML2_PV}
	>=virtual/zlib-${ZLIB_PV}:=
	acct-group/clamav:*
	acct-user/clamav:*
	virtual/libiconv:*
	clamapp? (
		>=net-misc/curl-${CURL_PV}:=
		>=sys-libs/ncurses-${NCURSES_PV}:=
	)
	elibc_glibc? (
		>=sys-libs/glibc-${GLIBC_PV}:=
	)
	elibc_musl? (
		>=sys-libs/musl-${MUSL_PV}:=
		sys-libs/fts-standalone:=
	)
	jit? (
		llvm-core/llvm:=
		|| (
			llvm-core/llvm:14
		)
	)
	milter? (
		>=mail-filter/libmilter-8.15.2:=
	)
	rar? (
		>=app-arch/unrar-${UNRAR_PV}:=
	)
	system-mspack? (
		>=dev-libs/libmspack-${LIBMSPACK_PV}:=
	)
"
BDEPEND="
	virtual/pkgconfig
	doc? (
		>=app-text/doxygen-1.9.1
	)
	test? (
		${PYTHON_DEPS}
		$(python_gen_any_dep '
			>=dev-python/pytest-7.2.0[${PYTHON_USEDEP}]
		')
		valgrind? (
			>=dev-debug/valgrind-3.15.0
		)
	)
	|| (
		dev-lang/rust-bin:${RUST_PV}
		dev-lang/rust:${RUST_PV}
	)
"
DEPEND="
	${CDEPEND}
	test? (
		$(python_gen_any_dep '
			>=dev-python/pytest-7.2.0[${PYTHON_USEDEP}]
		')
		>=dev-libs/check-0.10.0
	)
"

RDEPEND="
	${CDEPEND}
	selinux? (
		sec-policy/selinux-clamav:*
	)
"

python_check_deps() {
	python_has_version -b ">=dev-python/pytest-${PYTEST_PV}[${PYTHON_USEDEP}]"
}

pkg_setup() {
einfo "This is the regular rolling release."
	if use test && ! [[ "${FEATURES}" =~ "userpriv" ]] ; then
eerror "USE=test requires FEATURES=\"${FEATURES} userpriv\""
		die
	fi
	if [[ "${GENERATE_LOCKFILE}" == "1" ]] ; then
		sandbox-changes_no_network_sandbox "To update lockfile"
	fi
	if use jit ; then
		LLVM_MAX_SLOT=14
ewarn
ewarn "USE=jit requires <=llvm-core/llvm-${LLVM_MAX_SLOT} to work."
ewarn "If test fails, disable jit."
ewarn
		llvm_pkg_setup
	fi
	python-any-r1_pkg_setup
einfo "To hard unmask the jit USE flag, do:"
echo
echo "mkdir -p /etc/portage/profile/package.use.mask"
echo "echo \"app-antivirus/clamav -jit\" >> /etc/portage/profile/package.use.mask"
echo
	rust_pkg_setup
einfo "RUSTC:  ${RUSTC}"

        if [[ -n "${MITIGATION_URI}" ]] ; then
einfo "Security announcement date:  ${MITIGATION_DATE}"
einfo "Security vulnerabilities fixed:  ${MITIGATION_URI}"
        fi
	vf_show
}

PATCHES=(
	"${FILESDIR}/extra-patches/${PN}-1.0.0-CMakeLists-allow-llvm16.patch"
	"${FILESDIR}/extra-patches/${PN}-1.0.0-llvm14-noreturn.patch"
	"${FILESDIR}/extra-patches/${PN}-1.0.0-llvm14.patch"
	"${FILESDIR}/extra-patches/${PN}-1.0.0-llvm15.patch"
	"${FILESDIR}/extra-patches/${PN}-1.4.2-test-timeout.patch"
	"${FILESDIR}/${PN}-1.4.1-pointer-types.patch"
)

_unpack_sources() {
	if [[ "${PV}" =~ "9999" ]] ; then
einfo "Unpacking live sources"
		if in_iuse fallback-commit && use fallback-commit ; then
			EGIT_COMMIT="${FALLBACK_COMMIT}"
		fi
		git-r3_fetch
		git-r3_checkout
	else
einfo "Unpacking tarball sources"
		unpack "${MY_P}.tar.gz"
	fi
	#die
	local expected_cargo_lock_fingerprint="0e8aae8a481ba6d0819fa3cf442e2de58358066dc6a87375466954a12fcdbc3502dfeb2e28f910c6c3d21cbbdf88e9f1d2dd5ea4a8ad5c15bb1dfb7b5d130780"
	local actual_cargo_lock_fingerprint=$(sha512sum "${S}/Cargo.lock" | cut -f 1 -d " ")
	if [[ "${actual_cargo_lock_fingerprint}" != "${expected_cargo_lock_fingerprint}" ]] ; then
eerror "QA:  Update cargo lockfile and fingerprint for offline install."
eerror "QA:  Actual Cargo.lock fingerprint:  ${actual_cargo_lock_fingerprint}"
eerror "QA:  Expected Cargo.lock fingerprint:  ${expected_cargo_lock_fingerprint}"
		die
	fi
}

_lockfile_gen_unpack() {
	_unpack_sources
	cd "${S}" || die
einfo "Generating lockfile"
	rm Cargo.lock
	cargo generate-lockfile || die "Failed to update Cargo.lock"
	die
}

_production_unpack() {
	_unpack_sources
	cargo_src_unpack

einfo "Replacing with updated Cargo.lock"
	cp -aT "${FILESDIR}/${PV}" "${S}" || die # This line must go after cargo_src_unpack().
}

src_unpack() {
	# Uncomment before running convert-cargo-lock.sh
	# Follow the comments below the convert-cargo-lock.sh output when done generating the cargo list.
	#_unpack_sources

	if [[ "${GENERATE_LOCKFILE}" == "1" ]] ; then
		_lockfile_gen_unpack
	else
		_production_unpack
	fi
}

src_prepare() {
	cmake_src_prepare
	if use jit && ver_test "${LLVM_SLOT}" -ge "16" ; then
einfo "LLVM_SLOT:\t${LLVM_SLOT}"
		eapply "${FILESDIR}/extra-patches/${PN}-1.0.0-llvm16.patch"
		ewarn "JIT is still broken for LLVM 16"
	fi
	if use jit && ver_test "${LLVM_SLOT}" -ge "15" ; then
einfo "LLVM_SLOT:\t${LLVM_SLOT}"
		ewarn "JIT is still broken for LLVM 15"
	fi

	sed -i -e 's|base64 = "0.21.0"|base64 = "0.21.2"|g' \
		"libclamav_rust/Cargo.toml" \
		|| die
}

print_glibc_required_flags() {
eerror
eerror "Did not find ${1}"
eerror
eerror "sys-libs/glibc must be built with:"
eerror
eerror
eerror "/etc/portage/env/ggdb3.conf:"
eerror
eerror "  CFLAGS=\"\${CFLAGS} -ggdb3\""
eerror "  CXXFLAGS=\"\${CXXFLAGS} -ggdb3\""
eerror
eerror "/etc/portage/env/splitdebug.conf:"
eerror
eerror "  FEATURES=\"\${FEATURES} splitdebug\""
eerror
eerror "/etc/portage/env/compressdebug.conf (optional):"
eerror
eerror "  FEATURES=\"\${FEATURES} splitdebug\""
eerror
eerror "/etc/portage/env/nostrip.conf:"
eerror
eerror "  FEATURES=\"\${FEATURES} nostrip\""
eerror
eerror "/etc/portage/package.env:"
eerror
eerror "  sys-libs/glibc ggdb3.conf splitdebug.conf compressdebug.conf nostrip.conf"
eerror
}

src_configure() {
	chkl_check_many_timestamps

	use elibc_musl && append-ldflags -lfts
	use ppc64 && append-flags -mminimal-toc

	if ! use custom-cflags ; then
	# Upstream default in CI is just -O3.
		strip-flags
		filter-flags \
			'-march=*' \
			'-mtune=*'
		replace-flags '-O*' '-O3'
	fi

	cflags-hardened_append
	rustflags-hardened_append

	local mycmakeargs=(
		-DAPP_CONFIG_DIRECTORY="${EPREFIX}/etc/clamav"
		-DBYTECODE_RUNTIME=$(usex jit llvm interpreter)
		-DCLAMAV_GROUP="clamav"
		-DCLAMAV_USER="clamav"
		-DDATABASE_DIRECTORY="${EPREFIX}/var/lib/clamav"
		-DENABLE_APP=$(usex clamapp ON OFF)
		-DENABLE_CLAMONACC=$(usex clamonacc ON OFF)
		-DENABLE_DOXYGEN=$(usex doc)
		-DENABLE_EXPERIMENTAL=$(usex experimental ON OFF)
		-DENABLE_EXTERNAL_MSPACK=$(usex system-mspack ON OFF)
		-DENABLE_JSON_SHARED=ON
		-DENABLE_MAN_PAGES=$(usex man ON OFF)
		-DENABLE_MILTER=$(usex milter ON OFF)
		-DENABLE_SHARED_LIB=ON
		-DENABLE_STATIC_LIB=OFF
		-DENABLE_SYSTEMD=$(usex systemd ON OFF)
		-DENABLE_TESTS=$(usex test ON OFF)
		-DENABLE_UNRAR=$(usex rar ON OFF)
		-DOPTIMIZE=ON
	)

	if use test ; then
	# https://bugs.gentoo.org/818673
	# Used to enable some more tests but doesn't behave well in
	# sandbox necessarily(?) + needs certain debug symbols present
	# in e.g. glibc.
		mycmakeargs+=(
			-DCMAKE_DISABLE_FIND_PACKAGE_Valgrind=$(usex valgrind OFF ON)
			-DPYTHON_FIND_VERSION="${EPYTHON#python}"
		)

		unset VALGRIND # Let build scripts decide
		if use valgrind && use elibc_glibc ; then
			if ! grep -q -e "-ggdb3" \
				"${ESYSROOT}"/var/db/pkg/sys-libs/glibc-*/CFLAGS ; then
				print_glibc_required_flags "-ggdb3"
				die
			fi
			if ! grep -q -e "splitdebug" \
				"${ESYSROOT}"/var/db/pkg/sys-libs/glibc-*/FEATURES ; then
				print_glibc_required_flags "splitdebug"
				die
			fi
			if ! grep -q -e "nostrip" \
				"${ESYSROOT}"/var/db/pkg/sys-libs/glibc-*/FEATURES ; then
				print_glibc_required_flags "nostrip"
				die
			fi
		fi
	fi

	if use jit ; then
	# Suppress CMake warnings that variables aren't consumed if we aren't using LLVM
	# https://github.com/Cisco-Talos/clamav/blob/main/INSTALL.md#llvm-optional-see-bytecode-runtime-section
	# https://github.com/Cisco-Talos/clamav/blob/main/INSTALL.md#bytecode-runtime
		mycmakeargs+=(
			-DLLVM_ROOT_DIR="$(get_llvm_prefix -d ${LLVM_MAX_SLOT})"
			-DLLVM_FIND_VERSION="$(best_version llvm-core/llvm:${LLVM_MAX_SLOT} | cut -c 16-)"
		)
	fi

	cmake_src_configure
}

src_test() {
# Test is broken when a dependency is ASaned.
	export ASAN_OPTIONS="strict_init=0:log_path=${T}/asan_log:halt_on_error=0:continue_on_error=1:verify_asan_link_order=0"
	export TEST_CASE_TIMEOUT="40"
	local -x SANDBOX_ON=0 # Required so libsandbox.so will not crash test because of libasan.so...
	export LD_PRELOAD="" # Required for sanitizer testing
	if [[ -n "${CFLAGS_HARDENED_SANITIZERS_COMPAT}" ]] ; then
		addwrite "/dev/"
		rm -f "/dev/null."*
	fi
einfo "LD_PRELOAD:  ${LD_PRELOAD}"
	use valgrind && ewarn "Testing with valgrind may likely fail."
	cd "${S}_build" || die
	if use jit ; then
		"./unit_tests/check_clamav" || die
	fi
	cmake_src_test
	if [[ -n "${CFLAGS_HARDENED_SANITIZERS_COMPAT}" ]] ; then
		rm -f "/dev/null."*
		grep -e "^ERROR:" "${T}/build.log" && die "Detected error"
	fi
}

src_install() {
	cmake_src_install
	# Init scripts
	newinitd "${FILESDIR}/clamd.initd" "clamd"
	newinitd "${FILESDIR}/freshclam.initd" "freshclam"
	use clamonacc \
		&& newinitd "${FILESDIR}/clamonacc.initd" "clamonacc"
	use milter \
		&& newinitd "${FILESDIR}/clamav-milter.initd" "clamav-milter"

	if ! use libclamav-only ; then
		if use systemd ; then
	# OpenRC services ensure their own permissions, so we can avoid a"
	# dependency on sys-apps/systemd-utils[tmpfiles] here, though we can"
	# change our minds and use it if we want to.
			dotmpfiles "${FILESDIR}/tmpfiles.d/clamav-r1.conf"
		fi

		if use clamapp ; then
	# Modify /etc/{clamd,freshclam}.conf to be usable out of the box
			sed -e "s:^\(Example\):\# \1:" \
				-e "s:^#\(PidFile\) .*:\1 ${EPREFIX}/run/clamd.pid:" \
				-e "s/^#\(LocalSocket .*\)/\1/" \
				-e "s/^#\(User .*\)/\1/" \
				-e "s:^\#\(LogFile\) .*:\1 ${EPREFIX}/var/log/clamav/clamd.log:" \
				-e "s:^\#\(LogTime\).*:\1 yes:" \
				-e "s/^#\(DatabaseDirectory .*\)/\1/" \
				"${ED}/etc/clamav/clamd.conf.sample" > \
				"${ED}/etc/clamav/clamd.conf" || die

			sed -e "s:^\(Example\):\# \1:" \
				-e "s:^#\(PidFile\) .*:\1 ${EPREFIX}/run/freshclam.pid:" \
				-e "s/^#\(DatabaseOwner .*\)/\1/" \
				-e "s:^\#\(UpdateLogFile\) .*:\1 ${EPREFIX}/var/log/clamav/freshclam.log:" \
				-e "s:^\#\(NotifyClamd\).*:\1 ${EPREFIX}/etc/clamav/clamd.conf:" \
				-e "s:^\#\(ScriptedUpdates\).*:\1 yes:" \
				-e "s/^#\(DatabaseDirectory .*\)/\1/" \
				"${ED}/etc/clamav/freshclam.conf.sample" > \
				"${ED}/etc/clamav/freshclam.conf" || die

			if use milter ; then
	# Note: only keep the "unix" ClamdSocket and MilterSocket!
				sed -e "s:^\(Example\):\# \1:" \
					-e "s:^\#\(PidFile\) .*:\1 ${EPREFIX}/run/clamav-milter.pid:" \
					-e "s/^#\(ClamdSocket unix:.*\)/\1/" \
					-e "s/^#\(User .*\)/\1/" \
					-e "s:^\#\(LogFile\) .*:\1 ${EPREFIX}/var/log/clamav/clamav-milter.log:" \
					"${ED}/etc/clamav/clamav-milter.conf.sample" > \
					"${ED}/etc/clamav/clamav-milter.conf" || die

				systemd_newunit "${FILESDIR}/clamav-milter.service-0.104.0" "clamav-milter.service"
			fi

			local i
			for i in "clamd" "freshclam" "clamav-milter"
			do
				if [[ -f "${ED}/etc/${i}.conf.sample" ]] ; then
					mv "${ED}/etc/${i}.conf"{".sample",""} || die
				fi
			done

	# These both need to be writable by the clamav user
	# TODO: use syslog by default; that's what it's for.
			diropts -o "clamav" -g "clamav"
			keepdir "/var/lib/clamav"
			keepdir "/var/log/clamav"
		fi
	fi

	if use doc ; then
		local HTML_DOCS=( "docs/html/." )
		einstalldocs
	fi

	# Don't install man pages for utilities we didn't install
	if use libclamav-only ; then
		rm -r "${ED}/usr/share/man" || die
	fi

	find "${ED}" -name '*.la' -delete || die

	# Some rustc/rustfft references in libclamav.so.11.0.0
	LCNR_TAG="cargo_third_party"
	LCNR_SOURCE="${WORKDIR}/cargo_home/gentoo"
	lcnr_install_files

	# ecompress/unxz is being stupid
	mv "${S}/COPYING/COPYING.lzma"{"","_"} || die

	LCNR_TAG="${PN}"
	LCNR_SOURCE="${S}"
	lcnr_install_files
}

pkg_postinst() {
	if ! use libclamav-only ; then
		if use systemd ; then
			tmpfiles_process "clamav-r1.conf"
		fi
	fi
	if use milter ; then
einfo
einfo "For simple instructions how to setup the clamav-milter read the"
einfo "clamav-milter.README.gentoo in /usr/share/doc/${PF}"
einfo
	fi
	local databases=( "${EROOT}/var/lib/clamav/main.c"[lv]"d" )
	if [[ ! -f "${databases}" ]] ; then
einfo
ewarn "You must run freshclam manually to populate the virus database before"
ewarn "starting clamav for the first time."
einfo
	fi

	 if ! systemd_is_booted ; then
ewarn
ewarn "This version of ClamAV provides separate OpenRC services for clamd,"
ewarn "freshclam, clamav-milter, and clamonacc. The clamd service now starts"
ewarn "only the clamd daemon itself. You should add freshclam (and perhaps"
ewarn "clamav-milter) to any runlevels that previously contained clamd."
ewarn
	else
		if ver_replacing -le "1.3.1" ; then
ewarn
ewarn "From 1.3.1-r1 the Gentoo-provided systemd services have been retired in"
ewarn "favour of using the units shipped by upstream.  Ensure that any required"
ewarn "services are configured and started.  clamd@.service has been retired as"
ewarn "part of this transition."
ewarn
		fi
	fi

	if [[ -z ${REPLACING_VERSIONS} ]] && use clamonacc; then
einfo
einfo "'clamonacc' requires additional configuration before it can be enabled,"
einfo "and may not produce any output if not properly configured. Read the"
ewarn "appropriate man page if clamonacc is desired."
einfo
	fi

	optfeature_header "Install optional packages:"
	optfeature "GUI frontend (unofficial)" "app-antivirus/clamtk"
}

# OILEDMACHINE-OVERLAY-META-EBUILD-CHANGES:  LICENSE-variable-changes, update-jit-for-llvm-14-to-15
# OILEDMACHINE-OVERLAY-TEST:  PASSED 1.1.0 (20230610)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 1.3.0 (20240305) USE="clamapp jit test -clamonacc -custom-cflags (-debug) -doc -experimental -libclamav-only -man -milter -r1 -rar (-selinux) -system-mspack -systemd -valgrind"
# OILEDMACHINE-OVERLAY-TEST:  PASSED 1.4.3 (20251217)

#ctest -j 4 --test-load 4
#Test project /var/tmp/portage/app-antivirus/clamav-1.3.0/work/clamav-clamav-1.3.0_build
#    Start 1: libclamav
#1/6 Test #1: libclamav ........................   Passed   23.50 sec
#    Start 2: libclamav_rust
#2/6 Test #2: libclamav_rust ...................   Passed   37.19 sec
#    Start 3: clamscan
#3/6 Test #3: clamscan .........................   Passed   13.88 sec
#    Start 4: clamd
#4/6 Test #4: clamd ............................   Passed   16.29 sec
#    Start 5: freshclam
#5/6 Test #5: freshclam ........................   Passed   44.84 sec
#    Start 6: sigtool
#6/6 Test #6: sigtool ..........................   Passed    2.49 sec
#
#100% tests passed, 0 tests failed out of 6
#
#Total Test time (real) = 267.33 sec
# * Tests succeeded.
