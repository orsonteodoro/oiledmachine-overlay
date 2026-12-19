# Copyright 2022-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: rustflags-hardened.eclass
# @MAINTAINER:
# orsonteodoro@hotmail.com
# @SUPPORTED_EAPIS: 7 8
# @BLURB: Additional functions to simplify hardening
# @DESCRIPTION:
# This eclass can be used to easily deploy harden flags for network/server
# packages.

# This eclass contains AI generated synthetic data.

case ${EAPI} in
	7|8|9) ;;
	*) die "${ECLASS}: EAPI ${EAPI:-0} not supported" ;;
esac

if [[ -z ${_RUSTFLAGS_HARDENED_ECLASS} ]]; then
_RUSTFLAGS_HARDENED_ECLASS=1

# See compiler section in https://github.com/orsonteodoro/oiledmachine-overlay/blob/master/SUPPORT_MATRIX.md
_RUSTFLAGS_SANITIZER_GCC_SLOTS_COMPAT=( {12..15} )	# Limited based on CI testing
_RUSTFLAGS_SANITIZER_CLANG_SLOTS_COMPAT=( {14..20} )	# Limited based on CI testing

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_DISABLED
# @USER_VARIABLE
# @DESCRIPTION:
# A user variable to disable hardening flags.
#
# Example contents of /etc/make.conf:
# RUSTFLAGS_HARDENED_DISABLED=1

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SSP_LEVEL
# @DESCRIPTION:
# Sets the SSP (Stack Smashing Protection) level.  Set it before inheriting rustflags-hardened.
# 1 = basic (recommended for heavy packages or performance-critical packages)
#     Use cases:
#     Used by Chromium production builds
#     Linux kernel default for %3 of functions
#     For DSS builds that fail on strong, strongest but pass with standard
# 2 = strong (recommened for light packages, security-critical packages, default)
#     Use cases:
#     Used by Chromium debug builds
#     Used by linux kernel default for 20% of functions
#     For DSS builds if test suite fails for strongest but passes for strong
# 3 = strongest (for legacy or EOL packages, or safety-critical packages or critical infrastructure)
#     Use cases:
#     For DSS builds if test suite passed for this level
RUSTFLAGS_HARDENED_SSP_LEVEL=${RUSTFLAGS_HARDENED_SSP_LEVEL:-2}

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SSP_LEVEL_USER
# @USER_VARIABLE
# @DESCRIPTION:
# Same as above but the user can override the SSP level.

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_NOEXECSTACK
# @DESCRIPTION:
# Explicitly add -C link-arg=-znoexecstack to flags.

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_PIE
# @DESCRIPTION:
# Adds PIE to executable only packages.
# Acceptable values: 1, 0, unset
# It is recommended that build scripts handle hybrid (exe + libs) cases.

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_PIC
# @DESCRIPTION:
# Adds PIC to library only packages.
# Acceptable values: 1, 0, unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_USE_CASES
# @DESCRIPTION:
# Add additional flags to secure packages based on typical USE cases.
# Acceptable values:
#
# admin-access (e.g. sudo)
# casual-messaging
# container-runtime
# copy-paste-password
# credentials (access tokens, ssh keys)
# crypto
# daemon
# database
# dss (e.g. cryptocurrency, finance)
# extension
# facial-embedding (e.g. aka facial recogniton key)
# fp-determinism
# high-precision-research
# hypervisor
# ip-assets
# jit
# kernel
# login (e.g. sudo, shadow, pam, login)
# messenger (deprecated, use casual-messaging or secure-messaging)
# safety-critical
# multithreaded-confidential
# multiuser-system
# network
# p2p
# plugin
# sandbox
# scripting
# secure-messaging
# security-critical (e.g. sandbox, antivirus, crypto libs, memory allocator libs)
# sensitive-data
# server
# system-set (e.g. toolchain/login only packages in `emerge -pve @system`)
# untrusted-data (e.g. user generated content, unreviewed-data, unsanitized-data, unreviewed-scripts, unreviewed-anything)
# web-browser
# web-server

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_TOLERANCE
# @DESCRIPTION:
# The default performance impact to trigger enablement of expensive mitigations.
# Acceptable values: 1.0 to 16.0 (based on table below), unset
# Default: 1.20 (Similar to -O1 best case without mitigations)
# For speed set values closer to 1.
# For accuracy/integrity set values closer to 16.
RUSTFLAGS_HARDENED_TOLERANCE=${RUSTFLAGS_HARDENED_TOLERANCE:-"1.20"}

# Estimates:
# Flag                                                 Performance as a normalized decimal multiple
# No mitigation                                                  1.00
# -C link-arg=-D_FORTIFY_SOURCE=2                                1.01
# -C link-arg=-D_FORTIFY_SOURCE=3                                1.02
# -C link-arg=-Wl,-z,relro -C link-arg=-Wl,-z,now                1.05
# -C overflow-checks=on                                 1.01  -  1.20
# -C relocation-model=pic                               1.05  -  1.10
# -C soft-float                                         2.00  - 10.00
# -C target-feature=+bti                                1.00  -  1.05
# -C target-feature=+pac-ret                            1.01  -  1.05
# -C target-feature=+pac-ret,+bti                       1.02  -  1.07
# -C target-feature=+retpoline                          1.01  -  1.20
# -C target-feature=+stack-probe                        0.005 -  1.03
# -Z harden-sls=all                                              1.00          # security-critical    ; estimated security score 99
# -Z harden-sls=indirect-jmp                                     1.00          # balanced             ; estimated security score 65
# -Z harden-sls=none                                             1.00          # performance-critical ; estimated security score 0
# -Z harden-sls=return                                           1.00          # balanced             ; estimated security score 88
# -Z sanitizer=address                                  1.50  -  4.0 (ASan); 1.01 - 1.1 (GWP-ASan)
# -Z sanitizer=cfi                                      1.10  -  2.0
# -Z sanitizer=hwaddress                                1.15  -  1.50 (ARM64)
# -Z sanitizer=leak                                     1.05  -  1.5
# -Z sanitizer=memory                                   3.00  - 11.00
# -Z sanitizer=safestack                                1.01  -  1.20
# -Z sanitizer=shadow-call-stack                        1.01  -  1.15
# -Z sanitizer=thread                                   4.00  - 16.00
# -Z stack-protector=all                                1.05  -  1.10
# -Z stack-protector=basic                              1.01  -  1.03
# -Z stack-protector=strong                             1.02  -  1.05

# Setting to 4.0 will enable ASan and other faster sanitizers.
# Setting to 15.0 will enable TSan and other faster sanitizers.

# For example, TSan is about 4-16x slower compared to the unmitigated build.

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_TOLERANCE_USER
# @USER_VARIABLE
# @DESCRIPTION:
# A user override for RUSTFLAGS_HARDENED_TOLERANCE.  This is to allow the user
# to set the security-performance tradeoff especially for performance-critical
# apps/libs.  Setting to lower values towards 1.0 will prevent expensive
# hardening flags from being applied.
# Acceptable values: 1.0-16, unset
# Default: unset
# It is assumed that these don't stack and are mutually exclusive.
#
# What value means is that one can tune the package for either low latency or
# more accurate calcuation by controlling the worst case limits on a per
# package basis.
# (ex. stock trading versus accurate finance model calculated predictions)
#

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_FORTIFY_SOURCE
# @DESCRIPTION:
# Allow to override the _FORTIFY_SOURCE level.
# Acceptable values:
# 0 - package doesn't use mem*, str* functions from glibc
# 1 - compile time checks only
# 2 - general compile + runtime protection
# 3 - maximum compile + runtime protection

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SANITIZERS
# @DESCRIPTION:
# A space delimited list of allowed sanitizer options.

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SANITIZERS_COMPAT
# @DESCRIPTION:
# A list of sanitizer implementations that have been verified to work with
# the test suite in src_test().
#
# You cannot mix sanitizers with static-libs.  The preferred value depends on
# the default CC/CXX.  The CC vendor should not be changed per package but
# distro does not put guardrails from doing this.  List of compatible sanitizers
# This affects if the sanitizer be applied to the package.  This affects if
# LLVM CFI gets applied also.
#
# Acceptable values:
#
#   clang - via llvm-runtimes/compiler-rt-sanitizers
#   gcc  - via sys-devel/gcc[sanitizers]
#
# Example:
#
#   RUSTFLAGS_HARDENED_SANITIZERS_COMPAT="gcc clang"
#


# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_BTI_USER
# @USER_VARIABLE
# @DESCRIPTION:
# User override to force enable BTI (Branch Target Identification).
# armv9*-r or armv8*-r users should set this if they have the feature.
# Valid values: 1, 0, unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_MTE_USER
# @USER_VARIABLE
# @DESCRIPTION:
# User override to force enable MTE (Memory Tag Extention).
# armv9*-r or armv8*-r users should set this if they have the feature.
# Valid values: 1, 0, unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_PAC_USER
# @USER_VARIABLE
# @DESCRIPTION:
# User override to force enable PAC (Pointer Authentication Code).
# armv9*-r or armv8*-r users should set this if they have the feature.
# Valid values: 1, 0, unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_ARM_CFI_USER
# @USER_VARIABLE
# @DESCRIPTION:
# Allow build to be built with JOP, ROP mitigations
# Valid values: 1, 0, unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SANITIZERS_DISABLE_USER
# @USER_VARIABLE
# @DESCRIPTION:
# Enable or disable sanitizers for a package.  To be used on a per-package basis.
# Acceptable values: 1, 0, unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_VULNERABILITY_HISTORY
# @DESCRIPTION:
# List of historical CVE memory corruptions.  Used to tie break retpoline versus
# cf-protection mutually exclusive flags.
#
# Valid values:
# See https://github.com/orsonteodoro/oiledmachine-overlay/blob/master/eclass/vf.eclass

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_PROTECT_SPECTRUM_USER
# @USER_VARIABLE
# @DESCRIPTION:
# Allow to override the CFI versus Retpoline automagic.  This allows the user to
# optimize mitigation either against information disclosure with Retpoline; or
# code execution and privilege escalation with CFI.
#
# Note:  Code execution is considered more dangerous than information
# disclosure.
#
# Valid values:
# arm-cfi  - Apply PAC/BTI/MTE
# cet      - Apply CET
# llvm-cfi - Apply LLVM CFI
# none     - Do not apply CFI or Retpoline

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_CF_PROTECTION
# @DESCRIPTION:
# Disable -cf-protection if problem for package.
# Valid values: 0 to enable, 1 to disable, unset to enable

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_CF_PROTECTION_USER
# @USER_VARIABLE
# @DESCRIPTION:
# Opt-in to use -cf-protection=full for ARCH=amd64
# Due to a lack of hardware, CET support is made optional.
# There is a risk to break the system if this is enabled.
# Valid values: 0 to enable, 1 to disable, unset to disable (default)

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_ARM_CFI_USER
# @USER_VARIABLE
# @DESCRIPTION:
# Allow to use the -mbranch-protection flag for ARCH=arm64
# Due to a lack of hardware, ARM JOP/ROP mitigations are made optional.
# Valid values: 0 to enable, 1 to disable, unset to disable (default)

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT
# @USER_VARIABLE
# @DESCRIPTION:
# The sanitizer slot to use.
# Valid values:
# For Clang:  14, 15, 16, 17, 18, 19, 20
# For GCC:  12, 13, 14, 15

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SANITIZER_CC_NAME
# @USER_VARIABLE
# @DESCRIPTION:
# The sanitizer CC to use.  Only one sanitizer compiler toolchain can be used.
# This implies that you can only choose this compiler for LTO because of LLVM CFI.
# Valid values:  gcc, clang

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_BUILDFILES_SANITIZERS
# @USER_VARIABLE
# A space separated list of sanitizers used to increase sanitizer instrumentation
# chances or enablement for automagic.  Data observed from build files.
# Valid values:  asan, cfi, lsan, msan, scs, tsan, ubsan

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_CI_SANITIZERS
# A space separated list of sanitizers used to increase sanitizer instrumentation
# chances or enablement for automagic.  Data observed from CI files or logs.
# Valid values:  asan, cfi, lsan, msan, scs, tsan, ubsan

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_CI_SANITIZERS_CLANG_COMPAT
# @DESCRIPTION:
# A space separated list of LLVM slots used for sanitizers.
# For Clang:  14, 15, 16, 17, 18, 19, 20

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_CI_SANITIZERS_GCC_COMPAT
# @DESCRIPTION:
# A space separated list of GCC slots used for sanitizers.
# For GCC:  12, 13, 14, 15

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_ASSEMBLERS
# @DESCRIPTION:
# A space separated list of assembers which disable ASan for automagic to minimize
# build failure.
# Valid values:  gas, inline, integrated-as, nasm, yasm

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_INTEGRATION_TEST_FAILED
# Disable sanitizers if the library broke app.
# Valid values:  1, 0, unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_AUTO_SANITIZE_USER
# @USER_VARIABLE
# Enable auto sanitization with halt on violation.
# Valid values:  asan, cfi, lsan, msan, scs, tsan, ubsan

# @ECLASS_VARIABLE:  CFLAGS_HARDENED_AUTO_SANITIZE_EXCLUDE
# @DESCRIPTION:
# Disable broken sanitizers.
# Valid values:  asan, cfi, lsan, msan, scs, tsan, ubsan

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_LLVM_CFI
# @DESCRIPTION:
# Disable LLVM CFI it doesn't work.
# Valid values:  0 - disallow, 1 - allow, unset - allow

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_LANGS
# @DESCRIPTION:
# Language hints to improve hardening or to reduce sanitizer build failure.
# Valid values:  asm, c-lang, cxx

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SANITIZE_SYSTEM_SET_USER
# @DESCRIPTION:
# Opt in to sanitizing the system set.  There is a high risk to
# break the system if this is enabled.  It should not be used only
# by developers or testers.
# (EXPERIMENTAL)
# Valid values:  1, 0, unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SLS
# @USER_VARIABLE
# @DESCRIPTION:
# Enable SLS mitigation
# Valid values: 1, 0, unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SLS_FORCE
# @USER_VARIABLE
# @DESCRIPTION:
# Make automagic of SLS detection always true for porting from builder machine
# to affected CPU when building bootdisk portable Live CD/USB.
# Valid values: 1, 0, unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SPECTRE_V1
# @USER_VARIABLE
# @DESCRIPTION:
# Enable Spectre v1 mitigation
# This option may have issues if deployed systemwide.
# Valid values: 1, 0 (default), unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SPECTRE_V1_FORCE
# @USER_VARIABLE
# @DESCRIPTION:
# Make automagic of Spectre v1 detection always true for porting from builder
# machine to affected CPU when bulding bootdisk or portable Live CD/USB.
# Valid values: 1, 0, unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SPECTRE_V2
# @USER_VARIABLE
# @DESCRIPTION:
# Enable Spectre v2 mitigation
# This option may have issues if deployed systemwide.
# Valid values: 1, 0 (default), unset

# @ECLASS_VARIABLE:  RUSTFLAGS_HARDENED_SPECTRE_V2_FORCE
# @USER_VARIABLE
# @DESCRIPTION:
# Make automagic of Spectre v2 detection always true for porting from builder
# machine to affected CPU when bulding bootdisk or portable Live CD/USB.
# Valid values: 1, 0, unset

# @USER_VARIABLE:  RUSTFLAGS_HARDENED_CROWN_JEWELS_USE_CASES_USER
# A space delimited string containing tags that are associated with crown jewels
# information to override the default.
# Valid values:
# See RUSTFLAGS_HARDENED_USE_CASES
# Default:  "crypto database dss ip-assets multithreaded-confidential secure-messaging sensitive-data"

# @USER_VARIABLE:  RUSTFLAGS_HARDENED_CROWN_JEWEL_KEYS_USE_CASES_USER
# A space delimited string containing tags that are associated with the keys to
# the crown jewels to override the default.
# Valid values:
# See RUSTFLAGS_HARDENED_USE_CASES
# Default:  "admin-access copy-paste-password credentials crypto dss facial-embedding login secure-messaging sensitive-data"

# @USER_VARIABLE:  RUSTFLAGS_HARDENED_USE_CASES_USER_APPEND
# A space delimited list of custom use case tags to append for crown jewels
# and/or keys to the crown jewels filtering.  One may add security-critical
# to apply full hardening.  By default, the eclass marks textual and visual
# as sensitive data, but one may mark audio programs as ip-assets or
# sensitive-data.

# @FUNCTION:  _rustflags-hardened_compiler_arch
# @DESCRIPTION:
# Print the name of the compiler_architecture
_rustflags-hardened_compiler_arch() {
	if ${CC} --version | grep -q -e "gcc" ; then
		echo "gcc"
	elif ${CC} --version | grep -q -e "clang" ; then
		echo "clang"
	else
		echo "unknown"
	fi
}

# @FUNCTION:  _rustflags-hardened_clang_flavor
# @DESCRIPTION:
# Print the name of the clang compiler flavor
_rustflags-hardened_clang_flavor() {
	if [[ "${RUSTFLAGS_HARDENED_USE_VENDORED_CHROMIUM_CLANG:-0}" == "1" ]] ; then
		echo "chromium"
	elif ${CC} --version | grep -q -e "AOCC" ; then
		echo "aocc"
	elif ${CC} --version | grep -q -e "/opt/rocm" ; then
		echo "rocm"
	elif tc-is-clang ; then
		echo "llvm"
	else
		echo "unknown"
	fi
}

# @FUNCTION:  _rustflags-hardened_clang_flavor_slot
# @DESCRIPTION:
# Print the slot of the clang compiler
_rustflags-hardened_clang_flavor_slot() {
	local flavor=$(_rustflags-hardened_clang_flavor)
	if [[ "${RUSTFLAGS_HARDENED_USE_VENDORED_CHROMIUM_CLANG:-0}" == "1" ]] ; then
		echo "${LLVM_VENDORED_SLOT}"
	elif [[ "${flavor}" == "aocc" ]] ; then
		local pv=$(${CC} --version | head -n 1 | cut -f 4 -d " ")
		echo "${pv%%.*}"
	elif [[ "${flavor}" == "rocm" ]] ; then
		local pv=$(${CC} --version | head -n 1 | cut -f 3 -d " ")
		echo "${pv%%.*}"
	elif [[ "${flavor}" == "llvm" ]] ; then
		echo $(clang-major-version)
	else
		die "Not clang compiler"
	fi
}

# @FUNCTION:  _rustflags-hardened_sanitizers_compat
# @DESCRIPTION:
# Check the sanitizer compatibility
_rustflags-hardened_sanitizers_compat() {
	local needed_compiler="${1}"
	local impl
	for impl in ${RUSTFLAGS_HARDENED_SANITIZERS_COMPAT[@]} ; do
		if [[ "${impl}" == "${needed_compiler}" ]] ; then
			return 0
		fi
	done
	return 1
}

# @FUNCTION:  _rustflags-hardened_fcmp
# @DESCRIPTION:
# Floating point compare.  Bash does not support floating point comparison
_rustflags-hardened_fcmp() {
	local a="${1}"
	local opt="${2}"
	local b="${3}"
	python -c "exit(0) if ${a} ${opt} ${b} else exit(1)"
	return $?
}

_rustflags-hardened_print_cfi_rules() {
ewarn
ewarn "The rules for CFI hardening:"
ewarn
ewarn "(1) Do not CFI the Clang toolchain."
ewarn "(2) Do not CFI @system set."
ewarn "(3) You must always use Clang for LTO."
ewarn
}

_rustflags-hardened_print_cfi_requires_clang() {
	[[ "${RUSTFLAGS_HARDENED_USE_VENDORED_CHROMIUM_CLANG:-0}" == "1" ]] && return
eerror "CFI requires Clang.  Do the following:"
eerror "emerge -1vuDN llvm-core/llvm:${LLVM_SLOT}"
eerror "emerge -vuDN llvm-core/clang:${LLVM_SLOT}"
eerror "emerge -vuDN llvm-core/lld"
eerror "emerge -1vuDN llvm-runtimes/compiler-rt:${LLVM_SLOT}"
eerror "emerge -vuDN llvm-runtimes/compiler-rt-sanitizers:${LLVM_SLOT}[cfi]"
eerror "emerge -1vuDN llvm-runtimes/clang-runtime:${LLVM_SLOT}[sanitize]"
}

# @FUNCTION:  _rustflags-hardened_proximate_opt_level
# @DESCRIPTION:
# Convert the tolerance level to -Oflag level
_rustflags-hardened_proximate_opt_level() {
	if _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">" "1.80" ; then
einfo "RUSTFLAGS_HARDENED_TOLERANCE:  ${RUSTFLAGS_HARDENED_TOLERANCE} (similar to -O0 with heavy thrashing)"
	elif _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.4" ; then
einfo "RUSTFLAGS_HARDENED_TOLERANCE:  ${RUSTFLAGS_HARDENED_TOLERANCE} (similar to -O0 with light thrashing)"
	elif _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.35" ; then
einfo "RUSTFLAGS_HARDENED_TOLERANCE:  ${RUSTFLAGS_HARDENED_TOLERANCE} (similar to -O1)"
	elif _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.250" ; then
einfo "RUSTFLAGS_HARDENED_TOLERANCE:  ${RUSTFLAGS_HARDENED_TOLERANCE} (similar to -Os)"
	elif _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.10" ; then
einfo "RUSTFLAGS_HARDENED_TOLERANCE:  ${RUSTFLAGS_HARDENED_TOLERANCE} (similar to -O2)"
	elif _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.05" ; then
einfo "RUSTFLAGS_HARDENED_TOLERANCE:  ${RUSTFLAGS_HARDENED_TOLERANCE} (similar to -O3)"
	else
einfo "RUSTFLAGS_HARDENED_TOLERANCE:  ${RUSTFLAGS_HARDENED_TOLERANCE} (similar to -Ofast)"
	fi
einfo
einfo "The RUSTFLAGS_HARDENED_TOLERANCE_USER can override this.  See"
einfo "rustflags-hardened.eclass in the oiledmachine-overlay for details."
einfo
}

# @FUNCTION:  _rustflags-hardened_has_mte
# @DESCRIPTION:
# Check if CPU supports MTE (Memory Tagging Extension)
_rustflags-hardened_has_mte() {
	local mte=1
	if grep "Features" "/proc/cpuinfo" | grep -q -e "mte" ; then
		mte=0
	fi
	return ${mte}
}


# @FUNCTION:  _rustflags-hardened_has_pauth
# @DESCRIPTION:
# Check if CPU supports PAC (Pointer Authentication Code)
_rustflags-hardened_has_pauth() {
	local pauth=1
	if grep "Features" "/proc/cpuinfo" | grep -q -e "pauth" ; then
		pauth=0
	fi
	return ${pauth}
}

# @FUNCTION:  _rustflags-hardened_has_cet
# @DESCRIPTION:
# Check if CET is supported for -fcf-protection=full.
_rustflags-hardened_has_cet() {
	local ibt=1
	local user_shstk=1
	if grep -q -e "flags.*ibt" "/proc/cpuinfo" ; then
		ibt=0
	fi
	if grep -q -e "flags.*user_shstk" "/proc/cpuinfo" ; then
		user_shstk=0
	fi
	if (( ${ibt} == 0 && ${user_shstk} == 0 )) ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION:  _rustflags-hardened_has_target_feature
# @DESCRIPTION:
# For -C target-feature=<option> checks
_rustflags-hardened_has_target_feature() {
	local feature="${1}"
	[[ -n "${RUSTC}" ]] || die "QA:  Initialize RUSTC first"
	if "${RUSTC}" --print target-features | grep -q -e "${feature}" ; then
		return 0
	fi
	return 1
}

# @FUNCTION:  _rustflags-hardened_arm_cfi
# @DESCRIPTION:
# Adjust flags for CFI
_rustflags-hardened_arm_cfi() {
	[[ "${ARCH}" == "amd64" ]] || return
	[[ "${RUSTFLAGS_HARDENED_ARM_CFI_USER:-0}" == "0" ]] && return

	declare -A BTI=(
		["armv8.3-a"]="0"
		["armv8.4-a"]="0"
		["armv8.5-a"]="1"
		["armv8.6-a"]="1"
		["armv8.7-a"]="1"
		["armv8.8-a"]="1"
		["armv8.9-a"]="1"
		["armv9-a"]="1"
	)

	declare -A MTE=(
		["armv8.3-a"]="0"
		["armv8.4-a"]="0"
		["armv8.5-a"]="1"
		["armv8.6-a"]="1"
		["armv8.7-a"]="1"
		["armv8.8-a"]="1"
		["armv8.9-a"]="1"
		["armv9-a"]="1"
	)

	declare -A PAC=(
		["armv8.3-a"]="1"
		["armv8.4-a"]="1"
		["armv8.5-a"]="1"
		["armv8.6-a"]="1"
		["armv8.7-a"]="1"
		["armv8.8-a"]="1"
		["armv8.9-a"]="1"
		["armv9-a"]="1"
	)

	local march=$(echo "${CFLAGS}" \
		| grep -E "-march=armv8\.[0-9]-a" \
		| tr " " "\n" \
		| tail -n 1 \
		| sed -e "s|-march=||g")

	if [[ -z "${march}" ]] ; then
ewarn
ewarn "Add -march= to CFLAGS to enable CFI for ARCH=arm64"
ewarn
ewarn "  or"
ewarn
ewarn "change RUSTFLAGS_HARDENED_BTI_USER, RUSTFLAGS_HARDENED_MTE_USER,"
ewarn "RUSTFLAGS_HARDENED_PAC_USER."
ewarn
ewarn "See rustflags-hardened.eclass for details."
ewarn
		return
	fi

	local bti="${BTI[${march}]}"
	local mte="${MTE[${march}]}"
	local pac="${PAC[${march}]}"
	[[ -z "${bti}" ]] && bti="0"
	[[ -z "${mte}" ]] && mte="0"
	[[ -z "${pac}" ]] && pac="0"

	if [[ -n "${RUSTFLAGS_HARDENED_BTI_USER}" ]] ; then
		bti="${RUSTFLAGS_HARDENED_BTI_USER}"
	fi

	if [[ -n "${RUSTFLAGS_HARDENED_MTE_USER}" ]] ; then
		mte="${RUSTFLAGS_HARDENED_MTE_USER}"
	fi

	if [[ -n "${RUSTFLAGS_HARDENED_PAC_USER}" ]] ; then
		pac="${RUSTFLAGS_HARDENED_PAC_USER}"
	fi

	RUSTFLAGS=$(echo "${RUSTFLAGS}" \
		| sed \
			-e "s|-Z[ ]*branch-protection=[+]pac-ret,[+]bti||g" \
			-e "s|-Z[ ]*branch-protection=[+]pac-ret||g" \
			-e "s|-Z[ ]*branch-protection=[+]bti||g" \
			-e "s|-Z[ ]*branch-protection=-pac-ret,-bti||g")

	"${RUSTC}" -Z help 2>/dev/null | grep -q -e "branch-protection"
	has_unstable_branch_protection=$?

	"${RUSTC}" --print target-features | grep -q -e "paca"
	has_target_feature_paca=$?
	"${RUSTC}" --print target-features | grep -q -e "pacg"
	has_target_feature_pacg=$?
	"${RUSTC}" --print target-features | grep -q -e "bti"
	has_target_feature_bti=$?

	if (( ${has_target_feature_bti} == 0 && ${has_target_feature_paca} == 0 && ${has_target_feature_pacg} == 0 )) ; then
		if [[ "${bti}" == "1" ]] && _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.07" ; then
	# Partial heap overflow mitigation, jop, rop
			RUSTFLAGS+=" -C target-feature=+paca,+pacg,+bti"	# security-critical
		elif [[ "${pac}" == "1" ]] && _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.05" ; then
	# Partial heap overflow mitigation, jop, rop
			RUSTFLAGS+=" -C target-feature=+paca,+pacg,+bti"	# balance
		elif [[ "${pac}" == "1" ]] && _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.05" ; then
	# Partial heap overflow mitigation, rop
			RUSTFLAGS+=" -C target-feature=+paca,+pacg"		# balance
		elif [[ "${bti}" == "1" ]] && _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.05" ; then
	# jop
			RUSTFLAGS+=" -C target-feature=+bti"			# performance-critical
		else
			RUSTFLAGS+=" -C target-feature=-paca,-pacg,-bti"	# performance-critical
		fi
	elif (( ${has_unstable_branch_protection} == 0 )) ; then
		if [[ "${bti}" == "1" ]] && _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.07" ; then
	# Partial heap overflow mitigation, jop, rop
			RUSTFLAGS+=" -Z branch-protection=+pac-ret,+bti"	# security-critical
		elif [[ "${pac}" == "1" ]] && _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.05" ; then
	# Partial heap overflow mitigation, jop, rop
			RUSTFLAGS+=" -Z branch-protection=+pac-ret,+bti"	# balance
		elif [[ "${pac}" == "1" ]] && _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.05" ; then
	# Partial heap overflow mitigation, rop
			RUSTFLAGS+=" -Z branch-protection=+pac-ret"		# balance
		elif [[ "${bti}" == "1" ]] && _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.05" ; then
	# jop
			RUSTFLAGS+=" -Z branch-protection=+bti"			# performance-critical
		else
			RUSTFLAGS+=" -Z branch-protection=-pac-ret,-bti"	# performance-critical
		fi
	fi
}

# @FUNCTION:  _rustflags-hardened_has_llvm_cfi
_rustflags-hardened_has_llvm_cfi() {
	if ! tc-is-clang ; then
		return 1
	else
		local flavor=$(_rustflags-hardened_clang_flavor)
		if [[ "${flavor}" == "chromium" ]] ; then
			return 0
		elif [[ "${flavor}" == "aocc" ]] ; then
	# Stable versioning
			return 1
		elif [[ "${flavor}" == "rocm" ]] ; then
	# Unstable versioning
			return 1
		elif [[ "${flavor}" == "llvm" ]] && has_version "llvm-runtimes/compiler-rt-sanitizers:${LLVM_SLOT}[cfi]" ; then
	# Only system compiler allowed to avoid issues with LTO IR
	# (Intermediate Representation) or symbol changes.
			return 0
		else
			return 1
		fi
	fi
}


# @FUNCTION:  _rustflags-hardened_cf_protection
# @DESCRIPTION:
# Apply cf-protection
_rustflags-hardened_cf_protection() {
	[[ "${ARCH}" == "amd64" ]] || return

	"${RUSTC}" -Z help 2>/dev/null | grep -q -e "cf-protection"
	has_unstable_cf_protection=$?

	if (( ${has_unstable_cf_protection} == 0 )) ; then
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s#-Z[ ]*cf-protection=(none|branch|return|full)##g")
		RUSTFLAGS+=" -Z cf-protection=full"
	fi
}

# @FUNCTION:  _rustflags-hardened_is_sls_vulnerable
# @DESCRIPTION:
# Checks if the CPU has the SLS vulnerability.
_rustflags-hardened_is_sls_vulnerable() {
	[[ "${RUSTFLAGS_HARDENED_SLS_FORCE:-0}" == "1" ]] && return 0
	# Returns 0 = vulnerable to SLS, 1 = not vulnerable
	# Works on AMD Zen1/Zen2, vulnerable Arm cores, Intel, Zen3+, etc.
	# Uses only lscpu (available everywhere)

	local arch
	arch=$(lscpu | grep -m1 "^Architecture:" | awk '{print $2}')

	case "${arch}" in
		"x86_64")
			# AMD Zen 1 and Zen 2 use CPU family 23
			# Zen 3+ use family 25 or higher
			if lscpu | grep -q -e '^CPU family:[[:space:]]*23$' ; then
				return 0   # Vulnerable (Zen 1 / Zen 2)
			else
				return 1   # Intel or Zen 3+ → safe
			fi
			;;

		"aarch64")
			# For Arm, lscpu shows "Model name" or "CPU part" in newer versions
			# Common vulnerable parts: Cortex-A76 (0xd0a), A77 (0xd0b), Neoverse N1 (0xd0c), etc.
			local model_line
			model_line=$(lscpu | grep -E -e "^(Model name|CPU part)" | head -n1)

			if echo "${model_line}" | grep -q -i -E -e "cortex-a76|cortex-a77|neoverse-n1|neoverse-v1"; then
				return 0   # Known vulnerable Arm cores
			fi

			# Fallback: check CPU part number if present (newer lscpu shows it)
			local part
			part=$(echo "${model_line}" | grep -o -e "0x[da][0-9a-f]*" | tr "[:upper:]" "[:lower:]")

			case "${part}" in
				0xd0a|0xd0b|0xd0c|0xd40|0xd41|0xd49)
				return 0   # Confirmed vulnerable Arm parts
				;;
			*)
				# Conservative: if we can't confirm it's fixed, assume vulnerable
				# (Most server-class Arm before 2023 are vulnerable unless patched in firmware)
				return 0
				;;
			esac
			;;

		*)
			# Unknown architecture → be conservative and assume vulnerable
			return 0
		;;
	esac
}

# @FUNCTION:  _rustflags-hardened_harden_sls
# @DESCRIPTION:
# Apply harden-sls
_rustflags-hardened_harden_sls() {
# Patch not landed yet, issue #136597
	"${RUSTC}" -Z help 2>/dev/null | grep -q -e "harden-sls"
	local has_harden_sls=$?
	(( ${has_harden_sls} == 0 )) || return

	RUSTFLAGS=$(echo "${RUSTFLAGS}" \
		| sed -r -e "s#-Z[ ]*harden-sls=(all|indirect-jmp|none|return)##g")

	if \
		[[ "${RUSTFLAGS_HARDENED_SLS:-1}" == "1" ]] \
			&& \
		( \
			_rustflags-hardened_is_high_value_asset \
				|| \
			[[ "${RUSTFLAGS_HARDENED_USE_CASES}" =~ "security-critical" ]] \
		) \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.00" \
			&& \
		_rustflags-hardened_is_sls_vulnerable \
	; then
	# ZC - best mitigation
	# CE (local) - mitigated
	# PE - fully mitigated
	# ID - fully mitigated
	# DT - minor help
	# DoS - best help
		RUSTFLAGS+=" -Z harden-sls=all"
	elif \
		[[ \
			"${RUSTFLAGS_HARDENED_SLS:-1}" == "1" \
				&& \
			"${RUSTFLAGS_HARDENED_USE_CASES}" =~ \
("container-runtime"\
|"daemon"\
|"extension"\
|"hypervisor"\
|"jit"\
|"kernel"\
|"language-runtime"\
|"casual-messaging"\
|"modular-app"\
|"multiuser-system"\
|"network"\
|"p2p"\
|"plugin"\
|"sandbox"\
|"scripting"\
|"server"\
|"system-set"\
|"untrusted-data"\
|"web-browser")\
		]] \
				&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.00" \
				&& \
		_rustflags-hardened_is_sls_vulnerable \
	; then
	# ZC - partial mitigation
	# CE (local) - mitigated
	# PE - mitigated
	# ID - mitigated
	# DT - almost no help
	# DoS - minor help
		RUSTFLAGS+=" -Z harden-sls=return"
	fi

}

# @FUNCTION:  _rustflags-hardened_is_crown_jewels
# @DESCRIPTION:
# Information is the new gold
_rustflags-hardened_is_crown_jewels() {
	local categories=(
		"crypto"
		"database"
		"dss"
		"ip-assets"
		"multithreaded-confidential"
		"secure-messaging"
		"sensitive-data"
	)

	if [[ -n "${RUSTFLAGS_HARDENED_CROWN_JEWELS_USE_CASES_USER}" ]] ; then
		read -r -a categories <<< "${RUSTFLAGS_HARDENED_CROWN_JEWELS_USE_CASES_USER}"
	fi

	local found=0
	local x
	for x in "${categories[@]}" ; do
		if [[ "${RUSTFLAGS_HARDENED_USE_CASES}" =~ "${x}" ]] ; then
			found=1
		fi
	done

	if (( ${found} == 1 )) ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION:  _rustflags-hardened_is_crown_jewels_key
# @DESCRIPTION:
# The keys to the jewels
_rustflags-hardened_is_crown_jewels_key() {
	local categories=(
		"admin-access"
		"copy-paste-password"
		"credentials"
		"crypto"
		"dss"
		"facial-embedding"
		"login"
		"secure-messaging"
		"sensitive-data"
	)


	if [[ -n "${RUSTFLAGS_HARDENED_CROWN_JEWEL_KEYS_USE_CASES_USER}" ]] ; then
		read -r -a categories <<< "${RUSTFLAGS_HARDENED_CROWN_JEWEL_KEYS_USE_CASES_USER}"
	fi

	local found=0
	local x
	for x in "${categories[@]}" ; do
		if [[ "${RUSTFLAGS_HARDENED_USE_CASES}" =~ "${x}" ]] ; then
			found=1
		fi
	done

	if (( ${found} == 1 )) ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION:  _rustflags-hardened_is_high_value_asset
# @DESCRIPTION:
# The category that encapsulates the crown jewels and the keys to the crown jewels.
_rustflags-hardened_is_high_value_asset() {
	if _rustflags-hardened_is_crown_jewels || _rustflags-hardened_is_crown_jewels_key ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION:  _rustflags-hardened_is_spectre_v1_vulnerable
# @DESCRIPTION:
# Checks if the CPU has the Spectre V1 vulnerability.
_rustflags-hardened_is_spectre_v1_vulnerable() {
	[[ "${RUSTFLAGS_HARDENED_SPECTRE_V1_FORCE:-0}" == "1" ]] && return 0

	if grep -q -E -e "(Vulnerable|Mitigation)" "/sys/devices/system/cpu/vulnerabilities/spectre_v1" ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION:  _rustflags-hardened_is_spectre_v2_vulnerable
# @DESCRIPTION:
# Checks if the CPU has the Spectre V2 vulnerability.
_rustflags-hardened_is_spectre_v2_vulnerable() {
	[[ "${RUSTFLAGS_HARDENED_SPECTRE_V2_FORCE:-0}" == "1" ]] && return 0

	if grep -q -E -e "(Vulnerable|Mitigation)" "/sys/devices/system/cpu/vulnerabilities/spectre_v2" ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION:  _rustflags-hardened_needs_retpoline
# @DESCRIPTION:
# Check if the flag applies to this use case.
_rustflags-hardened_needs_retpoline() {
	if \
		( \
			_rustflags-hardened_is_high_value_asset \
				||
			[[ \
				"${RUSTFLAGS_HARDENED_USE_CASES}" =~ \
("container-runtime"\
|"daemon"\
|"extension"\
|"hypervisor"\
|"jit"\
|"kernel"\
|"language-runtime"\
|"modular-app"\
|"multiuser-system"\
|"network"\
|"p2p"\
|"plugin"\
|"sandbox"\
|"scripting"\
|"security-critical"\
|"server"\
|"system-set"\
|"untrusted-data"\
|"web-browser"\
|"web-server") \
			]] \
		) \
	; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION:  _rustflags-hardened_needs_cfi
# @DESCRIPTION:
# Check if the flag applies to this use case.
_rustflags-hardened_needs_cfi() {
	if \
		( \
			_rustflags-hardened_is_high_value_asset \
				||
			[[ \
				"${RUSTFLAGS_HARDENED_USE_CASES}" =~ \
("container-runtime"\
|"daemon"\
|"extension"\
|"hypervisor"\
|"jit"\
|"kernel"\
|"language-runtime"\
|"modular-app"\
|"multiuser-system"\
|"network"\
|"p2p"\
|"plugin"\
|"sandbox"\
|"safety-critical"\
|"scripting"\
|"security-critical"\
|"server"\
|"system-set"\
|"untrusted-data"\
|"web-browser"\
|"web-server") \
			]] \
		) \
	; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION:  _rustflags-hardened_needs_stack_probe
# @DESCRIPTION:
# Check if the flag applies to this use case.
_rustflags-hardened_needs_stack_probe() {
	if \
		( \
			_rustflags-hardened_is_high_value_asset \
				||
			[[ \
				"${RUSTFLAGS_HARDENED_USE_CASES}" =~ \
("admin-access"\
|"daemon"\
|"dss"\
|"extension"\
|"ip-assets"\
|"jit"\
|"kernel"\
|"language-runtime"\
|"messenger"\
|"multithreaded-confidential"\
|"multiuser-system"\
|"network"\
|"p2p"\
|"plugin"\
|"realtime-integrity"\
|"safety-critical"\
|"scripting"\
|"security-critical"\
|"sensitive-data"\
|"server"\
|"untrusted-data"\
|"web-browser")\
			]] \
		) \
	; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION:  _rustflags-hardened_needs_stack_clash_protection
# @DESCRIPTION:
# Check if the flag applies to this use case.
_rustflags-hardened_needs_stack_clash_protection() {
	if \
		( \
			_rustflags-hardened_is_high_value_asset \
				||
			[[ \
				"${RUSTFLAGS_HARDENED_USE_CASES}" =~ \
("container-runtime"\
|"daemon"\
|"extension"\
|"hypervisor"\
|"jit"\
|"kernel"\
|"language-runtime"\
|"modular-app"\
|"multiuser-system"\
|"network"\
|"p2p"\
|"plugin"\
|"sandbox"\
|"safety-critical"\
|"scripting"\
|"security-critical"\
|"server"\
|"system-set"\
|"untrusted-data"\
|"web-browser"\
|"web-server") \
			]] \
		) \
	; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION:  rustflags-hardened_append
# @DESCRIPTION:
# Apply RUSTFLAG hardening to Rust packages.
rustflags-hardened_append() {
	[[ "${RUSTFLAGS_HARDENED_DISABLED:-0}" == 1 ]] && return

	if has debug ${IUSE} && use debug ; then
ewarn "Disabling rustflags-hardenend for USE=debug"
		return
	fi

	if [[ -n "${RUSTFLAGS_HARDENED_SSP_LEVEL_USER}" ]] ; then
		RUSTFLAGS_HARDENED_SSP_LEVEL="${RUSTFLAGS_HARDENED_SSP_LEVEL_USER}"
	fi

	if [[ -n "${RUSTFLAGS_HARDENED_TOLERANCE_USER}" ]] ; then
		RUSTFLAGS_HARDENED_TOLERANCE="${RUSTFLAGS_HARDENED_TOLERANCE_USER}"
	fi

	if [[ -n "${RUSTFLAGS_HARDENED_USE_CASES_USER_APPEND}" ]] ; then
		RUSTFLAGS_HARDENED_USE_CASES+=" ${RUSTFLAGS_HARDENED_USE_CASES_USER_APPEND}"
	fi

	if [[ "${RUSTFLAGS_HARDENED_USE_CASES}" =~ "system-set" ]] ; then
ewarn
ewarn "${CATEGORY}/${PN}-${PVR} is identified as being part of the @system set."
ewarn "Replace individual library or executable files from stage3 tarball if"
ewarn "hardened flags breaks system and use the per-package"
ewarn "RUSTFLAGS_HARDENED_DISABLED=1 environment variable."
ewarn
ewarn "For safety, have an updated stage3 tarball pre-unpacked."
ewarn
	fi

	if [[ -z "${CC}" ]] && [[ "${RUSTFLAGS_HARDENED_NO_COMPILER_SWITCH:-0}" != "1" ]] ; then
		export CC=$(tc-getCC)
		export CXX=$(tc-getCXX)
		export CPP="${CC} -E"
einfo "CC:  ${CC}"
		${CC} --version || die
	fi

	RUSTFLAGS=$(echo "${RUSTFLAGS}" \
		| sed -r -e "s#-C[ ]*linker=(clang|gcc)##g")
	if tc-is-clang ; then
		RUSTFLAGS+=" -C linker=clang"
	elif tc-is-gcc ; then
		RUSTFLAGS+=" -C linker=gcc"
	fi

	local need_cfi=0
	local need_clang=0
	if \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.15" \
			&& \
		[[ "${RUSTFLAGS_HARDENED_AUTO_SANITIZE_USER}" =~ "cfi" ]] \
			&& \
		! _rustflags-hardened_has_cet \
			&& \
		[[ "${ARCH}" == "amd64" ]] \
			&& \
		_rustflags-hardened_sanitizers_compat "clang" \
	; then
		need_cfi=1
		need_clang=1
	fi

	if tc-is-clang ; then
		need_clang=1
	fi

	if [[ "${RUSTFLAGS_HARDENED_USE_VENDORED_CHROMIUM_CLANG:-0}" == "1" ]] ; then
		# Skip already set
		:
	elif (( ${need_clang} == 1 )) && [[ "${RUSTFLAGS_HARDENED_NO_COMPILER_SWITCH:-0}" != "1" ]] ; then
	# Get the slot
		export CC="${CHOST}-clang"
		export CXX="${CHOST}-clang++"
		export CPP="${CC} -E"
		export LLVM_SLOT=$(clang-major-version)

	# Avoid wrong clang used bug
		local path
		path="/usr/lib/llvm/${LLVM_SLOT}/bin"
		PATH=$(echo "${PATH}" \
			| tr ":" "\n" \
			| sed -e "\|/usr/lib/llvm|d" \
			| sed -e "s|/opt/bin|/opt/bin\n${path}|g" \
			| tr "\n" ":")
		export LLVM_SLOT=$(clang-major-version)

	# Set CC/CXX again to avoid ccache and reproducibility problems.
		export CC="${CHOST}-clang-${LLVM_SLOT}"
		export CXX="${CHOST}-clang++-${LLVM_SLOT}"
		export CPP="${CC} -E"
	fi
	strip-unsupported-flags
	if ${CC} --version ; then
		:
	else
		if (( ${need_cfi} == 1 )) ; then
			_rustflags-hardened_print_cfi_requires_clang
			_rustflags-hardened_print_cfi_rules
		fi
eerror "Did not detect a compiler."
		die
	fi

	if [[ -z "${RUSTC}" ]] ; then
eerror "QA:  RUSTC is not initialized.  Did you rust_pkg_setup?"
		die
	fi

	local clang_flavor=$(_rustflags-hardened_clang_flavor)

	# Break ties between Retpoline and CET since they are mutually exclusive
	local protect_spectrum="none" # retpoline, cfi, gain, none
	if \
		( \
			[[ "${RUSTFLAGS_HARDENED_VULNERABILITY_HISTORY}" =~ ("BO"|"BU"|"CE"|"DF"|"DP"|"HO"|"IO"|"IU"|"PE"|"SO"|"TC"|"UAF") ]] \
				|| \
			_rustflags-hardened_needs_cfi \
		) \
			&& \
		_rustflags-hardened_has_cet \
			&& \
		[[ "${RUSTFLAGS_HARDENED_CF_PROTECTION_USER:-0}" == "1" ]] \
			&& \
		_rustflags-hardened_has_target_feature "cet" \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.05" \
	; then
		protect_spectrum="cet"
	elif \
		( \
			[[ "${RUSTFLAGS_HARDENED_VULNERABILITY_HISTORY}" =~ ("BO"|"BU"|"CE"|"DF"|"DP"|"HO"|"IO"|"IU"|"PE"|"SO"|"TC"|"UAF") ]] \
				|| \
			_rustflags-hardened_needs_cfi \
		) \
			&& \
		( \
			_rustflags-hardened_has_pauth \
				|| \
			_rustflags-hardened_has_mte \
				|| \
			[[ "${RUSTFLAGS_HARDENED_BTI_USER}" == "1" ]] \
				|| \
			[[ "${RUSTFLAGS_HARDENED_MTE_USER}" == "1" ]] \
				|| \
			[[ "${RUSTFLAGS_HARDENED_PAC_USER}" == "1" ]] \
		) \
			&& \
		[[ "${RUSTFLAGS_HARDENED_ARM_CFI_USER:-0}" == "1" ]] \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.07" \
	; then
	# PAC:  "BO"|"BU"|"CE"|"DF"|"DP"|"HO"|"IO"|"IU"|"PE"|"SO"|"TC"|"UAF"
	# BTI:  "BO"|"BU"|"CE"|"DF"|"DP"|"HO"|"IO"|"IU"|"PE"|"SO"|"TC"|"UAF"
	# MTE:  "BO"|"BU"|"CE"|"DF"|"DP"|"HO"|"IO"|"IU"|"PE"|"SO"|"TC"|"UAF"
		protect_spectrum="arm-cfi"
	elif \
		( \
			[[ "${RUSTFLAGS_HARDENED_VULNERABILITY_HISTORY}" =~ ("BO"|"BU"|"CE"|"DF"|"DP"|"HO"|"IO"|"IU"|"PE"|"SO"|"TC"|"UAF") ]] \
				|| \
			_rustflags-hardened_needs_cfi \
		) \
			&& \
		_rustflags-hardened_has_llvm_cfi \
			&& \
		[[ ! "${RUSTFLAGS_HARDENED_AUTO_SANITIZE_EXCLUDE}" =~ "cfi" ]] \
			&& \
		[[ "${RUSTFLAGS_HARDENED_AUTO_SANITIZE_USER}" =~ "cfi" ]] \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "2.0" \
	; then
		protect_spectrum="llvm-cfi"
	elif \
		( \
			[[ "${RUSTFLAGS_HARDENED_VULNERABILITY_HISTORY}" =~ ("UM") ]] \
					|| \
			_rustflags-hardened_needs_retpoline \
		) \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.2" \
	; then
		protect_spectrum="retpoline"
	else
		protect_spectrum="none"
	fi
	if [[ -n "${RUSTFLAGS_HARDENED_PROTECT_SPECTRUM_USER}" ]] ; then
		protect_spectrum="${RUSTFLAGS_HARDENED_PROTECT_SPECTRUM_USER}"
	fi
einfo "Protect spectrum:  ${protect_spectrum}"

einfo "RUSTC:  ${RUSTC}"
	"${RUSTC}" --version || true
	"${RUSTC}" --version | grep -q -e "nightly"
	local is_rust_nightly=$(( $? ? 0 : 1 ))
einfo "is_rust_nightly:  ${is_rust_nightly}"

	(( ${is_rust_nightly} == 0 )) && export RUSTC_BOOTSTRAP=1

	local rust_pv=$("${RUSTC}" --version \
		| cut -f 2 -d " " \
		| sed -e "s|-nightly||g")

	local arch=$(echo "${CFLAGS}" \
		| grep -E -o -e "-march=[-.a-z0-9]+" \
		| sed -e "s|-march=||")
	if [[ -n "${arch}" ]] && ! [[ "${RUSTFLAGS}" =~ "target-cpu=" ]] ; then
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s|-C[ ]*target-cpu=[-.a-z0-9]+||g")
		RUSTFLAGS+=" -C target-cpu=${arch}"
	fi

	local opt_level=$(echo "${CFLAGS}" \
		| grep -E -o -e "-O(0|1|2|3|4|fast|s|z)" \
		| tail -n 1 \
		| sed -e "s|-O||")
	if ! [[ "${RUSTFLAGS}" =~ "opt-level" ]] ; then
		if [[ "${opt_level}" == "fast" ]] ; then
			opt_level="3"
		fi
		if [[ "${opt_level}" == "4" ]] ; then
			opt_level="3"
		fi
		if [[ -z "${opt_level}" ]] ; then
ewarn "-O flag was not set.  Using -C opt-level=2 used instead."
			opt_level="2"
		fi
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s#-C[ ]*opt-level=(0|1|2|3|4|fast|s|z)##g")
		RUSTFLAGS+=" -C opt-level=${opt_level}"
	fi

	"${RUSTC}" -Z help 2>/dev/null | grep -q -e "stack-protector"
	has_stack_protector=$(( $? ? 0 : 1 ))
einfo "has_stack_protector:  ${has_stack_protector}"

	"${RUSTC}" -Z help 2>/dev/null | grep -q -e "allow-partial-mitigations"
	has_allow_partial_mitigations=$(( $? ? 0 : 1 ))
einfo "has_allow_partial_mitigations:  ${has_allow_partial_mitigations}"

	local stack_mitigations=1
	if [[ "${ARCH}" =~ "hppa" ]] ; then
		stack_mitigations=0
	fi

	# Not production ready only available on nightly
	# For status see https://github.com/rust-lang/rust/blob/master/src/doc/rustc/src/exploit-mitigations.md?plain=1#L41
	if (( ${is_rust_nightly} == 0 )) ; then
		:
	elif (( ${has_stack_protector} == 0 )) ; then
		:
	else
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r \
				-e "s#-Z[ ]*stack-protector=(all|basic|none|strong)##g")
		if \
			[[ "${RUSTFLAGS_HARDENED_SSP_LEVEL}" == "3" ]] \
				&& \
			(( ${stack_mitigations} == 1 )) \
				&& \
			_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.10" \
		; then
	# ZC, CE, EP
			RUSTFLAGS+=" -Z stack-protector=all"
			(( ${has_allow_partial_mitigations} == 1 )) && RUSTFLAGS+=" -Z allow-partial-mitigations=stack-protector" # For alloc, compiler_builtins, core, libc, std
		elif \
			[[ "${RUSTFLAGS_HARDENED_SSP_LEVEL}" == "1" ]] \
				&& \
			(( ${stack_mitigations} == 1 )) \
				&& \
			_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.03" \
		; then
	# ZC, CE, EP
			RUSTFLAGS+=" -Z stack-protector=basic"
			(( ${has_allow_partial_mitigations} == 1 )) && RUSTFLAGS+=" -Z allow-partial-mitigations=stack-protector" # For alloc, compiler_builtins, core, libc, std
		elif \
			[[ "${RUSTFLAGS_HARDENED_SSP_LEVEL}" == "2" ]] \
				&& \
			(( ${stack_mitigations} == 1 )) \
				&& \
			_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.05" \
		; then
	# ZC, CE, EP
			RUSTFLAGS+=" -Z stack-protector=strong"
			(( ${has_allow_partial_mitigations} == 1 )) && RUSTFLAGS+=" -Z allow-partial-mitigations=stack-protector" # For alloc, compiler_builtins, core, libc, std
		fi
	fi

	if ! _rustflags-hardened_has_cet ; then
	# Allow -mretpoline-external-thunk
		filter-flags "-f*cf-protection=*"
	fi
	if [[ "${protect_spectrum}" == "cet" ]] ; then
	# ZC, CE, PE
		_rustflags-hardened_cf_protection
	elif [[ "${protect_spectrum}" == "arm-cfi" ]] ; then
	# ZC, CE, PE
		_rustflags-hardened_arm_cfi
	fi

	# Spectre V2 mitigation Linux kernel case
	# For GCC it uses
	#   General case: -mindirect-branch=thunk-extern -mindirect-branch-register
	#   vDSO case:    -mindirect-branch=thunk-inline -mindirect-branch-register
	# For Clang it uses:
	#   General case: -mretpoline-external-thunk -mindirect-branch-cs-prefix
	#   vDSO case:    -mretpoline
	# ZC, ID
	if [[ "${protect_spectrum}" == "retpoline" ]] ; then
	# Spectre V2 mitigation general case
		# -mfunction-return and -fcf-protection are mutually exclusive.

		if _rustflags-hardened_is_spectre_v2_vulnerable ; then
			filter-flags \
				"-m*retpoline" \
				"-m*retpoline-external-thunk" \
				"-m*function-return=*" \
				"-m*indirect-branch-register" \

			if [[ -n "${RUSTFLAGS_HARDENED_RETPOLINE_FLAVOR_USER}" ]] ; then
				RUSTFLAGS_HARDENED_RETPOLINE_FLAVOR="${RUSTFLAGS_HARDENED_RETPOLINE_FLAVOR_USER}"
			fi

			if _rustflags-hardened_has_cet ; then
				:
			elif _rustflags-hardened_has_target_feature "retpoline" ; then
	# ZC, ID
				RUSTFLAGS=$(echo "${RUSTFLAGS}" \
					| sed -r -e "s#-C[ ]*target-feature=[-+]retpoline##g")
				if [[ "${ARCH}" =~ ("amd64"|"x86") ]] ; then
					RUSTFLAGS+=" -C target-feature=+retpoline"
				fi
			fi
		fi
	fi

	_rustflags-hardened_harden_sls

	if is-flagq "-O0" ; then
		replace-flags "-O0" "-O1"
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s#-C[ ]*opt-level=(0|1|2|3|4|fast|s|z)##g")
		RUSTFLAGS+=" -C opt-level=1"
	fi

	# ZC, CE, PE, DoS, DT, ID
	filter-flags "-D_FORTIFY_SOURCE=*"
	filter-flags "-U_FORTIFY_SOURCE"
	append-flags "-U_FORTIFY_SOURCE"
	RUSTFLAGS=$(echo "${RUSTFLAGS}" | sed -r -e "s#-C[ ]*link-arg=-D_FORTIFY_SOURCE=[0-3]##g")
	if _rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" "<" "1.02" ; then
	# -D_FORTIFY_SOURCE is disabled
		:
	elif [[ -n "${RUSTFLAGS_HARDENED_FORTIFY_SOURCE}" ]] ; then
		local level="${RUSTFLAGS_HARDENED_FORTIFY_SOURCE}"
		append-flags -D_FORTIFY_SOURCE=${level}
		RUSTFLAGS+=" -C link-arg=-D_FORTIFY_SOURCE=${level}"
	elif \
		[[ \
			"${RUSTFLAGS_HARDENED_USE_CASES}" \
				=~ \
("container-runtime"\
|"dss"\
|"untrusted-data"\
|"security-critical"\
|"multiuser-system") \
		]] \
				&& \
		has_version ">=sys-libs/glibc-2.34" \
	; then
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s#-C[ ]*link-arg=-D_FORTIFY_SOURCE=[0-3]+##g")

		if tc-is-clang && ver_test $(clang-major-version) -ge "15" ; then
			append-flags "-D_FORTIFY_SOURCE=3"
			RUSTFLAGS+=" -C link-arg=-D_FORTIFY_SOURCE=3"
		elif tc-is-gcc && ver_test $(gcc-major-version) -ge "12" ; then
			append-flags "-D_FORTIFY_SOURCE=3"
			RUSTFLAGS+=" -C link-arg=-D_FORTIFY_SOURCE=3"
		else
			append-flags "-D_FORTIFY_SOURCE=2"
			RUSTFLAGS+=" -C link-arg=-D_FORTIFY_SOURCE=2"
		fi
	else
		append-flags "-D_FORTIFY_SOURCE=2"
		RUSTFLAGS=$(echo "${RUSTFLAGS}" | sed -r -e "s#-C[ ]*link-arg=-D_FORTIFY_SOURCE=[0-3]##g")
		RUSTFLAGS+=" -C link-arg=-D_FORTIFY_SOURCE=2"
	fi

	# Similar to -ftrapv
	if \
		[[ \
			"${RUSTFLAGS_HARDENED_INT_OVERFLOW:-1}" == "1" \
				&& \
			"${RUSTFLAGS_HARDENED_USE_CASES}" \
				=~ \
("dss"\
|"network"\
|"security-critical"\
|"safety-critical"\
|"untrusted-data")\
		]] \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.20" \
	; then
	# Remove flag if 50% drop in performance.
	# For runtime *signed* integer overflow detection
	# ZC, CE, PE, DoS, DT, ID
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s#-C[ ]*overflow-checks=(on|off|true|false|yes|no|y|n)##g")
		RUSTFLAGS+=" -C overflow-checks=on"
	fi

	local host=$("${RUSTC}" -vV | grep "host:" | cut -f 2 -d " ")
einfo "rustc host:  ${host}"


	if \
		(( ${stack_mitigations} == 1 )) \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.03" \
			&& \
		_rustflags-hardened_has_target_feature "stack-probe" \
			&& \
		_rustflags-hardened_needs_stack_probe \
	; then
	# For CFLAGS equivalent list, see also `rustc --print target-features`
	# For -mllvm option, see `rustc -C llvm-args="--help"`
	# Mitigation for stack clash, stack overflow
	# Not available for ARCH=amd64 prebuilt build.
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s#-C[ ]*target-feature=[-+]stack-probe##g")
		RUSTFLAGS+=" -C target-feature=+stack-probe"
	fi

	# ZC, CE, EP, DoS, DT
	if \
		(( ${stack_mitigations} == 1 )) \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.10" \
			&& \
		_rustflags-hardened_needs_stack_clash_protection \
	; then
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s#-C[ ]*link-arg=[-+]fstack-clash-protection##g")
		RUSTFLAGS+=" -C link-arg=-fstack-clash-protection"
	fi

	if \
		[[ \
			"${RUSTFLAGS_HARDENED_NOEXECSTACK:-1}" == "1" \
				&& \
			"${RUSTFLAGS_HARDENED_USE_CASES}" \
				=~ \
("ip-assets"\
|"language-runtime"\
|"multiuser-system"\
|"network"\
|"scripting"\
|"sensitive-data"\
|"server"\
|"untrusted-data"\
|"web-server")\
		]] \
				&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.0" \
	; then
	# ZC, CE, PE
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r \
				-e "s#-C[ ]*link-arg=-z[ ]*-C[ ]*link-arg=noexecstack##g" \
				-e "s#-C[ ]*link-arg=-Wl,-z,noexecstack##g")
		RUSTFLAGS+=" -C link-arg=-Wl,-z,noexecstack"
	fi

	# For executable packages only.
	# Do not apply to hybrid (executible with libs) packages
	if \
		[[ "${RUSTFLAGS_HARDENED_PIE:-0}" == "1" ]] \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.10" \
	; then
	# ZC, CE, PE, ID
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s#-C[ ]*relocation-model=pie##g")
		RUSTFLAGS+=" -C relocation-model=pie"

		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s#-C[ ]*link-arg=-pie##g")
		RUSTFLAGS+=" -C link-arg=-pie"
	fi

	# For library packages only
	if \
		[[ "${RUSTFLAGS_HARDENED_PIC:-0}" == "1" ]] \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.10" \
	; then
	# ZC, CE, PE, ID
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s#-C[ ]*relocation-model=pic##g")
		RUSTFLAGS+=" -C relocation-model=pic"
	fi

	if \
		ver_test "${rust_pv}" -ge "1.79" \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "1.05" \
	; then
	# DoS, DT
		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s#-C[ ]*relro-level=(off|partial|full)##g")
		RUSTFLAGS+=" -C relro-level=full"

		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r \
				-e "s#-C[ ]*link-arg=-z[ ]*-C[ ]*link-arg=relro##g" \
				-e "s#-C[ ]*link-arg=-Wl,-z,relro##g")
		RUSTFLAGS+=" -C link-arg=-Wl,-z,relro"

		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r \
				-e "s#-C[ ]*link-arg=-z[ ]*-C[ ]*link-arg=now##g" \
				-e "s#-C[ ]*link-arg=-Wl,-z,now##g")
		RUSTFLAGS+=" -C link-arg=-Wl,-z,now"
	fi

	if \
		[[ "${RUSTFLAGS_HARDENED_USE_CASES}" =~ ("dss"|"fp-determinism"|"high-precision-research") ]] \
			&& \
		_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "10.00" \
	; then
		if [[ "${ARCH}" == "amd64" ]] ; then
			replace-flags "-march=*" "-march=generic"
			filter-flags "-mtune=*"
			filter-flags \
				"-m*3dnow*"
				"-m*avx*" \
				"-m*fma*" \
				"-m*mmx" \
				"-m*sse*"
			append-flags \
				"-mno-3dnow" \
				"-mno-avx" \
				"-mno-avx2" \
				"-mno-avx512cd" \
				"-mno-avx512dq" \
				"-mno-avx512f" \
				"-mno-avx512vl" \
				"-mno-avx512ifma" \
				"-mno-fma" \
				"-mno-mmx" \
				"-mno-msse4" \
				"-mno-msse4.1" \
				"-mno-sse" \
				"-mno-sse2"
			RUSTFLAGS=$(echo "${RUSTFLAGS}" \
				| sed -r -e "s|-C[ ]*target-cpu=[-.a-z0-9]+||g")
			RUSTFLAGS+=" -C target-cpu=generic"
			RUSTFLAGS+=" -C target-feature=-3dnow,-avx,-avx2,-avx512cd,-avx512dq,-avx512f,-avx512ifma,-avx512vl,-fma,-mmx,-msse4,-msse4.1,-sse,-sse2"
		fi
		if [[ "${ARCH}" == "arm64" ]] ; then
			replace-flags "-march=*" "-march=armv8-a"
			filter-flags "-mtune=*"
			RUSTFLAGS=$(echo "${RUSTFLAGS}" \
				| sed -r -e "s|-C[ ]*target-cpu=[-.a-z0-9]+||g")
			RUSTFLAGS+=" -C target-cpu=generic"
			RUSTFLAGS+=" -C target-feature=-fp-armv8,-neon"
		fi
		if is-flagq "-Ofast" ; then
			replace-flags "-Ofast" "-O3"
			RUSTFLAGS=$(echo "${RUSTFLAGS}" \
				| sed -r -e "s#-C[ ]*opt-level=(0|1|2|3|4|fast|s|z)##g")
			RUSTFLAGS+=" -C opt-level=3"
		fi

		RUSTFLAGS=$(echo "${RUSTFLAGS}" \
			| sed -r -e "s|-C[ ]*target-cpu=[-.a-z0-9]+||g")
		RUSTFLAGS+=" -C target-cpu=generic"
		if _rustflags-hardened_has_target_feature "strict-fp" ; then
			RUSTFLAGS=$(echo "${RUSTFLAGS}" | sed -r -e "s#-C[ ]*target-feature=[-+]strict-fp##g")
			RUSTFLAGS+=" -C target-feature=+strict-fp"
		fi
		RUSTFLAGS=$(echo "${RUSTFLAGS}" | sed -r -e "s#-C[ ]*target-feature=[-+]fast-math##g")
		RUSTFLAGS+=" -C target-feature=-fast-math"

		RUSTFLAGS=$(echo "${RUSTFLAGS}" | sed -r -e "s#-C[ ]*float-precision=(exact|16|32|64)##g")
		RUSTFLAGS+=" -C float-precision=exact"

		RUSTFLAGS=$(echo "${RUSTFLAGS}" | sed -r -e "s#-C[ ]*soft-float##g")
		RUSTFLAGS+=" -C soft-float"

		RUSTFLAGS=$(echo "${RUSTFLAGS}" | sed -r -e "s#-C[ ]*codegen-units=[0-9]+##g")
		RUSTFLAGS+=" -C codegen-units=1"
	fi

	# We don't enable these because clang/llvm not installed by default.
	# We will need to test them before allowing users to use them.
	# Enablement is complicated by LLVM_COMPAT and compile time to build LLVM with sanitizers enabled.

	local auto_sanitize=${RUSTFLAGS_HARDENED_AUTO_SANITIZE_USER:-""}

	local cc_current_slot=""
	local cc_current_name=""
	local sanitizers_compat=0
	if \
		tc-is-gcc \
			&& \
		_rustflags-hardened_sanitizers_compat "gcc" \
	; then
		cc_current_slot=$(gcc-major-version)
		cc_current_name="gcc"
		sanitizers_compat=1
	elif \
		tc-is-clang \
			&& \
		_rustflags-hardened_sanitizers_compat "llvm" \
	; then
		cc_current_slot=$(_rustflags-hardened_clang_flavor_slot)
		cc_current_name="clang"
		sanitizers_compat=1
	fi

	local sanitizers_tested=0
	if [[ -n "${RUSTFLAGS_HARDENED_CI_SANITIZERS}" || -n "${RUSTFLAGS_HARDENED_BUILDFILES_SANITIZERS}" ]] ; then
		sanitizers_tested=1
	fi

	ci_compiler_compat=0
	local current_compiler_arch=$(_rustflags-hardened_compiler_arch)
	if [[ -n "${RUSTFLAGS_HARDENED_CI_SANITIZERS_CLANG_COMPAT}" && "${current_compiler_arch}" == "clang" && "${clang_flavor}" == "llvm" ]] ; then
		ci_compiler_compat=1
	elif [[ -n "${RUSTFLAGS_HARDENED_CI_SANITIZERS_GCC_COMPAT}" && "${current_compiler_arch}" == "gcc" ]] ; then
		ci_compiler_compat=1
	fi

	local auto_asan=0
	local sanitizers=""

	local auto_sanitize=${RUSTFLAGS_HARDENED_AUTO_SANITIZE_USER}

	if [[ -n "${auto_sanitize}" ]] ; then
		if [[ -z "${RUSTFLAGS_HARDENED_SANITIZER_CC_NAME}" ]] ; then
eerror
eerror "Set RUSTFLAGS_HARDENED_SANITIZER_CC_NAME in /etc/portage/make.conf to"
eerror "either gcc or clang RUSTFLAGS_HARDENED_SANITIZER_CC_NAME should be the"
eerror "same as DETECT_COMPILER_SWITCH_LTO_CC_NAME"
eerror
eerror "Do not use live GCC/Clang compiler ebuilds for LTO or sanitizers at"
eerror "this time to avoid mixing stable/unstable (Intermediate Representation)"
eerror "IR in the same compiler slot."
eerror
			die
		fi
		if [[ -z "${RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT}" ]] ; then
eerror
eerror "Set RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT in /etc/portage/make.conf to"
eerror "one of the following"
eerror
eerror "- For GCC, ${_RUSTFLAGS_SANITIZER_GCC_SLOTS_COMPAT}."
eerror "- For Clang, ${_RUSTFLAGS_SANITIZER_Clang_SLOTS_COMPAT}."
eerror "  RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT should be the same as"
eerror "  DETECT_COMPILER_SWITCH_LTO_CC_SLOT"
eerror
eerror "Do not use live GCC/Clang compiler ebuilds for LTO or sanitizers at"
eerror "this time to avoid mixing stable/unstable (Intermediate Representation)"
eerror "IR in the same compiler slot."
eerror
			die
		fi
	fi

	if [[ "${auto_sanitize}" =~ (^| )"asan" ]] ; then
		if ! [[ "${RUSTFLAGS_HARDENED_SANITIZERS}" =~ "address" ]] ; then
			sanitizers+=" address"
		fi
	fi

	if [[ "${auto_sanitize}" =~ "hwasan" ]] ; then
		if ! [[ "${RUSTFLAGS_HARDENED_SANITIZERS}" =~ "hwaddress" ]] ; then
			sanitizers+=" hwaddress"
		fi
	fi

	if [[ "${auto_sanitize}" =~ "ubsan" ]] ; then
		if ! [[ "${RUSTFLAGS_HARDENED_SANITIZERS}" =~ "ubsan" ]] ; then
			sanitizers+=" undefined"
		fi
	fi

	if [[ "${auto_sanitize}" =~ "lsan" ]] ; then
		if ! [[ "${RUSTFLAGS_HARDENED_SANITIZERS}" =~ "leak" ]] ; then
			sanitizers+=" leak"
		fi
	fi

	if [[ "${auto_sanitize}" =~ "msan" ]] ; then
		if ! [[ "${RUSTFLAGS_HARDENED_SANITIZERS}" =~ "memory" ]] && [[ "${RUSTFLAGS_HARDENED_SANITIZER_CC_NAME}" == "clang" ]] ; then
			sanitizers+=" memory"
		fi
	fi

	if [[ "${auto_sanitize}" =~ "tsan" ]] ; then
		if ! [[ "${RUSTFLAGS_HARDENED_SANITIZERS}" =~ "thread" ]] ; then
			sanitizers+=" thread"
		fi
	fi

	# Not all visible because the language may address it or other third-party tools.

	#if [[ "${auto_sanitize}" =~ "ubsan" && "${RUSTFLAGS_HARDENED_VULNERABILITY_HISTORY}" =~ ("IO"|"IU") ]] ; then
	#	sanitizers+=" signed-integer-overflow"
	#fi

	if [[ "${RUSTFLAGS_HARDENED_INTEGRATION_TEST_FAILED:-0}" == "1" ]] ; then
		sanitizers_compat=0
	elif (( ${sanitizers_tested} == 1 && ${ci_compiler_compat} == 1 )) ; then
		if \
			[[ "${cc_current_name}" == "clang" && "${cc_current_name}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_NAME}" && "${cc_current_slot}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT}" ]] \
				|| \
			[[ "${cc_current_name}" == "gcc" && "${cc_current_name}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_NAME}" && "${cc_current_slot}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT}" ]] \
		; then
			append-flags -fno-omit-frame-pointer ${warn_flags}
			RUSTFLAGS_HARDENED_SANITIZERS="${sanitizers}"
		fi
	elif (( ${sanitizers_tested} == 1 && ${ci_compiler_compat} == 0 )) ; then
		if \
			[[ "${cc_current_name}" == "clang" && "${cc_current_name}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_NAME}" && "${cc_current_slot}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT}" ]] \
				|| \
			[[ "${cc_current_name}" == "gcc" && "${cc_current_name}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_NAME}" && "${cc_current_slot}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT}" ]] \
		; then
			append-flags -fno-omit-frame-pointer ${warn_flags}
			RUSTFLAGS_HARDENED_SANITIZERS="${sanitizers}"
		fi
	elif [[ "${RUSTFLAGS_HARDENED_USE_CASES}" =~ "security-critical" && "${RUSTFLAGS_HARDENED_VULNERABILITY_HISTORY}" =~ ("CE"|"DF"|"DOS"|"DP"|"HO"|"MC"|"OOBR"|"OOBW"|"PE"|"SO"|"SU"|"TC"|"UAF"|"UM") ]] ; then
		if \
			[[ "${cc_current_name}" == "clang" && "${cc_current_name}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_NAME}" && "${cc_current_slot}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT}" ]] \
				|| \
			[[ "${cc_current_name}" == "gcc" && "${cc_current_name}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_NAME}" && "${cc_current_slot}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT}" ]] \
		; then
			append-flags -fno-omit-frame-pointer ${warn_flags}
			RUSTFLAGS_HARDENED_SANITIZERS="${sanitizers}"
		fi
	elif [[ -n "${RUSTFLAGS_HARDENED_ASSEMBLERS}" || "${RUSTFLAGS_HARDENED_LANGS}" =~ "asm" ]] ; then
		if \
			[[ "${cc_current_name}" == "clang" && "${cc_current_name}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_NAME}" && "${cc_current_slot}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT}" ]] \
				|| \
			[[ "${cc_current_name}" == "gcc" && "${cc_current_name}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_NAME}" && "${cc_current_slot}" == "${RUSTFLAGS_HARDENED_SANITIZER_CC_SLOT}" ]] \
		; then
			append-flags -fno-omit-frame-pointer ${warn_flags}
			if [[ "${auto_sanitize}" =~ (^| )"asan" ]] ; then
				RUSTFLAGS_HARDENED_SANITIZERS="address"
			fi
		fi
	fi

	if [[ "${RUSTFLAGS_HARDENED_SANITIZERS_DISABLE:-0}" == "1" ]] ; then
		sanitizers_compat=0
	fi

	if [[ "${RUSTFLAGS_HARDENED_SANITIZERS_DISABLE_USER:-0}" == "1" ]] ; then
		sanitizers_compat=0
	fi

	# Reduce chances of breaking the entire system
	if [[ "${RUSTFLAGS_HARDENED_USE_CASES}" =~ "system-set" && "${RUSTFLAGS_HARDENED_SANITIZE_SYSTEM_SET_USER}" != "1" ]] ; then
		sanitizers_compat=0
	fi

	if (( ${is_rust_nightly} == 0 )) ; then
		sanitizers_compat=0
	fi

	# Strips LTO which strips CFI
	local disable_cfi=0
	if [[ "${_CARGO_ECLASS}" == "1" ]] ; then
		disable_cfi=1
	fi

	# Strips LTO which strips CFI
	# filter-lto is used to detect compiler switch
	if [[ "${FLAG_O_MATIC_FILTER_LTO}" == "1" ]] ; then
		disable_cfi=1
	fi

	if [[ -n "${auto_sanitize}" && "${sanitizers_compat}" == "1" ]] ; then
einfo "Auto-sanitizing package:  Yes"
	elif [[ -n "${auto_sanitize}" && "${sanitizers_compat}" == "0" ]] ; then
einfo "Auto-sanitizing package:  No"
	fi

	if [[ -n "${RUSTFLAGS_HARDENED_SANITIZERS}" ]] && (( ${sanitizers_compat} == 1 )) ; then
		local l="${RUSTFLAGS_HARDENED_SANITIZERS}"
		declare -A GCC_M=(
			["address"]="asan"
			["hwaddress"]="hwasan"
			["leak"]="lsan"
			["shadow-call-stack"]="scs"
			["thread"]="tsan"
			["undefined"]="ubsan"
		)
		declare -A CLANG_M=(
			["address"]="asan"
			["cfi"]="cfi"
			["dataflow"]="dfsan"
			["hwaddress"]="hwasan"
			["leak"]="lsan"
			["memory"]="msan"
			["safe-stack"]="safestack"
			["shadow-call-stack"]="scs"
			["shadowcallstack"]="scs"
			["realtime"]="rtsan"
			["thread"]="tsan"
			["type"]="tysan"
		)

		declare -A SLOWDOWN=(
			["asan"]="4.0"
			["cfi"]="2.0"
			["dfsan"]="30.0"
			["gwp-asan"]="1.15"
			["hwasan"]="2.0"
			["lsan"]="1.5"
			["msan"]="11.0"
			["rtsan"]="3.0"
			["safestack"]="1.20"
			["shadowcallstack"]="1.15"
			["tsan"]="16.0"
			["ubsan"]="2.0"
			["tysan"]="20.0"
		)

		unset added
		declare -A added=(
	# CE = Code Execution
	# DoS = Denial of Service
	# DT = Data Tampering
	# ID = Information Disclosure
	# PE = Privilege Escalation
	# ZC = Zero Click Attack
	#		Sanitizer			Type of attacks it protects against
			["asan"]="0"			# ZC, CE, PE, DoS, DT, ID
			["cfi"]="0"			# ZC, CE, PE
			["dfsan"]="0"			# DT, ID
			["gwp-asan"]="0"		# ZC, CE, PE, DoS, DT, ID
			["hwasan"]="0"			# ZC, CE, PE, DoS, DT, ID
			["lsan"]="0"			# DoS
			["msan"]="0"			# DoS, ID
			["rtsan"]="0"
			["safestack"]="0"		# ZC, CE, PE
			["scs"]="0"		# ZC, CE, PE
			["tsan"]="0"			# ZC, CE, PE, DoS, DT
			["ubsan"]="0"			# ZC, CE, PE, DoS, DT, ID
			["tysan"]="0"			# ZC, CE, PE, DoS, DT, ID
		)
		local asan=0

		if tc-is-gcc ; then
			if [[ -n "${CC}" ]] ; then
				GCC_SLOT=$(gcc-major-version)
			else
				CC=$(tc-getCC)
				CXX=$(tc-getCXX)
				GCC_SLOT=$(gcc-major-version)
			fi
		fi
		local L=$(echo "${l}")
		local x
		for x in ${L[@]} ; do

			local module
			if tc-is-clang ; then
				module=${CLANG_M[${x}]}
			else
				module=${GCC_M[${x}]}
			fi
			if [[ -z "${module}" ]] ; then
ewarn "Skipping custom sanitizer -fsanitize=${x} for CC=${CC}"
				continue
			fi
			local slowdown=${SLOWDOWN[${module}]}

			if [[ "${RUSTFLAGS_HARDENED_USE_VENDORED_CHROMIUM_CLANG:-0}" == "1" ]] ; then
	# It already has sanitizers ON by default.
				:
			elif [[ "${RUSTFLAGS_HARDENED_IGNORE_SANITIZER_CHECK:-0}" == "1" ]] ; then
				:
			elif \
				tc-is-gcc \
					&&
				! has_version "sys-devel/gcc:${GCC_SLOT}[sanitize]" \
					&& \
				[[ ${added[${module}]} == "0" ]] \
			; then
eerror "Missing ${module} sanitizer.  Do the following:"
eerror "emerge -1vuDN sys-devel/gcc:${GCC_SLOT}[sanitize]"
			elif \
				tc-is-clang \
					&& \
				! has_version "llvm-runtimes/compiler-rt-sanitizers:${LLVM_SLOT}[${module}]" \
					&& \
				[[ ${added[${module}]} == "0" ]] \
					&& \
				[[ "${clang_flavor}" == "llvm" ]] \
			; then
eerror "Missing ${module} sanitizer.  Do the following:"
eerror "emerge -1vuDN llvm-runtimes/compiler-rt:${LLVM_SLOT}"
eerror "emerge -vuDN llvm-runtimes/compiler-rt-sanitizers:${LLVM_SLOT}[${module}]"
eerror "emerge -1vuDN llvm-runtimes/clang-runtime:${LLVM_SLOT}[sanitize]"
				die
			fi
			local skip=0
			if \
				_rustflags-hardened_fcmp "${RUSTFLAGS_HARDENED_TOLERANCE}" ">=" "${slowdown}" \
					&& \
				[[ ${added[${module}]} == "0" ]] \
			; then
				if [[ "${x}" == "hwaddress" ]] && _rustflags-hardened_has_mte && [[ "${ARCH}" == "arm64" ]] ; then
					RUSTFLAGS+=" -Z sanitizer=${x}"
					asan=1
				elif [[ "${x}" == "hwaddress" ]] ; then
					skip=1
				elif [[ "${x}" == "address" ]] ; then
					RUSTFLAGS+=" -Z sanitizer=${x}"
					asan=1
				elif [[ "${x}" =~ "address" ]] && (( ${asan} == 1 )) ; then
					skip=1
				elif [[ "${x}" == "cfi" && "${protect_spectrum}" == "llvm-cfi" ]] && (( ${disable_cfi} == 0 )) ; then
					RUSTFLAGS+=" -Z sanitizer=${x}"
				elif [[ "${x}" == "cfi" ]] ; then
					skip=1
				elif [[ "${x}" == "ubsan" ]] ; then
	# Not supported
	# Many of the above sanitizer options are not supported
					skip=1
				else
					RUSTFLAGS+=" -Z sanitizer=${x}"
				fi

	#
	# It is still possible to have compilation units where
	# SSP-basic/SSP-strong is applied but ASan disabled when both are
	# enabled.  This is why deduping the ASan's SSP overlap should be
	# avoided.
	#

				if (( ${skip} == 0 )) ; then
	#
	# We need to statically link sanitizers to avoid breaking some of the
	# @world set.
	#
	# Prevent linking to shared lib.  When you unemerge the compiler slot
	# containing the sanitizer lib, it could lead to a DoS.
	#
					if tc-is-clang ; then
						filter-flags "-Wl,--as-needed"
						RUSTFLAGS+=" -C link-arg=--push-state -C link-arg=--whole-archive -C link-arg=-static-libsan -C link-arg=--pop-state"
einfo "Linking -static-libsan for Clang $(clang-major-version)"
					elif tc-is-gcc ; then
						local lib_name="lib${module}.a"
						local cflags_abi="CFLAGS_${ABI}"
						local lib_path=$(${CC} ${!cflags_abi} -print-file-name="${lib_name}")
						local pat="/usr/lib/gcc/${CHOST}/[0-9]+(.*)?/lib${module}.a"
						filter-flags "-Wl,--as-needed"
						RUSTFLAGS=$(echo "${RUSTFLAGS}" | sed -r -e "s|-C[ ]*link-arg=${pat}||g")
						RUSTFLAGS+=" -C link-arg=--push-state -C link-arg=--whole-archive -C link-arg=-static-lib${module} -C link-arg=--pop-state"
einfo "Linking -static-lib${module} for GCC $(gcc-major-version)"
					fi

					added[${module}]="1"
einfo "Added ${x} from ${module} sanitizer"
				fi
			fi
		done
	fi

	export RUSTFLAGS
einfo "RUSTFLAGS:  ${RUSTFLAGS}"
	_rustflags-hardened_proximate_opt_level
}

fi
