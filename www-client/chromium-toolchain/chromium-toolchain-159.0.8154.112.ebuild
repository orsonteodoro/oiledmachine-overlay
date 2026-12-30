# Copyright 2024-2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# This ebuild contains AI suggested fixes.

# Add `www-client/chromium-toolchain -llvm_slot_24` to
# `/etc/portage/profile/package.use.mask` to bypass the distro's FAFO hard mask
# guardrail.

# To obtain expected file count numbers, use
# `USE="-system-clang -system-rust" ebuild chromium-toolchain-159.0.8154.112.ebuild digest clean unpack prepare compile install merge`

inherit check-reqs dhms secure-version

PYTHON_COMPAT=( "python3_"{13..14} ) # D13 (3.13), U26 (3.14)

# chromium = c11, c++23
# clang = c++17
# compiler-rt = c++17
# compiler-rt-sanitizers = c++17
# gn = c++23
# libcxx = c++23
# lld = c++17
# llvm = c++17
CXX_STANDARD=23 # Same as libcxx and chromium.
# For commit history, see https://gn.googlesource.com/gn/+log
# For the pinned gn version associated with a specific Chromium release, see https://github.com/chromium/chromium/blob/159.0.8154.112/DEPS#L571
GN_COMMIT="4df39f484f1f49f5c7f6264adc88d27811cb7b00"
GN_PV="0.2616" # See get_gn_ver.sh to obtain the version.
GN_USE_GIT=1
INSTALL_PREFIX="/usr/share/chromium/${PV}"
LIBCXX_USEDEP_SKIP=1
LLVM_SYSTEM_SLOT="24" # We use the latest to mitigate miscompilation vulnerabilities.
LLVM_SYSTEM_SLOT_LIVE="1"
# The unvendored timestamp for system-clang corresponding to
# https://github.com/llvm/llvm-project/commit/0bd330675f9eb08126e467505a0800f167084473
# in llvm-ebuilds.eclass for oiledmachine-overlay quality standards.  This
# commit has passed > 100 checks, all tested sanitizers, most recent commit with
# all sanitizers passed to mitigate multiple miscompilation bugs/vulnerabilities.
LLVM_SYSTEM_TIMESTAMP_LIVE="Oct 18, 2026 5:09 AM PDT"
# Vendored LLVM commit reference:  https://github.com/chromium/chromium/blob/159.0.8154.112/DEPS#L1074 \
# Vendored LLVM commit reference (CLANG_SUB_REVISION):  https://github.com/chromium/chromium/blob/159.0.8154.112/tools/clang/scripts/update.py
# Vendored is before -rc release before -rc1 miscompile fixes.
LLVM_VENDORED_COMMIT="c3223914" # Without the g prefix; See also https://github.com/llvm/llvm-project/blob/62397f8b/cmake/Modules/LLVMVersion.cmake
LLVM_VENDORED_N_COMMITS="17044" # The number to the right of -init- in llvmorg-24-init-7747-g62397f8b.  The exact number of commits after llvmorg-24-init.
LLVM_VENDORED_SLOT="24" # Cr official slot
LLVM_VENDORED_SUB_REV="1" # Same as CLANG_SUB_REVISION
RUST_SYSTEM_LIVE_TIMESTAMP="${RUST_LLVM_LIVE_TIMESTAMP}"
RUST_SYSTEM_LIVE_VER="${RUST_LLVM_LIVE_PV}"
RUST_SYSTEM_LIVE_LLVM_SLOT="${RUST_LLVM_LIVE_SLOT}"
RUST_SYSTEM_LIVE_LLVM_COMMIT="7bec0dd6f361d3ec5f63294253dc1fc7eae98c29" # Placeholder
# Vendored Rust commit reference:  https://github.com/chromium/chromium/blob/159.0.8154.112/tools/rust/update_rust.py#L37 \
# grep 'RUST_REVISION = ' ${S}/tools/rust/update_rust.py -A1 | cut -c 17- # \
RUST_VENDORED_COMMIT="96a18bf5ffa2b24f9cf3d1c731a9eb121c1acad9" # Vendored commit
RUST_VENDORED_SUB_REV="4"
RUST_VENDORED_VER="1.101.0" # See https://github.com/rust-lang/rust/blob/96a18bf5ffa2b24f9cf3d1c731a9eb121c1acad9/src/version
# Upstream uses 1.99.0 corresponding to LLVM 23.1
# For the LLVM version used for Rust snapshot, see https://github.com/rust-lang/rust/blob/96a18bf5ffa2b24f9cf3d1c731a9eb121c1acad9/.gitmodules#L28
# For the Rust version, see https://github.com/rust-lang/rust/blob/96a18bf5ffa2b24f9cf3d1c731a9eb121c1acad9/src/version
# The live cannot be used because Crubit is version sensitive.
RUST_MAX_VER="1.100.1" # Inclusive
RUST_MIN_VER="1.100.1" # Corresponds to llvm-23.1
RUST_PV="${RUST_MIN_VER}"
VENDORED_CLANG_VER="llvmorg-${LLVM_VENDORED_SLOT}-init-${LLVM_VENDORED_N_COMMITS}-g${LLVM_VENDORED_COMMIT:0:8}-${LLVM_VENDORED_SUB_REV}"
VENDORED_RUST_VER="${RUST_VENDORED_COMMIT}-${RUST_VENDORED_SUB_REV}"

inherit libstdcxx-compat
GCC_COMPAT=(
	"${LIBSTDCXX_COMPAT_STDCXX23[@]}" # 15-16, for chromium
)
LIBSTDCXX_USEDEP_LTS="gcc_slot_skip(+)"
LIBSTDCXX_USEDEP_IGNORE="gcc_slot_skip(+)"

inherit libcxx-compat
LLVM_COMPAT=(
	#"${LIBCXX_COMPAT_STDCXX23[@]/llvm_slot_}" # 21-22
	24 # system-clang
)
LIBCXX_USEDEP_LTS="llvm_slot_skip(+)"
LIBCXX_USEDEP_IGNORE="llvm_slot_skip(+)"

if [[ "${LLVM_SYSTEM_SLOT_LIVE}" -eq "1" ]] ; then
	USE_FALLBACK_COMMIT=",fallback-commit"
else
	USE_FALLBACK_COMMIT=""
fi

CHKL_TIMESTAMPS=(
	"net-misc/curl-9999"
)

inherit check-compiler-switch chkl edo flag-o-matic flag-o-matic-om libcxx-slot libstdcxx-slot multilib-minimal ninja-utils python-single-r1 toolchain-funcs

if [[ "${GN_USE_GIT}" == "1" ]] ; then
	EGIT_CHECKOUT_DIR="${WORKDIR}/gn"
	EGIT_COMMIT="${GN_COMMIT}"
	EGIT_BRANCH="main"
	EGIT_REPO_URI="https://gn.googlesource.com/gn"
	inherit git-r3
else
	SRC_URI+="
https://gn.googlesource.com/gn/+archive/${GN_COMMIT}.tar.gz
	-> gn-${GN_COMMIT:0:7}.tar.gz
	"
fi

KEYWORDS="~amd64"
S="${WORKDIR}"
SRC_URI+="
	!system-clang? (
		amd64? (
https://commondatastorage.googleapis.com/chromium-browser-clang/Linux_x64/clang-${VENDORED_CLANG_VER}.tar.xz
	-> chromium-${PV%%\.*}-${LLVM_VENDORED_COMMIT:0:7}-${LLVM_VENDORED_SUB_REV}-clang-linux-x64.tar.xz
		)
	)
	!system-rust? (
		amd64? (
https://commondatastorage.googleapis.com/chromium-browser-clang/Linux_x64/rust-toolchain-${VENDORED_RUST_VER}-${VENDORED_CLANG_VER%-*}.tar.xz
	-> chromium-${PV%%\.*}-${RUST_VENDORED_COMMIT:0:7}-${RUST_VENDORED_SUB_REV}-rust-linux-x64.tar.xz
		)
	)
"

DESCRIPTION="The Chromium toolchain (Clang + Rust + gn)"
HOMEPAGE="https://www.chromium.org/"
LICENSE="
	chromium-$(ver_cut 1-3 ${PV}).x.html
	(
		all-rights-reserved
		OFL-1.1
	)
	(
		Apache-2.0
		BSD
		CC-BY-3.0
		MIT
	)
	(
		Apache-2.0
		MIT
		public-domain
	)
	(
		Apache-2.0
		MIT
	)
	(
		BSD
		custom
		curl
		LGPL-2.1
		GPL-2
		openssl
		Unlicense
		ZLIB
	)
	(
		GPL-2+
		LGPL-2.1+
		public-domain
		|| (
			GPL-2+
			GPL-3+
		)
	)
	(
		icu
		Unicode-DFS-2016
	)
	(
		BSD
		public-domain
	)
	0BSD
	Apache-2.0
	Apache-2.0-with-LLVM-exceptions
	Boost-1.0
	BSD
	BSD-2
	CC-BY-3.0
	custom
	GPL-2.0
	GPL-2.0
	GPL-3.0
	MIT
	MPL-2.0
	Unicode-3.0
	Unicode-DFS-2016
	Unlicense
	ZLIB
	|| (
		AFL-2.1
		GPL-2+
	)
	|| (
		MIT
		Unlicense
	)
	|| (
		MIT
		UoI-NCSA
	)
"

#( all-rights-reserved OFL-1.1 ) - rust/lib/rustlib/src/rust/vendor/mdbook-0.4.40/src/theme/fonts/SOURCE-CODE-PRO-LICENSE.txt
#0BSD - rust/lib/rustlib/src/rust/vendor/adler-1.0.2/LICENSE-0BSD
#Apache-2.0 - rust/lib/rustlib/src/rust/vendor/windows_x86_64_msvc-0.52.5/license-apache-2.0
#Apache-2.0 BSD CC-BY-3.0 MIT  - rust/lib/rustlib/src/rust/vendor/crossbeam-channel-0.5.13/LICENSE-THIRD-PARTY
#Apache-2.0 MIT public-domain - rust/lib/rustlib/src/rust/vendor/parse-zoneinfo-0.3.1/LICENSE
#Apache-2.0 MIT - rust/lib/rustlib/src/rust/vendor/chrono-0.4.38/LICENSE.txt
#Boost-1.0 - rust/lib/rustlib/src/rust/vendor/ryu-1.0.18/LICENSE-BOOST
#BSD - rust/lib/rustlib/src/rust/vendor/instant-0.1.13/LICENSE
#BSD custom curl LGPL-2.1 GPL-2 openssl Unlicense ZLIB - rust/share/doc/cargo/LICENSE-THIRD-PARTY
#BSD-2 - rust/lib/rustlib/src/rust/vendor/jemalloc-sys-0.5.4+5.3.0-patched/jemalloc/COPYING
#CC-BY-3.0 - rust/lib/rustlib/src/rust/vendor/crossbeam-channel-0.5.13/LICENSE-THIRD-PARTY
#GPL-2+ LGPL-2.1+ public-domain || ( GPL-2+ GPL-3+ ) - rust/lib/rustlib/src/rust/vendor/lzma-sys-0.1.20/xz-5.2/COPYING
#GPL-2.0 - rust/lib/rustlib/src/rust/vendor/libffi-sys-2.3.0/libffi/LICENSE-BUILDTOOLS
#GPL-2.0 - rust/lib/rustlib/src/rust/vendor/lzma-sys-0.1.20/xz-5.2/COPYING.GPLv2
#GPL-3.0 - rust/lib/rustlib/src/rust/vendor/lzma-sys-0.1.20/xz-5.2/COPYING.GPLv3
#MIT - rust/lib/rustlib/src/rust/vendor/windows_x86_64_msvc-0.52.5/license-mit
#MPL-2.0 - rust/lib/rustlib/src/rust/vendor/colored-2.1.0/LICENSE
#public-domain BSD - rust/lib/rustlib/src/rust/vendor/chrono-tz-0.9.0/tz/LICENSE
#Unicode-3.0 - rust/lib/rustlib/src/rust/vendor/yoke-0.7.4/LICENSE
#Unicode-DFS-2016 - rust/lib/rustlib/src/rust/vendor/regex-syntax-0.8.3/src/unicode_tables/LICENSE-UNICODE
#Unlicense - rust/lib/rustlib/src/rust/vendor/aho-corasick-1.1.3/UNLICENSE
#ZLIB - rust/lib/rustlib/src/rust/vendor/miniz_oxide-0.7.3/LICENSE-ZLIB.md
#|| ( AFL-2.1 GPL-2+ ) rust/lib/rustlib/src/rust/vendor/libdbus-sys-0.2.5/vendor/dbus/COPYING
#|| ( Unlicense MIT ) - rust/lib/rustlib/src/rust/vendor/byteorder-1.5.0/COPYING
#|| ( UoI-NCSA MIT ) - rust/lib/rustlib/src/rust/vendor/compiler_builtins-0.1.109/LICENSE.txt
#The distro's OFL-1.1 license template does not contain all rights reserved.
#custom - rust/lib/rustlib/src/rust/vendor/regex-automata-0.1.10/data/tests/fowler/LICENSE

#BSD - gn/LICENSE
#icu-2017 or icu-58 Unicode-DFS-2016 - gn/src/base/third_party/icu/LICENSE

#Apache-2.0-with-LLVM-exceptions - clang/lib/clang/19/include/__stdarg_va_copy.h

RESTRICT="binchecks mirror strip test"
SLOT="0"
IUSE+="
${LLVM_COMPAT[@]/#/llvm_slot_}
+cfi +pgo -system-clang -system-rust
ebuild_revision_40
"
REQUIRED_USE="
	${PYTHON_REQUIRED_USE}
	system-clang? (
		llvm_slot_${LLVM_SYSTEM_SLOT}
	)
	!system-clang? (
		llvm_slot_${LLVM_VENDORED_SLOT}
	)

	^^ (
		${GCC_COMPAT[@]}
	)
	^^ (
		${LLVM_COMPAT[@]/#/llvm_slot_}
	)
"

RDEPEND+="
	!<www-client/chromium-toolchain-${PV}
	!system-rust? (
		>=net-misc/curl-${CURL_PV}[gnutls,ssl]
		>=sys-devel/gcc-9.1.0[cxx]
		>=sys-libs/glibc-${GLIBC_PV}
		>=virtual/zlib-${ZLIB_PV}
	)
	system-clang? (
		$(python_gen_cond_dep '
			>=dev-python/clang-'${LLVM_SYSTEM_SLOT}'[${PYTHON_USEDEP}]
		')
		>=llvm-runtimes/libcxx-${LLVM_SYSTEM_SLOT}:=[${LIBCXX_USEDEP_IGNORE},${LIBSTDCXX_USEDEP_IGNORE},libcxxabi${USE_FALLBACK_COMMIT}]
		>=llvm-runtimes/libcxxabi-${LLVM_SYSTEM_SLOT}:=[${LIBCXX_USEDEP_IGNORE},${LIBSTDCXX_USEDEP_IGNORE}${USE_FALLBACK_COMMIT}]
		=llvm-runtimes/compiler-rt-${LLVM_SYSTEM_SLOT}*:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS}${USE_FALLBACK_COMMIT}]
		=llvm-runtimes/clang-runtime-${LLVM_SYSTEM_SLOT}*:=[${MULTILIB_USEDEP},compiler-rt,sanitize]
		llvm-core/clang:${LLVM_SYSTEM_SLOT}=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP},${PYTHON_SINGLE_USEDEP}${USE_FALLBACK_COMMIT}]
		llvm-core/lld:${LLVM_SYSTEM_SLOT}=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS}${USE_FALLBACK_COMMIT}]
		llvm-core/llvm:${LLVM_SYSTEM_SLOT}=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP},${PYTHON_SINGLE_USEDEP}${USE_FALLBACK_COMMIT}]
		cfi? (
			=llvm-runtimes/compiler-rt-sanitizers-${LLVM_SYSTEM_SLOT}*:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP},cfi${USE_FALLBACK_COMMIT}]
		)
		pgo? (
			=llvm-runtimes/compiler-rt-sanitizers-${LLVM_SYSTEM_SLOT}*:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP},profile${USE_FALLBACK_COMMIT}]
		)
	)
	system-rust? (
		|| (
			=dev-lang/rust-9999[rustc-dev]
			=dev-lang/rust-bin-9999[rustc-dev]
		)
	)
"
DEPEND+="
	${RDEPEND}
"
BDEPEND+="
	!system-rust? (
		dev-util/patchelf
	)
"
DOCS=( )

verify_rust() {
	local is_nightly=$("${RUSTC}" --version | grep -q "nightly")
	is_nightly=$(( "${?}" == 0 ? 1 : 0 ))

	if (( ${is_nightly} == 0 )) ; then
eerror "Only nightly Rust is currently supported."
eerror "Switch to live with \`eselect rust\`"
		die
	fi

	if "${RUSTC}" --version | grep -q -e "nightly" ; then
		local compatible_time=$(date --date="${RUST_SYSTEM_LIVE_TIMESTAMP}" "+%s")

		local merge_time
		local pkg_name
		if [[ "${RUSTC}" =~ "rust-bin" ]] ; then
			pkg_name="rust-bin"
			merge_time=$(cat "/var/db/pkg/dev-lang/rust-bin-9999/BUILD_TIME")
		else
			pkg_name="rust"
			merge_time=$(cat "/var/db/pkg/dev-lang/rust-9999/BUILD_TIME")
		fi
		if (( ${merge_time} < ${compatible_time} )) ; then
eerror
eerror "Detected old live timestamp."
eerror "Re-emerge ${pkg_name} or switch to Rust ${RUST_SYSTEM_LIVE_VER} or later."
eerror
eerror "Current timestamp:  "$(date --date="@${merge_time}")
eerror "Expected timestamp:  >= "$(date --date="@${compatible_time}")
eerror
			die
		fi
	else
		local actual_pv=$("${RUSTC}" --version | cut -f 2 -d " ")
		if ver_test "${actual_pv}" "-lt" "${RUST_MIN_VER}" ; then
eerror "Switch Rust to >= ${RUST_MIN_VER}"
			die
		fi
	fi
}

verify_clang() {
	if [[ -n "${LLVM_SYSTEM_SLOT}" ]] ; then
		local upstream_timestamp=$(date --date="${LLVM_SYSTEM_TIMESTAMP_LIVE}" "+%s")
		local L=(
			"llvm-core/clang"
			"llvm-core/llvm"
			"llvm-core/lld"
			"llvm-runtimes/libcxx"
			"llvm-runtimes/libcxxabi"
			"llvm-runtimes/compiler-rt"
			"llvm-runtimes/compiler-rt-sanitizers"
		)
		local pkg
		for pkg in "${L[@]}" ; do
			local pv=""
			if [[ "${pkg}" == "llvm-runtimes/libcxx" ]] ; then
				local libcxx_pv=$(best_version "llvm-runtimes/libcxx" | sed -e "s|llvm-runtimes/libcxx-||g")
				if ls "/var/db/pkg/${pkg}-${libcxx_pv}"* >/dev/null 2>&1 ; then
					pv="${libcxx_pv}"
				else
eerror "${pkg} is not installed."
eerror "Disable the system-clang USE flag or emerge =${pkg}-${LLVM_SYSTEM_SLOT}*."
					die
				fi
			elif [[ "${pkg}" == "llvm-runtimes/libcxxabi" ]] ; then
				local libcxxabi_pv=$(best_version "llvm-runtimes/libcxxabi" | sed -e "s|llvm-runtimes/libcxxabi-||g")
				if ls "/var/db/pkg/${pkg}-${libcxxabi_pv}"* >/dev/null 2>&1 ; then
					pv="${libcxxabi_pv}"
				else
eerror "${pkg} is not installed."
eerror "Disable the system-clang USE flag or emerge =${pkg}-${LLVM_SYSTEM_SLOT}*."
					die
				fi
			else
				if ls "/var/db/pkg/${pkg}-${LLVM_SYSTEM_SLOT}"* >/dev/null 2>&1 ; then
					pv="${LLVM_SYSTEM_SLOT}"
				else
eerror "${pkg} is not installed."
eerror "Disable the system-clang USE flag or emerge =${pkg}-${LLVM_SYSTEM_SLOT}*."
					die
				fi
			fi
			local pkg_timestamp=$(cat "/var/db/pkg/${pkg}-${pv}"*"/BUILD_TIME")
			if (( ${pkg_timestamp} < ${upstream_timestamp} )) ; then
eerror
eerror "Detected old live timestamp."
eerror "Re-emerge ${pkg}."
eerror
eerror "Current timestamp:  "$(date --date="@${pkg_timestamp}")
eerror "Expected timestamp:  >= "$(date --date="@${upstream_timestamp}")
eerror
				die
			fi
		done
	fi
}

# This is to avoid dependence on Rust eclass which cannot deal with bleeding edge LLVM 23.
setup_rust() {
	local VERSIONS=(
		"9999"
	)
	local x
	for x in "${VERSIONS[@]}" ; do
		if has_version "=dev-lang/rust-${x}" ; then
			export RUSTC="${BROOT}/usr/lib/rust/${x}/bin/rustc"
			break
		elif has_version "=dev-lang/rust-bin-${x}" ; then
			export RUSTC="${BROOT}/opt/rust-bin-${x}/bin/rustc"
			break
		fi
	done
	if use system-rust && [[ -z "${RUSTC}" ]] ; then
eerror
eerror "RUSTC is not set."
eerror
eerror "The following implementations are currently only supported:"
eerror
eerror "USE=system-rust:  =dev-lang/rust-9999, =dev-lang/rust-bin-9999"
eerror "USE=-system-rust:  ${CATEGORY}/${PN}"
eerror
		die
	fi
}

_check_disk_space() {
	# Last updated:  159.0.8154.112 (Dec 29, 2026)
	CHECKREQS_DISK_BUILD="2G"
	check-reqs_pkg_setup
}

pkg_pretend() {
	_check_disk_space
}

pkg_setup() {
	dhms_start
	python-single-r1_pkg_setup
	check-compiler-switch_start
	libcxx-slot_verify
	libstdcxx-slot_verify
	setup_rust
	#if use system-rust ; then
	#	verify_rust
	#fi

	if use system-clang ; then
		verify_clang
	fi
	_check_disk_space
}

src_unpack() {
	if [[ "${GN_USE_GIT}" == "1" ]] ; then
		cd "${WORKDIR}" || die
		git-r3_fetch
		git-r3_checkout
	else
		mkdir -p "${WORKDIR}/gn" || die
		pushd "${WORKDIR}/gn" >/dev/null 2>&1 || die
			unpack "gn-${GN_COMMIT:0:7}.tar.gz"
		popd >/dev/null 2>&1 || die
	fi
	pushd "${WORKDIR}/gn" >/dev/null 2>&1 || die
		echo "${GN_PV}-${GN_COMMIT}" > gn-ver.txt || die
	popd >/dev/null 2>&1 || die

	if ! use system-clang ; then
		mkdir -p "${WORKDIR}/clang" || die
		pushd "${WORKDIR}/clang" >/dev/null 2>&1 || die
			if [[ "${ARCH}" == "amd64" ]] ; then
				unpack "chromium-${PV%%\.*}-${LLVM_VENDORED_COMMIT:0:7}-${LLVM_VENDORED_SUB_REV}-clang-linux-x64.tar.xz"
			fi
			echo "${VENDORED_CLANG_VER}" > "clang-ver.txt" || die
		popd >/dev/null 2>&1 || die
	fi

	if ! use system-rust ; then
		mkdir -p "${WORKDIR}/rust" || die
		pushd "${WORKDIR}/rust" >/dev/null 2>&1 || die
			if [[ "${ARCH}" == "amd64" ]] ; then
				unpack "chromium-${PV%%\.*}-${RUST_VENDORED_COMMIT:0:7}-${RUST_VENDORED_SUB_REV}-rust-linux-x64.tar.xz"
			fi
			echo "${VENDORED_RUST_VER}" > "rust-ver.txt" || die
		popd >/dev/null 2>&1 || die

	# This is an AI suggested fix.
	# Fix libcurl-gnutls.so.4 => not found
		find "${WORKDIR}/rust" -type f -executable -exec sh -c 'ldd "$1" 2>/dev/null | grep -q "libcurl-gnutls.so.4" && patchelf --replace-needed libcurl-gnutls.so.4 libcurl.so.4 "$1"' _ {} \;
	fi
}

src_prepare() {
	default

	pushd "${WORKDIR}/gn" >/dev/null 2>&1 || die
		eapply "${FILESDIR}/gn-3357c4f-prevent-expand-directory-loops.patch"
	popd >/dev/null 2>&1 || die
}

src_configure() {
	if ! use system-rust ; then
		chkl_check_many_timestamps
	fi

	# Try to limit memory usage
	sed -i -e "s|'-g'|'-g0'|g" "${S}/gn/build/gen.py" || die

	if use system-clang ; then
		local s
		for s in "${LLVM_COMPAT[@]}" ; do
			if use "llvm_slot_${s}" ; then
				LLVM_SLOT="${s}"
				break
			fi
		done

		local llvm_path="${ESYSROOT}/usr/lib/llvm/${LLVM_SLOT}"
		export PATH=$(echo "${PATH}" \
			| tr ":" $'\n' \
			| sed -E -e "/llvm\/[0-9]+/d" \
			| tr $'\n' ":" \
			| sed -e "s|/opt/bin|/opt/bin:${llvm_path}/bin|g")
		export CC="${CHOST}-clang-${s}"
		export CXX="${CHOST}-clang++-${s}"
		"${CC}" --version || die
	else
		local llvm_path="${WORKDIR}/clang"
		export PATH=$(echo "${PATH}" \
			| tr ":" $'\n' \
			| sed -E -e "/llvm\/[0-9]+/d" \
			| tr $'\n' ":" \
			| sed -e "s|/opt/bin|/opt/bin:${llvm_path}/bin|g")
		export CC="clang"
		export CXX="clang++"
	fi
	fix_mb_len_max
	append-flags -D_POSIX_C_SOURCE=200809L
}

build_gn() {
# Sync with gn ebuild:
	pushd "${WORKDIR}/gn" >/dev/null 2>&1 || die
		local gn_opt_level="-O2"
		if is-flagq "-Ofast" ; then
			gn_opt_level="-O3"
		elif is-flagq "-O4" ; then
			gn_opt_level="-O3"
		elif is-flagq "-O3" ; then
			gn_opt_level="-O3"
		elif is-flagq "-O2" ; then
			gn_opt_level="-O2"
		elif is-flagq "-O1" ; then
			gn_opt_level="-O1"
		elif is-flagq "-O0" ; then
			gn_opt_level="-O2"
		fi
		sed -i -e \
			"s|-O3|${gn_opt_level}|g" \
			"build/gen.py" \
			|| die
		if use elibc_musl ; then # bug 906362
			append-cflags -D_LARGEFILE64_SOURCE
			append-cxxflags -D_LARGEFILE64_SOURCE
		fi
einfo "Configuring gn"
		set -- ${EPYTHON} "build/gen.py" --no-last-commit-position --no-strip --no-static-libstdc++ --allow-warnings
		edo "$@"

# Fixes
#../src/gn/scope_per_file_provider.cc:15:10: fatal error: 'last_commit_position.h' file not found
#   15 | #include "last_commit_position.h"
#      |          ^~~~~~~~~~~~~~~~~~~~~~~~
#1 error generated.
cat >out/last_commit_position.h <<-EOF || die
#ifndef OUT_LAST_COMMIT_POSITION_H_
#define OUT_LAST_COMMIT_POSITION_H_
#define LAST_COMMIT_POSITION_NUM ${GN_PV##0.}
#define LAST_COMMIT_POSITION "${GN_PV}"
#endif  // OUT_LAST_COMMIT_POSITION_H_
EOF

einfo "Building gn"
		eninja -C out gn
		export PATH="${WORKDIR}/gn/out:${PATH}"
		gn --version || die
		filter-flags -D_LARGEFILE64_SOURCE
	popd >/dev/null 2>&1 || die
}

src_compile() {
	export PATH="${WORKDIR}/clang/bin:${PATH}"
	export CC="clang"
	export CXX="clang++"
	export CPP="${CC} -E"

	check-compiler-switch_end
	if check-compiler-switch_is_flavor_slot_changed ; then
einfo "Detected compiler switch.  Disabling LTO."
		filter-lto
	fi

	if is-flagq "-flto*" && check-compiler-switch_is_lto_changed ; then
	# Prevent static-libs IR mismatch.
einfo "Detected compiler switch.  Disabling LTO."
		filter-lto
	fi

	build_gn

	if ! use system-clang ; then
		cd "${WORKDIR}/clang" || die
		echo \
			"${VENDORED_CLANG_VER}" \
				> \
			"cr_build_revision" \
			|| die "Failed to set the Clang version."
	fi

	if use system-rust ; then
		mkdir -p "${WORKDIR}/rust" || die
		local rust_pv=$("${RUSTC}" --version | cut -f 2 -d " " | sed -e "s|-dev||" -e "s|-nightly||g")		# Rust version
		local rust_commit=$("${RUSTC}" --version | cut -f 3 -d " " | cut -f 1 -d "-" | sed -e "s|[(]||g")	# Rust commit
		#local parens_content=$("${RUSTC}" --version | cut -f 3- -d " ")					# Parenthesis content
		local rust_sub_ver="0"											# Rust sub revision, placeholder
		local llvm_major_pv="${RUST_SYSTEM_LIVE_LLVM_SLOT}"							# LLVM major version, from RUST_REPO/.gitmodules
		local llvm_n_commits="0"										# LLVM N commits, placeholder
		local llvm_commit="${RUST_SYSTEM_LIVE_LLVM_COMMIT}"							# LLVM 8 digit commit, placeholder, from RUST_REPO/src/llvm-project
	# Sample:  rustc 1.95.0 7d8ebe3128fc87f3da1ad64240e63ccf07b8f0bd (7d8ebe3128fc87f3da1ad64240e63ccf07b8f0bd-3-llvmorg-23-init-2224-g5bd8dadb chromium)
		echo "rustc ${rust_pv} ${rust_commit} (${rust_commit}-${rust_sub_ver}-llvmorg-${llvm_major_pv}-init-${llvm_n_commits}-g${llvm_commit:0:8})" > "${WORKDIR}/rust/VERSION" || die
		echo "rustc ${rust_pv} ${rust_commit} (${rust_commit}-${rust_sub_ver}-llvmorg-${llvm_major_pv}-init-${llvm_n_commits}-g${llvm_commit:0:8})" > "${WORKDIR}/rust/INSTALLED_VERSION" || die
	else
		cd "${WORKDIR}/rust" || die
		cp \
			"VERSION" \
			"INSTALLED_VERSION" \
			|| die "Failed to set the Rust version."
	fi
}

_method1() {
	rm -rf "${INSTALL_PREFIX}/toolchain"
	mkdir -p "${INSTALL_PREFIX}/toolchain" || die
	# Bypass scanelf and writing to /var/pkg/db
	# Use filesystem tricks (pointer change) to speed up merge time.
	mv "${WORKDIR}/"* "${INSTALL_PREFIX}/toolchain" || die
# Completion time:  0 days, 0 hrs, 5 mins, 17 secs
}

_method2() {
	mkdir -p "${INSTALL_PREFIX}/toolchain" || die
	rsync -cavu "${WORKDIR}/" "${INSTALL_PREFIX}/toolchain" || die
# Completion time:  0 days, 0 hrs, 12 mins, 11 secs
}

_method3() {
	mkdir -p "${INSTALL_PREFIX}/toolchain" || die
	rsync -avu --delete "${WORKDIR}/" "${INSTALL_PREFIX}/toolchain" || die
# Completion time:  0 days, 0 hrs, 5 mins, 41 secs
}

src_install() {
	keepdir "${INSTALL_PREFIX}/toolchain"
	addwrite "/usr/share/chromium"
	addwrite "${INSTALL_PREFIX}"
	addwrite "${INSTALL_PREFIX}/toolchain"
	_method1
}

pkg_preinst() {
	dhms_end
	local gn_count=0
	local clang_count=0
	local rust_count=0

	gn_count=$(find "${INSTALL_PREFIX}/toolchain/gn" -type f | wc -l)
	echo "${gn_count}" >> "${INSTALL_PREFIX}/toolchain/gn-file-count"

	if ! use system-clang ; then
		clang_count=$(find "${INSTALL_PREFIX}/toolchain/clang" -type f | wc -l)
		echo "${clang_count}" >> "${INSTALL_PREFIX}/toolchain/clang-file-count"
	fi

	if ! use system-rust ; then
		rust_count=$(find "${INSTALL_PREFIX}/toolchain/rust" -type f | wc -l)
		echo "${rust_count}" >> "${INSTALL_PREFIX}/toolchain/rust-file-count"
	fi

einfo "Files merged complete"

	if ! use system-clang ; then
einfo "QA:  Update chromium ebuild with tc_count_expected_clang=${clang_count}"
	fi
einfo "QA:  Update chromium ebuild with tc_count_expected_gn=${gn_count}"
	if ! use system-rust ; then
einfo "QA:  Update chromium ebuild with tc_count_expected_rust=${rust_count}"
	fi

	# Remove old unislot
	if [[ -e "/usr/share/chromium/toolchain" ]] ; then
		rm -rf "/usr/share/chromium/toolchain"
	fi

	# Remove old multislot
	if ls "/usr/share/chromium/"*".x" >/dev/null 2>&1 ; then
		rm -rf "/usr/share/chromium/${y}.x" >/dev/null 2>&1 || true
	fi
}

pkg_postrm() {
	if [[ -z "${REPLACED_BY_VERSION}" ]] ; then
		if ls "/usr/share/chromium/"*"/toolchain" ; then
einfo "Removing all ${PN} slots"
			rm -rf "${INSTALL_PREFIX}/toolchain" >/dev/null 2>&1 || true
		fi
		if [[ "/usr/share/chromium/toolchain" ]] ; then
einfo "Removing ${PN} unislot"
			rm -rf "/usr/share/chromium/toolchain" >/dev/null 2>&1 || true
		fi
	fi
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
