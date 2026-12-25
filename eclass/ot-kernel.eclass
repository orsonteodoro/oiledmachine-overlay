# Copyright 2019-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: ot-kernel.eclass
# @MAINTAINER:
# Orson Teodoro <orsonteodoro@hotmail.com>
# @AUTHOR:
# Orson Teodoro <orsonteodoro@hotmail.com>
# @SUPPORTED_EAPIS: 7 8
# @BLURB: Eclass for patching the kernel
# @DESCRIPTION:
# The ot-kernel eclass defines common patching steps for any linux
# kernel version.

# This file contains information that was derived from AI synthetic data or from AI inference.
# This file contains AI generated code for typical red team.

# FIXME:
# vmlinux.o .vmlinux.export.o init/version-timestamp.o --no-whole-archive --start-group --end-group
#-ld.bfd: vmlinux.o:(.data+0xb87a8): undefined reference to `sysctl_tcp_c2tcp_enable'

# BBR v2:
#	https://github.com/google/bbr/compare/2c85ebc...v2alpha-2021-07-07
#	https://github.com/google/bbr/compare/f428e49...v2alpha-2021-08-21
#	2c85ebc f428e49 comes from /Makefile commit history in v2alpha branch
#		that corresponds to the same version for that tag
# BBR v3:
#       https://github.com/google/bbr/tree/v3
#       https://github.com/google/bbr/compare/ba2274dcfda859b8a27193e68ad37bfe4da28ddc...v3					# 6.4 to v3 tip
# BFQ:
#	https://algo.ing.unimo.it/people/paolo/disk_sched/
# BMQ CPU Scheduler:
#	https://cchalpha.blogspot.com/search/label/BMQ
#	https://gitlab.com/alfredchen/projectc/-/blob/master/LICENSE
# C2TCP:
#	https://github.com/Soheil-ab/c2tcp
# CFI:
#	https://github.com/torvalds/linux/compare/v5.15...samitolvanen:cfi-5.15
# DeepCC:
#	https://github.com/Soheil-ab/DeepCC.v1.0
# genpatches:
#	https://dev.gentoo.org/~mpagano/genpatches/
#	https://gitweb.gentoo.org/proj/linux-patches.git/
#	https://gitweb.gentoo.org/proj/linux-patches.git/log/?h=5.10
#	https://gitweb.gentoo.org/proj/linux-patches.git/log/?h=5.15
#	https://gitweb.gentoo.org/proj/linux-patches.git/log/?h=6.1
#       https://gitweb.gentoo.org/proj/linux-patches.git/log/?h=6.6
#       https://gitweb.gentoo.org/proj/linux-patches.git/log/?h=6.12
#       https://gitweb.gentoo.org/proj/linux-patches.git/log/?h=6.18
#       https://gitweb.gentoo.org/proj/linux-patches.git/log/?h=7.2
# KCFI:
#	https://github.com/torvalds/linux/compare/v6.0...samitolvanen:kcfi-v5
# kernel_compiler_patch:
#	https://github.com/graysky2/kernel_compiler_patch
# Linux kernel sources (live):
#       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/log/
# Multigenerational LRU:
#	https://github.com/torvalds/linux/compare/v5.15...zen-kernel:5.15/lru
#	https://github.com/torvalds/linux/compare/v6.0...zen-kernel:6.0/mglru
# MUQSS CPU Scheduler (official, EOL 5.12):
#	https://ck-hack.blogspot.com/
#	https://github.com/torvalds/linux/compare/v5.4...ckolivas:5.4-ck
#	https://github.com/torvalds/linux/compare/v5.10...ckolivas:5.10-ck
# Nest:
#       https://gitlab.inria.fr/nest-public/nest-artifact
#       https://gitlab.inria.fr/nest-public/nest-artifact/-/tree/main/extras			# URI contains patch
#       https://gitlab.inria.fr/nest-public/nest-artifact/-/tree/main/image_creation
# O3 (Allow O3):
#	https://github.com/torvalds/linux/commit/4edc8050a41d333e156d2ae1ed3ab91d0db92c7e	# 5.4
#	https://github.com/torvalds/linux/commit/228e792a116fd4cce8856ea73f2958ec8a241c0c	# 5.10
# O3 (Optimize Harder):
#	https://github.com/torvalds/linux/commit/7d0295dc49233d9ddff5d63d5bdc24f1e80da722	# 4.9 (-O3)
#	https://github.com/torvalds/linux/commit/562a14babcd56efc2f51c772cb2327973d8f90ad	# ~2018 (infiniband O3 read overflow fix)
#	The Patch for >= 5.4 can be found on zen-sauce.
# Orca:
#	https://github.com/Soheil-ab/Orca
# PDS CPU Scheduler:
#	https://cchalpha.blogspot.com/search/label/PDS
#	https://gitlab.com/alfredchen/PDS-mq/-/tree/master
# PGO (clang) support:
#	Upstream acquaintances used 5.13.0_rc2
#       https://patchwork.kernel.org/project/linux-kbuild/patch/20210407211704.367039-1-morbo@google.com/mbox/			# Earlier Clang PGO v9.
#       https://patchwork.kernel.org/project/linux-kbuild/patch/20210407211704.367039-1-morbo@google.com/#24246189		# Context of above patch
#	https://lore.kernel.org/all/20210621231822.2848305-1-ndesaulniers@google.com/T/#u					# Add __no_profile
#       https://github.com/ClangBuiltLinux/linux/issues/1405
# PREEMPT_RT (-rt):
#	https://wiki.linuxfoundation.org/realtime/start
#	http://cdn.kernel.org/pub/linux/kernel/projects/rt/5.10/
#	http://cdn.kernel.org/pub/linux/kernel/projects/rt/5.15/
#	http://cdn.kernel.org/pub/linux/kernel/projects/rt/6.1/
#	http://cdn.kernel.org/pub/linux/kernel/projects/rt/6.6/
#	http://cdn.kernel.org/pub/linux/kernel/projects/rt/6.12/
#	http://cdn.kernel.org/pub/linux/kernel/projects/rt/6.18/
#	http://cdn.kernel.org/pub/linux/kernel/projects/rt/7.2/
# Project C CPU Scheduler:
#	https://cchalpha.blogspot.com/search/label/Project%20C
#	https://gitlab.com/alfredchen/projectc/-/tree/master
# TRESOR:
#	https://www1.informatik.uni-erlangen.de/tresor
# UKSM:
#	https://github.com/dolohow/uksm
# zen-sauce, zen-tune:
#	https://liquorix.net/
#	https://github.com/torvalds/linux/compare/v5.10...zen-kernel:5.10/zen-sauce
#	https://github.com/torvalds/linux/compare/v5.15...zen-kernel:5.15/zen-sauce
#	https://github.com/torvalds/linux/compare/v6.1...zen-kernel:6.1/zen-sauce
#	https://github.com/torvalds/linux/compare/v6.6...zen-kernel:6.6/zen-sauce
#	https://github.com/torvalds/linux/compare/v6.12...zen-kernel:6.12/zen-sauce
#	https://github.com/torvalds/linux/compare/v6.18...zen-kernel:6.18/zen-sauce
#	https://github.com/torvalds/linux/compare/v7.2...zen-kernel:7.2/zen-sauce

# CI
# branch tip or live, 2024-08-15:  gcc 12.2, llvm 17.0.6; kernel versions 5.10, 6.6, 6.11
# https://kernelci.org/
# https://linux.kernelci.org/

# gentoo-sources (vanilla sources + genpatches), 2024-08-14:  gcc 9.4.0 ; kernel versions 5.15, 6.1, 5.10
# https://wiki.gentoo.org/wiki/GKernelCI
# https://gkernelci.gentoo.org/#/

case ${EAPI:-0} in
	[78]) ;;
	*) die "${ECLASS}: EAPI ${EAPI:-0} not supported" ;;
esac

# For firmware security update availability, see
# https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/blob/main/releasenote.md
# SEV firmware mitigations needs to be bumped also.
# Search "SEV FW" version and "μcode" for patch number to bump versions below.

EXTRAVERSION=${EXTRAVERSION:-"ot"}

MERGE_WINDOW_STATUS="Open"

_OT_KERNEL_DMA_ATTACK_MITIGATIONS_ENABLED=0 # Variable not const
_OT_KERNEL_FORCE_STABILITY=0 # Variable not const
_OT_KERNEL_FORCE_SWAP_OFF=0 # Variable not const
_OT_KERNEL_IOSCHED_CONFIG_INSTALL=0 # Variable not const
_OT_KERNEL_NEEDS_DEBUGFS=0 # Variable not const
_OT_KERNEL_GENERATE_RED_TEAM_SYSCTL_CONFIG=0 # Variable not const
_OT_KERNEL_RED_TEAM_WARN_DANGER=0
unset _OT_KERNEL_O3_PROVIDER
declare -A _OT_KERNEL_O3_PROVIDER=()
_OT_KERNEL_EFIFB="" # Variable not const
_OT_KERNEL_VESAFB="" # Variable not const
_OT_KERNEL_VGA16="" # Variable not const
_OT_KERNEL_PRINK_DISABLED=0 # Variable not const
_OT_KERNEL_ATH9K=0 # Variable not const
_OT_KERNEL_IWLMVM=0 # Variable not const
_OT_KERNEL_IWLWIFI=0 # Variable not const
_OT_KERNEL_MT7921E=0 # Variable not const
_OT_KERNEL_MT7925E=0 # Variable not const
_OT_KERNEL_RTL8188EE=0 # Variable not const
_OT_KERNEL_RTL8192CE=0 # Variable not const
_OT_KERNEL_RTL8192DE=0 # Variable not const
_OT_KERNEL_RTL8192EE=0 # Variable not const
_OT_KERNEL_RTL8192SE=0 # Variable not const
_OT_KERNEL_RTL8723AE=0 # Variable not const
_OT_KERNEL_RTL8723BE=0 # Variable not const
_OT_KERNEL_RTL8821AE=0 # Variable not const
_OT_KERNEL_RTW88_CORE=0 # Variable not const
_OT_KERNEL_RTW88_PCI=0 # Variable not const
_OT_KERNEL_RTW89_CORE=0 # Variable not const
_OT_KERNEL_RTW89_PCI=0 # Variable not const
_OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_INSTALL=0 # Variable not const
BBRV2_BASE_URI="https://github.com/google/bbr/commit/"
BBRV3_BASE_URI="https://github.com/google/bbr/commit/"
BMQ_FN="${BMQ_FN:-v${KV_MAJOR_MINOR}_bmq${PATCH_BMQ_VER}.patch}"
BMQ_BASE_URI="https://gitlab.com/alfredchen/bmq/raw/master/${KV_MAJOR_MINOR}/"
BMQ_SRC_URI="${BMQ_BASE_URI}${BMQ_FN}"

if [[ -n "${C2TCP_VER}" ]] ; then
	C2TCP_FN="linux-${C2TCP_KV//./-}-orca-c2tcp-${C2TCP_EXTRA}.patch"
	C2TCP_BASE_URI="https://raw.githubusercontent.com/Soheil-ab/c2tcp/${C2TCP_COMMIT}/linux-patch"
	C2TCP_URIS="
		${C2TCP_BASE_URI}/${C2TCP_FN}
		https://raw.githubusercontent.com/Soheil-ab/c2tcp/master/copyright
			-> copyright.c2tcp.${C2TCP_COMMIT:0:7}
	"
fi

CFI_BASE_URI="https://github.com/torvalds/linux/commit/"
CK_BASE_URI="https://github.com/torvalds/linux/commit/"
CLANG_PGO_FN="clang-pgo-v9.patch"

EOL_VERSIONS=(
	"0"
	"1"
	"2"
	"3"
	"4.0" "4.1" "4.2" "4.3" "4.4" "4.5" "4.6" "4.7" "4.8" "4.9" "4.10" "4.11" "4.12" "4.13" "4.14" "4.15" "4.16" "4.17" "4.18" "4.19" "4.20"
	"5.0" "5.1" "5.2" "5.3" "5.4" "5.5" "5.6" "5.7" "5.8" "5.9" "5.11" "5.12" "5.13" "5.14" "5.16" "5.17" "5.18" "5.19"
	"6.0" "6.2" "6.3" "6.4" "6.5" "6.7" "6.8" "6.9" "6.10" "6.11" "6.13" "6.14" "6.15" "6.16" "6.17" "6.19"
	"7.0"
)

SIGNED_MODULE_EXTRAVERSIONS=() # Variable not const

GCC_PKG="sys-devel/gcc"
GENPATCHES_URI_BASE_URI="https://gitweb.gentoo.org/proj/linux-patches.git/snapshot/"
GENPATCHES_MAJOR_MINOR_REVISION="${KV_MAJOR_MINOR}-${GENPATCHES_VER}"
GENPATCHES_FN="linux-patches-${GENPATCHES_MAJOR_MINOR_REVISION}.tar.bz2"
GENPATCHES_URI="${GENPATCHES_URI_BASE_URI}${GENPATCHES_FN}"
INTEL_MICROCODE_PV="20260512"
# IPD_RAW_VER* is the same as INSTR_PROF_RAW_VERSION (aka profraw version).
IPD_RAW_VER=5 # < llvm-13 Dec 28, 2020
IPD_RAW_VER_MIN=6
IPD_RAW_VER_MAX=9
KCP_COMMIT_SNAPSHOT="a814e64f4f871a9e4ed74026cfae9bc24fb166ce" # 20250819
KCP_CORTEX_A72_BN="build-with-mcpu-for-cortex-a72" # >= clang 3.8.0, >= gcc 5.1.0
KERNEL_DOMAIN_URI=${KERNEL_DOMAIN_URI:-"cdn.kernel.org"}
KERNEL_SERIES_TARBALL_FN="linux-${KV_MAJOR_MINOR}.tar.xz"
KERNEL_INC_BASE_URI="https://${KERNEL_DOMAIN_URI}/pub/linux/kernel/v${KV_MAJOR}.x/incr/"
KERNEL_PATCH_0_TO_1_URI="https://${KERNEL_DOMAIN_URI}/pub/linux/kernel/v${KV_MAJOR}.x/patch-${KV_MAJOR_MINOR}.1.xz"

if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.16" ; then
	KCP_9_1_BN="more-ISA-levels-and-uarches-for-kernel-6.16%2B"
elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.1" ; then
	KCP_9_1_BN="more-ISA-levels-and-uarches-for-kernel-6.1.79%2B"
elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.17" ; then
	KCP_9_1_BN="more-ISA-levels-and-uarches-for-kernel-5.17-6.1.78"
elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
	KCP_9_1_BN="more-ISA-levels-and-uarches-for-kernel-5.15-5.16"
elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.8" ; then
	KCP_9_1_BN="more-ISA-levels-and-uarches-for-kernel-5.8-5.14"
elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
	KCP_9_1_BN="more-ISA-levels-and-uarches-for-kernel-4.19-5.4"
elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.19" ; then
	KCP_9_1_BN="more-ISA-levels-and-uarches-for-kernel-4.19-5.4"
elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.13" ; then
	KCP_8_1_BN="enable_additional_cpu_optimizations_for_gcc_v8.1%2B_kernel_v4.13%2B"
	KCP_4_9_BN="enable_additional_cpu_optimizations_for_gcc_v4.9%2B_kernel_v4.13%2B"
fi
KCP_URI_BASE="https://raw.githubusercontent.com/graysky2/kernel_compiler_patch/${KCP_COMMIT_SNAPSHOT}/"

if [[ -n "${KCP_4_9_BN}" ]] ; then
	KCP_SRC_4_9_URI="
		${KCP_URI_BASE}/outdated_versions/${KCP_4_9_BN}.patch
			-> ${KCP_4_9_BN}-${KCP_COMMIT_SNAPSHOT:0:7}.patch
	"
fi
if [[ -n "${KCP_8_1_BN}" ]] ; then
	KCP_SRC_8_1_URI="
		${KCP_URI_BASE}/outdated_versions/${KCP_8_1_BN}.patch
			-> ${KCP_8_1_BN}-${KCP_COMMIT_SNAPSHOT:0:7}.patch
	"
fi
if [[ -n "${KCP_9_1_BN}" ]] ; then
	KCP_SRC_9_1_URI="
		${KCP_URI_BASE}${KCP_9_1_BN}.patch
			-> ${KCP_9_1_BN}-${KCP_COMMIT_SNAPSHOT:0:7}.patch
	"
fi
KCP_SRC_CORTEX_A72_URI="
	${KCP_URI_BASE}/other/${KCP_CORTEX_A72_BN}.patch
		-> ${KCP_CORTEX_A72_BN}-${KCP_COMMIT_SNAPSHOT:0:7}.patch
"

if ver_test "${MY_PV}" "-eq" "${KV_MAJOR_MINOR}" ; then
	KERNEL_NO_POINT_RELEASE="1"
elif ver_test "${MY_PV}" "-eq" "${KV_MAJOR_MINOR}.1" ; then
	KERNEL_0_TO_1_ONLY="1"
fi

# @FUNCTION: gen_kernel_seq
# @DESCRIPTION:
# Generates a sequence for point releases
# @CODE
# Parameters:
# $1 - x >= 2
# @CODE
gen_kernel_seq()
{
	# 1-2 2-3 3-4, $1 >= 2
	local s=""
	local to
	for ((to=2 ; to <= $1 ; to+=1)) ; do
		s=" ${s} $((${to}-1))-${to}"
	done
	echo $s
}

if [[ \
	-n "${KERNEL_NO_POINT_RELEASE}" \
	&& "${KERNEL_NO_POINT_RELEASE}" == "1" \
]] ; then
	KERNEL_PATCH_URIS=()
elif [[ \
	-n "${KERNEL_0_TO_1_ONLY}" \
	&& "${KERNEL_0_TO_1_ONLY}" == "1" \
]] ; then
	KERNEL_PATCH_URIS=(
		${KERNEL_PATCH_0_TO_1_URI}
	)
	KERNEL_PATCH_FNS_EXT=(
		patch-${KV_MAJOR_MINOR}.1.xz
	)
	KERNEL_PATCH_FNS_NOEXT=(
		patch-${KV_MAJOR_MINOR}.1
	)
else
	KERNEL_PATCH_TO_FROM=(
		$(gen_kernel_seq $(ver_cut "3" ${MY_PV}))
	)
	KERNEL_PATCH_FNS_EXT=(
		${KERNEL_PATCH_TO_FROM[@]/%/.xz}
	)
	KERNEL_PATCH_FNS_EXT=(
		${KERNEL_PATCH_FNS_EXT[@]/#/patch-${KV_MAJOR_MINOR}.}
	)
	KERNEL_PATCH_FNS_NOEXT=(
		${KERNEL_PATCH_TO_FROM[@]/#/patch-${KV_MAJOR_MINOR}.}
	)
	KERNEL_PATCH_URIS=(
		${KERNEL_PATCH_0_TO_1_URI}
		${KERNEL_PATCH_FNS_EXT[@]/#/${KERNEL_INC_BASE_URI}}
	)

	# Do not change the order
	KERNEL_PATCH_FNS_EXT=(
		patch-${KV_MAJOR_MINOR}.1.xz
		${KERNEL_PATCH_FNS_EXT[@]}
	)

	# Do not change the order
	KERNEL_PATCH_FNS_NOEXT=(
		patch-${KV_MAJOR_MINOR}.1
		${KERNEL_PATCH_TO_FROM[@]/#/patch-${KV_MAJOR_MINOR}.}
	)
fi

LINUX_REPO_URI="https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git"

MULTIGEN_LRU_BASE_URI="https://github.com/torvalds/linux/compare/${MULTIGEN_LRU_COMMITS}"
MULTIGEN_LRU_COMMITS="${PATCH_MULTIGEN_LRU_COMMIT_A}^..${PATCH_MULTIGEN_LRU_COMMIT_D}" # [oldest,newest] [top,bottom]
MULTIGEN_LRU_COMMITS_SHORT="${PATCH_MULTIGEN_LRU_COMMIT_A:0:7}-${PATCH_MULTIGEN_LRU_COMMIT_D:0:7}" # [oldest,newest] [top,bottom]
if [[ -n "${ZEN_KV}" ]] ; then
	MULTIGEN_LRU_FN="multigen_lru-${ZEN_KV}-${MULTIGEN_LRU_COMMITS_SHORT}.patch"
	MULTIGEN_LRU_SRC_URI="
${MULTIGEN_LRU_BASE_URI}.patch -> ${MULTIGEN_LRU_FN}
	"
fi

if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.7" ; then
	NEST_FN="nest_patch_with_spinning_6.7" # Similar to 6.6 behavior
	NEST_FN_ALT="nest_patch_nospin_6.7" # New change
	NEST_URI="
https://gitlab.inria.fr/nest-public/nest-artifact/-/raw/main/extras/nest_patch_with_spinning_6.7?inline=false
	-> ${NEST_FN}
https://gitlab.inria.fr/nest-public/nest-artifact/-/raw/main/extras/nest_patch_nospin_6.7?inline=false
	-> ${NEST_FN_ALT}
	"
elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.1" ; then
	NEST_FN="Nest_v6.6.patch"
	NEST_URI="
https://gitlab.inria.fr/nest-public/nest-artifact/-/raw/main/extras/Nest_v6.6.patch?inline=false
	-> ${NEST_FN}
	"
elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
	NEST_FN="Nest_v5.15.patch"
	NEST_URI="
https://gitlab.inria.fr/nest-public/nest-artifact/-/raw/main/extras/Nest_v5.15_patch?inline=false
	-> ${NEST_FN}
	"
fi

NO_INSTR_FIX_COMMIT="193e41c987127aad86d0380df83e67a85266f1f1"
NO_INSTR_FIX_TIMESTAMP="1624048424" # Fri Jun 18 08:33:44 PM UTC 2021
NO_INSTRUMENT_FUNCTION="a63d4f6cbab133b0f1ce9afb562546fcc5bb2680"
NO_INSTRUMENT_FUNCTION_TIMESTAMP="1624300463" # Mon Jun 21 06:34:23 PM UTC 2021

O3_ALLOW_FN="O3-allow-unrestricted-${PATCH_ALLOW_O3_COMMIT:0:7}.patch"
O3_ALLOW_SRC_URI="${O3_SRC_URI}${PATCH_ALLOW_O3_COMMIT}.patch -> ${O3_ALLOW_FN}"
O3_SRC_URI="https://github.com/torvalds/linux/commit/"
O3_CO_FN="O3-config-option-${PATCH_O3_CO_COMMIT:0:7}.patch"
O3_CO_SRC_FN="${PATCH_O3_CO_COMMIT}.patch"
O3_RO_FN="O3-fix-readoverflow-${PATCH_O3_RO_COMMIT:0:7}.patch"
O3_RO_SRC_FN="${PATCH_O3_RO_COMMIT}.patch"
O3_CO_SRC_URI="${O3_SRC_URI}${O3_CO_SRC_FN} -> ${O3_CO_FN}"
O3_RO_SRC_URI="${O3_SRC_URI}${O3_RO_SRC_FN} -> ${O3_RO_FN}"

OT_KERNEL_PGO_DATA_DIR=${OT_KERNEL_PGO_DATA_DIR:-"/var/lib/ot-sources/${MY_PV}"}

# Keep the sources clean upon install. \
PATCH_OPTS="--no-backup-if-mismatch -r - -p1"

PGT_CRYPTO_DEPEND="
	sys-fs/cryptsetup
"

PDS_FN="v${KV_MAJOR_MINOR}_pds${PATCH_PDS_VER}.patch"
PDS_URI_BASE="https://gitlab.com/alfredchen/PDS-mq/raw/master/${KV_MAJOR_MINOR}/"
PDS_SRC_URI="${PDS_URI_BASE}${PDS_FN}"

PRJC_URI_BASE="https://gitlab.com/alfredchen/projectc/-/raw/master/${KV_MAJOR_MINOR}${PRJC_LTS}/"
PRJC_FN="prjc_v${PATCH_PROJC_VER}.patch"
PRJC_SRC_URI="${PRJC_URI_BASE}${PRJC_FN}"

# Constant enums
# For Profile Guided Optimization (PGO) or Profile Directed Optimization (PDO)
PGO_PHASE_UNK="UNK" # Unset
PGO_PHASE_PGI="PGI" # Instrumentation step
PGO_PHASE_PGT="PGT" # Training step
PGO_PHASE_PGO="PGO" # Optimization step
PGO_PHASE_PG0="PG0" # No PGO
PGO_PHASE_DONE="DONE" # DONE

TRAINERS=(
	2d
	3d
	crypto_chn
	crypto_common
	crypto_deprecated
	crypto_kor
	crypto_less_common
	crypto_rus
	crypto_std
	custom
	emerge1
	emerge2
	filesystem
	memory
	network
	p2p
	webcam
	yt
)
PYTHON_COMPAT=( "python3_"{12..14} ) # Slots based on PYTHON_TESTED of dev-python/selenium

RT_ALT_FN="patches-${PATCH_RT_VER}.tar.gz"
RT_BASE_DOMAIN_URI=${RT_BASE_DOMAIN_URI:-"cdn.kernel.org"}
RT_BASE_URI=\
"http://${RT_BASE_DOMAIN_URI}/pub/linux/kernel/projects/rt/${KV_MAJOR_MINOR}/"
RT_FN="patches-${PATCH_RT_VER}.tar.xz"
RT_SRC_URI="${RT_BASE_URI}${RT_FN}"
RT_SRC_ALT_URI="${RT_BASE_URI}${RT_ALT_FN}"

TRESOR_AESNI_FN="tresor-patch-${PATCH_TRESOR_VER}_aesni"
TRESOR_DOMAIN_URI=${TRESOR_DOMAIN_URI:-"www1.informatik.uni-erlangen.de"}
TRESOR_I686_FN="tresor-patch-${PATCH_TRESOR_VER}_i686"
TRESOR_SYSFS_FN="tresor_sysfs.c"
TRESOR_PDF_FN="tresor.pdf"
TRESOR_README_FN="tresor-readme.html"
TRESOR_BASE_URI="https://${TRESOR_DOMAIN_URI}/filepool/projects/tresor/"
TRESOR_README_SRC_URI="https://${TRESOR_DOMAIN_URI}/tresor?q=content/readme"
TRESOR_AESNI_SRC_URI="${TRESOR_BASE_URI}${TRESOR_AESNI_FN}"
TRESOR_I686_SRC_URI="${TRESOR_BASE_URI}${TRESOR_I686_FN}"
TRESOR_RESEARCH_PDF_SRC_URI="${TRESOR_BASE_URI}${TRESOR_PDF_FN}"
TRESOR_README_SRC_URI="${TRESOR_README_SRC_URI} -> ${TRESOR_README_FN}"
TRESOR_SYSFS_SRC_URI="${TRESOR_BASE_URI}${TRESOR_SYSFS_FN}"

UKSM_BASE_URI="https://raw.githubusercontent.com/dolohow/uksm/master/v${KV_MAJOR}.x/"
UKSM_FN="uksm-${KV_MAJOR_MINOR}.patch"
UKSM_SRC_URI="${UKSM_BASE_URI}${UKSM_FN}"

MITIGATION_DATE="2026-12-24 8:45 UTC" # Advisory date
MITIGATION_LAST_UPDATE=1797799096 # From `date --date="Wed Dec 23, 2026 10:45:48 +0100" +%s` from changelog for latest tag from either mainline, stable, or longterm
MITIGATION_URI="https://lore.kernel.org/linux-cve-announce/"
VULNERABILITIES_FIXED=(
# High and critical are noted and only those that are fixed on this release day
# Medium and low are shown optionally.

# There are more unannounced advisories but they are slow released.
# You can do a keyword scan of the changelog for potential vulnerabilities.
# If the ebuild maintainer(s) gathered them from the changelog, then the
# vulnerability coverage may be incomplete or miscategoried.

# Some CVE reports may be slow released.  The second group may
# catch these.

# To halt on the vulnerability before the attacker exploit is used:

# BUG: KASAN: - use panic_on_warn=1
# BUG: kernel NULL pointer dereference - use panic_on_oops=1
# KASAN: null-ptr-deref - use panic_on_oops=1
# UBSAN: array-index-out-of-bounds - use panic_on_warn=1

	# For the current month

	# Pinned vulnerabilities covered by threat intelligence or independent media:
	"USB2Shell, CVE-2026-98232;OOBW, CE;"
	"CVE-2026-143532;DoS, DT, ID;7.8 High, 9 year old bug, unpriviledged TCP ports hijack"
	"CVE-2026-139281;ZC, DT, ID;9.1 Critical, IPv6 firewall bypass"
	"Use-After-Rebirth, CVE-2026-143204;UAF, LPE, CB, DoS, DT, ID;7.8 High"
	"Use-After-Rebirth, CVE-2026-143466;UAF, OOBW, LPE, CB, DoS, DT, ID;7.8 High"
        "Dirty Wrap, CVE-2026-145930;LPE, CB, OOBW, DoS, DT, ID;7.8 High, nearly an 8-year-old bug"
	"CVE-2026-146388;UAF;14-year-old TUN memory read vulnerability"

	# Less popular or under the radar:
	"CVE-2026-89996;IV;Rejected"
	"CVE-2026-157697;;"
	"CVE-2026-157694;;"
	"CVE-2026-157696;;"
	"CVE-2026-157695;;"

	"CVE-2026-157692;;"
	"CVE-2026-157693;;"
	"CVE-2026-157684;;"
	"CVE-2026-157691;;"
	"CVE-2026-157690;;"
	"CVE-2026-157689;UAF;"
	"CVE-2026-157688;;"
	"CVE-2026-157687;;"
	"CVE-2026-157686;;"
	"CVE-2026-157685;;"
	"CVE-2026-157637;;"
	"CVE-2026-157646;;"
	"CVE-2026-157645;;"
	"CVE-2026-157644;;"
	"CVE-2026-157643;ICU;"
	"CVE-2026-157642;;"
	"CVE-2026-157683;IV;"
	"CVE-2026-157682;;"
	"CVE-2026-157681;;"
	"CVE-2026-157680;;"
	"CVE-2026-157679;IV;"
	"CVE-2026-157678;;"
	"CVE-2026-157677;UAF;"
	"CVE-2026-157641;;"
	"CVE-2026-157676;;"
	"CVE-2026-157675;;"
	"CVE-2026-157674;DbZ, DoS;"
	"CVE-2026-157673;;"
	"CVE-2026-157672;RC;"
	"CVE-2026-157671;;"
	"CVE-2026-157670;;"
	"CVE-2026-157669;;"
	"CVE-2026-157668;;"
	"CVE-2026-157667;;"
	"CVE-2026-157640;;"
	"CVE-2026-157666;;"
	"CVE-2026-157665;;"
	"CVE-2026-157664;;"
	"CVE-2026-157663;;"
	"CVE-2026-157662;;"
	"CVE-2026-157661;;"
	"CVE-2026-157660;;"
	"CVE-2026-157659;UAF;"
	"CVE-2026-157658;;"
	"CVE-2026-157657;NPD, DoS;"
	"CVE-2026-157639;;"
	"CVE-2026-157656;;"
	"CVE-2026-157655;;"
	"CVE-2026-157654;;"
	"CVE-2026-157653;;"
	"CVE-2026-157652;;"
	"CVE-2026-157651;;"
	"CVE-2026-157650;;"
	"CVE-2026-157649;;"
	"CVE-2026-157648;;"
	"CVE-2026-157647;;"
	"CVE-2026-157638;;"
	"CVE-2026-157589;;"
	"CVE-2026-157598;;"
	"CVE-2026-157597;;"
	"CVE-2026-157596;;"
	"CVE-2026-157595;;"
	"CVE-2026-157594;;"
	"CVE-2026-157636;;"
	"CVE-2026-157635;;"
	"CVE-2026-157634;;"
	"CVE-2026-157633;;"
	"CVE-2026-157632;IV;"
	"CVE-2026-157631;;"
	"CVE-2026-157630;;"
	"CVE-2026-157629;;"
	"CVE-2026-157593;;"
	"CVE-2026-157628;;"
	"CVE-2026-157627;;"
	"CVE-2026-157626;;"
	"CVE-2026-157625;;"
	"CVE-2026-157624;;"
	"CVE-2026-157623;RC;"
	"CVE-2026-157622;;"
	"CVE-2026-157621;ML, DoS;"
	"CVE-2026-157620;RC;"
	"CVE-2026-157619;RC;"
	"CVE-2026-157592;;"
	"CVE-2026-157618;IV;"
	"CVE-2026-157617;;"
	"CVE-2026-157616;;"
	"CVE-2026-157615;UAF;"
	"CVE-2026-157614;;"
	"CVE-2026-157613;RC;"
	"CVE-2026-157612;;"
	"CVE-2026-157611;REFLEAK;"
	"CVE-2026-157610;;"
	"CVE-2026-157609;IV;"
	"CVE-2026-157591;;"
	"CVE-2026-157608;;"
	"CVE-2026-157607;;"
	"CVE-2026-157606;Ob1;"
	"CVE-2026-157605;;"
	"CVE-2026-157604;;"
	"CVE-2026-157603;;"
	"CVE-2026-157602;;"
	"CVE-2026-157601;;"
	"CVE-2026-157600;;"
	"CVE-2026-157599;;"
	"CVE-2026-157590;;"
	"CVE-2026-157542;;"
	"CVE-2026-157551;IV;"
	"CVE-2026-157550;;"
	"CVE-2026-157549;IV;"
	"CVE-2026-157548;;"
	"CVE-2026-157547;;"
	"CVE-2026-157588;;"
	"CVE-2026-157587;;"
	"CVE-2026-157586;;"
	"CVE-2026-157585;;"
	"CVE-2026-157584;;"
	"CVE-2026-157583;;"
	"CVE-2026-157582;;"
	"CVE-2026-157546;;"
	"CVE-2026-157581;;"
	"CVE-2026-157580;;"
	"CVE-2026-157579;;"
	"CVE-2026-157578;;"
	"CVE-2026-157577;ICU;"
	"CVE-2026-157576;;"
	"CVE-2026-157575;;"
	"CVE-2026-157574;;"
	"CVE-2026-157573;;"
	"CVE-2026-157572;;"
	"CVE-2026-157545;RC;"
	"CVE-2026-157571;;"
	"CVE-2026-157570;;"
	"CVE-2026-157569;;"
	"CVE-2026-157568;;"
	"CVE-2026-157567;;"
	"CVE-2026-157566;;"
	"CVE-2026-157565;;"
	"CVE-2026-157564;;"
	"CVE-2026-157563;;"
	"CVE-2026-157562;;"
	"CVE-2026-157544;;"
	"CVE-2026-157561;;"
	"CVE-2026-157560;ITD;"
	"CVE-2026-157559;;"
	"CVE-2026-157558;;"
	"CVE-2026-157557;;"
	"CVE-2026-157556;IV;"
	"CVE-2026-157555;;"
	"CVE-2026-157554;;"
	"CVE-2026-157553;IV;"
	"CVE-2026-157552;;"
	"CVE-2026-157543;;"
	"CVE-2026-157494;OOB, IBC;"
	"CVE-2026-157503;;"
	"CVE-2026-157502;;"
	"CVE-2026-157501;LEAK;"
	"CVE-2026-157500;;"
	"CVE-2026-157499;;"
	"CVE-2026-157541;;"
	"CVE-2026-157540;;"
	"CVE-2026-157539;;"
	"CVE-2026-157538;DoS, DL;"
	"CVE-2026-157537;;"
	"CVE-2026-157536;;"
	"CVE-2026-157535;;"
	"CVE-2026-157534;;"
	"CVE-2026-157498;UAF;"
	"CVE-2026-157533;;"
	"CVE-2026-157532;OF;"
	"CVE-2026-157531;;"
	"CVE-2026-157530;;"
	"CVE-2026-157529;UAF;"
	"CVE-2026-157528;IV;"
	"CVE-2026-157527;;"
	"CVE-2026-157526;;"
	"CVE-2026-157525;ICU;"
	"CVE-2026-157524;;"
	"CVE-2026-157497;;"
	"CVE-2026-157523;;"
	"CVE-2026-157522;;"
	"CVE-2026-157521;;"
	"CVE-2026-157520;;"
	"CVE-2026-157519;;"
	"CVE-2026-157518;;"
	"CVE-2026-157517;;"
	"CVE-2026-157516;;"
	"CVE-2026-157515;;"
	"CVE-2026-157514;;"
	"CVE-2026-157496;;"
	"CVE-2026-157513;IV;"
	"CVE-2026-157512;;"
	"CVE-2026-157511;;"
	"CVE-2026-157510;;"
	"CVE-2026-157509;;"
	"CVE-2026-157508;;"
	"CVE-2026-157507;;"
	"CVE-2026-157506;;"
	"CVE-2026-157505;;"
	"CVE-2026-157504;;"
	"CVE-2026-157495;;"
	"CVE-2026-157495;;"
	"CVE-2026-157447;;"
	"CVE-2026-157456;;"
	"CVE-2026-157455;IV;"
	"CVE-2026-157454;;"
	"CVE-2026-157453;;"
	"CVE-2026-157452;RC;"
	"CVE-2026-157493;;"
	"CVE-2026-157492;;"
	"CVE-2026-157491;;"
	"CVE-2026-157490;;"
	"CVE-2026-157489;WARN, DoS, IV;"
	"CVE-2026-157488;ICU;"
	"CVE-2026-157487;;"
	"CVE-2026-157451;;"
	"CVE-2026-157486;;"
	"CVE-2026-157485;;"
	"CVE-2026-157484;;"
	"CVE-2026-157483;;"
	"CVE-2026-157482;;"
	"CVE-2026-157481;;"
	"CVE-2026-157480;;"
	"CVE-2026-157479;;"
	"CVE-2026-157478;;"
	"CVE-2026-157477;;"
	"CVE-2026-157450;;"
	"CVE-2026-157476;;"
	"CVE-2026-157475;;"
	"CVE-2026-157474;;"
	"CVE-2026-157473;;"
	"CVE-2026-157472;;"
	"CVE-2026-157471;;"
	"CVE-2026-157470;;"
	"CVE-2026-157469;;"
	"CVE-2026-157468;IV;"
	"CVE-2026-157467;;"
	"CVE-2026-157449;LEAK, UM, ID;"
	"CVE-2026-157466;IV;"
	"CVE-2026-157465;;"
	"CVE-2026-157464;;"
	"CVE-2026-157463;;"
	"CVE-2026-157462;;"
	"CVE-2026-157461;IV;"
	"CVE-2026-157460;;"
	"CVE-2026-157459;;"
	"CVE-2026-157458;;"
	"CVE-2026-157457;;"
	"CVE-2026-157448;;"
	"CVE-2026-157400;DF;"
	"CVE-2026-157409;;"
	"CVE-2026-157408;LEAK;"
	"CVE-2026-157407;;"
	"CVE-2026-157406;;"
	"CVE-2026-157405;OF;"
	"CVE-2026-157446;;"
	"CVE-2026-157445;;"
	"CVE-2026-157444;;"
	"CVE-2026-157443;DoS, DL;"
	"CVE-2026-157442;;"
	"CVE-2026-157441;;"
	"CVE-2026-157440;ITD;"
	"CVE-2026-157404;ML, DoS;"
	"CVE-2026-157439;;"
	"CVE-2026-157438;;"
	"CVE-2026-157437;DbZ, DoS;"
	"CVE-2026-157436;;"
	"CVE-2026-157435;;"
	"CVE-2026-157434;REFLEAK;"
	"CVE-2026-157433;;"
	"CVE-2026-157432;;"
	"CVE-2026-157431;ITD;"
	"CVE-2026-157430;OOBR;"
	"CVE-2026-157403;;"
	"CVE-2026-157429;;"
	"CVE-2026-157428;;"
	"CVE-2026-157427;IV;"
	"CVE-2026-157426;;"
	"CVE-2026-157425;;"
	"CVE-2026-157424;;"
	"CVE-2026-157423;;"
	"CVE-2026-157422;;"
	"CVE-2026-157421;;"
	"CVE-2026-157420;;"
	"CVE-2026-157402;;"
	"CVE-2026-157419;;"
	"CVE-2026-157418;Ob1, IV;"
	"CVE-2026-157417;;"
	"CVE-2026-157416;;"
	"CVE-2026-157415;;"
	"CVE-2026-157414;;"
	"CVE-2026-157413;WARN, DoS;"
	"CVE-2026-157412;;"
	"CVE-2026-157411;;"
	"CVE-2026-157410;;"
	"CVE-2026-157401;;"
	"CVE-2026-157352;IV;"
	"CVE-2026-157361;;"
	"CVE-2026-157360;IV;"
	"CVE-2026-157359;;"
	"CVE-2026-157358;;"
	"CVE-2026-157357;;"
	"CVE-2026-157399;;"
	"CVE-2026-157398;;"
	"CVE-2026-157397;;"
	"CVE-2026-157396;NPD, DoS;"
	"CVE-2026-157395;;"
	"CVE-2026-157394;;"
	"CVE-2026-157393;;"
	"CVE-2026-157392;;"
	"CVE-2026-157356;;"
	"CVE-2026-157391;IV;"
	"CVE-2026-157390;;"
	"CVE-2026-157389;;"
	"CVE-2026-157388;;"
	"CVE-2026-157387;RC;"
	"CVE-2026-157386;ICU;"
	"CVE-2026-157385;;"
	"CVE-2026-157384;UAF;"
	"CVE-2026-157383;;"
	"CVE-2026-157382;;"
	"CVE-2026-157355;NPD, DoS;"
	"CVE-2026-157381;;"
	"CVE-2026-157380;;"
	"CVE-2026-157379;;"
	"CVE-2026-157378;IV;"
	"CVE-2026-157377;;"
	"CVE-2026-157376;;"
	"CVE-2026-157375;;"
	"CVE-2026-157374;;"
	"CVE-2026-157373;IV;"
	"CVE-2026-157372;;"
	"CVE-2026-157354;;"
	"CVE-2026-157371;;"
	"CVE-2026-157370;;"
	"CVE-2026-157369;;"
	"CVE-2026-157368;DbZ, DoS;"
	"CVE-2026-157367;;"
	"CVE-2026-157366;;"
	"CVE-2026-157365;;"
	"CVE-2026-157364;;"
	"CVE-2026-157363;IV;"
	"CVE-2026-157362;;"
	"CVE-2026-157353;ITD;"
	"CVE-2026-156712;;"
	"CVE-2026-156721;;"
	"CVE-2026-156720;;"
	"CVE-2026-156719;;"
	"CVE-2026-156718;H;"
	"CVE-2026-156717;TC;"
	"CVE-2026-157351;UAF;"
	"CVE-2026-157350;LEAK;"
	"CVE-2026-156757;OOPS, DoS;"
	"CVE-2026-156756;;"
	"CVE-2026-156755;;"
	"CVE-2026-156754;;"
	"CVE-2026-156753;;"
	"CVE-2026-156752;;"
	"CVE-2026-156716;;"
	"CVE-2026-156751;;"
	"CVE-2026-156750;;"
	"CVE-2026-156749;LEAK;"
	"CVE-2026-156748;;"
	"CVE-2026-156747;;"
	"CVE-2026-156746;;"
	"CVE-2026-156745;;"
	"CVE-2026-156744;IV;"
	"CVE-2026-156743;;"
	"CVE-2026-156742;NPD, DoS;"
	"CVE-2026-156715;;"
	"CVE-2026-156741;;"
	"CVE-2026-156740;;"
	"CVE-2026-156739;UAF;"
	"CVE-2026-156738;DF;"
	"CVE-2026-156737;;"
	"CVE-2026-156736;UAF;"
	"CVE-2026-156735;;"
	"CVE-2026-156734;;"
	"CVE-2026-156733;;"
	"CVE-2026-156732;;"
	"CVE-2026-156714;;"
	"CVE-2026-156731;NPD, DoS;"
	"CVE-2026-156730;UAF;"
	"CVE-2026-156729;UAF;"
	"CVE-2026-156728;;"
	"CVE-2026-156727;;"
	"CVE-2026-156726;;"
	"CVE-2026-156725;;"
	"CVE-2026-156724;;"
	"CVE-2026-156723;;"
	"CVE-2026-156722;;"
	"CVE-2026-156713;;"
	"CVE-2026-146352;;"
	"CVE-2026-146361;;"
	"CVE-2026-146360;DoS, IL;"
	"CVE-2026-146359;;"
	"CVE-2026-146358;;"
	"CVE-2026-146357;;"
	"CVE-2026-156711;;"
	"CVE-2026-156710;;"
	"CVE-2026-156709;;"
	"CVE-2026-156709;;"
	"CVE-2026-156708;;"
	"CVE-2026-146395;;"
	"CVE-2026-146394;;"
	"CVE-2026-146393;UVAL;"
	"CVE-2026-146392;IV;"
	"CVE-2026-146356;IV;"
	"CVE-2026-146391;UAF;"
	"CVE-2026-146390;OF;"
	"CVE-2026-146389;;"
	"CVE-2026-146387;RC;"
	"CVE-2026-146386;RC;"
	"CVE-2026-146385;;"
	"CVE-2026-146384;ICU;"
	"CVE-2026-146383;OOBR;"
	"CVE-2026-146382;UAF;"
	"CVE-2026-146355;;"
	"CVE-2026-146381;;"
	"CVE-2026-146380;UAF;"
	"CVE-2026-146379;;"
	"CVE-2026-146378;LEAK, ITD;"
	"CVE-2026-146377;;"
	"CVE-2026-146376;;"
	"CVE-2026-146375;;"
	"CVE-2026-146374;;"
	"CVE-2026-146373;;"
	"CVE-2026-146372;;"
	"CVE-2026-146354;IV;"
	"CVE-2026-146371;;"
	"CVE-2026-146370;;"
	"CVE-2026-146369;;"
	"CVE-2026-146368;;"
	"CVE-2026-146367;;"
	"CVE-2026-146366;;"
	"CVE-2026-146365;;"
	"CVE-2026-146364;UAF;"
	"CVE-2026-146363;;"
	"CVE-2026-146362;;"
	"CVE-2026-146353;UM, ID;"
	"CVE-2026-146305;IV;"
	"CVE-2026-146314;;"
	"CVE-2026-146313;;"
	"CVE-2026-146312;;"
	"CVE-2026-146311;IV;"
	"CVE-2026-146310;;"
	"CVE-2026-146351;;"
	"CVE-2026-146350;;"
	"CVE-2026-146349;IV;"
	"CVE-2026-146348;;"
	"CVE-2026-146347;;"
	"CVE-2026-146346;;"
	"CVE-2026-146345;IV;"
	"CVE-2026-146309;ITD;"
	"CVE-2026-146344;DoS, DL;"
	"CVE-2026-146343;;"
	"CVE-2026-146342;;"
	"CVE-2026-146341;;"
	"CVE-2026-146340;;"
	"CVE-2026-146339;;"
	"CVE-2026-146338;DF;"
	"CVE-2026-146337;LEAK;"
	"CVE-2026-146336;;"
	"CVE-2026-146335;;"
	"CVE-2026-146308;;"
	"CVE-2026-146334;;"
	"CVE-2026-146333;;"
	"CVE-2026-146332;;"
	"CVE-2026-146331;;"
	"CVE-2026-146330;UAF;"
	"CVE-2026-146329;;"
	"CVE-2026-146328;;"
	"CVE-2026-146327;;"
	"CVE-2026-146326;OF;"
	"CVE-2026-146325;;"
	"CVE-2026-146307;IV;"
	"CVE-2026-146324;;"
	"CVE-2026-146323;OOBR;"
	"CVE-2026-146322;;"
	"CVE-2026-146321;;"
	"CVE-2026-146320;;"
	"CVE-2026-146319;;"
	"CVE-2026-146318;H;"
	"CVE-2026-146317;;"
	"CVE-2026-146316;;"
	"CVE-2026-146315;;"
	"CVE-2026-146306;IV;"
	"CVE-2026-146257;;"
	"CVE-2026-146266;IV;"
	"CVE-2026-146265;;"
	"CVE-2026-146264;;"
	"CVE-2026-146263;;"
	"CVE-2026-146262;;"
	"CVE-2026-146304;IV;"
	"CVE-2026-146303;;"
	"CVE-2026-146302;;"
	"CVE-2026-146301;NPD, DoS;"
	"CVE-2026-146300;;"
	"CVE-2026-146299;;"
	"CVE-2026-146298;;"
	"CVE-2026-146297;;"
	"CVE-2026-146261;;"
	"CVE-2026-146296;RC;"
	"CVE-2026-146295;;"
	"CVE-2026-146294;UAF;"
	"CVE-2026-146293;NPD, DoS;"
	"CVE-2026-146292;;"
	"CVE-2026-146291;;"
	"CVE-2026-146290;;"
	"CVE-2026-146289;;"
	"CVE-2026-146288;;"
	"CVE-2026-146287;;"
	"CVE-2026-146260;;"
	"CVE-2026-146286;;"
	"CVE-2026-146285;;"
	"CVE-2026-146284;;"
	"CVE-2026-146283;;"
	"CVE-2026-146282;;"
	"CVE-2026-146281;;"
	"CVE-2026-146280;;"
	"CVE-2026-146279;;"
	"CVE-2026-146278;UM, ID;"
	"CVE-2026-146277;UVAL;"
	"CVE-2026-146259;;"
	"CVE-2026-146276;;"
	"CVE-2026-146275;;"
	"CVE-2026-146274;OOBR;"
	"CVE-2026-146273;;"
	"CVE-2026-146272;;"
	"CVE-2026-146271;;"
	"CVE-2026-146270;;"
	"CVE-2026-146269;;"
	"CVE-2026-146268;;"
	"CVE-2026-146267;IV;"
	"CVE-2026-146258;ITD;"
	"CVE-2026-146242;;"
	"CVE-2026-146251;UF;"
	"CVE-2026-146250;UF;"
	"CVE-2026-146249;;"
	"CVE-2026-146248;;"
	"CVE-2026-146247;;"
	"CVE-2026-146246;IV;"
	"CVE-2026-146245;;"
	"CVE-2026-146244;;"
	"CVE-2026-146256;;"
	"CVE-2026-146255;RC;"
	"CVE-2026-146254;;"
	"CVE-2026-146253;;"
	"CVE-2026-146252;;"
	"CVE-2026-146243;;"
	"CVE-2026-146241;;"
	"CVE-2026-145910;IV;Rejected"
	"CVE-2026-142883;IV;Rejected"
	"CVE-2026-139086;IV;Rejected"
	"CVE-2026-143469;IV;Rejected"
	"CVE-2026-99998;OOBR;"

        "CVE-2026-146207;;"
        "CVE-2026-146216;UAF;"
        "CVE-2026-146215;;"
        "CVE-2026-146214;;"
        "CVE-2026-146213;;"
        "CVE-2026-146212;;"
        "CVE-2026-146211;;"
        "CVE-2026-146240;;"
        "CVE-2026-146239;;"
        "CVE-2026-146238;;"
        "CVE-2026-146237;;"
        "CVE-2026-146210;;"
        "CVE-2026-146236;;"
        "CVE-2026-146235;;"
        "CVE-2026-146234;;"
        "CVE-2026-146233;;"
        "CVE-2026-146232;;"
        "CVE-2026-146231;IV;"
        "CVE-2026-146230;;"
        "CVE-2026-146229;;"
        "CVE-2026-146228;;"
        "CVE-2026-146227;;"
        "CVE-2026-146209;UAF;"
        "CVE-2026-146226;;"
        "CVE-2026-146225;;"
        "CVE-2026-146224;;"
        "CVE-2026-146223;;"
        "CVE-2026-146222;;"
        "CVE-2026-146221;;"
        "CVE-2026-146220;SOOB;"
        "CVE-2026-146219;SOOB;"
        "CVE-2026-146218;OF;"
        "CVE-2026-146217;OF;"
        "CVE-2026-146208;;"
        "CVE-2026-146166;;"
        "CVE-2026-146175;;"
        "CVE-2026-146174;;"
        "CVE-2026-146173;WARN, DoS;"
        "CVE-2026-146172;;"
        "CVE-2026-146171;;"
        "CVE-2026-146206;;"
        "CVE-2026-146170;;"
        "CVE-2026-146205;;"
        "CVE-2026-146204;;"
        "CVE-2026-146203;;"
        "CVE-2026-146202;;"
        "CVE-2026-146201;;"
        "CVE-2026-146200;IV;"
        "CVE-2026-146199;;"
        "CVE-2026-146198;IO;"
        "CVE-2026-146197;;"
        "CVE-2026-146196;;"
        "CVE-2026-146169;;"
        "CVE-2026-146195;;"
        "CVE-2026-146194;;"
        "CVE-2026-146193;;"
        "CVE-2026-146192;;"
        "CVE-2026-146191;;"
        "CVE-2026-146190;;"
        "CVE-2026-146189;;"
        "CVE-2026-146188;;"
        "CVE-2026-146187;NPD, DoS;"
        "CVE-2026-146186;;"
        "CVE-2026-146168;;"
        "CVE-2026-146185;;"
        "CVE-2026-146184;;"
        "CVE-2026-146183;;"
        "CVE-2026-146182;;"
        "CVE-2026-146181;OOPS, DoS;"
        "CVE-2026-146180;UAF;"
        "CVE-2026-146179;;"
        "CVE-2026-146178;;"
        "CVE-2026-146177;;"
        "CVE-2026-146176;;"
        "CVE-2026-146167;IV;"
        "CVE-2026-146126;;"
        "CVE-2026-146135;;"
        "CVE-2026-146134;IV;"
        "CVE-2026-146133;ITD;"
        "CVE-2026-146132;;"
        "CVE-2026-146131;;"
        "CVE-2026-146130;RC, LEAK;"
        "CVE-2026-146165;IV;"
        "CVE-2026-146164;IV;"
        "CVE-2026-146163;UAF;"
        "CVE-2026-146162;;"
        "CVE-2026-146161;;"
        "CVE-2026-146160;IV;"
        "CVE-2026-146159;;"
        "CVE-2026-146158;;"
        "CVE-2026-146157;;"
        "CVE-2026-146156;;"
        "CVE-2026-146129;DF;"
        "CVE-2026-146155;IV;"
        "CVE-2026-146154;;"
        "CVE-2026-146153;;"
        "CVE-2026-146152;;"
        "CVE-2026-146151;;"
        "CVE-2026-146150;;"
        "CVE-2026-146149;;"
        "CVE-2026-146148;;"
        "CVE-2026-146147;;"
        "CVE-2026-146146;;"
        "CVE-2026-146128;;"
        "CVE-2026-146145;;"
        "CVE-2026-146144;IV;"
        "CVE-2026-146143;;"
        "CVE-2026-146142;;"
        "CVE-2026-146141;UAF;"
        "CVE-2026-146140;;"
        "CVE-2026-146139;;"
        "CVE-2026-146138;;"
        "CVE-2026-146137;;"
        "CVE-2026-146136;ICU;"
        "CVE-2026-146127;;"
        "CVE-2026-146086;;"
        "CVE-2026-146095;;"
        "CVE-2026-146094;;"
        "CVE-2026-146093;LEAK;"
        "CVE-2026-146092;;"
        "CVE-2026-146091;;"
        "CVE-2026-146090;;"
        "CVE-2026-146125;;"
        "CVE-2026-146124;;"
        "CVE-2026-146123;;"
        "CVE-2026-146122;IR;"
        "CVE-2026-146121;LEAK;"
        "CVE-2026-146120;;"
        "CVE-2026-146119;;"
        "CVE-2026-146118;;"
        "CVE-2026-146117;;"
        "CVE-2026-146116;ITD;"
        "CVE-2026-146089;IV;"
        "CVE-2026-146115;RC;"
        "CVE-2026-146114;BOR;"
        "CVE-2026-146113;UF;"
        "CVE-2026-146112;UAF;"
        "CVE-2026-146111;;"
        "CVE-2026-146110;;"
        "CVE-2026-146109;NPD, DoS;"
        "CVE-2026-146108;;"
        "CVE-2026-146107;ICU;"
        "CVE-2026-146106;;"
        "CVE-2026-146088;;"
        "CVE-2026-146105;IV;"
        "CVE-2026-146104;NPD, DoS, ICU;"
        "CVE-2026-146103;;"
        "CVE-2026-146102;;"
        "CVE-2026-146101;;"
        "CVE-2026-146100;;"
        "CVE-2026-146099;;"
        "CVE-2026-146098;;"
        "CVE-2026-146097;LEAK;"
        "CVE-2026-146096;DF;"
        "CVE-2026-146087;;"
        "CVE-2026-146046;;"
        "CVE-2026-146055;;"
        "CVE-2026-146054;CRSH, DoS;"
        "CVE-2026-146053;IV;"
        "CVE-2026-146052;;"
        "CVE-2026-146051;;"
        "CVE-2026-146050;;"
        "CVE-2026-146085;;"
        "CVE-2026-146084;;"
        "CVE-2026-146083;;"
        "CVE-2026-146082;;"
        "CVE-2026-146081;DoS, IL;"
        "CVE-2026-146080;;"
        "CVE-2026-146079;IV;"
        "CVE-2026-146078;;"
        "CVE-2026-146077;;"
        "CVE-2026-146076;REFLEAK;"
        "CVE-2026-146049;Ob1;"
        "CVE-2026-146075;;"
        "CVE-2026-146074;;"
        "CVE-2026-146073;;"
        "CVE-2026-146072;;"
        "CVE-2026-146071;;"
        "CVE-2026-146070;;"
        "CVE-2026-146069;RC, IV;"
        "CVE-2026-146068;IV;"
        "CVE-2026-146067;;"
        "CVE-2026-146066;;"
        "CVE-2026-146048;;"
        "CVE-2026-146065;;"
        "CVE-2026-146064;;"
        "CVE-2026-146063;RC;"
        "CVE-2026-146062;UAF;"
        "CVE-2026-146061;;"
        "CVE-2026-146060;;"
        "CVE-2026-146059;;"
        "CVE-2026-146058;H;"
        "CVE-2026-146057;;"
        "CVE-2026-146056;RC, UAF, DoS, DL;"
        "CVE-2026-146047;;"
        "CVE-2026-146005;;"
        "CVE-2026-146014;;"
        "CVE-2026-146013;LEAK;"
        "CVE-2026-146012;;"
        "CVE-2026-146011;;"
        "CVE-2026-146011;;"
        "CVE-2026-146010;;"
        "CVE-2026-146045;IV;"
        "CVE-2026-146009;;"
        "CVE-2026-146044;;"
        "CVE-2026-146043;;"
        "CVE-2026-146042;OF;"
        "CVE-2026-146041;;"
        "CVE-2026-146040;;"
        "CVE-2026-146039;;"
        "CVE-2026-146038;;"
        "CVE-2026-146037;;"
        "CVE-2026-146036;LEAK, UF;"
        "CVE-2026-146035;;"
        "CVE-2026-146008;;"
        "CVE-2026-146034;;"
        "CVE-2026-146033;;"
        "CVE-2026-146032;;"
        "CVE-2026-146031;;"
        "CVE-2026-146030;;"
        "CVE-2026-146029;;"
        "CVE-2026-146028;;"
        "CVE-2026-146027;;"
        "CVE-2026-146026;IV;"
        "CVE-2026-146025;;"
        "CVE-2026-146007;;"
        "CVE-2026-146024;;"
        "CVE-2026-146023;;"
        "CVE-2026-146022;;"
        "CVE-2026-146021;IV;"
        "CVE-2026-146020;;"
        "CVE-2026-146019;;"
        "CVE-2026-146018;;"
        "CVE-2026-146017;;"
        "CVE-2026-146016;OOBR;"
        "CVE-2026-146015;;"
        "CVE-2026-146006;;"
        "CVE-2026-145990;;"
        "CVE-2026-145999;UAF;"
        "CVE-2026-145998;;"
        "CVE-2026-145997;;"
        "CVE-2026-145996;;"
        "CVE-2026-145995;;"
        "CVE-2026-145994;DoS, DL;"
        "CVE-2026-145993;;"
        "CVE-2026-145992;;"
        "CVE-2026-146004;;"
        "CVE-2026-146003;;"
        "CVE-2026-146002;;"
        "CVE-2026-146001;;"
        "CVE-2026-146000;H;"
        "CVE-2026-145991;OOPS, DoS;"
        "CVE-2026-145969;;"
        "CVE-2026-145978;;"
        "CVE-2026-145977;RC;"
        "CVE-2026-145976;RC;"
        "CVE-2026-145975;;"
        "CVE-2026-145974;WARN, DoS;"
        "CVE-2026-145973;;"
        "CVE-2026-145972;;"
        "CVE-2026-145989;;"
        "CVE-2026-145971;;"
        "CVE-2026-145988;;"
        "CVE-2026-145987;;"
        "CVE-2026-145986;;"
        "CVE-2026-145985;RC;"
        "CVE-2026-145984;;"
        "CVE-2026-145983;;"
        "CVE-2026-145982;;"
        "CVE-2026-145981;IV;"
        "CVE-2026-145980;;"
        "CVE-2026-145979;;"
        "CVE-2026-145970;;"
        "CVE-2026-145951;;"
        "CVE-2026-145960;IV;"
        "CVE-2026-145959;;"
        "CVE-2026-145958;WARN, DoS;"
        "CVE-2026-145957;;"
        "CVE-2026-145956;;"
        "CVE-2026-145955;;"
        "CVE-2026-145954;;"
        "CVE-2026-145953;;"
        "CVE-2026-145968;;"
        "CVE-2026-145967;;"
        "CVE-2026-145966;;"
        "CVE-2026-145965;WARN, DoS;"
        "CVE-2026-145964;;"
        "CVE-2026-145963;OF;"
        "CVE-2026-145962;;"
        "CVE-2026-145961;;"
        "CVE-2026-145952;;"
        "CVE-2026-145932;WARN, DoS;"
        "CVE-2026-145941;;"
        "CVE-2026-145940;;"
        "CVE-2026-145939;IV, ITD;"
        "CVE-2026-145938;IV;"
        "CVE-2026-145937;;"
        "CVE-2026-145936;H;"
        "CVE-2026-145935;NPD, DoS, H;"
        "CVE-2026-145934;;"
        "CVE-2026-145950;;"
        "CVE-2026-145949;;"
        "CVE-2026-145948;WARN, DoS, ICU;"
        "CVE-2026-145947;NPD, DoS, DF;"
        "CVE-2026-145946;RC;"
        "CVE-2026-145945;;"
        "CVE-2026-145944;;"
        "CVE-2026-145943;;"
        "CVE-2026-145942;;"
        "CVE-2026-145933;;"
        "CVE-2026-145931;OOBW;"
        "CVE-2026-145929;IV;"

	"CVE-2026-143467;IV;Rejected"
	"CVE-2026-74645;IV;Rejected"
	"CVE-2026-74645;IV;Rejected"
	"CVE-2026-93105;IV;Rejected"
	"CVE-2026-97951;H, IV;Rejected"
	"CVE-2026-98231;IV;Rejected"
	"CVE-2026-98828;IV;Rejected"
	"CVE-2026-98890;IV;Rejected"
	"CVE-2026-98980;IV;Rejected"

	"CVE-2026-145928;;"
	"CVE-2026-145927;;"
	"CVE-2026-145926;;"
	"CVE-2026-145925;;"
	"CVE-2026-145923;;"
	"CVE-2026-145924;IV;"

	"CVE-2026-145906;IV;"
	"CVE-2026-145915;;"
	"CVE-2026-145914;RC;"
	"CVE-2026-145913;;"
	"CVE-2026-145912;;"
	"CVE-2026-145911;;"
	"CVE-2026-145910;;"
	"CVE-2026-145909;;"
	"CVE-2026-145908;;"
	"CVE-2026-145922;RC;"
	"CVE-2026-145921;RC;"
	"CVE-2026-145920;;"
	"CVE-2026-145919;;"
	"CVE-2026-145918;;"
	"CVE-2026-145917;;"
	"CVE-2026-145916;;"
	"CVE-2026-145907;;"
	"CVE-2026-143765;;"
	"CVE-2026-143774;UAF;"
	"CVE-2026-143773;;"
	"CVE-2026-143772;;"
	"CVE-2026-143771;IV;"
	"CVE-2026-143770;;"
	"CVE-2026-143769;;"
	"CVE-2026-145905;;"
	"CVE-2026-145904;ITD;"
	"CVE-2026-145903;;"
	"CVE-2026-145902;;"
	"CVE-2026-143768;UAF;"
	"CVE-2026-145901;LEAK;"
	"CVE-2026-145900;;"
	"CVE-2026-145899;;"
	"CVE-2026-145898;;"
	"CVE-2026-145897;;"
	"CVE-2026-145896;;"
	"CVE-2026-143788;LEAK;"
	"CVE-2026-143787;;"
	"CVE-2026-143786;RC;"
	"CVE-2026-143785;;"
	"CVE-2026-143767;;"
	"CVE-2026-143784;;"
	"CVE-2026-143783;;"
	"CVE-2026-143782;;"
	"CVE-2026-143781;BO;"
	"CVE-2026-143780;;"
	"CVE-2026-143779;;"
	"CVE-2026-143778;;"
	"CVE-2026-143777;;"
	"CVE-2026-143776;;"
	"CVE-2026-143775;UAF, IV;"
	"CVE-2026-143766;;"
	"CVE-2026-143732;;"
	"CVE-2026-143741;OOBW;"
	"CVE-2026-143740;;"
	"CVE-2026-143739;;"
	"CVE-2026-143738;;"
	"CVE-2026-143737;;"
	"CVE-2026-143736;;"
	"CVE-2026-143764;;"
	"CVE-2026-143763;UAF;"
	"CVE-2026-143762;;"
	"CVE-2026-143735;LEAK;"
	"CVE-2026-143761;;"
	"CVE-2026-143760;;"
	"CVE-2026-143759;OF, IV;"
	"CVE-2026-143758;;"
	"CVE-2026-143757;;"
	"CVE-2026-143756;;"
	"CVE-2026-143755;;"
	"CVE-2026-143754;;"
	"CVE-2026-143753;;"
	"CVE-2026-143752;;"
	"CVE-2026-143734;;"
	"CVE-2026-143751;;"
	"CVE-2026-143750;LEAK;"
	"CVE-2026-143749;LEAK;"
	"CVE-2026-143748;;"
	"CVE-2026-143747;;"
	"CVE-2026-143746;DoS, DL;"
	"CVE-2026-143745;;"
	"CVE-2026-143744;;"
	"CVE-2026-143743;;"
	"CVE-2026-143742;;"
	"CVE-2026-143733;;"
	"CVE-2026-143698;NPD, DoS;"
	"CVE-2026-143707;NPD, DoS;"
	"CVE-2026-143706;;"
	"CVE-2026-143705;;"
	"CVE-2026-143704;;"
	"CVE-2026-143703;;"
	"CVE-2026-143702;;"
	"CVE-2026-143731;;"
	"CVE-2026-143730;;"
	"CVE-2026-143729;RC;"
	"CVE-2026-143728;RC;"
	"CVE-2026-143701;;"
	"CVE-2026-143727;OOBW;"
	"CVE-2026-143726;;"
	"CVE-2026-143725;;"
	"CVE-2026-143724;;"
	"CVE-2026-143723;;"
	"CVE-2026-143722;RC;"
	"CVE-2026-143721;RC, UAF;"
	"CVE-2026-143720;;"
	"CVE-2026-143719;;"
	"CVE-2026-143718;;"
	"CVE-2026-143700;;"
	"CVE-2026-143717;;"
	"CVE-2026-143716;;"
	"CVE-2026-143715;;"
	"CVE-2026-143714;;"
	"CVE-2026-143713;;"
	"CVE-2026-143712;;"
	"CVE-2026-143711;;"
	"CVE-2026-143710;;"
	"CVE-2026-143709;;"
	"CVE-2026-143708;;"
	"CVE-2026-143699;;"
	"CVE-2026-143664;;"
	"CVE-2026-143673;;"
	"CVE-2026-143672;;"
	"CVE-2026-143671;;"
	"CVE-2026-143670;;"
	"CVE-2026-143669;IV;"
	"CVE-2026-143668;;"
	"CVE-2026-143697;;"
	"CVE-2026-143696;;"
	"CVE-2026-143695;;"
	"CVE-2026-143694;;"
	"CVE-2026-143667;;"
	"CVE-2026-143693;;"
	"CVE-2026-143692;;"
	"CVE-2026-143691;;"
	"CVE-2026-143690;;"
	"CVE-2026-143689;;"
	"CVE-2026-143688;;"
	"CVE-2026-143687;;"
	"CVE-2026-143686;;"
	"CVE-2026-143685;;"
	"CVE-2026-143684;;"
	"CVE-2026-143666;LEAK;"
	"CVE-2026-143683;;"
	"CVE-2026-143682;;"
	"CVE-2026-143681;;"
	"CVE-2026-143680;;"
	"CVE-2026-143679;;"
	"CVE-2026-143678;;"
	"CVE-2026-143677;;"
	"CVE-2026-143676;;"
	"CVE-2026-143675;HO;"
	"CVE-2026-143674;;"
	"CVE-2026-143665;IV;"
	"CVE-2026-143630;ToCToU;"
	"CVE-2026-143639;;"
	"CVE-2026-143638;;"
	"CVE-2026-143637;NPD, DoS, IV;"
	"CVE-2026-143636;;"
	"CVE-2026-143635;;"
	"CVE-2026-143634;;"
	"CVE-2026-143663;;"
	"CVE-2026-143662;;"
	"CVE-2026-143661;;"
	"CVE-2026-143660;;"
	"CVE-2026-143633;IV;"
	"CVE-2026-143659;;"
	"CVE-2026-143658;IV;"
	"CVE-2026-143657;;"
	"CVE-2026-143656;;"
	"CVE-2026-143655;IV;"
	"CVE-2026-143654;;"
	"CVE-2026-143653;;"
	"CVE-2026-143652;;"
	"CVE-2026-143651;;"
	"CVE-2026-143650;;"
	"CVE-2026-143632;IV;"
	"CVE-2026-143649;;"
	"CVE-2026-143648;;"
	"CVE-2026-143647;;"
	"CVE-2026-143646;;"
	"CVE-2026-143645;RC;"
	"CVE-2026-143644;IV;"
	"CVE-2026-143643;;"
	"CVE-2026-143642;Ob1;"
	"CVE-2026-143641;;"
	"CVE-2026-143640;;"
	"CVE-2026-143631;IV;"
	"CVE-2026-143597;;"
	"CVE-2026-143606;IV;"
	"CVE-2026-143605;;"
	"CVE-2026-143604;UAF;"
	"CVE-2026-143603;;"
	"CVE-2026-143602;;"
	"CVE-2026-143601;;"
	"CVE-2026-143629;;"
	"CVE-2026-143628;;"
	"CVE-2026-143627;;"
	"CVE-2026-143600;IV;"
	"CVE-2026-143626;;"
	"CVE-2026-143625;IV;"
	"CVE-2026-143624;IV;"
	"CVE-2026-143624;IV;"
	"CVE-2026-143623;;"
	"CVE-2026-143622;OF;"
	"CVE-2026-143621;;"
	"CVE-2026-143620;;"
	"CVE-2026-143619;RC;"
	"CVE-2026-143618;;"
	"CVE-2026-143617;;"
	"CVE-2026-143599;;"
	"CVE-2026-143616;;"
	"CVE-2026-143615;;"
	"CVE-2026-143614;;"
	"CVE-2026-143613;;"
	"CVE-2026-143612;;"
	"CVE-2026-143611;;"
	"CVE-2026-143610;IV;"
	"CVE-2026-143609;;"
	"CVE-2026-143608;;"
	"CVE-2026-143607;;"
	"CVE-2026-143598;;"
	"CVE-2026-143563;;"
	"CVE-2026-143572;;"
	"CVE-2026-143571;;"
	"CVE-2026-143570;ICU;"
	"CVE-2026-143569;;"
	"CVE-2026-143568;;"
	"CVE-2026-143567;;"
	"CVE-2026-143596;;"
	"CVE-2026-143595;;"
	"CVE-2026-143594;OF;"
	"CVE-2026-143593;;"
	"CVE-2026-143566;;"
	"CVE-2026-143592;;"
	"CVE-2026-143591;;"
	"CVE-2026-143590;LEAK;"
	"CVE-2026-143589;ML, DoS;"
	"CVE-2026-143588;;"
	"CVE-2026-143587;;"
	"CVE-2026-143586;;"
	"CVE-2026-143585;IV;"
	"CVE-2026-143584;ICU;"
	"CVE-2026-143583;INFOLEAK, ID;"
	"CVE-2026-143565;REFCNT;"
	"CVE-2026-143582;IV;"
	"CVE-2026-143581;NPD, DoS;"
	"CVE-2026-143580;;"
	"CVE-2026-143579;;"
	"CVE-2026-143578;;"
	"CVE-2026-143577;IV;"
	"CVE-2026-143576;;"
	"CVE-2026-143575;IV;"
	"CVE-2026-143574;RC;"
	"CVE-2026-143573;;"
	"CVE-2026-143564;;"
	"CVE-2026-143530;;"
	"CVE-2026-143539;RC, MC;"
	"CVE-2026-143538;;"
	"CVE-2026-143537;;"
	"CVE-2026-143536;;"
	"CVE-2026-143535;;"
	"CVE-2026-143534;;"
	"CVE-2026-143562;;"
	"CVE-2026-143561;;"
	"CVE-2026-143560;;"
	"CVE-2026-143533;IV;"
	"CVE-2026-143559;;"
	"CVE-2026-143558;;"
	"CVE-2026-143557;;"
	"CVE-2026-143556;;"
	"CVE-2026-143555;;"
	"CVE-2026-143554;UAF;"
	"CVE-2026-143553;;"
	"CVE-2026-143552;IV;"
	"CVE-2026-143551;;"
	"CVE-2026-143550;;"
	"CVE-2026-143549;RC;"
	"CVE-2026-143548;;"
	"CVE-2026-143547;LEAK;"
	"CVE-2026-143546;;"
	"CVE-2026-143545;RC;"
	"CVE-2026-143544;;"
	"CVE-2026-143543;;"
	"CVE-2026-143542;IV;"
	"CVE-2026-143541;;"
	"CVE-2026-143540;;"
	"CVE-2026-143531;;"
	"CVE-2026-143498;;"
	"CVE-2026-143507;;"
	"CVE-2026-143506;;"
	"CVE-2026-143505;;"
	"CVE-2026-143504;;"
	"CVE-2026-143503;;"
	"CVE-2026-143502;;"
	"CVE-2026-143529;UAF;"
	"CVE-2026-143528;;"
	"CVE-2026-143501;;"
	"CVE-2026-143527;;"
	"CVE-2026-143526;;"
	"CVE-2026-143525;LEAK;"
	"CVE-2026-143524;;"
	"CVE-2026-143523;;"
	"CVE-2026-143522;OF;"
	"CVE-2026-143521;;"
	"CVE-2026-143520;;"
	"CVE-2026-143519;IV;"
	"CVE-2026-143518;;"
	"CVE-2026-143500;;"
	"CVE-2026-143517;ITD;"
	"CVE-2026-143516;IV;"
	"CVE-2026-143515;;"
	"CVE-2026-143514;;"
	"CVE-2026-143513;;"
	"CVE-2026-143512;;"
	"CVE-2026-143511;OF;"
	"CVE-2026-143510;;"
	"CVE-2026-143509;NPD, DoS;"
	"CVE-2026-143508;NPD, DoS;"
	"CVE-2026-143499;;"
	"CVE-2026-143469;;"
	"CVE-2026-143478;;"
	"CVE-2026-143477;OOB;"
	"CVE-2026-143476;;"
	"CVE-2026-143475;UAF;"
	"CVE-2026-143474;;"
	"CVE-2026-143473;;"
	"CVE-2026-143472;;"
	"CVE-2026-143497;;"
	"CVE-2026-143496;;"
	"CVE-2026-143495;RC;"
	"CVE-2026-143494;RC;"
	"CVE-2026-143493;RC;"
	"CVE-2026-143492;;"
	"CVE-2026-143491;;"
	"CVE-2026-143490;IV;"
	"CVE-2026-143489;RC;"
	"CVE-2026-143471;;"
	"CVE-2026-143488;;"
	"CVE-2026-143487;;"
	"CVE-2026-143486;;"
	"CVE-2026-143485;DoS, DL;"
	"CVE-2026-143484;;"
	"CVE-2026-143483;;"
	"CVE-2026-143482;;"
	"CVE-2026-143481;CRSH, DoS;"
	"CVE-2026-143480;BO;"
	"CVE-2026-143479;;"
	"CVE-2026-143470;SO;"
	"CVE-2026-143468;;"
	"CVE-2026-143467;;"

	"CVE-2026-143431;WARN, DoS;"
	"CVE-2026-143440;IV;"
	"CVE-2026-143439;;"
	"CVE-2026-143438;;"
	"CVE-2026-143437;IV;"
	"CVE-2026-143436;UAF;"
	"CVE-2026-143435;;"
	"CVE-2026-143465;;"
	"CVE-2026-143464;;"
	"CVE-2026-143463;;"
	"CVE-2026-143462;;"
	"CVE-2026-143461;LEAK;"
	"CVE-2026-143434;IV;"
	"CVE-2026-143460;;"
	"CVE-2026-143459;IV;"
	"CVE-2026-143458;IV;"
	"CVE-2026-143457;NPD, DoS;"
	"CVE-2026-143456;OOBR;"
	"CVE-2026-143455;NPD, DoS;"
	"CVE-2026-143454;;"
	"CVE-2026-143453;OOB, IBC, Ob1;"
	"CVE-2026-143452;NPD, DoS;"
	"CVE-2026-143451;IV;"
	"CVE-2026-143433;;"
	"CVE-2026-143450;OOBA;"
	"CVE-2026-143449;;"
	"CVE-2026-143448;IV;"
	"CVE-2026-143447;;"
	"CVE-2026-143446;;"
	"CVE-2026-143445;;"
	"CVE-2026-143444;IV;"
	"CVE-2026-143443;OOB, IBC;"
	"CVE-2026-143442;;"
	"CVE-2026-143441;;"
	"CVE-2026-143432;;"
	"CVE-2026-143423;;"
	"CVE-2026-143430;;"
	"CVE-2026-143429;;"
	"CVE-2026-143428;;"
	"CVE-2026-143427;;"
	"CVE-2026-143426;IV;"
	"CVE-2026-143425;;"
	"CVE-2026-143424;;"
	"CVE-2026-143412;;"
	"CVE-2026-143421;RC, Ob1;"
	"CVE-2026-143420;IV;"
	"CVE-2026-143419;ICU;"
	"CVE-2026-143418;ICU;"
	"CVE-2026-143417;;"
	"CVE-2026-143416;;"
	"CVE-2026-143415;CRSH, DoS;"
	"CVE-2026-143414;;"
	"CVE-2026-143422;;"
	"CVE-2026-143413;NPD, DoS;"
	"CVE-2026-143402;;"
	"CVE-2026-143411;IV;"
	"CVE-2026-143410;;"
	"CVE-2026-143409;;"
	"CVE-2026-143408;;"
	"CVE-2026-143407;;"
	"CVE-2026-143406;DbZ, DoS;"
	"CVE-2026-143405;;"
	"CVE-2026-143404;NPD, DoS;"
	"CVE-2026-143403;;"
	"CVE-2026-143295;IV;Rejected"

	"CVE-2026-143373;IV;"
	"CVE-2026-143382;;"
	"CVE-2026-143381;RC;"
	"CVE-2026-143380;;"
	"CVE-2026-143379;H;"
	"CVE-2026-143378;DF;"
	"CVE-2026-143377;;"
	"CVE-2026-143376;;"
	"CVE-2026-143401;IV;"
	"CVE-2026-143400;;"
	"CVE-2026-143399;IV;"
	"CVE-2026-143398;;"
	"CVE-2026-143397;;"
	"CVE-2026-143396;UAF, ICU;"
	"CVE-2026-143395;UAF;"
	"CVE-2026-143394;UM, ID;"
	"CVE-2026-143393;UAF;"
	"CVE-2026-143375;;"
	"CVE-2026-143392;LEAK;"
	"CVE-2026-143391;;"
	"CVE-2026-143390;;"
	"CVE-2026-143389;;"
	"CVE-2026-143388;;"
	"CVE-2026-143387;ICU;"
	"CVE-2026-143386;;"
	"CVE-2026-143385;;"
	"CVE-2026-143384;;"
	"CVE-2026-143383;;"
	"CVE-2026-143374;;"
	"CVE-2026-143329;DoS, IL;"
	"CVE-2026-143338;;"
	"CVE-2026-143337;;"
	"CVE-2026-143336;;"
	"CVE-2026-143335;IV;"
	"CVE-2026-143334;;"
	"CVE-2026-143372;IV;"
	"CVE-2026-143371;DF;"
	"CVE-2026-143370;;"
	"CVE-2026-143369;DF;"
	"CVE-2026-143333;;"
	"CVE-2026-143368;IR, IV;"
	"CVE-2026-143367;;"
	"CVE-2026-143366;;"
	"CVE-2026-143365;RC;"
	"CVE-2026-143364;RC;"
	"CVE-2026-143363;;"
	"CVE-2026-143362;;"
	"CVE-2026-143361;;"
	"CVE-2026-143360;;"
	"CVE-2026-143359;IV;"
	"CVE-2026-143332;DF;"
	"CVE-2026-143358;;"
	"CVE-2026-143357;;"
	"CVE-2026-143356;;"
	"CVE-2026-143355;;"
	"CVE-2026-143354;;"
	"CVE-2026-143353;;"
	"CVE-2026-143352;;"
	"CVE-2026-143351;;"
	"CVE-2026-143350;;"
	"CVE-2026-143349;RC;"
	"CVE-2026-143331;IV;"
	"CVE-2026-143348;UAF;"
	"CVE-2026-143347;;"
	"CVE-2026-143346;;"
	"CVE-2026-143345;;"
	"CVE-2026-143344;;"
	"CVE-2026-143343;;"
	"CVE-2026-143342;;"
	"CVE-2026-143341;;"
	"CVE-2026-143340;;"
	"CVE-2026-143339;;"
	"CVE-2026-143330;;"
	"CVE-2026-143285;;"
	"CVE-2026-143294;IV;"
	"CVE-2026-143293;;"
	"CVE-2026-143292;ITD;"
	"CVE-2026-143291;;"
	"CVE-2026-143290;;"
	"CVE-2026-143328;;"
	"CVE-2026-143327;;"
	"CVE-2026-143326;;"
	"CVE-2026-143325;UAF;"
	"CVE-2026-143289;;"
	"CVE-2026-143324;;"
	"CVE-2026-143323;IV;"
	"CVE-2026-143322;;"
	"CVE-2026-143321;;"
	"CVE-2026-143320;;"
	"CVE-2026-143319;;"
	"CVE-2026-143318;;"
	"CVE-2026-143317;;"
	"CVE-2026-143316;;"
	"CVE-2026-143315;;"
	"CVE-2026-143288;;"
	"CVE-2026-143314;;"
	"CVE-2026-143313;;"
	"CVE-2026-143312;;"
	"CVE-2026-143311;;"
	"CVE-2026-143310;;"
	"CVE-2026-143309;;"
	"CVE-2026-143308;IV;"
	"CVE-2026-143307;IV;"
	"CVE-2026-143306;;"
	"CVE-2026-143305;;"
	"CVE-2026-143287;;"
	"CVE-2026-143304;;"
	"CVE-2026-143303;;"
	"CVE-2026-143302;;"
	"CVE-2026-143301;LEAK;"
	"CVE-2026-143300;IV;"
	"CVE-2026-143299;;"
	"CVE-2026-143298;REFLEAK;"
	"CVE-2026-143297;ITD;"
	"CVE-2026-143296;;"
	"CVE-2026-143295;IV;"
	"CVE-2026-143286;;"
	"CVE-2026-143240;;"
	"CVE-2026-143249;ITD;"
	"CVE-2026-143248;;"
	"CVE-2026-143247;;"
	"CVE-2026-143246;LEAK;"
	"CVE-2026-143245;;"
	"CVE-2026-143284;;"
	"CVE-2026-143283;;"
	"CVE-2026-143282;;"
	"CVE-2026-143281;;"
	"CVE-2026-143280;;"
	"CVE-2026-143244;;"
	"CVE-2026-143279;;"
	"CVE-2026-143278;;"
	"CVE-2026-143277;;"
	"CVE-2026-143276;;"
	"CVE-2026-143275;ML, DoS;"
	"CVE-2026-143274;;"
	"CVE-2026-143273;;"
	"CVE-2026-143272;;"
	"CVE-2026-143271;;"
	"CVE-2026-143270;;"
	"CVE-2026-143243;;"
	"CVE-2026-143269;;"
	"CVE-2026-143268;;"
	"CVE-2026-143267;WARN, DoS;"
	"CVE-2026-143266;;"
	"CVE-2026-143265;OOBR;"
	"CVE-2026-143264;LEAK;"
	"CVE-2026-143263;;"
	"CVE-2026-143262;RC;"
	"CVE-2026-143261;;"
	"CVE-2026-143260;LEAK;"
	"CVE-2026-143242;UAF;"
	"CVE-2026-143259;;"
	"CVE-2026-143258;DF;"
	"CVE-2026-143257;;"
	"CVE-2026-143256;RC;"
	"CVE-2026-143255;;"
	"CVE-2026-143254;;"
	"CVE-2026-143253;;"
	"CVE-2026-143252;;"
	"CVE-2026-143251;;"
	"CVE-2026-143250;;"
	"CVE-2026-143241;;"
	"CVE-2026-143195;;"
	"CVE-2026-143203;;"
	"CVE-2026-143202;;"
	"CVE-2026-143201;;"
	"CVE-2026-143200;;"
	"CVE-2026-143239;;"
	"CVE-2026-143238;;"
	"CVE-2026-143237;;"
	"CVE-2026-143236;;"
	"CVE-2026-143235;;"
	"CVE-2026-143199;;"
	"CVE-2026-143234;;"
	"CVE-2026-143233;;"
	"CVE-2026-143232;;"
	"CVE-2026-143231;LEAK;"
	"CVE-2026-143230;;"
	"CVE-2026-143229;;"
	"CVE-2026-143228;;"
	"CVE-2026-143227;;"
	"CVE-2026-143226;;"
	"CVE-2026-143225;;"
	"CVE-2026-143198;;"
	"CVE-2026-143224;ITD;"
	"CVE-2026-143223;;"
	"CVE-2026-143222;;"
	"CVE-2026-143221;LEAK;"
	"CVE-2026-143220;;"
	"CVE-2026-143219;;"
	"CVE-2026-143218;;"
	"CVE-2026-143217;;"
	"CVE-2026-143216;;"
	"CVE-2026-143215;;"
	"CVE-2026-143197;;"
	"CVE-2026-143214;;"
	"CVE-2026-143213;ITD;"
	"CVE-2026-143212;;"
	"CVE-2026-143211;LEAK;"
	"CVE-2026-143211;LEAK;"
	"CVE-2026-143210;;"
	"CVE-2026-143209;RC;"
	"CVE-2026-143208;;"
	"CVE-2026-143207;;"
	"CVE-2026-143206;;"
	"CVE-2026-143205;;"
	"CVE-2026-143196;;"
	"CVE-2026-143151;;"
	"CVE-2026-143160;RC;"
	"CVE-2026-143159;;"
	"CVE-2026-143158;;"
	"CVE-2026-143157;ICU;"
	"CVE-2026-143156;;"
	"CVE-2026-143194;IV;"
	"CVE-2026-143193;;"
	"CVE-2026-143192;;"
	"CVE-2026-143191;;"
	"CVE-2026-143155;UAF;"
	"CVE-2026-143190;UF;"
	"CVE-2026-143189;;"
	"CVE-2026-143188;;"
	"CVE-2026-143187;;"
	"CVE-2026-143186;;"
	"CVE-2026-143185;;"
	"CVE-2026-143184;;"
	"CVE-2026-143183;IV;"
	"CVE-2026-143182;;"
	"CVE-2026-143181;;"
	"CVE-2026-143154;;"
	"CVE-2026-143180;;"
	"CVE-2026-143179;;"
	"CVE-2026-143178;;"
	"CVE-2026-143177;;"
	"CVE-2026-143176;;"
	"CVE-2026-143175;;"
	"CVE-2026-143174;;"
	"CVE-2026-143173;;"
	"CVE-2026-143172;;"
	"CVE-2026-143171;;"
	"CVE-2026-143153;RC;"
	"CVE-2026-143170;;"
	"CVE-2026-143169;;"
	"CVE-2026-143168;;"
	"CVE-2026-143167;;"
	"CVE-2026-143166;LEAK;"
	"CVE-2026-143165;BOR;"
	"CVE-2026-143164;IV;"
	"CVE-2026-143163;;"
	"CVE-2026-143162;;"
	"CVE-2026-143161;;"
	"CVE-2026-143152;;"
	"CVE-2026-143106;;"
	"CVE-2026-143115;;"
	"CVE-2026-143114;;"
	"CVE-2026-143113;IV;"
	"CVE-2026-143112;UAF;"
	"CVE-2026-143111;IV;"
	"CVE-2026-143150;UAF;"
	"CVE-2026-143149;IV;"
	"CVE-2026-143148;IV;"
	"CVE-2026-143147;;"
	"CVE-2026-143146;OOBA;"
	"CVE-2026-143110;;"
	"CVE-2026-143145;;"
	"CVE-2026-143144;IV;"
	"CVE-2026-143143;;"
	"CVE-2026-143142;ITD;"
	"CVE-2026-143141;;"
	"CVE-2026-143140;;"
	"CVE-2026-143139;;"
	"CVE-2026-143138;;"
	"CVE-2026-143137;;"
	"CVE-2026-143136;IV;"
	"CVE-2026-143109;;"
	"CVE-2026-143135;;"
	"CVE-2026-143134;;"
	"CVE-2026-143133;;"
	"CVE-2026-143132;H;"
	"CVE-2026-143131;IV;"
	"CVE-2026-143130;;"
	"CVE-2026-143129;;"
	"CVE-2026-143128;;"
	"CVE-2026-143127;;"
	"CVE-2026-143126;;"
	"CVE-2026-143108;;"
	"CVE-2026-143125;;"
	"CVE-2026-143124;;"
	"CVE-2026-143123;;"
	"CVE-2026-143122;;"
	"CVE-2026-143121;UAF;"
	"CVE-2026-143120;UAF;"
	"CVE-2026-143119;UAF;"
	"CVE-2026-143118;;"
	"CVE-2026-143117;;"
	"CVE-2026-143116;;"
	"CVE-2026-143107;;"
	"CVE-2026-143062;;"
	"CVE-2026-143071;IV;Rejected"
	"CVE-2026-143070;;"
	"CVE-2026-143069;UAF;"
	"CVE-2026-143068;;"
	"CVE-2026-143067;;"
	"CVE-2026-143105;;"
	"CVE-2026-143104;;"
	"CVE-2026-143103;;"
	"CVE-2026-143102;;"
	"CVE-2026-143066;;"
	"CVE-2026-143101;;"
	"CVE-2026-143100;;"
	"CVE-2026-143099;;"
	"CVE-2026-143098;;"
	"CVE-2026-143097;DoS, DL;"
	"CVE-2026-143096;;"
	"CVE-2026-143095;;"
	"CVE-2026-143094;;"
	"CVE-2026-143093;;"
	"CVE-2026-143092;DoS, DL;"
	"CVE-2026-143065;;"
	"CVE-2026-143091;DF;"
	"CVE-2026-143090;;"
	"CVE-2026-143089;;"
	"CVE-2026-143088;;"
	"CVE-2026-143087;IV;"
	"CVE-2026-143086;;"
	"CVE-2026-143085;;"
	"CVE-2026-143084;;"
	"CVE-2026-143083;;"
	"CVE-2026-143082;;"
	"CVE-2026-143064;IV;"
	"CVE-2026-143081;;"
	"CVE-2026-143080;;"
	"CVE-2026-143079;LEAK;"
	"CVE-2026-143078;ML, DoS;"
	"CVE-2026-143077;;"
	"CVE-2026-143076;;"
	"CVE-2026-143075;OOBW;"
	"CVE-2026-143074;;"
	"CVE-2026-143073;;"
	"CVE-2026-143072;IV;"
	"CVE-2026-143063;UAF;"
	"CVE-2026-143018;;"
	"CVE-2026-143027;IV;"
	"CVE-2026-143026;BO;"
	"CVE-2026-143025;;"
	"CVE-2026-143024;;"
	"CVE-2026-143023;;"
	"CVE-2026-143061;;"
	"CVE-2026-143060;;"
	"CVE-2026-143059;;"
	"CVE-2026-143058;UAF;"
	"CVE-2026-143022;LEAK;"
	"CVE-2026-143057;RC;"
	"CVE-2026-143056;UAF;"
	"CVE-2026-143055;UAF, LEAK;"
	"CVE-2026-143054;;"
	"CVE-2026-143053;;"
	"CVE-2026-143052;;"
	"CVE-2026-143051;LEAK;"
	"CVE-2026-143050;IV;"
	"CVE-2026-143049;;"
	"CVE-2026-143048;;"
	"CVE-2026-143021;;"
	"CVE-2026-143047;;"
	"CVE-2026-143046;;"
	"CVE-2026-143045;;"
	"CVE-2026-143044;OOBW;"
	"CVE-2026-143043;OOBR;"
	"CVE-2026-143042;;"
	"CVE-2026-143041;;"
	"CVE-2026-143040;;"
	"CVE-2026-143039;;"
	"CVE-2026-143038;;"
	"CVE-2026-143020;;"
	"CVE-2026-143037;;"
	"CVE-2026-143036;;"
	"CVE-2026-143035;IV;"
	"CVE-2026-143034;;"
	"CVE-2026-143033;;"
	"CVE-2026-143032;;"
	"CVE-2026-143031;;"
	"CVE-2026-143030;;"
	"CVE-2026-143029;DoS, IL;"
	"CVE-2026-143028;UAF;"
	"CVE-2026-143019;;"
	"CVE-2026-142973;;"
	"CVE-2026-142982;IV;"
	"CVE-2026-142981;;"
	"CVE-2026-142980;;"
	"CVE-2026-142979;;"
	"CVE-2026-142978;;"
	"CVE-2026-143017;;"
	"CVE-2026-143016;NPD, DoS;"
	"CVE-2026-143015;IV;"
	"CVE-2026-143014;;"
	"CVE-2026-143013;;"
	"CVE-2026-142977;;"
	"CVE-2026-143012;;"
	"CVE-2026-143011;UAF;"
	"CVE-2026-143010;RC, DC;"
	"CVE-2026-143010;RC, DC;"
	"CVE-2026-143009;;"
	"CVE-2026-143008;;"
	"CVE-2026-143007;;"
	"CVE-2026-143006;DbZ, DoS;"
	"CVE-2026-143005;;"
	"CVE-2026-143004;;"
	"CVE-2026-143003;ML, DoS;"
	"CVE-2026-142976;;"
	"CVE-2026-143002;;"
	"CVE-2026-143001;;"
	"CVE-2026-143000;;"
	"CVE-2026-142999;;"
	"CVE-2026-142998;;"
	"CVE-2026-142997;;"
	"CVE-2026-142996;LEAK;"
	"CVE-2026-142995;;"
	"CVE-2026-142994;;"
	"CVE-2026-142993;DoS, DL;"
	"CVE-2026-142975;;"
	"CVE-2026-142992;ITD;"
	"CVE-2026-142991;CRSH, DoS;"
	"CVE-2026-142990;DbZ, DoS;"
	"CVE-2026-142989;;"
	"CVE-2026-142988;;"
	"CVE-2026-142987;UAF;"
	"CVE-2026-142986;RC, UAF;"
	"CVE-2026-142985;NPD, DoS;"
	"CVE-2026-142984;;"
	"CVE-2026-142983;;"
	"CVE-2026-142974;;"
	"CVE-2026-142949;NPD, DoS;"
	"CVE-2026-142958;;"
	"CVE-2026-142957;;"
	"CVE-2026-142956;;"
	"CVE-2026-142955;;"
	"CVE-2026-142954;;"
	"CVE-2026-142953;IV;"
	"CVE-2026-142952;;"
	"CVE-2026-142972;;"
	"CVE-2026-142971;IV;"
	"CVE-2026-142970;IV;"
	"CVE-2026-142969;NPD, DoS, H;"
	"CVE-2026-142951;KP, DoS;"
	"CVE-2026-142968;NPD, DoS;"
	"CVE-2026-142967;UAF;"
	"CVE-2026-142966;NPD, DoS;"
	"CVE-2026-142965;;"
	"CVE-2026-142964;UAF;"
	"CVE-2026-142963;UAF;"
	"CVE-2026-142962;IV;"
	"CVE-2026-142961;;"
	"CVE-2026-142960;IV;"
	"CVE-2026-142959;DbZ, DoS;"
	"CVE-2026-142950;DoS, DL;"
	"CVE-2026-142948;;"
	"CVE-2026-142925;;"
	"CVE-2026-142934;;"
	"CVE-2026-142933;;"
	"CVE-2026-142932;UAF;"
	"CVE-2026-142931;WARN, DoS;"
	"CVE-2026-142930;;"
	"CVE-2026-142929;NPD, DoS;"
	"CVE-2026-142928;IV;"
	"CVE-2026-142947;;"
	"CVE-2026-142946;;"
	"CVE-2026-142945;;"
	"CVE-2026-142927;;"
	"CVE-2026-142944;;"
	"CVE-2026-142943;;"
	"CVE-2026-142942;;"
	"CVE-2026-142941;DoS, DL;"
	"CVE-2026-142940;;"
	"CVE-2026-142939;;"
	"CVE-2026-142938;OF;"
	"CVE-2026-142937;;"
	"CVE-2026-142936;;"
	"CVE-2026-142935;;"
	"CVE-2026-142926;;"
	"CVE-2026-142888;;"
	"CVE-2026-142897;UAF;"
	"CVE-2026-142896;;"
	"CVE-2026-142895;CRSH, DoS;"
	"CVE-2026-142894;;"
	"CVE-2026-142893;OOBW;"
	"CVE-2026-142892;DoS, DL;"
	"CVE-2026-142924;UAF;"
	"CVE-2026-142923;;"
	"CVE-2026-142922;;"
	"CVE-2026-142921;;"
	"CVE-2026-142920;;"
	"CVE-2026-142919;;"
	"CVE-2026-142918;UAF;"
	"CVE-2026-142891;;"
	"CVE-2026-142917;;"
	"CVE-2026-142916;;"
	"CVE-2026-142915;;"
	"CVE-2026-142914;;"
	"CVE-2026-142913;RC;"
	"CVE-2026-142912;;"
	"CVE-2026-142911;;"
	"CVE-2026-142910;;"
	"CVE-2026-142909;;"
	"CVE-2026-142908;;"
	"CVE-2026-142890;;"
	"CVE-2026-142907;;"
	"CVE-2026-142906;IV;"
	"CVE-2026-142905;;"
	"CVE-2026-142904;;"
	"CVE-2026-142903;;"
	"CVE-2026-142902;ITD;"
	"CVE-2026-142901;;"
	"CVE-2026-142900;NPD, DoS;"
	"CVE-2026-142899;IV;"
	"CVE-2026-142898;OOPS, DoS;"
	"CVE-2026-142889;;"
	"CVE-2026-142869;;"
	"CVE-2026-142878;;"
	"CVE-2026-142877;;"
	"CVE-2026-142876;;"
	"CVE-2026-142875;;"
	"CVE-2026-142874;;"
	"CVE-2026-142873;;"
	"CVE-2026-142872;;"
	"CVE-2026-142871;WARN, DoS;"
	"CVE-2026-142887;;"
	"CVE-2026-142886;LEAK;"
	"CVE-2026-142885;;"
	"CVE-2026-142884;;"
	"CVE-2026-142883;;"
	"CVE-2026-142882;;"
	"CVE-2026-142881;OOBW;"
	"CVE-2026-142880;;"
	"CVE-2026-142879;;"
	"CVE-2026-142870;IV;"
	"CVE-2026-142848;;"
	"CVE-2026-142857;ICU;"
	"CVE-2026-142856;DbZ, DoS;"
	"CVE-2026-142855;;"
	"CVE-2026-142854;IV;"
	"CVE-2026-142853;;"
	"CVE-2026-142852;;"
	"CVE-2026-142851;;"
	"CVE-2026-142868;;"
	"CVE-2026-142850;IV;"
	"CVE-2026-142867;NPD, DoS;"
	"CVE-2026-142866;NPD, DoS;"
	"CVE-2026-142865;CRSH, DoS;"
	"CVE-2026-142864;;"
	"CVE-2026-142863;;"
	"CVE-2026-142862;;"
	"CVE-2026-142861;OOBA;"
	"CVE-2026-142860;Ob1;"
	"CVE-2026-142859;UAF;"
	"CVE-2026-142858;;"
	"CVE-2026-142849;CRSH, DoS;"
	"CVE-2026-142818;;"
	"CVE-2026-142827;OOBR;"
	"CVE-2026-142826;IV;"
	"CVE-2026-142825;;"
	"CVE-2026-142824;;"
	"CVE-2026-142823;OOBR;"
	"CVE-2026-142822;;"
	"CVE-2026-142821;IV;"
	"CVE-2026-142847;SOOB, WARN, DoS;"
	"CVE-2026-142846;;"
	"CVE-2026-142845;;"
	"CVE-2026-142844;IV;"
	"CVE-2026-142843;DF;"
	"CVE-2026-142842;;"
	"CVE-2026-142841;;"
	"CVE-2026-142840;;"
	"CVE-2026-142839;OOBR, MC;"
	"CVE-2026-142838;REFCNT;"
	"CVE-2026-142820;BO;"
	"CVE-2026-142837;;"
	"CVE-2026-142836;OOB, IBC;"
	"CVE-2026-142835;OOBW;"
	"CVE-2026-142834;;"
	"CVE-2026-142833;;"
	"CVE-2026-142832;;"
	"CVE-2026-142831;;"
	"CVE-2026-142830;;"
	"CVE-2026-142829;WARN, DoS;"
	"CVE-2026-142828;;"
	"CVE-2026-142819;BO;"
	"CVE-2026-142808;IV;"
	"CVE-2026-142817;;"
	"CVE-2026-142816;;"
	"CVE-2026-142815;;"
	"CVE-2026-142814;;"
	"CVE-2026-142813;;"
	"CVE-2026-142812;IO;"
	"CVE-2026-142811;DoS, DL;"
	"CVE-2026-142810;;"
	"CVE-2026-142809;RC;"
	"CVE-2026-142802;UAF;"
	"CVE-2026-142807;;"
	"CVE-2026-142806;DoS, DL;"
	"CVE-2026-142805;UAF;"
	"CVE-2026-142805;UAF;"
	"CVE-2026-142804;;"
	"CVE-2026-142803;;"
	"CVE-2026-139802;IV;"
	"CVE-2026-139811;IV;"
	"CVE-2026-139810;IV;"
	"CVE-2026-139809;IV;"
	"CVE-2026-139808;IV;"
	"CVE-2026-139807;IV;"
	"CVE-2026-139806;IV;"
	"CVE-2026-139805;IV;"
	"CVE-2026-142801;UAF;"
	"CVE-2026-142800;UAF;"
	"CVE-2026-142799;;"
	"CVE-2026-142798;;"
	"CVE-2026-139804;IV;"
	"CVE-2026-142797;;"
	"CVE-2026-142796;;"
	"CVE-2026-142795;;"
	"CVE-2026-142794;;"
	"CVE-2026-142793;;"
	"CVE-2026-142792;;"
	"CVE-2026-142791;BO;"
	"CVE-2026-142790;OOBR;"
	"CVE-2026-142789;IV;"
	"CVE-2026-139812;IV;"
	"CVE-2026-139803;IV;"
	"CVE-2026-99597;IV;Rejected"
	"CVE-2026-139777;;"
	"CVE-2026-139786;OF;"
	"CVE-2026-139785;;"
	"CVE-2026-139784;;"
	"CVE-2026-139783;;"
	"CVE-2026-139782;;"
	"CVE-2026-139781;;"
	"CVE-2026-139780;IV;"
	"CVE-2026-139801;;"
	"CVE-2026-139800;;"
	"CVE-2026-139799;;"
	"CVE-2026-139798;;"
	"CVE-2026-139797;;"
	"CVE-2026-139779;;"
	"CVE-2026-139796;RC;"
	"CVE-2026-139795;;"
	"CVE-2026-139794;;"
	"CVE-2026-139793;;"
	"CVE-2026-139792;;"
	"CVE-2026-139791;;"
	"CVE-2026-139790;;"
	"CVE-2026-139789;;"
	"CVE-2026-139788;;"
	"CVE-2026-139787;UAF;"
	"CVE-2026-139778;IV;"
	"CVE-2026-139732;REFLEAK;"
	"CVE-2026-139741;UAF, ICU;"
	"CVE-2026-139740;;"
	"CVE-2026-139739;;"
	"CVE-2026-139738;;"
	"CVE-2026-139737;;"
	"CVE-2026-139776;;"
	"CVE-2026-139775;RC;"
	"CVE-2026-139774;UAF;"
	"CVE-2026-139773;;"
	"CVE-2026-139772;;"
	"CVE-2026-139736;;"
	"CVE-2026-139771;;"
	"CVE-2026-139770;IV;"
	"CVE-2026-139769;NPD, DoS;"
	"CVE-2026-139768;BO;"
	"CVE-2026-139767;;"
	"CVE-2026-139766;;"
	"CVE-2026-139765;;"
	"CVE-2026-139764;;"
	"CVE-2026-139763;CRSH, DoS;"
	"CVE-2026-139762;NPD, DoS;"
	"CVE-2026-139735;BO;"
	"CVE-2026-139761;;"
	"CVE-2026-139760;;"
	"CVE-2026-139759;;"
	"CVE-2026-139758;;"
	"CVE-2026-139757;OOBR;"
	"CVE-2026-139756;;"
	"CVE-2026-139755;IV;"
	"CVE-2026-139754;IV;"
	"CVE-2026-139753;IV;"
	"CVE-2026-139752;;"
	"CVE-2026-139734;OOBR;"
	"CVE-2026-139751;;"
	"CVE-2026-139750;IV;"
	"CVE-2026-139749;IV;"
	"CVE-2026-139748;;"
	"CVE-2026-139747;;"
	"CVE-2026-139746;;"
	"CVE-2026-139745;;"
	"CVE-2026-139744;;"
	"CVE-2026-139743;IV;"
	"CVE-2026-139742;UAF;"
	"CVE-2026-139733;LEAK;"
	"CVE-2026-139685;;"
	"CVE-2026-139694;;"
	"CVE-2026-139693;;"
	"CVE-2026-139692;IV;"
	"CVE-2026-139691;IV;"
	"CVE-2026-139690;;"
	"CVE-2026-139731;BO;"
	"CVE-2026-139730;OOBA;"
	"CVE-2026-139729;OOBA;"
	"CVE-2026-139728;OOBA;"
	"CVE-2026-139727;REFLEAK;"
	"CVE-2026-139726;OOBR;"
	"CVE-2026-139725;OOBR;"
	"CVE-2026-139689;;"
	"CVE-2026-139724;OOBA;"
	"CVE-2026-139723;BO;"
	"CVE-2026-139722;OOBR;"
	"CVE-2026-139721;;"
	"CVE-2026-139720;UAF;"
	"CVE-2026-139719;NPD, DoS;"
	"CVE-2026-139718;;"
	"CVE-2026-139717;;"
	"CVE-2026-139716;OOB;"
	"CVE-2026-139715;;"
	"CVE-2026-139688;;"
	"CVE-2026-139714;WARN, DoS;"
	"CVE-2026-139713;;"
	"CVE-2026-139712;OOBA;"
	"CVE-2026-139711;;"
	"CVE-2026-139710;UAF;"
	"CVE-2026-139709;;"
	"CVE-2026-139708;;"
	"CVE-2026-139707;;"
	"CVE-2026-139706;IV;"
	"CVE-2026-139705;;"
	"CVE-2026-139687;IO, IV;"
	"CVE-2026-139704;;"
	"CVE-2026-139703;;"
	"CVE-2026-139702;;"
	"CVE-2026-139701;DoS, DL;"
	"CVE-2026-139700;UAF;"
	"CVE-2026-139699;;"
	"CVE-2026-139698;ICU;"
	"CVE-2026-139697;ML, DoS;"
	"CVE-2026-139696;;"
	"CVE-2026-139695;UAF;"
	"CVE-2026-139686;OOBR, KP, DoS;"
	"CVE-2026-139640;;"
	"CVE-2026-139649;;"
	"CVE-2026-139648;IV;"
	"CVE-2026-139647;;"
	"CVE-2026-139646;RC, ITD;"
	"CVE-2026-139645;ITD;"
	"CVE-2026-139684;;"
	"CVE-2026-139683;IV;"
	"CVE-2026-139682;;"
	"CVE-2026-139681;IV;"
	"CVE-2026-139680;;"
	"CVE-2026-139644;ITD;"
	"CVE-2026-139679;IV;"
	"CVE-2026-139678;;"
	"CVE-2026-139677;;"
	"CVE-2026-139676;ITD;"
	"CVE-2026-139675;;"
	"CVE-2026-139674;;"
	"CVE-2026-139673;;"
	"CVE-2026-139672;UAF;"
	"CVE-2026-139671;WARN, DoS, IV;Rejected"
	"CVE-2026-139670;;"
	"CVE-2026-139643;;"
	"CVE-2026-139669;;"
	"CVE-2026-139668;LEAK;"
	"CVE-2026-139667;IV;"
	"CVE-2026-139666;;"
	"CVE-2026-139665;;"
	"CVE-2026-139664;;"
	"CVE-2026-139663;IV;"
	"CVE-2026-139662;;"
	"CVE-2026-139661;IV;"
	"CVE-2026-139660;;"
	"CVE-2026-139642;BO;"
	"CVE-2026-139659;RC;"
	"CVE-2026-139658;IV;"
	"CVE-2026-139657;;"
	"CVE-2026-139656;;"
	"CVE-2026-139655;;"
	"CVE-2026-139654;;"
	"CVE-2026-139653;;"
	"CVE-2026-139652;;"
	"CVE-2026-139651;REFLEAK;"
	"CVE-2026-139650;REFLEAK;"
	"CVE-2026-139641;;"
	"CVE-2026-139595;;"
	"CVE-2026-139604;;"
	"CVE-2026-139603;;"
	"CVE-2026-139602;;"
	"CVE-2026-139601;REFCNT;"
	"CVE-2026-139600;RC;"
	"CVE-2026-139639;;"
	"CVE-2026-139638;;"
	"CVE-2026-139637;;"
	"CVE-2026-139636;;"
	"CVE-2026-139636;;"
	"CVE-2026-139635;;"
	"CVE-2026-139599;;"
	"CVE-2026-139634;;"
	"CVE-2026-139633;;"
	"CVE-2026-139632;;"
	"CVE-2026-139631;;"
	"CVE-2026-139630;;"
	"CVE-2026-139629;;"
	"CVE-2026-139628;;"
	"CVE-2026-139627;;"
	"CVE-2026-139626;LEAK;"
	"CVE-2026-139625;ICU;"
	"CVE-2026-139598;;"
	"CVE-2026-139624;;"
	"CVE-2026-139623;;"
	"CVE-2026-139622;OF;"
	"CVE-2026-139621;;"
	"CVE-2026-139620;;"
	"CVE-2026-139619;RC;"
	"CVE-2026-139618;;"
	"CVE-2026-139617;;"
	"CVE-2026-139616;;"
	"CVE-2026-139615;IV;"
	"CVE-2026-139597;;"
	"CVE-2026-139614;;"
	"CVE-2026-139613;;"
	"CVE-2026-139612;;"
	"CVE-2026-139611;LEAK;"
	"CVE-2026-139610;;"
	"CVE-2026-139609;;"
	"CVE-2026-139608;;"
	"CVE-2026-139607;;"
	"CVE-2026-139606;;"
	"CVE-2026-139605;;"
	"CVE-2026-139596;;"
	"CVE-2026-139550;;"
	"CVE-2026-139559;IV;"
	"CVE-2026-139558;RC;"
	"CVE-2026-139557;UAF;"
	"CVE-2026-139556;;"
	"CVE-2026-139555;;"
	"CVE-2026-139594;;"
	"CVE-2026-139593;;"
	"CVE-2026-139592;;"
	"CVE-2026-139591;;"
	"CVE-2026-139590;RC, ITD;"
	"CVE-2026-139554;;"
	"CVE-2026-139589;;"
	"CVE-2026-139588;;"
	"CVE-2026-139587;;"
	"CVE-2026-139586;;"
	"CVE-2026-139585;;"
	"CVE-2026-139584;UAF, DF;"
	"CVE-2026-139583;;"
	"CVE-2026-139582;NPD, DoS;"
	"CVE-2026-139581;IV;"
	"CVE-2026-139580;;"
	"CVE-2026-139553;;"
	"CVE-2026-139579;IV;"
	"CVE-2026-139578;;"
	"CVE-2026-139577;;"
	"CVE-2026-139576;;"
	"CVE-2026-139575;;"
	"CVE-2026-139574;WARN, DoS;"
	"CVE-2026-139573;IV;"
	"CVE-2026-139572;;"
	"CVE-2026-139571;;"
	"CVE-2026-139570;ICU;"
	"CVE-2026-139552;;"
	"CVE-2026-139569;IV;"
	"CVE-2026-139568;;"
	"CVE-2026-139567;;"
	"CVE-2026-139566;;"
	"CVE-2026-139565;;"
	"CVE-2026-139564;;"
	"CVE-2026-139563;;"
	"CVE-2026-139562;;"
	"CVE-2026-139561;RL, DoS;"
	"CVE-2026-139560;;"
	"CVE-2026-139551;;"
	"CVE-2026-139505;IV;"
	"CVE-2026-139514;;"
	"CVE-2026-139513;;"
	"CVE-2026-139512;;"
	"CVE-2026-139511;;"
	"CVE-2026-139510;UF;"
	"CVE-2026-139549;;"
	"CVE-2026-139548;IV;"
	"CVE-2026-139547;;"
	"CVE-2026-139546;;"
	"CVE-2026-139545;;"
	"CVE-2026-139509;;"
	"CVE-2026-139544;;"
	"CVE-2026-139543;OF;"
	"CVE-2026-139542;;"
	"CVE-2026-139541;;"
	"CVE-2026-139540;;"
	"CVE-2026-139539;NPD, DoS;"
	"CVE-2026-139538;;"
	"CVE-2026-139537;;"
	"CVE-2026-139536;;"
	"CVE-2026-139535;;"
	"CVE-2026-139508;;"
	"CVE-2026-139534;;"
	"CVE-2026-139533;;"
	"CVE-2026-139532;;"
	"CVE-2026-139531;;"
	"CVE-2026-139530;;"
	"CVE-2026-139529;;"
	"CVE-2026-139528;;"
	"CVE-2026-139527;;"
	"CVE-2026-139526;DF;"
	"CVE-2026-139525;RL, DoS;"
	"CVE-2026-139507;;"
	"CVE-2026-139524;LEAK;"
	"CVE-2026-139523;;"
	"CVE-2026-139522;NPD, DoS;"
	"CVE-2026-139521;;"
	"CVE-2026-139520;IV;"
	"CVE-2026-139519;IV;"
	"CVE-2026-139518;NPD, DoS;"
	"CVE-2026-139517;;"
	"CVE-2026-139516;;"
	"CVE-2026-139515;;"
	"CVE-2026-139506;IV;"
	"CVE-2026-139461;;"
	"CVE-2026-139470;IV;"
	"CVE-2026-139469;OOBW;"
	"CVE-2026-139468;;"
	"CVE-2026-139467;;"
	"CVE-2026-139466;;"
	"CVE-2026-139504;;"
	"CVE-2026-139503;REFLEAK;"
	"CVE-2026-139502;;"
	"CVE-2026-139501;;"
	"CVE-2026-139465;;"
	"CVE-2026-139500;IV;"
	"CVE-2026-139499;;"
	"CVE-2026-139498;;"
	"CVE-2026-139497;ITD;"
	"CVE-2026-139496;;"
	"CVE-2026-139495;BOR;"
	"CVE-2026-139494;UAF;"
	"CVE-2026-139493;ICU;"
	"CVE-2026-139492;IV;"
	"CVE-2026-139491;;"
	"CVE-2026-139464;;"
	"CVE-2026-139490;;"
	"CVE-2026-139489;;"
	"CVE-2026-139488;;"
	"CVE-2026-139487;;"
	"CVE-2026-139486;;"
	"CVE-2026-139485;ICU;"
	"CVE-2026-139484;;"
	"CVE-2026-139483;;"
	"CVE-2026-139482;;"
	"CVE-2026-139481;RC;"
	"CVE-2026-139463;;"
	"CVE-2026-139480;IV;"
	"CVE-2026-139479;UAF;"
	"CVE-2026-139478;;"
	"CVE-2026-139477;ML, DoS, ID;"
	"CVE-2026-139476;;"
	"CVE-2026-139475;;"
	"CVE-2026-139474;;"
	"CVE-2026-139473;IV;"
	"CVE-2026-139472;;"
	"CVE-2026-139471;RC;"
	"CVE-2026-139462;;"
	"CVE-2026-139416;;"
	"CVE-2026-139425;ICU;"
	"CVE-2026-139424;ICU;"
	"CVE-2026-139423;ICU;"
	"CVE-2026-139422;ICU;"
	"CVE-2026-139421;;"
	"CVE-2026-139460;;"
	"CVE-2026-139459;;"
	"CVE-2026-139458;;"
	"CVE-2026-139457;;"
	"CVE-2026-139456;;"
	"CVE-2026-139420;;"
	"CVE-2026-139455;;"
	"CVE-2026-139454;;"
	"CVE-2026-139453;;"
	"CVE-2026-139452;;"
	"CVE-2026-139451;;"
	"CVE-2026-139450;;"
	"CVE-2026-139449;;"
	"CVE-2026-139448;;"
	"CVE-2026-139447;;"
	"CVE-2026-139446;ITD;"
	"CVE-2026-139419;;"
	"CVE-2026-139445;ITD;"
	"CVE-2026-139444;IV;"
	"CVE-2026-139443;;"
	"CVE-2026-139442;DoS, DL;"
	"CVE-2026-139441;;"
	"CVE-2026-139440;;"
	"CVE-2026-139439;;"
	"CVE-2026-139439;;"
	"CVE-2026-139438;;"
	"CVE-2026-139437;;"
	"CVE-2026-139436;;"
	"CVE-2026-139418;;"
	"CVE-2026-139435;;"
	"CVE-2026-139434;IV;"
	"CVE-2026-139433;;"
	"CVE-2026-139432;;"
	"CVE-2026-139431;;"
	"CVE-2026-139430;;"
	"CVE-2026-139429;REFLEAK;"
	"CVE-2026-139428;;"
	"CVE-2026-139427;RL, DoS;"
	"CVE-2026-139426;ICU;"
	"CVE-2026-139417;;"
	"CVE-2026-139371;ICU;"
	"CVE-2026-139380;;"
	"CVE-2026-139379;;"
	"CVE-2026-139378;;"
	"CVE-2026-139377;;"
	"CVE-2026-139376;ICU;"
	"CVE-2026-139415;;"
	"CVE-2026-139414;RC;"
	"CVE-2026-139413;LEAK;"
	"CVE-2026-139412;;"
	"CVE-2026-139411;IV;"
	"CVE-2026-139375;;"
	"CVE-2026-139410;IV;"
	"CVE-2026-139409;IV;"
	"CVE-2026-139408;IV;"
	"CVE-2026-139407;IV;"
	"CVE-2026-139406;IV;"
	"CVE-2026-139405;;"
	"CVE-2026-139404;;"
	"CVE-2026-139403;NPD, DoS;"
	"CVE-2026-139402;IV;"
	"CVE-2026-139401;IV;"
	"CVE-2026-139374;DF;"
	"CVE-2026-139400;;"
	"CVE-2026-139399;;"
	"CVE-2026-139398;;"
	"CVE-2026-139397;;"
	"CVE-2026-139396;;"
	"CVE-2026-139395;;"
	"CVE-2026-139394;;"
	"CVE-2026-139393;;"
	"CVE-2026-139392;IV;"
	"CVE-2026-139391;;"
	"CVE-2026-139373;;"
	"CVE-2026-139390;DoS, DL;"
	"CVE-2026-139389;IV;"
	"CVE-2026-139388;;"
	"CVE-2026-139387;;"
	"CVE-2026-139386;;"
	"CVE-2026-139385;BO;"
	"CVE-2026-139384;;"
	"CVE-2026-139383;IV;"
	"CVE-2026-139382;;"
	"CVE-2026-139381;;"
	"CVE-2026-139372;;"
	"CVE-2026-139326;;"
	"CVE-2026-139335;;"
	"CVE-2026-139334;;"
	"CVE-2026-139333;;"
	"CVE-2026-139332;;"
	"CVE-2026-139331;;"
	"CVE-2026-139370;;"
	"CVE-2026-139369;;"
	"CVE-2026-139368;OOB;"
	"CVE-2026-139367;;"
	"CVE-2026-139366;;"
	"CVE-2026-139330;;"
	"CVE-2026-139365;;"
	"CVE-2026-139364;IV;"
	"CVE-2026-139363;;"
	"CVE-2026-139362;;"
	"CVE-2026-139361;RC;"
	"CVE-2026-139360;;"
	"CVE-2026-139359;;"
	"CVE-2026-139358;IV;"
	"CVE-2026-139357;OOB;"
	"CVE-2026-139356;IV;"
	"CVE-2026-139329;;"
	"CVE-2026-139355;;"
	"CVE-2026-139354;;"
	"CVE-2026-139353;;"
	"CVE-2026-139352;;"
	"CVE-2026-139351;;"
	"CVE-2026-139350;;"
	"CVE-2026-139349;;"
	"CVE-2026-139348;;"
	"CVE-2026-139347;;"
	"CVE-2026-139346;NPD, DoS;"
	"CVE-2026-139328;;"
	"CVE-2026-139345;;"
	"CVE-2026-139344;;"
	"CVE-2026-139343;;"
	"CVE-2026-139342;;"
	"CVE-2026-139341;NPD, DoS;"
	"CVE-2026-139340;NPD, DoS;"
	"CVE-2026-139339;;"
	"CVE-2026-139338;;"
	"CVE-2026-139337;IV;"
	"CVE-2026-139336;;"
	"CVE-2026-139327;WARN, DoS;"
	"CVE-2026-139282;;"
	"CVE-2026-139291;;"
	"CVE-2026-139290;;"
	"CVE-2026-139289;;"
	"CVE-2026-139288;;"
	"CVE-2026-139287;;"
	"CVE-2026-139325;;"
	"CVE-2026-139324;LEAK;"
	"CVE-2026-139323;;"
	"CVE-2026-139322;IV;"
	"CVE-2026-139286;;"
	"CVE-2026-139321;;"
	"CVE-2026-139320;;"
	"CVE-2026-139319;;"
	"CVE-2026-139318;;"
	"CVE-2026-139317;;"
	"CVE-2026-139316;IV;"
	"CVE-2026-139315;;"
	"CVE-2026-139314;;"
	"CVE-2026-139313;;"
	"CVE-2026-139312;NPD, DoS;"
	"CVE-2026-139285;ML, DoS;"
	"CVE-2026-139311;;"
	"CVE-2026-139310;;"
	"CVE-2026-139309;;"
	"CVE-2026-139308;;"
	"CVE-2026-139307;;"
	"CVE-2026-139306;;"
	"CVE-2026-139305;;"
	"CVE-2026-139304;;"
	"CVE-2026-139303;;"
	"CVE-2026-139302;;"
	"CVE-2026-139284;;"
	"CVE-2026-139301;;"
	"CVE-2026-139300;RC;"
	"CVE-2026-139299;;"
	"CVE-2026-139298;;"
	"CVE-2026-139297;;"
	"CVE-2026-139296;;"
	"CVE-2026-139295;;"
	"CVE-2026-139294;;"
	"CVE-2026-139293;;"
	"CVE-2026-139292;;"
	"CVE-2026-139283;ITD;"
	"CVE-2026-139238;;"
	"CVE-2026-139247;;"
	"CVE-2026-139246;ITD;"
	"CVE-2026-139245;;"
	"CVE-2026-139244;;"
	"CVE-2026-139243;;"
	"CVE-2026-139280;;"
	"CVE-2026-139279;;"
	"CVE-2026-139278;;"
	"CVE-2026-139242;;"
	"CVE-2026-139277;;"
	"CVE-2026-139276;;"
	"CVE-2026-139275;OOPS, DoS;"
	"CVE-2026-139274;IV;"
	"CVE-2026-139273;;"
	"CVE-2026-139272;;"
	"CVE-2026-139271;;"
	"CVE-2026-139270;;"
	"CVE-2026-139269;RC;"
	"CVE-2026-139268;IV;"
	"CVE-2026-139241;IV;"
	"CVE-2026-139267;IV;"
	"CVE-2026-139266;;"
	"CVE-2026-139265;;"
	"CVE-2026-139264;;"
	"CVE-2026-139263;;"
	"CVE-2026-139262;;"
	"CVE-2026-139261;;"
	"CVE-2026-139260;;"
	"CVE-2026-139259;;"
	"CVE-2026-139258;;"
	"CVE-2026-139240;RC;"
	"CVE-2026-139257;NPD, DoS;"
	"CVE-2026-139256;;"
	"CVE-2026-139255;ITD;"
	"CVE-2026-139254;RC;"
	"CVE-2026-139253;NPD, WARN, DoS;"
	"CVE-2026-139252;;"
	"CVE-2026-139251;;"
	"CVE-2026-139250;;"
	"CVE-2026-139249;;"
	"CVE-2026-139248;UAF;"
	"CVE-2026-139239;;"
	"CVE-2026-139194;;"
	"CVE-2026-139203;;"
	"CVE-2026-139202;IV;"
	"CVE-2026-139201;OOBA;"
	"CVE-2026-139200;LEAK;"
	"CVE-2026-139199;;"
	"CVE-2026-139199;;"
	"CVE-2026-139237;;"
	"CVE-2026-139236;;"
	"CVE-2026-139235;;"
	"CVE-2026-139234;;"
	"CVE-2026-139198;;"
	"CVE-2026-139233;UAF;"
	"CVE-2026-139232;;"
	"CVE-2026-139231;WARN, DoS;"
	"CVE-2026-139230;;"
	"CVE-2026-139229;IV;"
	"CVE-2026-139228;;"
	"CVE-2026-139227;;"
	"CVE-2026-139226;ICU;"
	"CVE-2026-139225;;"
	"CVE-2026-139224;;"
	"CVE-2026-139197;LEAK;"
	"CVE-2026-139223;;"
	"CVE-2026-139222;UAF;"
	"CVE-2026-139221;;"
	"CVE-2026-139220;NPD, DoS;"
	"CVE-2026-139219;;"
	"CVE-2026-139218;UAF;"
	"CVE-2026-139217;IV;"
	"CVE-2026-139216;;"
	"CVE-2026-139215;LEAK;"
	"CVE-2026-139214;UAF;"
	"CVE-2026-139196;;"
	"CVE-2026-139213;ML, DoS;"
	"CVE-2026-139212;;"
	"CVE-2026-139211;IV;"
	"CVE-2026-139210;IV;"
	"CVE-2026-139209;;"
	"CVE-2026-139208;;"
	"CVE-2026-139207;OOB;"
	"CVE-2026-139206;;"
	"CVE-2026-139205;;"
	"CVE-2026-139204;;"
	"CVE-2026-139195;IV;"
	"CVE-2026-139151;;"
	"CVE-2026-139160;UAF;"
	"CVE-2026-139159;DF;"
	"CVE-2026-139158;;"
	"CVE-2026-139157;;"
	"CVE-2026-139156;NPD, DoS;"
	"CVE-2026-139193;;"
	"CVE-2026-139192;;"
	"CVE-2026-139191;;"
	"CVE-2026-139155;;"
	"CVE-2026-139190;NPD, DoS;"
	"CVE-2026-139189;;"
	"CVE-2026-139188;;"
	"CVE-2026-139187;KP, DoS;"
	"CVE-2026-139186;;"
	"CVE-2026-139185;;"
	"CVE-2026-139184;;"
	"CVE-2026-139183;;"
	"CVE-2026-139182;;"
	"CVE-2026-139181;BO;"
	"CVE-2026-139154;NPD, DoS;"
	"CVE-2026-139180;;"
	"CVE-2026-139179;ICU;"
	"CVE-2026-139178;;"
	"CVE-2026-139177;IV;"
	"CVE-2026-139176;;"
	"CVE-2026-139175;;"
	"CVE-2026-139174;;"
	"CVE-2026-139173;;"
	"CVE-2026-139172;;"
	"CVE-2026-139171;IV;"
	"CVE-2026-139153;;"
	"CVE-2026-139170;;"
	"CVE-2026-139169;;"
	"CVE-2026-139168;;"
	"CVE-2026-139167;IV;"
	"CVE-2026-139166;LEAK;"
	"CVE-2026-139165;RC;"
	"CVE-2026-139164;;"
	"CVE-2026-139163;;"
	"CVE-2026-139162;;"
	"CVE-2026-139161;;"
	"CVE-2026-139152;;"
	"CVE-2026-139106;;"
	"CVE-2026-139115;;"
	"CVE-2026-139114;;"
	"CVE-2026-139113;UAF;"
	"CVE-2026-139112;;"
	"CVE-2026-139111;;"
	"CVE-2026-139150;;"
	"CVE-2026-139149;;"
	"CVE-2026-139148;;"
	"CVE-2026-139147;RC;"
	"CVE-2026-139146;;"
	"CVE-2026-139110;;"
	"CVE-2026-139145;;"
	"CVE-2026-139144;;"
	"CVE-2026-139143;;"
	"CVE-2026-139142;;"
	"CVE-2026-139141;;"
	"CVE-2026-139140;;"
	"CVE-2026-139139;;"
	"CVE-2026-139138;;"
	"CVE-2026-139137;;"
	"CVE-2026-139136;;"
	"CVE-2026-139109;LEAK, IV;Rejected"
	"CVE-2026-139135;;"
	"CVE-2026-139134;;"
	"CVE-2026-139133;UAF;"
	"CVE-2026-139132;;"
	"CVE-2026-139131;;"
	"CVE-2026-139130;;"
	"CVE-2026-139129;;"
	"CVE-2026-139128;UAF;"
	"CVE-2026-139127;;"
	"CVE-2026-139126;;"
	"CVE-2026-139108;IO;"
	"CVE-2026-139125;;"
	"CVE-2026-139124;;"
	"CVE-2026-139123;;"
	"CVE-2026-139122;;"
	"CVE-2026-139121;;"
	"CVE-2026-139120;;"
	"CVE-2026-139119;;"
	"CVE-2026-139118;;"
	"CVE-2026-139117;;"
	"CVE-2026-139116;;"
	"CVE-2026-139107;;"
	"CVE-2026-139080;IV;"
	"CVE-2026-139089;;"
	"CVE-2026-139088;;"
	"CVE-2026-139087;IV;"
	"CVE-2026-139086;IV;"
	"CVE-2026-139085;RC;"
	"CVE-2026-139084;;"
	"CVE-2026-139083;RC;"
	"CVE-2026-139105;;"
	"CVE-2026-139104;;"
	"CVE-2026-139103;LEAK;"
	"CVE-2026-139102;;"
	"CVE-2026-139101;;"
	"CVE-2026-139100;;"
	"CVE-2026-139082;;"
	"CVE-2026-139099;ICU;"
	"CVE-2026-139098;;"
	"CVE-2026-139097;;"
	"CVE-2026-139096;;"
	"CVE-2026-139095;;"
	"CVE-2026-139094;;"
	"CVE-2026-139093;;"
	"CVE-2026-139092;;"
	"CVE-2026-139091;;"
	"CVE-2026-139090;;"
	"CVE-2026-139081;;"
	"CVE-2026-139045;;"
	"CVE-2026-139054;;"
	"CVE-2026-139053;;"
	"CVE-2026-139052;;"
	"CVE-2026-139051;;"
	"CVE-2026-139050;;"
	"CVE-2026-139049;;"
	"CVE-2026-139079;;"
	"CVE-2026-139078;;"
	"CVE-2026-139077;IV;"
	"CVE-2026-139076;;"
	"CVE-2026-139075;;"
	"CVE-2026-139048;;"
	"CVE-2026-139074;;"
	"CVE-2026-139073;;"
	"CVE-2026-139072;;"
	"CVE-2026-139071;;"
	"CVE-2026-139070;;"
	"CVE-2026-139069;;"
	"CVE-2026-139068;;"
	"CVE-2026-139067;;"
	"CVE-2026-139066;;"
	"CVE-2026-139065;;"
	"CVE-2026-139047;;"
	"CVE-2026-139064;;"
	"CVE-2026-139063;;"
	"CVE-2026-139062;;"
	"CVE-2026-139061;IV;"
	"CVE-2026-139060;;"
	"CVE-2026-139059;;"
	"CVE-2026-139058;OOB, IBC;"
	"CVE-2026-139057;OOBW;"
	"CVE-2026-139056;;"
	"CVE-2026-139055;CRSH, DoS;"
	"CVE-2026-139046;ICU;"
	"CVE-2026-138999;;"
	"CVE-2026-139008;;"
	"CVE-2026-139007;IV;"
	"CVE-2026-139006;LEAK;"
	"CVE-2026-139005;IV;"
	"CVE-2026-139004;;"
	"CVE-2026-139044;;"
	"CVE-2026-139043;;"
	"CVE-2026-139042;OOBW;"
	"CVE-2026-139041;;"
	"CVE-2026-139040;REFLEAK;"
	"CVE-2026-139039;;"
	"CVE-2026-139039;;"
	"CVE-2026-139003;;"
	"CVE-2026-139038;ITD;"
	"CVE-2026-139037;;"
	"CVE-2026-139036;LEAK;"
	"CVE-2026-139035;ICU;"
	"CVE-2026-139034;;"
	"CVE-2026-139033;;"
	"CVE-2026-139032;;"
	"CVE-2026-139031;ITD;"
	"CVE-2026-139030;UM, ID;"
	"CVE-2026-139029;;"
	"CVE-2026-139002;;"
	"CVE-2026-139028;;"
	"CVE-2026-139027;;"
	"CVE-2026-139026;;"
	"CVE-2026-139025;;"
	"CVE-2026-139024;UM, ID;"
	"CVE-2026-139023;UM, ID;"
	"CVE-2026-139022;OF, IV;"
	"CVE-2026-139021;;"
	"CVE-2026-139020;IV;"
	"CVE-2026-139019;;"
	"CVE-2026-139001;;"
	"CVE-2026-139018;;"
	"CVE-2026-139017;IV;"
	"CVE-2026-139016;OF;"
	"CVE-2026-139015;IV;"
	"CVE-2026-139014;;"
	"CVE-2026-139013;;"
	"CVE-2026-139012;RC;"
	"CVE-2026-139011;;"
	"CVE-2026-139010;OOBW;"
	"CVE-2026-139009;IV;"
	"CVE-2026-139000;OOBR;"
	"CVE-2026-138954;IV;"
	"CVE-2026-138963;IV;"
	"CVE-2026-138962;IV;"
	"CVE-2026-138961;IV;"
	"CVE-2026-138960;IV;"
	"CVE-2026-138959;IV;"
	"CVE-2026-138998;;"
	"CVE-2026-138997;;"
	"CVE-2026-138996;;"
	"CVE-2026-138995;ITD;"
	"CVE-2026-138994;RC;"
	"CVE-2026-138958;IV;"
	"CVE-2026-138993;IV;"
	"CVE-2026-138992;;"
	"CVE-2026-138991;IV;"
	"CVE-2026-138990;;"
	"CVE-2026-138989;;"
	"CVE-2026-138988;;"
	"CVE-2026-138987;;"
	"CVE-2026-138986;;"
	"CVE-2026-138985;;"
	"CVE-2026-138984;ITD;"
	"CVE-2026-138957;IV;"
	"CVE-2026-138983;DoS, DL;"
	"CVE-2026-138982;LEAK;"
	"CVE-2026-138981;;"
	"CVE-2026-138980;;"
	"CVE-2026-138979;;"
	"CVE-2026-138978;REFLEAK;"
	"CVE-2026-138977;;"
	"CVE-2026-138976;;"
	"CVE-2026-138975;;"
	"CVE-2026-138974;;"
	"CVE-2026-138956;IV;"
	"CVE-2026-138973;;"
	"CVE-2026-138972;;"
	"CVE-2026-138971;;"
	"CVE-2026-138970;;"
	"CVE-2026-138969;;"
	"CVE-2026-138968;;"
	"CVE-2026-138967;;"
	"CVE-2026-138966;IV;"
	"CVE-2026-138965;IV;"
	"CVE-2026-138964;IV;"
	"CVE-2026-138955;IV;"
	"CVE-2026-138908;;"
	"CVE-2026-138917;;"
	"CVE-2026-138916;;"
	"CVE-2026-138915;;"
	"CVE-2026-138914;;"
	"CVE-2026-138913;;"
	"CVE-2026-138953;IV;"
	"CVE-2026-138952;IV;"
	"CVE-2026-138951;IV;"
	"CVE-2026-138950;IV;"
	"CVE-2026-138949;IV;"
	"CVE-2026-138948;IV;"
	"CVE-2026-138912;;"
	"CVE-2026-138947;OOBR, IO;"
	"CVE-2026-138946;;"
	"CVE-2026-138945;;"
	"CVE-2026-138944;;"
	"CVE-2026-138943;;"
	"CVE-2026-138942;LEAK;"
	"CVE-2026-138941;BO;"
	"CVE-2026-138940;;"
	"CVE-2026-138939;;"
	"CVE-2026-138938;;"
	"CVE-2026-138911;;"
	"CVE-2026-138937;;"
	"CVE-2026-138936;;"
	"CVE-2026-138935;;"
	"CVE-2026-138934;ICU;"
	"CVE-2026-138933;LEAK;"
	"CVE-2026-138932;OOBW;"
	"CVE-2026-138931;IV;"
	"CVE-2026-138930;;"
	"CVE-2026-138929;;"
	"CVE-2026-138928;;"
	"CVE-2026-138910;LEAK;"
	"CVE-2026-138927;LEAK;"
	"CVE-2026-138926;;"
	"CVE-2026-138925;;"
	"CVE-2026-138924;;"
	"CVE-2026-138923;NPD, DoS;"
	"CVE-2026-138922;;"
	"CVE-2026-138921;DF;"
	"CVE-2026-138920;;"
	"CVE-2026-138919;IV;"
	"CVE-2026-138918;;"
	"CVE-2026-138909;;"
	"CVE-2026-138863;;"
	"CVE-2026-138872;OOBR;"
	"CVE-2026-138871;IV;"
	"CVE-2026-138870;OOB, IBC;"
	"CVE-2026-138869;;"
	"CVE-2026-138868;;"
	"CVE-2026-138907;;"
	"CVE-2026-138906;LEAK;"
	"CVE-2026-138905;NPD, DoS;"
	"CVE-2026-138904;ITD;"
	"CVE-2026-138903;;"
	"CVE-2026-138867;;"
	"CVE-2026-138902;;"
	"CVE-2026-138901;DF;"
	"CVE-2026-138900;;"
	"CVE-2026-138899;;"
	"CVE-2026-138898;;"
	"CVE-2026-138897;;"
	"CVE-2026-138896;;"
	"CVE-2026-138895;;"
	"CVE-2026-138894;;"
	"CVE-2026-138893;LEAK;"
	"CVE-2026-138866;;"
	"CVE-2026-138892;WARN, DoS;"
	"CVE-2026-138891;;"
	"CVE-2026-138890;;"
	"CVE-2026-138889;;"
	"CVE-2026-138888;;"
	"CVE-2026-138887;UAF;"
	"CVE-2026-138886;ML, DoS;"
	"CVE-2026-138885;;"
	"CVE-2026-138884;;"
	"CVE-2026-138883;;"
	"CVE-2026-138865;;"
	"CVE-2026-138882;REFLEAK;"
	"CVE-2026-138881;;"
	"CVE-2026-138880;;"
	"CVE-2026-138879;;"
	"CVE-2026-138878;;"
	"CVE-2026-138877;;"
	"CVE-2026-138876;;"
	"CVE-2026-138875;;"
	"CVE-2026-138874;;"
	"CVE-2026-138873;DoS, DL;"
	"CVE-2026-138864;IO;"
	"CVE-2026-138818;;"
	"CVE-2026-138827;OOBR;"
	"CVE-2026-138826;;"
	"CVE-2026-138825;;"
	"CVE-2026-138824;;"
	"CVE-2026-138823;;"
	"CVE-2026-138862;;"
	"CVE-2026-138861;;"
	"CVE-2026-138860;LEAK;"
	"CVE-2026-138859;ICU;"
	"CVE-2026-138858;;"
	"CVE-2026-138822;;"
	"CVE-2026-138857;;"
	"CVE-2026-138856;REFLEAK;"
	"CVE-2026-138855;;"
	"CVE-2026-138854;OF;"
	"CVE-2026-138853;;"
	"CVE-2026-138852;IV;"
	"CVE-2026-138851;LEAK;"
	"CVE-2026-138850;DF;"
	"CVE-2026-138849;;"
	"CVE-2026-138848;LEAK;"
	"CVE-2026-138821;;"
	"CVE-2026-138847;RC;"
	"CVE-2026-138846;OOB;"
	"CVE-2026-138845;;"
	"CVE-2026-138844;;"
	"CVE-2026-138843;IV;"
	"CVE-2026-138842;;"
	"CVE-2026-138842;;"
	"CVE-2026-138841;LEAK;"
	"CVE-2026-138840;;"
	"CVE-2026-138839;;"
	"CVE-2026-138838;LEAK;"
	"CVE-2026-138820;;"
	"CVE-2026-138837;CRSH, DoS;"
	"CVE-2026-138836;;"
	"CVE-2026-138835;;"
	"CVE-2026-138834;;"
	"CVE-2026-138833;;"
	"CVE-2026-138832;;"
	"CVE-2026-138831;;"
	"CVE-2026-138830;;"
	"CVE-2026-138829;HO;"
	"CVE-2026-138828;;"
	"CVE-2026-138819;;"
	"CVE-2026-138813;;"
	"CVE-2026-138817;;"
	"CVE-2026-138816;IV;"
	"CVE-2026-138815;;"
	"CVE-2026-138814;;"
	"CVE-2026-100086;;"
	"CVE-2026-100095;;"
	"CVE-2026-100094;;"
	"CVE-2026-100093;;"
	"CVE-2026-100092;;"
	"CVE-2026-100091;IV;"
	"CVE-2026-100090;IO;"
	"CVE-2026-100089;;"
	"CVE-2026-100088;LEAK;"
	"CVE-2026-100100;;"
	"CVE-2026-100099;;"
	"CVE-2026-100098;LEAK;"
	"CVE-2026-100097;;"
	"CVE-2026-100096;;"
	"CVE-2026-100087;OOBR;"
	"CVE-2026-100028;;"
	"CVE-2026-100037;;"
	"CVE-2026-100036;IV;"
	"CVE-2026-100035;IV;"
	"CVE-2026-100034;IV;"
	"CVE-2026-100033;IV;"
	"CVE-2026-100085;;"
	"CVE-2026-100084;;"
	"CVE-2026-100083;SO;"
	"CVE-2026-100069;;"
	"CVE-2026-100068;;"
	"CVE-2026-100032;;"
	"CVE-2026-100067;;"
	"CVE-2026-100066;;"
	"CVE-2026-100065;;"
	"CVE-2026-100064;;"
	"CVE-2026-100063;ITD;"
	"CVE-2026-100062;;"
	"CVE-2026-100061;IV;"
	"CVE-2026-100060;OF, UF;"
	"CVE-2026-100059;;"
	"CVE-2026-100058;;"
	"CVE-2026-100031;LEAK;"
	"CVE-2026-100057;DoS, DL;"
	"CVE-2026-100056;;"
	"CVE-2026-100055;;"
	"CVE-2026-100054;;"
	"CVE-2026-100053;;"
	"CVE-2026-100052;;"
	"CVE-2026-100051;OOB;"
	"CVE-2026-100050;;"
	"CVE-2026-100049;IV;"
	"CVE-2026-100048;;"
	"CVE-2026-100030;;"
	"CVE-2026-100047;;"
	"CVE-2026-100046;IV;"
	"CVE-2026-100045;RC;"
	"CVE-2026-100044;;"
	"CVE-2026-100043;;"
	"CVE-2026-100042;;"
	"CVE-2026-100041;;"
	"CVE-2026-100040;;"
	"CVE-2026-100039;;"
	"CVE-2026-100038;;"
	"CVE-2026-100029;;"
	"CVE-2026-100002;;"
	"CVE-2026-100011;DoS, DL;"
	"CVE-2026-100010;RC;"
	"CVE-2026-100009;;"
	"CVE-2026-100008;;"
	"CVE-2026-100007;;"
	"CVE-2026-100006;;"
	"CVE-2026-100005;;"
	"CVE-2026-100027;IV;"
	"CVE-2026-100026;IV;"
	"CVE-2026-100025;IV;"
	"CVE-2026-100024;;"
	"CVE-2026-100023;;"
	"CVE-2026-100022;;"
	"CVE-2026-100004;IV;"
	"CVE-2026-100021;;"
	"CVE-2026-100020;;"
	"CVE-2026-100019;;"
	"CVE-2026-100018;IV;"
	"CVE-2026-100017;;"
	"CVE-2026-100016;IV;"
	"CVE-2026-100015;;"
	"CVE-2026-100014;;"
	"CVE-2026-100013;;"
	"CVE-2026-100012;;"
	"CVE-2026-100003;;"
	"CVE-2026-99970;;"
	"CVE-2026-99979;ICU;"
	"CVE-2026-99978;ITD;"
	"CVE-2026-99977;;"
	"CVE-2026-99976;;"
	"CVE-2026-99975;;"
	"CVE-2026-99974;;"
	"CVE-2026-99973;;"
	"CVE-2026-99997;;"
	"CVE-2026-99996;;"
	"CVE-2026-99995;;"
	"CVE-2026-99994;;"
	"CVE-2026-99993;;"
	"CVE-2026-99992;LEAK;"
	"CVE-2026-99991;;"
	"CVE-2026-99990;;"
	"CVE-2026-99972;;"
	"CVE-2026-99989;;"
	"CVE-2026-99988;;"
	"CVE-2026-99987;;"
	"CVE-2026-99986;RC;"
	"CVE-2026-99985;;"
	"CVE-2026-99984;NPD, DoS;"
	"CVE-2026-99983;;"
	"CVE-2026-99982;;"
	"CVE-2026-99981;;"
	"CVE-2026-99980;;"
	"CVE-2026-99971;;"
	"CVE-2026-99925;;"
	"CVE-2026-99934;;"
	"CVE-2026-99933;;"
	"CVE-2026-99932;;"
	"CVE-2026-99931;ITD;"
	"CVE-2026-99930;LEAK;"
	"CVE-2026-99969;;"
	"CVE-2026-99968;;"
	"CVE-2026-99967;;"
	"CVE-2026-99966;;"
	"CVE-2026-99965;;"
	"CVE-2026-99929;;"
	"CVE-2026-99964;;"
	"CVE-2026-99963;;"
	"CVE-2026-99962;;"
	"CVE-2026-99961;LEAK;"
	"CVE-2026-99960;;"
	"CVE-2026-99959;IV;"
	"CVE-2026-99958;;"
	"CVE-2026-99957;IV;"
	"CVE-2026-99956;RC;"
	"CVE-2026-99955;H;"
	"CVE-2026-99928;;"
	"CVE-2026-99954;;"
	"CVE-2026-99953;;"
	"CVE-2026-99952;;"
	"CVE-2026-99951;;"
	"CVE-2026-99950;;"
	"CVE-2026-99949;ICU;"
	"CVE-2026-99948;;"
	"CVE-2026-99947;REFLEAK;"
	"CVE-2026-99946;ICU;"
	"CVE-2026-99945;;"
	"CVE-2026-99927;;"
	"CVE-2026-99944;DbZ, DoS;"
	"CVE-2026-99943;;"
	"CVE-2026-99942;REFCNT;"
	"CVE-2026-99941;;"
	"CVE-2026-99940;OOBR;"
	"CVE-2026-99939;;"
	"CVE-2026-99938;;"
	"CVE-2026-99937;IV;"
	"CVE-2026-99936;DoS, DL;"
	"CVE-2026-99935;OF;"
	"CVE-2026-99926;;"
	"CVE-2026-99879;;"
	"CVE-2026-99888;;"
	"CVE-2026-99887;;"
	"CVE-2026-99886;;"
	"CVE-2026-99885;;"
	"CVE-2026-99884;IV;"
	"CVE-2026-99924;;"
	"CVE-2026-99923;;"
	"CVE-2026-99922;;"
	"CVE-2026-99921;;"
	"CVE-2026-99920;;"
	"CVE-2026-99919;;"
	"CVE-2026-99883;;"
	"CVE-2026-99918;;"
	"CVE-2026-99917;;"
	"CVE-2026-99916;;"
	"CVE-2026-99915;;"
	"CVE-2026-99914;;"
	"CVE-2026-99913;;"
	"CVE-2026-99913;;"
	"CVE-2026-99912;;"
	"CVE-2026-99911;;"
	"CVE-2026-99910;NPD, DoS;"
	"CVE-2026-99909;;"
	"CVE-2026-99882;;"
	"CVE-2026-99908;;"
	"CVE-2026-99907;;"
	"CVE-2026-99906;;"
	"CVE-2026-99905;;"
	"CVE-2026-99904;BO;"
	"CVE-2026-99903;OOBR;"
	"CVE-2026-99902;;"
	"CVE-2026-99901;;"
	"CVE-2026-99900;IV;"
	"CVE-2026-99899;IV;"
	"CVE-2026-99881;;"
	"CVE-2026-99898;LEAK;"
	"CVE-2026-99897;LEAK;"
	"CVE-2026-99896;OF;"
	"CVE-2026-99895;OOBR;"
	"CVE-2026-99894;;"
	"CVE-2026-99893;;"
	"CVE-2026-99892;IV;"
	"CVE-2026-99891;;"
	"CVE-2026-99890;IV;"
	"CVE-2026-99889;IV;"
	"CVE-2026-99880;IV;"
	"CVE-2026-99834;OF;"
	"CVE-2026-99843;;"
	"CVE-2026-99842;;"
	"CVE-2026-99841;;"
	"CVE-2026-99840;;"
	"CVE-2026-99839;;"
	"CVE-2026-99878;;"
	"CVE-2026-99877;;"
	"CVE-2026-99876;OOBA;"
	"CVE-2026-99875;;"
	"CVE-2026-99874;IV;"
	"CVE-2026-99838;REFCNT;"
	"CVE-2026-99873;;"
	"CVE-2026-99872;;"
	"CVE-2026-99871;ITD;"
	"CVE-2026-99870;;"
	"CVE-2026-99869;IV;"
	"CVE-2026-99868;;"
	"CVE-2026-99867;;"
	"CVE-2026-99866;;"
	"CVE-2026-99865;;"
	"CVE-2026-99864;;"
	"CVE-2026-99837;DF;"
	"CVE-2026-99863;;"
	"CVE-2026-99862;;"
	"CVE-2026-99861;OOB, IBC;"
	"CVE-2026-99860;;"
	"CVE-2026-99859;;"
	"CVE-2026-99858;OOBW;"
	"CVE-2026-99857;;"
	"CVE-2026-99856;;"
	"CVE-2026-99855;;"
	"CVE-2026-99854;;"
	"CVE-2026-99836;;"
	"CVE-2026-99853;;"
	"CVE-2026-99852;;"
	"CVE-2026-99851;;"
	"CVE-2026-99850;;"
	"CVE-2026-99849;;"
	"CVE-2026-99848;NPD, DoS;"
	"CVE-2026-99847;IV;"
	"CVE-2026-99846;;"
	"CVE-2026-99845;;"
	"CVE-2026-99844;;"
	"CVE-2026-99835;;"
	"CVE-2026-99823;;"
	"CVE-2026-99832;;"
	"CVE-2026-99831;LEAK;"
	"CVE-2026-99830;;"
	"CVE-2026-99829;NPD, RC, DoS;"
	"CVE-2026-99828;;"
	"CVE-2026-99827;NPD, DoS;"
	"CVE-2026-99826;;"
	"CVE-2026-99825;;"
	"CVE-2026-99833;;"
	"CVE-2026-99824;;"
	"CVE-2026-99822;;"
	"CVE-2026-99821;Ob1;"
	"CVE-2026-99820;OOBA;"
	"CVE-2026-99819;OOBR;"
	"CVE-2026-99818;;"
	"CVE-2026-99817;;"
	"CVE-2026-99816;;"
	"CVE-2026-99815;IV;"
	"CVE-2026-99814;IV;"
	"CVE-2026-99812;OOBW;"
	"CVE-2026-99813;;"
)

ZEN_MULTIGEN_LRU_BASE_URI="https://github.com/torvalds/linux/compare/${ZEN_MULTIGEN_LRU_COMMITS}"
ZEN_MULTIGEN_LRU_COMMITS="${PATCH_ZEN_MULTIGEN_LRU_COMMIT_A}^..${PATCH_ZEN_MULTIGEN_LRU_COMMIT_D}" # [oldest,newest] [top,bottom]
ZEN_MULTIGEN_LRU_COMMITS_SHORT="${PATCH_ZEN_MULTIGEN_LRU_COMMIT_A:0:7}-${PATCH_ZEN_MULTIGEN_LRU_COMMIT_D:0:7}" # [oldest,newest] [top,bottom]
if [[ -n "${ZEN_KV}" ]] ; then
	ZEN_MULTIGEN_LRU_FN="zen-multigen_lru-${ZEN_KV}-${ZEN_MULTIGEN_LRU_COMMITS_SHORT}.patch"
	ZEN_MULTIGEN_LRU_SRC_URI="
		${ZEN_MULTIGEN_LRU_BASE_URI}.patch -> ${ZEN_MULTIGEN_LRU_FN}
	"
fi

ZEN_MUQSS_BASE_URI="https://github.com/torvalds/linux/commit/"
ZEN_SAUCE_BASE_URI="https://github.com/torvalds/linux/commit/"

CHKL_TIMESTAMPS+=(
	"app-crypt/rhash-9999"
	"media-gfx/graphicsmagick-9999"
	"net-misc/curl-9999"
	"net-misc/iputils-99999999"
	"sys-apps/findutils-9999"
	"sys-apps/util-linux-9999"
	"sys-kernel/linux-firmware-99999999"
	"sys-process/procps-9999"
)

inherit check-reqs dhms edo flag-o-matic multiprocessing python-single-r1 ot-kernel-kutils ot-kernel-pkgflags
inherit ot-kernel-driver-bundle sandbox-changes secure-version secure-version-python security-scan toolchain-funcs vf

if [[ "${PV}" =~ "9999" ]] ; then
	inherit git-r3
	IUSE+=" fallback-commit"
fi

# @FUNCTION: gen_zen_sauce_uris
# @DESCRIPTION:
# Generates zen secret sauce URIs
gen_zen_sauce_uris()
{
	local commits=(${@})
	local len="${#commits[@]}"
	local s=""
	local c
	for (( c=0 ; c < ${len} ; c+=1 )) ; do
		local id="${commits[c]}"
		s="
			${s}
			${ZEN_SAUCE_BASE_URI}${id}.patch
				-> zen-sauce-${ZEN_KV}-${id:0:7}.patch
		"
	done
	echo "$s"
}

if [[ -n "${ZEN_KV}" ]] ; then
	ZEN_SAUCE_URIS=$(gen_zen_sauce_uris "${PATCH_ZEN_SAUCE_COMMITS[@]}")
fi

S="${WORKDIR}/linux-${UPSTREAM_PV}-${EXTRAVERSION}"

DESCRIPTION="The ot-kernel package is a package consisting of community \
supported patches; eclass assisted profiles and environment variable \
tweakables; reproducible performance, security, stability; auto-configured \
kernel config based on installed ebuild-packages."
HOMEPAGE+="
https://github.com/orsonteodoro/oiledmachine-overlay/tree/master/sys-kernel/ot-sources
"

# I did a grep -i -r -e "SPDX" ./ | cut -f 3 -d ":" | sort | uniq
# and looked it up through github.com or my copy to confirm the license on the file.

# Solo licenses detected by:
#	`grep -E -r -e "SPDX.*GPL-2" ./ | grep -i -v "GPL"`
# Replace GPL-2 with SPDX identifier

# For kernel license templates see:
# https://github.com/torvalds/linux/tree/master/LICENSES
# See also https://github.com/torvalds/linux/blob/master/Documentation/process/license-rules.rst
LICENSE+=" GPL-2 Linux-syscall-note" #  Applies to whole source  \
	# that are GPL-2 compatible.  See paragraph 3 of the above link for details.
LICENSE+=" ( GPL-2 all-rights-reserved )" # See mm/list_lru.c
LICENSE+=" ( GPL-2+ all-rights-reserved )" # See drivers/gpu/drm/meson/meson_plane.c
LICENSE+=" ( all-rights-reserved BSD || ( GPL-2 BSD ) )" # See lib/zstd/compress.c
LICENSE+=" ( all-rights-reserved MIT || ( GPL-2 MIT ) )" # See drivers/gpu/drm/ttm/ttm_execbuf_util.c
LICENSE+=" ( custom GPL-2+ )" # See drivers/scsi/esas2r/esas2r_main.c, ... ; # \
	# Samples warranty/liability paragraphs from maybe EPL-2.0
LICENSE+=" 0BSD" # See lib/math/cordic.c
# It is missing SPDX: compared to the other all-rights-reserved files. \
LICENSE+=" all-rights-reserved" # See lib/dynamic_debug.c
LICENSE+=" BSD" # See include/linux/packing.h, ...
LICENSE+=" BSD-2" # See include/linux/firmware/broadcom/tee_bnxt_fw.h
LICENSE+=" Clear-BSD" # See drivers/net/wireless/ath/ath11k/core.h, ...
LICENSE+=" custom" # See crypto/cts.c
LICENSE+=" ISC" # See linux/drivers/net/wireless/ath/wil6210/trace.c, \
	# linux/drivers/net/wireless/ath/ath5k/Makefile, ...
LICENSE+=" LGPL-2.1" # See fs/ext4/migrate.c, ...
LICENSE+=" LGPL-2+ Linux-syscall-note" # See arch/x86/include/uapi/asm/mtrr.h
LICENSE+=" MIT" # See drivers/gpu/drm/drm_dsc.c
LICENSE+=" Prior-BSD-License" # See drivers/net/slip/slhc.c
LICENSE+=" unicode" # See fs/nls/mac-croatian.c ; 3 clause data files
LICENSE+=" Unlicense" # See tools/usb/ffs-aio-example/multibuff/device_app/aio_multibuff.c
LICENSE+=" ZLIB" # See lib/zlib_dfltcc/dfltcc.c, ...
LICENSE+=" || ( BSD GPL-2 )" # See lib/test_parman.c
LICENSE+=" || ( GPL-2 Apache-2.0 )" # See drivers/net/wireless/silabs/wfx/hif_api_cmd.h
LICENSE+=" || ( GPL-2 MIT )" # See lib/crypto/poly1305-donna32.c
LICENSE+=" || ( GPL-2 BSD-2 )" # See arch/x86/crypto/sha512-ssse3-asm.S
# The following licenses applies to individual files:
# The distro BSD license template does have all rights reserved and implied.
# The distro GPL licenses templates do not have all rights reserved but it's
# found in the headers.
# The distro MIT license template does not have all rights reserved.

SLOT=${SLOT:-${PV}}

# Upstream keeps reiserfs
IUSE+="
${EBUILD_REV}
${TRAINERS[@]/#/ot_kernel_trainers_}
big-endian bzip2 cpu_flags_arm_thumb cuda gost graphicsmagick gtk gzip imagemagick
intel-microcode linux-firmware lz4 lzma lzo +ncurses openssl pcc +reiserfs
xz zstd
"

REQUIRED_USE+="
	ot_kernel_trainers_2d? (
		pgo
	)
	ot_kernel_trainers_3d? (
		pgo
	)
	ot_kernel_trainers_crypto_std? (
		pgo
	)
	ot_kernel_trainers_crypto_kor? (
		pgo
	)
	ot_kernel_trainers_crypto_chn? (
		pgo
	)
	ot_kernel_trainers_crypto_rus? (
		pgo
	)
	ot_kernel_trainers_crypto_common? (
		pgo
	)
	ot_kernel_trainers_crypto_less_common? (
		pgo
	)
	ot_kernel_trainers_crypto_deprecated? (
		pgo
	)
	ot_kernel_trainers_custom? (
		pgo
	)
	ot_kernel_trainers_emerge1? (
		pgo
	)
	ot_kernel_trainers_emerge2? (
		pgo
	)
	ot_kernel_trainers_filesystem? (
		pgo
	)
	ot_kernel_trainers_memory? (
		pgo
	)
	ot_kernel_trainers_network? (
		pgo
	)
	ot_kernel_trainers_p2p? (
		pgo
	)
	ot_kernel_trainers_webcam? (
		pgo
	)
	ot_kernel_trainers_yt? (
		pgo
	)
"

RDEPEND+="
	intel-microcode? (
		>=sys-firmware/intel-microcode-${INTEL_MICROCODE_PV}
	)
	linux-firmware? (
		>=sys-kernel/linux-firmware-${LINUX_FIRMWARE_PV}
	)
"

DEPEND+="
	intel-microcode? (
		>=sys-firmware/intel-microcode-${INTEL_MICROCODE_PV}
	)
	linux-firmware? (
		>=sys-kernel/linux-firmware-${LINUX_FIRMWARE_PV}
	)
"
# lscpu needs sys-apps/util-linux
BDEPEND+="
	${PYTHON_DEPS}
	>=sys-apps/util-linux-${UTIL_LINUX_PV}
	dev-util/patchutils
	>=sys-apps/findutils-${FINDUTILS_PV}
	virtual/coreutils
	imagemagick? (
		>=media-gfx/imagemagick-${IMAGEMAGICK_PV}
		>=app-crypt/rhash-${RHASH_PV}
	)
	intel-microcode? (
		>=sys-firmware/intel-microcode-${INTEL_MICROCODE_PV}
	)
	graphicsmagick? (
		>=media-gfx/graphicsmagick-${GRAPHICSMAGICK_PV}[imagemagick]
		>=app-crypt/rhash-${RHASH_PV}
	)
"

if [[ -n "${C2TCP_VER}" ]] ; then
	PDEPEND+="
		deepcc? (
			sys-apps/deepcc
		)
		orca? (
			sys-apps/orca
		)
	"
fi

# TODO:
# Replace/remove unmaintained dependencies
# Replace net-p2p/ctorrent
# Replace net-analyzer/traceroute
# Deprecate sys-kernel/gostcrypt-linux-crypto
PDEPEND+="
	>=sys-apps/grep-${GREP_PV}[pcre]
	gost? (
		sys-kernel/gostcrypt-linux-crypto
	)
	ot_kernel_trainers_2d? (
		>=sys-apps/findutils-${FINDUTILS_PV}
		>=sys-process/procps-${PROCPS_PV}
		>=x11-misc/xscreensaver-${XSCREENSAVER_PV}[X]
	)
	ot_kernel_trainers_3d? (
		>=sys-apps/findutils-${FINDUTILS_PV}
		>=sys-process/procps-${PROCPS_PV}
		>=x11-misc/xscreensaver-${XSCREENSAVER_PV}[X,opengl]
		virtual/opengl
	)
	ot_kernel_trainers_crypto_std? (
		${PGT_CRYPTO_DEPEND}
	)
	ot_kernel_trainers_crypto_kor? (
		${PGT_CRYPTO_DEPEND}
	)
	ot_kernel_trainers_crypto_chn? (
		${PGT_CRYPTO_DEPEND}
	)
	ot_kernel_trainers_crypto_rus? (
		${PGT_CRYPTO_DEPEND}
	)
	ot_kernel_trainers_crypto_common? (
		${PGT_CRYPTO_DEPEND}
	)
	ot_kernel_trainers_crypto_less_common? (
		${PGT_CRYPTO_DEPEND}
	)
	ot_kernel_trainers_crypto_deprecated? (
		${PGT_CRYPTO_DEPEND}
	)
	ot_kernel_trainers_emerge1? (
		>=sys-apps/findutils-${FINDUTILS_PV}
	)
	ot_kernel_trainers_filesystem? (
		>=sys-apps/findutils-${FINDUTILS_PV}
	)
	ot_kernel_trainers_memory? (
		${PYTHON_DEPS}
		>=sys-apps/util-linux-${UTIL_LINUX_PV}
		>=sys-process/procps-${PROCPS_PV}
	)
	ot_kernel_trainers_network? (
		net-analyzer/traceroute
		>=net-misc/curl-${CURL_PV}
		>=net-misc/iputils-${IPUTILS_PV}
	)
	ot_kernel_trainers_p2p? (
		net-p2p/ctorrent
		>=sys-apps/util-linux-${UTIL_LINUX_PV}
		>=sys-process/procps-${PROCPS_PV}
	)
	ot_kernel_trainers_webcam? (
		>=media-libs/libv4l-${LIBV4L_PV}[utils]
		$(secure-version_gen_ffmpeg_depends '' '[encode,v4l]')
	)
	ot_kernel_trainers_yt? (
		${PYTHON_DEPS}
		$(python_gen_cond_dep '
			>=dev-python/selenium-'${PYTHON_SELENIUM_PV}'[${PYTHON_USEDEP}]
		')
		|| (
			(
				>=www-client/chromium-${CHROMIUM_PV}
			)
			(
				>=www-client/google-chrome-${GOOGLE_CHROME_PV}
				>=www-apps/chromedriver-bin-${GOOGLE_CHROME_PV}
			)
			(
				>=www-client/firefox-${FIREFOX_ESR_PV}
				>=net-misc/geckodriver-${GECKODRIVER_PV}
			)
		)
	)
	pcc? (
		sys-kernel/pcc
	)
"

gen_bbrv2_uris() {
	local s=""
	local c
	for c in ${BBRV2_COMMITS[@]} ; do
		s+=" ${BBRV2_BASE_URI}${c}.patch -> bbrv2-${BBRV2_VERSION}-${BBRV2_KV}-${c:0:7}.patch"
	done
	echo "${s}"
}
if [[ -n "${BBRV2_KV}" ]] ; then
	BBRV2_SRC_URIS=" "$(gen_bbrv2_uris)
fi

gen_bbrv3_uris() {
	local s=""
	local c
	for c in ${BBRV3_COMMITS[@]} ; do
		s+=" ${BBRV3_BASE_URI}${c}.patch -> bbrv3-${BBRV3_VERSION}-${BBRV3_KV}-${c:0:7}.patch"
	done
	echo "${s}"
}
if [[ -n "${BBRV3_KV}" ]] ; then
	BBRV3_SRC_URIS=" "$(gen_bbrv3_uris)
fi

is_zen_muquss_excluded() {
	local wanted_commit="${1}"
	local bad_commit
	for bad_commit in ${PATCH_ZEN_MUQSS_EXCLUDED_COMMITS[@]} ; do
		[[ "${bad_commit}" == "${wanted_commit}" ]] && return 0
	done
	return 1
}

gen_zen_muqss_uris() {
	local s=""
	local c
	for c in ${PATCH_ZEN_MUQSS_COMMITS[@]} ; do
		s+=" ${ZEN_MUQSS_BASE_URI}${c}.patch -> zen-muqss-${ZEN_KV}-${c:0:7}.patch"
	done
	echo "${s}"
}
if [[ -n "${ZEN_KV}" ]] ; then
	ZEN_MUQSS_SRC_URIS=" "$(gen_zen_muqss_uris)
fi

gen_ck_uris() {
	local s=""
	local c
	for c in ${CK_COMMITS[@]} ; do
		s+=" ${CK_BASE_URI}${c}.patch -> ck-${MUQSS_VER}-${CK_KV}-${c:0:7}.patch"
	done
	echo "${s}"
}
if [[ -n "${CK_KV}" ]] ; then
	CK_SRC_URIS=" "$(gen_ck_uris)
fi

gen_cfi_uris() {
	local s=""
	local c
	for c in ${CFI_COMMITS[@]} ; do
		s+=" ${CFI_BASE_URI}${c}.patch -> cfi-${CFI_KV}-${c:0:7}.patch"
	done
	echo "${s}"
}
if [[ -n "${CFI_KV}" ]] ; then
	CFI_SRC_URIS=" "$(gen_cfi_uris)
fi

gen_kcfi_uris() {
	local s=""
	local c
	for c in ${KCFI_COMMITS[@]} ; do
		s+=" ${CFI_BASE_URI}${c}.patch -> kcfi-${KCFI_KV}-${c:0:7}.patch"
	done
	echo "${s}"
}
if [[ -n "${KCFI_KV}" ]] ; then
	KCFI_SRC_URIS=" "$(gen_kcfi_uris)
fi


RESTRICT="mirror strip" # See ot-kernel_src_install() for reasons why stripping is not allowed.

# @FUNCTION: _fpatch
# @DESCRIPTION:
# Filtered patch
# @CODE
# Parameters:
# $1 - path of the patch
# @CODE
_fpatch() {
	local path="${1}"
	local msg_extra="${2}"
	if declare -f ot-kernel_filter_patch_cb > /dev/null ; then
		ot-kernel_filter_patch_cb "${path}" "${msg_extra}"
	else
		_dpatch "${PATCH_OPTS}" "${path}" "${msg_extra}"
	fi
}

# @FUNCTION: _dpatch
# @DESCRIPTION:
# Patch with die
_dpatch() {
	local opts="${1}"
	local path="${2}"
	local msg_extra="${3}"
einfo "Applying ${path} ${msg_extra}"
	patch ${opts} -i "${path}" || die
}

# @FUNCTION: _tpatch
# @DESCRIPTION:
# Patch with no die used for conflict resolution.
# Refrain from using it though because it requires periodic revaluation in
# larger patchsets that are not split which future FAILED hunks may not be
# caught.
_tpatch() {
	local opts="${1}"
	local path="${2}"
	local n_failures_expected="${3}" # must be the same as n_failures_actual (Part 1)
	local n_reversed_expected="${4}" # must be the same as n_reversed_actual (Part 2)
	local msg_extra="${5}"
einfo
einfo "Applying ${path} ${msg_extra}"
einfo "  with ${n_failures_expected} expected hunk(s) failed and"
einfo "  with ${n_reversed_expected} expected reversed / previous-patch detected"
einfo "which will be resolved or patched immediately."
einfo
einfo "These estimates may be far less than the actual."
einfo

	# Part 1
	local n_failures_actual=0
	local x_i
	for x_i in $(patch ${opts} --dry-run -i "${path}" \
		| grep -E -e "hunks? FAILED" | cut -f 1 -d " ") ; do
		n_failures_actual=$((${n_failures_actual}+${x_i}))
	done
	if (( ${n_failures_actual} != ${n_failures_expected} )) ; then
eerror
eerror "${path} needs a rebase. n_failures_actual=${n_failures_actual} \
n_failures_expected=${n_failures_expected}"
eerror
		die
	fi

	# Part 2
	local n_reversed_actual=$(patch ${opts} --dry-run -i "${path}" \
			| grep -F -e "Reversed (or previously applied) patch detected!" \
			| wc -l)
	if (( ${n_reversed_actual} != ${n_reversed_expected} )) ; then
eerror
eerror "${path} needs a rebase. n_reversed_actual=${n_reversed_actual} \
n_reversed_expected=${n_reversed_expected}"
eerror
		die
	fi

	if (( ${n_reversed_expected} > 0 )) ; then
		opts="-N ${opts}"
	fi

	patch ${opts} -i "${path}" || true
}

# @FUNCTION: ot-kernel_pkg_pretend
# @DESCRIPTION:
# Perform checks and warnings before emerging
ot-kernel_pkg_pretend() {
	if declare -f ot-kernel_pkg_pretend_cb > /dev/null ; then
		ot-kernel_pkg_pretend_cb
	fi
}

# @FUNCTION: _report_eol
# @DESCRIPTION:
# Reports the estimated End Of Life (EOL).  Sourced from
# https://www.kernel.org/category/releases.html
_report_eol() {
	if [[ "${KV_MAJOR_MINOR}" == "6.18" ]] ; then
einfo
einfo "The expected End Of Life (EOL) for the ${KV_MAJOR_MINOR} kernel series is"
einfo "Dec 2027."
einfo
einfo "Use the virtual/ot-sources-lts meta package to ensure proper updates in"
einfo "the same major.minor branch."
einfo
	elif [[ "${KV_MAJOR_MINOR}" == "6.12" ]] ; then
einfo
einfo "The expected End Of Life (EOL) for the ${KV_MAJOR_MINOR} kernel series is"
einfo "Dec 2026."
einfo
einfo "Use the virtual/ot-sources-lts meta package to ensure proper updates in"
einfo "the same major.minor branch."
einfo
	elif [[ "${KV_MAJOR_MINOR}" == "6.6" ]] ; then
einfo
einfo "The expected End Of Life (EOL) for the ${KV_MAJOR_MINOR} kernel series is"
einfo "Dec 2026."
einfo
einfo "Use the virtual/ot-sources-lts meta package to ensure proper updates in"
einfo "the same major.minor branch."
einfo
	elif [[ "${KV_MAJOR_MINOR}" == "6.1" ]] ; then
einfo
einfo "The expected End Of Life (EOL) for the ${KV_MAJOR_MINOR} kernel series is"
einfo "Dec 2027."
einfo
einfo "Use the virtual/ot-sources-lts meta package to ensure proper updates in"
einfo "the same major.minor branch."
einfo
	elif [[ "${KV_MAJOR_MINOR}" == "5.15" ]] ; then
einfo
einfo "The expected End Of Life (EOL) for the ${KV_MAJOR_MINOR} kernel series is"
einfo "Dec 2026."
einfo
einfo "Use the virtual/ot-sources-lts meta package to ensure proper updates in"
einfo "the same major.minor branch."
einfo
	elif [[ "${KV_MAJOR_MINOR}" == "5.10" ]] ; then
einfo
einfo "The expected End Of Life (EOL) for the ${KV_MAJOR_MINOR} kernel series is"
einfo "Dec 2026."
einfo
einfo "Use the virtual/ot-sources-lts meta package to ensure proper updates in"
einfo "the same major.minor branch."
einfo
	else
ewarn
ewarn "The ${KV_MAJOR_MINOR} kernel series is not a Long Term Support (LTS)"
ewarn "kernel.  It may suddenly stop receiving security updates completely"
ewarn "between a week to several months."
ewarn
einfo
einfo "Use the virtual/ot-sources-stable meta package to ensure a smooth"
einfo "update between stable releases differing between major.minor branches"
einfo
	fi
}

# @FUNCTION: check_zen_tune_deps
# @DESCRIPTION:
# Checks zen-tune's dependency on zen-sauce.  This function resolves
# commit dependencies (as in left commit requires right commit) only for
# the zen tune commit set.
#
# ot-kernel_load_config must be called before using this function.
#
check_zen_tune_deps() {
	local zen_tune_commit="${1}" # c in C, where C is all zen tune commits.
	local v="ZEN_SAUCE_WHITELIST"
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.10" ; then
		local p
		for p in ${PATCH_ZEN_TUNE_COMMITS_DEPS_ZEN_SAUCE[@]} ; do
			local zleft=$(echo "${p}" | cut -f 1 -d ":") # Left
			local zright=$(echo "${p}" | cut -f 2 -d ":") # Right
	# The left commit depends on right commit.
			if [[ "${zleft}" == "${zen_tune_commit}" ]] ; then
	# haystack =~ needle, where haystack is all commits in ZEN_SAUCE_WHITELIST
				if [[ \
					   "${!v}" =~ "${zright}" \
					|| "${!v}" =~ "${zright:0:7}" \
					|| "${!v}" =~ "*" \
					|| "${!v}" =~ "all" \
				]] ; then
					:
				else
eerror
eerror "zen-tune requires one of the following..."
eerror
eerror "  *"
eerror "  all"
eerror "  ${zright:0:7}"
eerror "  ${zright}"
eerror
eerror "be added to ${v} and also the zen-sauce USE flag to continue."
eerror
eerror "QA:  !v -> |${!v}|"
eerror
					die
				fi
			fi
		done
	fi
}

# @FUNCTION: zen_tune_setup
# @DESCRIPTION:
# Checks zen-tune's dependency on zen-sauce at pkg_setup
zen_tune_setup() {
	:
}

# @FUNCTION: zen_sauce_setup
# @DESCRIPTION:
# Checks the existance for the ZEN_SAUCE_WHITELIST variable
zen_sauce_setup() {
	if use zen-sauce ; then
		if [[ -z "${ZEN_SAUCE_WHITELIST}" ]] ; then
ewarn
ewarn "Detected empty ZEN_SAUCE_WHITELIST.  Some zen-sauce commits will not be"
ewarn "added."
ewarn
ewarn "For details, see metadata.xml"
ewarn "(or \`epkginfo -x ${PN}::oiledmachine-overlay\`)"
ewarn
		fi
	fi
}

verify_profraw_compatibility() {
	[[ "${CLANG_PGO_SUPPORTED}" == "1" ]] || return
einfo "Verifying profraw version compatibility"
	# The profiling data format is very version sensitive.
	# If wrong version, expect something like this:
	# warning: /usr/src/linux/vmlinux.profraw: unsupported instrumentation profile format version
	# error: no profile can be merged

# This data structure must be kept in sync.
# https://git.kernel.org/pub/scm/linux/kernel/git/kees/linux.git/tree/kernel/pgo/fs.c?h=for-next/clang/pgo#n63
# https://github.com/llvm/llvm-project/blob/main/compiler-rt/include/profile/InstrProfData.inc				# Search for INSTR_PROF_RAW_VERSION
# /usr/lib/llvm/${LLVM_SLOT}/include/llvm/ProfileData/InstrProfData.inc							# Search for INSTR_PROF_RAW_VERSION
	local PGO_SLOTS=( {18..13} )
	local found=0
	local x
	for x in "${PGO_SLOTS[@]}" ; do
		if in_iuse "llvm_slot_${x}" && ot-kernel_use "llvm_slot_${x}" ; then
			local pv=$(best_version "=llvm-core/llvm-${x}*" | sed -e "s|llvm-core/llvm-||g")
			found=1
			break
		fi
	done
	if (( ${found} == 0 )) ; then
eerror "The Clang PGO patch requires either LLVM 13 to 18."
eerror "Profraw v7 to v9 only supported."
eerror "Switch to llvm_slot_18 in both the USE flag and OT_KERNEL_USE."
		die
	fi
}

# @FUNCTION: ot-kernel_use
# @DESCRIPTION:
# Analog of use keyword but in the context of per build env
ot-kernel_use() {
	local u
	for u in ${OT_KERNEL_USE} ; do
		[[ "${u}" =~ ^"-" ]] && continue
		[[ "${u}" =~ ^"+" ]] && u="${u:1}"
		in_iuse "${u}" || continue
	# IUSE will say false if hard mask
		if use "${u}" && [[ "${1}" == "${u}" ]] ; then
			return 0
		fi
	done
	return 1
}

# @FUNCTION: ot-kernel_pkg_setup
# @DESCRIPTION:
# Perform checks, warnings, and initialization before emerging
ot-kernel_pkg_setup() {
	dhms_start

	local cpu_sched_name="CFS"
	ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" && cpu_sched_name="EEVDF"

ewarn
ewarn "The defaults use the ${cpu_sched_name} as the stock CPU scheduler per"
ewarn "build configuration."
ewarn
ewarn "The build configuration scheme has changed.  Please see"
ewarn "metadata.xml (or \`epkginfo -x ot-sources::oiledmachine-overlay\`) for"
ewarn "documentation to customize the per environment build variable and"
ewarn "patching process to build more secure and higher performant"
ewarn "configurations and to override the scheduler default."
ewarn
	_report_eol

	if [[ -n "${MITIGATION_URI}" ]] ; then
einfo "Security announcement date:  ${MITIGATION_DATE}"
einfo "Security vulnerabilities fixed:  ${MITIGATION_URI}"
	fi
	vf_show
	if [[ -n "${MITIGATION_URI}" ]] ; then
		local now=$(date +%s)
		local dhms_passed=$(dhms_get ${MITIGATION_LAST_UPDATE} ${now})
einfo "Time since the last security update:  ${dhms_passed}"
	fi

	python_setup

	if declare -f ot-kernel_pkg_setup_cb > /dev/null ; then
		ot-kernel_pkg_setup_cb
	fi
	if in_iuse "zen-sauce" ; then
		if use zen-sauce ; then
			zen_sauce_setup
			zen_tune_setup
		fi
	fi
	if [[ "${PV}" =~ "9999" ]] ; then
		sandbox-changes_no_network_sandbox "To download from a live source"
	fi

	if [[ -n "${OT_KERNEL_LOGO_URI}" ]] ; then
		sandbox-changes_no_network_sandbox "To download logos"
	fi

	if in_iuse "tresor" ; then
		if [[ -z "${OT_KERNEL_DEVELOPER}" ]] && use tresor && ! tc-is-cross-compiler ; then
			if [[ "${arch}" == "x86" ]] ; then
				if ! grep -F -q "sse2" "/proc/cpuinfo" ; then
ewarn "Tresor for i686 requires SSE2 CPU support."
#					die
				fi
				if ! grep -F -q "mmx" "/proc/cpuinfo" ; then
ewarn "Tresor for i686 requires MMX CPU support."
#					die
				fi
			elif [[ "${arch}" == "x86_64" ]] && ! ot-kernel_use "cpu_flags_x86_aes" ; then
				if ! grep -F -q "sse2" "/proc/cpuinfo" ; then
ewarn "Tresor for x86_64 requires SSE2 CPU support."
#					die
				fi
				if ! grep -F -q "mmx" "/proc/cpuinfo" ; then
ewarn "Tresor for x86_64 requires MMX CPU support."
#					die
				fi
			elif [[ "${arch}" == "x86_64" ]] && ot-kernel_use "cpu_flags_x86_aes" ; then
				if ! grep -F -q "aes" "/proc/cpuinfo" ; then
ewarn "Tresor for x86_64 with aesni requires AES-NI CPU support."
#					die
				fi
				if ! grep -F -q "sse2" "/proc/cpuinfo" ; then
ewarn "Tresor for x86_64 with aesni requires SSE2 CPU support."
#					die
				fi
			fi
		fi
	fi

	if in_iuse "clang" ; then
		if use clang ; then
			verify_profraw_compatibility
		fi
	fi

	if ot-kernel_has_version "sys-boot/mokutil" ; then
		if ! ( mokutil --test-key "${OT_KERNEL_PUBLIC_KEY}" | grep "is already enrolled" ) ; then
ewarn "Did not find key in MOK"
			if [[ "${OT_KERNEL_ADD_KEY_TO_MOK}" ]] ; then
einfo "Auto adding key in MOK"
				mokutil --root-pw -import "${OT_KERNEL_PUBLIC_KEY}" || die
			fi
		fi
	fi

	if (( $(find "/etc/portage/ot-sources/${KV_MAJOR_MINOR}/" -type f -name "env" | wc -l) == 0 )) ; then
eerror
eerror "Missing per extraconfig env file."
eerror "See the 'The config file-directory structure' section metadata.xml"
eerror "(or \`epkginfo -x ${PN}::oiledmachine-overlay\`) for instructions for"
eerror "creating per extraconfig env files."
eerror
		die
	fi

#
# PGO transfer paths overview:
#
# In memory PGO profile -> outside ebuild cache
# outside ebuild cache -> inside ebuild staging area
#
	dump_profraw
	dump_gcda

	export PATH_ORIG="${PATH}"
}

# @FUNCTION: dump_profraw
# @DESCRIPTION:
# Copies the profraw for Clang PGO.
# It has to be done outside of the sandbox.
dump_profraw() {
	[[ "${CLANG_PGO_SUPPORTED}" == "1" ]] || return
	if [[ "${FORCE_PGO_PHASE}" =~ ("PGI"|"PGO"|"PG0") ]] ; then
		return
	fi
	local profraw_spath
	local profraw_spath="/sys/kernel/debug/pgo/vmlinux.profraw" # new patch
	if ! [[ -e "${profraw_spath}" ]] ; then
		profraw_spath="/sys/kernel/debug/pgo/profraw" # old patch
	fi
	[[ -e "${profraw_spath}" ]] || return
	local arch=$(cat "/proc/version" | cut -f 3 -d " ")
	arch="${arch##*-}"
	local extraversion=$(cat "/proc/version" | cut -f 3 -d " " | sed -e "s|-${arch}||g" | cut -f 2- -d "-")
	local version=$(cat "/proc/version" | cut -f 3 -d " " | cut -f 1 -d "-")
	[[ "${version}" != "${MY_PV}" ]] && return
	local profraw_dpath="${OT_KERNEL_PGO_DATA_DIR}/${extraversion}-${arch}/llvm/vmlinux.profraw"
	if [[ "${FORCE_PGO_PHASE}" =~ ("PGI"|"PG0") ]] ; then
		rm -rf "${OT_KERNEL_PGO_DATA_DIR}/${extraversion}-${arch}/llvm"
	fi
	mkdir -p "${OT_KERNEL_PGO_DATA_DIR}/${extraversion}-${arch}/llvm" || die
	if [[ -e "${profraw_spath}" ]] ; then
		cat "${profraw_spath}" > "${profraw_dpath}" 2>/dev/null || true
	fi
	if [[ -e "${profraw_spath}" && ! -e "${profraw_dpath}" ]] ; then
einfo "Copying ${profraw_spath}"
		cat "${profraw_spath}" > "${profraw_dpath}" || die
		chmod 0644 "${profraw_dpath}" || die
	else
		if [[ -e "${profraw_dpath}" ]] ; then
einfo
einfo "Using a cached ${profraw_dpath}.  Delete *.profraw and *.profdata if"
einfo "stale or to force a PGO profile update."
einfo
		fi
	fi
	chown -R "portage:portage" "${OT_KERNEL_PGO_DATA_DIR}"
}

# @FUNCTION: dump_gcda
# @DESCRIPTION:
# Copies the profraw for GCC PGO.
# It has to be done outside of the sandbox.
dump_gcda() {
#/sys/kernel/debug/gcov/var/tmp/portage/sys-kernel/ot-sources-6.5.2/work/linux-6.5.2-builder/sound/usb/clock.gcno ; symlink to deleted file
#/sys/kernel/debug/gcov/var/tmp/portage/sys-kernel/ot-sources-6.5.2/work/linux-6.5.2-builder/sound/usb/clock.gcda ; profile data
	local workdir
	local s
	[[ -e "/sys/kernel/debug/gcov/var" ]] || return
	cd "/sys/kernel/debug/gcov" || die
	local arch=$(cat "/proc/version" | cut -f 3 -d " ")
	arch="${arch##*-}"
	local extraversion=$(cat "/proc/version" | cut -f 3 -d " " | sed -e "s|-${arch}||g" | cut -f 2- -d "-")
	local version=$(cat "/proc/version" | cut -f 3 -d " " | cut -f 1 -d "-")
	[[ "${version}" != "${MY_PV}" ]] && return
	if [[ "${FORCE_PGO_PHASE}" =~ ("PGI"|"PG0") ]] ; then
		rm -rf "${OT_KERNEL_PGO_DATA_DIR}/${extraversion}-${arch}/gcc"
	fi
	mkdir -p "${OT_KERNEL_PGO_DATA_DIR}/${extraversion}-${arch}/gcc" || true
	local n_gcda=$(find "${OT_KERNEL_PGO_DATA_DIR}/${extraversion}-${arch}/gcc" -name "*.gcda" 2>/dev/null | wc -l)
	[[ -z "${n_gcda}" ]] && n_gcda=0
	if (( ${n_gcda} == 0 )) ; then
einfo "Copying GCC profile data"
		IFS=$'\n'
		local L=(
			$(find . -type f -name "*.gcda")
		)
		local f
		for f in ${L[@]} ; do
			local new_fn=$(echo "${f}" \
				| sed -e "s|^\.||g" \
				| sed -e "s|/|#|g")
			cat \
				"${f}" \
				> \
				"${OT_KERNEL_PGO_DATA_DIR}/${extraversion}-${arch}/gcc/${new_fn}" \
				|| die
		done
		IFS=$' \t\n'
	else
		if [[ -e "${OT_KERNEL_PGO_DATA_DIR}/${extraversion}-${arch}/gcc" ]] ; then
einfo
einfo "Using a cached GCC profile data from"
einfo "${OT_KERNEL_PGO_DATA_DIR}/${extraversion}-${arch}/gcc.  Delete *.gcda if"
einfo "stale or to force a PGO profile update."
einfo
		fi
	fi
	chown -R "portage:portage" "${OT_KERNEL_PGO_DATA_DIR}"
}

# @FUNCTION: get_current_tag_for_k_major_minor_branch
# @DESCRIPTION:
# Gets the tag name at HEAD
get_current_tag_for_k_major_minor_branch() {
	d="${EDISTDIR}/ot-sources-src/linux"
	pushd "${d}" >/dev/null 2>&1 || die
		echo $(git --no-pager tag --points-at HEAD)
	popd >/dev/null 2>&1 || die
}

# @FUNCTION: get_current_commit_for_k_major_minor_branch
# @DESCRIPTION:
# Gets the commit ID at HEAD
get_current_commit_for_k_major_minor_branch() {
	d="${EDISTDIR}/ot-sources-src/linux"
	pushd "${d}" >/dev/null 2>&1 || die
		echo $(git rev-parse HEAD)
	popd >/dev/null 2>&1 || die
}

# @FUNCTION: ot-kernel_unpack_live
# @DESCRIPTION:
# Fetches a live copy of the linux kernel repo.
ot-kernel_unpack_live() {
einfo "Fetching the vanilla Linux kernel sources.  It may take hours."

	if use fallback-commit && [[ -n "${LINUX_SOURCES_FALLBACK_COMMIT}" ]] ; then
		EGIT_COMMIT="${LINUX_SOURCES_FALLBACK_COMMIT}"
	fi
	EGIT_BRANCH="master"
	EGIT_REPO_URI=${EGIT_LINUX_SOURCES_URI:-"https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git"}
	EGIT_CHECKOUT_DIR="${S}"

	git-r3_fetch
	git-r3_checkout

	cd "${S}" || die
}

# @FUNCTION: ot-kernel_unpack_tarball
# @DESCRIPTION:
# Unpacks the main tarball
ot-kernel_unpack_tarball() {
	cd "${WORKDIR}" || die
	unpack "${KERNEL_SERIES_TARBALL_FN}"
}

# @FUNCTION: ot-kernel_unpack_point_releases
# @DESCRIPTION:
# Unpacks all point release tarballs
ot-kernel_unpack_point_releases() {
	cd "${T}" || die
	local p
	for p in ${KERNEL_PATCH_FNS_EXT[@]} ; do
		unpack "${p}"
	done
}

# @FUNCTION: apply_rt
# @DESCRIPTION:
# Apply the PREEMPT_RT patches.
apply_rt() {
	if [[ \
		   "${arch}" == "arm" \
		|| "${arch}" == "arm64" \
		|| "${arch}" == "powerpc" \
		|| "${arch}" == "x86" \
		|| "${arch}" == "x86_64" \
	]] ; then
einfo "Applying PREEMPT_RT patches"
	else
einfo "Skipping PREEMPT_RT patches which is not supported for ARCH=${arch}"
		return
	fi
	mkdir -p "${T}/rt" || die
	pushd "${T}/rt" >/dev/null 2>&1 || die
		if [[ -e "${EDISTDIR}/${RT_FN}" ]] ; then
			unpack "${EDISTDIR}/${RT_FN}"
		elif [[ -e "${EDISTDIR}/${RT_ALT_FN}" ]] ; then
			unpack "${EDISTDIR}/${RT_ALT_FN}"
		fi
	popd >/dev/null 2>&1 || die
	local p
	for p in $(cat "${T}/rt/patches/series" | grep -E -e "^[^#]") ; do
		_fpatch "${T}/rt/patches/${p}"
	done
}

# @FUNCTION: apply_zen_sauce
# @DESCRIPTION:
# Applies whitelisted zen sauce patches.
apply_zen_sauce() {
	local whitelisted=""
	local blacklisted=""

	local c
	for c in "${ZEN_SAUCE_WHITELIST}" ; do
	# Add commit hashes only
		[[ "${c}" == "*" ]] && continue
		[[ "${c}" == "all" ]] && continue
		[[ "${c}" == "zen-sauce" ]] && continue
		[[ "${c}" == "zen-tune" ]] && continue
		whitelisted+=" ${c:0:7}"
	done

	for c in "${ZEN_SAUCE_BLACKLIST}" ; do
	# Add commit hashes only
		[[ "${c}" == "*" ]] && continue
		[[ "${c}" == "all" ]] && continue
		[[ "${c}" == "zen-sauce" ]] && continue
		[[ "${c}" == "zen-tune" ]] && continue
		blacklisted+=" ${c:0:7}"
	done

	if [[ "${CFLAGS}" =~ "-O3" ]] ; then
		local key="str_${KV_MAJOR_MINOR//./_}_${extraversion}"
		_OT_KERNEL_O3_PROVIDER["${key}"]="zen-sauce"
		if ver_test "${KV_MAJOR_MINOR}" "-eq" "4.19" ; then
			whitelisted+=" ${PATCH_O3_CO_COMMIT:0:7}"
			whitelisted+=" ${PATCH_O3_RO_COMMIT:0:7}"
		else
			whitelisted+=" ${PATCH_ALLOW_O3_COMMIT:0:7}"
		fi
	fi

	local kcp_provider=$(ot-kernel_get_kcp_provider)
	if ! [[ "${kcp_provider}" =~ "zen-sauce" ]] ; then
		blacklisted+=" ${PATCH_KCP_COMMIT:0:7}"
	fi

	if in_iuse "zen-sauce" ; then
		local bl_all_zen_sauce=0
		local bl_all_zen_tune=0
		local wl_all_zen_sauce=0
		local wl_all_zen_tune=0
		for c in "${ZEN_SAUCE_BLACKLIST}" ; do
			if [[ \
				   "${c}" == "*" \
				|| "${c}" == "all" \
				|| "${c}" == "zen-tune" \
			]] ; then
				bl_all_zen_tune=1
			fi
			if [[ \
				   "${c}" == "*" \
				|| "${c}" == "all" \
				|| "${c}" == "zen-sauce" \
			]] ; then
				bl_all_zen_sauce=1
			fi
		done
		for c in "${ZEN_SAUCE_WHITELIST}" ; do
			if [[ \
				   "${c}" == "*" \
				|| "${c}" == "all" \
				|| "${c}" == "zen-tune" \
			]] ; then
				wl_all_zen_tune=1
			fi
			if [[ \
				   "${c}" == "*" \
				|| "${c}" == "all" \
				|| "${c}" == "zen-sauce" \
			]] ; then
				wl_all_zen_sauce=1
			fi
		done

		if ot-kernel_use "zen-sauce" && (( ${bl_all_zen_tune} == 1 )) ; then
			for c in "${PATCH_ZEN_TUNE_COMMITS[@]}" ; do
				blacklisted+=" ${c:0:7}"
			done
		fi
		if ot-kernel_use "zen-sauce" && (( ${bl_all_zen_sauce} == 1 )) ; then
			for c in "${PATCH_ZEN_SAUCE_COMMITS[@]}" ; do
				blacklisted+=" ${c:0:7}"
			done
		fi
		if ot-kernel_use "zen-sauce" && (( ${wl_all_zen_tune} == 1 )) ; then
			for c in "${PATCH_ZEN_TUNE_COMMITS[@]}" ; do
				whitelisted+=" ${c:0:7}"
			done
		fi
		if ot-kernel_use "zen-sauce" && (( ${wl_all_zen_sauce} == 1 )) ; then
			for c in "${PATCH_ZEN_SAUCE_COMMITS[@]}" ; do
				whitelisted+=" ${c:0:7}"
			done
		fi
	fi

	local use_blacklisted+=" ${PATCH_ZEN_SAUCE_BLACKLISTED_COMMITS[@]}"

	whitelisted=$(echo "${whitelisted}" \
		| tr " " "\n" \
		| sort \
		| uniq \
		| tr "\n" " ")
	blacklisted=$(echo "${blacklisted}" \
		| tr " " "\n" \
		| sort \
		| uniq \
		| tr "\n" " ")
	use_blacklisted=$(echo "${use_blacklisted}" \
		| tr " " "\n" \
		| sort \
		| uniq \
		| tr "\n" " ")

einfo "Applying zen-sauce patches"
	local has_use_flag_patch=0
	for c in ${PATCH_ZEN_SAUCE_COMMITS[@]} ; do
		local subject=$(grep -e "^Subject:" "${EDISTDIR}/zen-sauce-${ZEN_KV}-${c:0:7}.patch" \
			| head -n 1 \
			| sed -e "s|^Subject: ||")
		local is_whitelisted=0
		local c_wl
		for c_wl in ${whitelisted[@]} ; do
			if [[ "${c:0:7}" == "${c_wl:0:7}" ]] ; then
				is_whitelisted=1
				break
			fi
		done
		(( ${is_whitelisted} == 0 )) && continue

		local is_blacklisted=0
		if [[ -n "${#use_blacklisted}" ]] ; then
			local c_bl
			for c_bl in ${use_blacklisted} ; do
				if [[ "${c:0:7}" == "${c_bl:0:7}" ]] ; then
ewarn "Skipping zen-sauce ${c} -- ${subject} -- Use the USE flag instead."
					has_use_flag_patch=1
					is_blacklisted=1
					break
				fi
			done
		fi
		(( ${is_blacklisted} == 1 )) && continue

		local is_blacklisted=0
		if [[ -n "${#blacklisted}" ]] ; then
			local c_bl
			for c_bl in ${blacklisted} ; do
				if [[ "${c:0:7}" == "${c_bl:0:7}" ]] ; then
ewarn "Skipping zen-sauce ${c} -- ${subject}"
					is_blacklisted=1
					break
				fi
			done
		fi
		(( ${is_blacklisted} == 1 )) && continue

		_fpatch "${EDISTDIR}/zen-sauce-${ZEN_KV}-${c:0:7}.patch" "-- ${subject}"
	done
	if (( ${has_use_flag_patch} == 1 )) ; then
ewarn
ewarn "Rows marked \"USE flag\" should be applied with both the USE flag"
ewarn "and OT_KERNEL_USE instead.  Please remove these IDs from the"
ewarn "ZEN_SAUCE_WHITELIST.  This is to ensure the BDEPENDS/RDEPENDS/DEPENDs"
ewarn "are met."
ewarn
	fi
}

# @FUNCTION: apply_cfi
# @DESCRIPTION:
# Adds cfi protection for the x86-64 platform
apply_cfi() {
	local c
	for c in ${CFI_COMMITS[@]} ; do
		_fpatch "${EDISTDIR}/cfi-${CFI_KV}-${c:0:7}.patch"
	done
}

# @FUNCTION: apply_custom_logo
# @DESCRIPTION:
# Adds custom logo patch
apply_custom_logo() {
	if [[ -n "${OT_KERNEL_LOGO_URI}" ]] ; then
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "7.0" ; then
			_fpatch "${FILESDIR}/custom-logo-for-7.0.patch"
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.2" ; then
			_fpatch "${FILESDIR}/custom-logo-for-6.1.patch"
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.19" ; then
			_fpatch "${FILESDIR}/custom-logo-for-4.19.patch"
		else
			_fpatch "${FILESDIR}/custom-logo-for-4.14.patch"
		fi
	fi
}

# @FUNCTION: apply_kcfi
# @DESCRIPTION:
# Adds kcfi protection for the x86-64 platform
apply_kcfi() {
	local c
	for c in ${KCFI_COMMITS[@]} ; do
		_fpatch "${EDISTDIR}/kcfi-${KCFI_KV}-${c:0:7}.patch"
	done
}

# @FUNCTION: apply_bbrv2
# @DESCRIPTION:
# Adds BBRv2 to have ~ 1% retransmits in comparison to BBRv1 at ~ 5%
# the expense of some bandwidth (~ 10 mbps) relative to BBR but significantlly
# better than CUBIC.  BBRv1 will will still maintain ~ 38% throughput after
# some packet loss 3% but CUBIC will have < 1% thoughput when there is a
# few percent of packet loss.
apply_bbrv2() {
	local c
	for c in ${BBRV2_COMMITS[@]} ; do
		_fpatch "${EDISTDIR}/bbrv2-${BBRV2_VERSION}-${BBRV2_KV}-${c:0:7}.patch"
		rm config.gce 2>/dev/null # It was included in the bbrv2 patch.
	done
}

# @FUNCTION: apply_bbrv3
# @DESCRIPTION:
# Adds BBRv3 to have 12% reduction in retransmission, 0.2% lower latency, +/- 1%
# throughput with all figures relative to BBRv1.
apply_bbrv3() {
	local c
	for c in ${BBRV3_COMMITS[@]} ; do
		_fpatch "${EDISTDIR}/bbrv3-${BBRV3_VERSION}-${BBRV3_KV}-${c:0:7}.patch"
		rm config.gce 2>/dev/null # It was included in the bbrv2 patch.
	done
}

# @FUNCTION: apply_multigen_lru
# @DESCRIPTION:
# Uses multigenerational LRU to improve page reclamation.
apply_multigen_lru() {
	_fpatch "${EDISTDIR}/${MULTIGEN_LRU_FN}"
}

# @FUNCTION: apply_zen_multigen_lru
# @DESCRIPTION:
# Uses zen's modified multigenerational LRU to improve page reclamation.
apply_zen_multigen_lru() {
	_fpatch "${EDISTDIR}/${ZEN_MULTIGEN_LRU_FN}"
}

# @FUNCTION: ot-kernel_get_kcp_provider
# @DESCRIPTION:
# Gets the kernel_compiler_patch_provider.
ot-kernel_get_kcp_provider() {
	local kcp_provider
	if [[ "${PV}" =~ "9999" ]] ; then
	# KERNEL_KERNEL is not a mistake.
		kcp_provider="${OT_KERNEL_KERNEL_COMPILER_PATCH_PROVIDER:-none}"
	else
		kcp_provider="${OT_KERNEL_KERNEL_COMPILER_PATCH_PROVIDER:-graysky2}"
	fi
	echo "${kcp_provider}"
}

# @FUNCTION: _filter_genpatches
# @DESCRIPTION:
# Applies a genpatch if not blacklisted.
#
# Define GENPATCHES_BLACKLIST as a space seperated string in make.conf or
# as a per-package env
#
# For example,
# GENPATCHES_BLACKLIST="2500 2600"
_filter_genpatches() {
	P_GENPATCHES_BLACKLIST=""
	if ! ot-kernel_use "genpatches_1510" ; then
	# Possibly locks up computer during OOM tests
		P_GENPATCHES_BLACKLIST+=" 1510"
	fi

	# Already applied since 5.13.14
	P_GENPATCHES_BLACKLIST+=" 2700"
	local kcp_provider=$(ot-kernel_get_kcp_provider)
	if ! [[ "${kcp_provider}" =~ "genpatches" ]] ; then
	# Already applied 5010-5013 GraySky2's kernel_compiler_patches
		P_GENPATCHES_BLACKLIST+=" 5010 5011 5012 5013"
	fi

	# A different Genpatches 1500 was banned for clang-pgo
	# The ID system is unreliable.  It will reuse an ID when it should not.

	if [[ "${KV_MAJOR_MINOR}" == "4.19" ]] ; then
	# Patch failures
		P_GENPATCHES_BLACKLIST+=" 2600"
	elif [[ "${KV_MAJOR_MINOR}" == "5.4" ]] ; then
	# Patch failures
		P_GENPATCHES_BLACKLIST+=" 2600"
	fi
	# Already applied 5000-5007 ZSTD patches
	P_GENPATCHES_BLACKLIST+=" 5000 5001 5002 5003 5004 5005 5006 5007"
	# Already applied bmq.
	P_GENPATCHES_BLACKLIST+=" 5020 5021"
	# Already applied the pelt.h patch conditionally.
	P_GENPATCHES_BLACKLIST+=" 5022"
	if declare -f ot-kernel_filter_genpatches_blacklist_cb > /dev/null ; then
	# Disable failing patches
		P_GENPATCHES_BLACKLIST+=$(ot-kernel_filter_genpatches_blacklist_cb)
	fi

	#if [[ "${KV_MAJOR_MINOR}" == "6.6" && "${PV}" =~ "9999" ]] ; then
	#	P_GENPATCHES_BLACKLIST+=" 1500" # fail to patch
	#fi

	P_GENPATCHES_BLACKLIST+=" 1800" # Already applied upstream

	pushd "${d}" >/dev/null 2>&1 || die
		local f
		for f in $(ls -1) ; do
#einfo "Processing ${f}"
			if [[ "${f}" =~ \.patch$ ]] ; then
				local l=$(echo "${f}" | cut -f 1 -d"_")
				if (( ${l} < 1500 )) ; then
					# vanilla kernel inc patches
					# already applied
					continue
				fi
				local is_blacklisted
				is_blacklisted=0
				local x
				for x in ${P_GENPATCHES_BLACKLIST} ; do
					if [[ "${l}" == "${x}" ]] ; then
						is_blacklisted=1
						break
					fi
				done
				if [[ "${is_blacklisted}" == "1" ]] ; then
ewarn "Skipping genpatches ${f}"
					continue
				fi

				is_blacklisted=0
				for x in ${GENPATCHES_BLACKLIST} ; do
					if [[ "${l}" == "${x}" ]] ; then
						is_blacklisted=1
						break
					fi
				done
				if [[ "${is_blacklisted}" == "1" ]] ; then
ewarn "Skipping genpatches ${f}"
					continue
				fi

				pushd "${BUILD_DIR}" >/dev/null 2>&1 || die
					_fpatch "${d}/${f}"
				popd >/dev/null 2>&1 || die
			fi
		done
	popd >/dev/null 2>&1 || die
}

# @FUNCTION: apply_bmq
# @DESCRIPTION:
# Apply the BMQ CPU scheduler patchset.
apply_bmq() {
	cd "${BUILD_DIR}" || die
einfo "Applying bmq"
	_fpatch "${EDISTDIR}/${BMQ_FN}"
}

# @FUNCTION: apply_ck
# @DESCRIPTION:
# applies the ck patchset
apply_ck() {
	local c
	for c in ${CK_COMMITS[@]} ; do
		local blacklisted=0
		local b
		for b in ${CK_COMMITS_BLACKLISTED_COMMITS[@]} ; do
			if [[ "${c}" == "${b}" ]] ; then
				blacklisted=1
				break
			fi
			if ver_test "${KV_MAJOR_MINOR}" "-eq" "4.14" ; then
				if ! ot-kernel_use "bfq-mq" ; then
					local b2
					for b2 in ${CK_BFQ_MQ[@]} ; do
						if [[ "${c}" == "${b2}" ]] ; then
							blacklisted=1
							break
						fi
					done
				fi
			fi
			(( ${blacklisted} == 1 )) && break
		done
		(( ${blacklisted} == 1 )) && continue
		_fpatch "${EDISTDIR}/ck-${MUQSS_VER}-${CK_KV}-${c:0:7}.patch"
	done
}

# @FUNCTION: apply_genpatches
# @DESCRIPTION:
# Apply the base genpatches patchset.
apply_genpatches() {
	local d
	if [[ "${PV}" =~ "9999" ]] ; then
einfo "Using genpatches from repo"
		EGIT_REPO_URI="https://anongit.gentoo.org/git/proj/linux-patches.git"
		if use fallback-commit && [[ -n "GENPATCHES_FALLBACK_COMMIT" ]] ; then
			EGIT_COMMIT="${GENPATCHES_FALLBACK_COMMIT}"
			EGIT_CHECKOUT_DIR="${T}/linux-patches-${KV_MAJOR_MINOR}-${EGIT_COMMIT:0:7}"
		else
			EGIT_CHECKOUT_DIR="${T}/linux-patches-${KV_MAJOR_MINOR}-head"
		fi
		EGIT_BRANCH=$(ver_cut "1-2" "${MY_PV}")

		git-r3_fetch
		git-r3_checkout
		d="${EGIT_CHECKOUT_DIR}"
		[[ "${d}/0000_README" ]] || die
	else
einfo "Using genpatches from tarball"
		local dn="${GENPATCHES_FN%.tar.bz2}"
		local d="${T}/${dn}"
		if [[ ! -d "${d}" ]] ; then
			mkdir -p "${d}" || die
			cd "${d}" || die
			unpack "${GENPATCHES_FN}"
		fi
		d="${T}/${dn}/${dn}"
	fi
einfo "Applying the genpatches"
	cd "${BUILD_DIR}" || die
	_filter_genpatches
}

# @FUNCTION: apply_o3
# @DESCRIPTION:
# Apply the O3 patchset.
#
# ot-kernel_apply_o3_fixes - callback for fix to O3 patches
#
apply_o3() {
	cd "${BUILD_DIR}" || die
	if ver_test "${KV_MAJOR_MINOR}" "-eq" "4.14" ; then
		local key="str_${KV_MAJOR_MINOR//./_}_${extraversion}"
		_OT_KERNEL_O3_PROVIDER["${key}"]="zen-sauce-4.14"
		# fix patch
		sed -e 's|-1028,6 +1028,13|-1076,6 +1076,13|' \
			"${EDISTDIR}/${O3_CO_FN}" \
			> "${T}/${O3_CO_FN}" || die

einfo "Applying O3"
einfo "Applying ${O3_CO_FN}"
		_fpatch "${T}/${O3_CO_FN}"

einfo "Applying ${O3_RO_FN}"
		mkdir -p drivers/gpu/drm/amd/display/dc/basics/
		# trick patch for unattended patching
		touch drivers/gpu/drm/amd/display/dc/basics/logger.c
		_fpatch "${EDISTDIR}/${O3_RO_FN}"
	fi
}

# @FUNCTION: apply_pds
# @DESCRIPTION:
# Apply the PDS CPU scheduler patchset.
apply_pds() {
	cd "${BUILD_DIR}" || die
einfo "Applying PDS"
	_fpatch "${EDISTDIR}/${PDS_FN}"
}

# @FUNCTION: apply_prjc
# @DESCRIPTION:
# Apply the Project C CPU scheduler patchset.
apply_prjc() {
	cd "${BUILD_DIR}" || die
einfo "Applying Project C"
	_fpatch "${EDISTDIR}/${PRJC_FN}"
}

# @FUNCTION: apply_tresor
# @DESCRIPTION:
# Apply the TRESOR AES cold boot resistant patchset.
#
# ot-kernel_apply_tresor_fixes - callback to apply tresor fixes
#
apply_tresor() {
	[[ "${arch}" == "x86_64" || "${arch}" == "x86" ]] || return
	cd "${BUILD_DIR}" || die
	local platform

	if [[ "${TRESOR_TARGET_OVERRIDE}" == "x86_64_aesni_256" ]] ; then
		# For development
einfo "Applying TRESOR for x86_64 with AES-NI"
		platform="aesni"
	elif [[ "${TRESOR_TARGET_OVERRIDE}" == "x86_64_generic_256" ]] ; then
		# For development
einfo "Applying TRESOR for x86_64"
		platform="i686"
	elif [[ "${TRESOR_TARGET_OVERRIDE}" == "x86_64_generic_128" ]] ; then
		# For development
einfo "Applying TRESOR for x86_64"
		platform="i686"
	elif [[ "${TRESOR_TARGET_OVERRIDE}" == "x86_generic_128" ]] ; then
		# For development
einfo "Applying TRESOR for x86"
		platform="i686"
	elif [[ "${arch}" == "x86_64" ]] && ot-kernel_use "cpu_flags_x86_aes" ; then
einfo "Applying TRESOR for x86_64 with AES-NI"
		platform="aesni"
	elif [[ "${arch}" == "x86_64" ]] ; then
einfo "Applying TRESOR for x86_64"
		platform="i686"
	elif [[ "${arch}" == "x86" ]] ; then
einfo "Applying TRESOR for x86"
		platform="i686"
	fi

	_fpatch "${EDISTDIR}/tresor-patch-${PATCH_TRESOR_VER}_${platform}"
	sed -i -E -e "s|[ ]?-tresor[0-9.]+||g" "${BUILD_DIR}/Makefile" || die
}

# @FUNCTION: apply_uksm
# @DESCRIPTION:
# Apply the UKSM patches.
#
# ot-kernel_uksm_fixes - callback to fix the patch
#
apply_uksm() {
	_fpatch "${EDISTDIR}/${UKSM_FN}"
}

# @FUNCTION: apply_vanilla_point_releases
# @DESCRIPTION:
# Applies all the point releases
apply_vanilla_point_releases() {
	[[ -n "${KERNEL_NO_POINT_RELEASE}" \
		&& "${KERNEL_NO_POINT_RELEASE}" == "1" ]] && return

einfo "Applying vanilla point releases"
	# genpatches places kernel incremental patches starting at 1000
	local a
	for a in ${KERNEL_PATCH_FNS_NOEXT[@]} ; do
		local f="${T}/${a}"
		cd "${T}" || die
		unpack "$a.xz"
		cd "${BUILD_DIR}" || die

		local output=$(patch --dry-run ${PATCH_OPTS} -N -i "${f}")
		echo "${output}" | grep -F -e "FAILED at"
		if [[ "$?" == "1" ]]; then
			# Already patched or good
			_fpatch "${f}"
		else
eerror
eerror "Failed ${a}"
eerror
eerror "Patch details:"
eerror
echo -e "${output}"
eerror
			die
		fi
	done
}

# @FUNCTION: apply_zen_muqss
# @DESCRIPTION:
# Apply a fork of MuQSS maintained by the zen-kernel team.
apply_zen_muqss() {
einfo "Applying some of the zen-kernel MuQSS patches"
	local x
	for x in ${PATCH_ZEN_MUQSS_COMMITS[@]} ; do
		local id="${x:0:7}"
		is_zen_muquss_excluded "${x}" && continue
		_fpatch "${EDISTDIR}/zen-muqss-${ZEN_KV}-${id}.patch"
	done
}

# @FUNCTION: apply_clang_pgo
# @DESCRIPTION:
# Apply the PGO patch for use with clang
apply_clang_pgo() {
	[[ "${CLANG_PGO_SUPPORTED}" == "1" ]] || return
einfo "Applying the Clang PGO patch"
	_fpatch "${FILESDIR}/${CLANG_PGO_FN}"
}

# @FUNCTION: apply_c2tcp_v2
# @DESCRIPTION:
# Apply the C2TCP / DeepCC / Orca patch
apply_c2tcp_v2() {
einfo "Applying the C2TCP / DeepCC / Orca patch"
	_fpatch "${EDISTDIR}/${C2TCP_FN}"
}

# @FUNCTION: ot-kernel_apply_noturbo
# @DESCRIPTION:
# Apply patch to disable TBM to increase availability.
ot-kernel_apply_noturbo() {
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
		eapply "${FILESDIR}/linux-6.14.6-no_turbo.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.10" ; then
		eapply "${FILESDIR}/linux-5.10.237-no_turbo.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
		eapply "${FILESDIR}/linux-5.4.293-no_turbo.patch"
	else
ewarn "QA:  Test no_turbo patch for pre 5.4.x"
	fi
}

# @FUNCTION: ot-kernel_compiler_not_found
# @DESCRIPTION:
# Show compiler is not found message
ot-kernel_compiler_not_found() {
	local msg="${1}"
eerror
eerror "These are the required slot ranges.  Either choose..."
eerror
eerror "Available Clang slots:  ${LLVM_COMPAT[@]/llvm_slot_}"
eerror "Available GCC slots:  ${GCC_COMPAT[@]/gcc_slot_}"
eerror
eerror "You should re-emerge the one of the allowed compiler slots."
eerror
eerror "Reason:  ${msg}"
eerror
			die
}

# @FUNCTION: verify_point_release
# @DESCRIPTION:
# Checks if the final point release was applied.
# If not it will break genkernel.
verify_point_release() {
	local c0=$(grep "^VERSION = " "${BUILD_DIR}/Makefile" | cut -f 2 -d "=" | sed -e "s| ||g")
	local c1=$(grep "^PATCHLEVEL = " "${BUILD_DIR}/Makefile" | cut -f 2 -d "=" | sed -e "s| ||g")
	local c2=$(grep "^SUBLEVEL = " "${BUILD_DIR}/Makefile" | cut -f 2 -d "=" | sed -e "s| ||g")
	local actual_pv="${c0}.${c1}.${c2}"
	local expected_pv=$(ver_cut "1-3" "${MY_PV}")

	local nparts=$(echo "${expected_pv}" | tr "." "\n" | wc -l)
	(( ${nparts} == 2 )) && return # Not a point release

	if [[ "${expected_pv}" != "${actual_pv}" ]] ; then
eerror
eerror "Applying point release patches failed."
eerror
eerror "Actual PV:  ${actual_pv}"
eerror "Expected PV:  ${expected_pv}"
eerror
		if [[ "${PV}" == "9999" ]] ; then
eerror
eerror "Bump the live major and minor versions to ${c0}.${c1}."
eerror
		fi
		die
	fi
	if [[ "${PV}" == "9999" ]] ; then
		local rc_pv=""
		if [[ -n "${RC_PV}" ]] ; then
			rc_pr="-${RC_PV}"
		fi
		if ! grep -q -o -e "EXTRAVERSION = ${rc_pv}" "Makefile" ; then
			local actual_suffix=$(grep -e "EXTRAVERSION =" \
				| cut -f 2 -d "=" \
				| sed -e "s| -||g")
eerror
eerror "The suffix does not match."
eerror
eerror "Expected:  ${RC_PV}"
eerror "Actual:    ${actual_suffix}"
eerror
eerror "QA:  Update RC_PV in ot-kernel-v${KV_MAJOR_MINOR}.eclass."
eerror
			die
		fi
	fi
}

# @FUNCTION: ot-kernel_apply_kcp
# @DESCRIPTION:
# Applies graysky's kernel_compiler_patch
ot-kernel_apply_kcp() {
	local patches=()

	local wants_kcp=0
	local wants_kcp_cortex_a72=0

	if [[ "${CFLAGS}" =~ "-march" ]] ; then
		wants_kcp=1
	fi
	if [[ -n "${X86_MICROARCH_OVERRIDE}" ]] ; then
		wants_kcp=1
	fi
	if [[ "${CFLAGS}" =~ "-mcpu=cortex-a72" ]] ; then
		wants_kcp_cortex_a72=1
	fi

	local kcp_provider=$(ot-kernel_get_kcp_provider)
einfo "OT_KERNEL_KERNEL_COMPILER_PATCH_PROVIDER:  ${kcp_provider}"
	if ! [[ "${kcp_provider}" =~ "graysky2" ]] ; then
		wants_kcp=0
		wants_kcp_cortex_a72=0
	fi

	# Verify Toolchain (TC) requirement for kernel_compiler_patch (KCP)
	# because of multislot TC.
	if (( ${wants_kcp} == 1 || ${wants_kcp_cortex_a72} == 1 )) ; then
		local gcc_slot=$(get_gcc_slot)
		gcc_slot="${gcc_slot%_*}"
		local llvm_slot=$(get_llvm_slot)
		local gcc_major_pv=$(ver_cut "1" "${gcc_slot}")
		local gcc_pv=$(best_version "${GCC_PKG}:${gcc_major_pv}" | sed -r -e "s|${GCC_PKG}-||" -e "s|-r[0-9]+||")
		local clang_pv=$(best_version "llvm-core/clang:${llvm_slot}" | sed -r -e "s|llvm-core/clang-||" -e "s|-r[0-9]+||")
		#local vendor_id=$(cat "/proc/cpuinfo" | grep vendor_id | head -n 1 | cut -f 2 -d ":" | sed -E -e "s|[ ]+||g")
		#local cpu_family=$(printf "%02x" $(cat "/proc/cpuinfo" | grep -F -e "cpu family" | head -n 1 | grep -E -o "[0-9]+"))
		#local cpu_model=$(printf "%02x" $(cat "/proc/cpuinfo" | grep -F -e "model" | head -n 1 | grep -E -o "[0-9]+"))
einfo
einfo "llvm_slot:  ${llvm_slot}"
einfo "gcc_slot:  ${gcc_slot}"
einfo "Best GCC version:  ${gcc_pv}"
einfo "Best Clang version:  ${clang_pv}"
einfo
		if [[ -z "${gcc_pv}" && -z "${clang_pv}" ]] ; then
			ot-kernel_compiler_not_found "Empty compiler versions found for both gcc and clang"
		fi
	fi

	tc-is-clang && LLVM_SLOT="${clang_pv%%.*}"

	# KCP is applied globally
	if (( ${wants_kcp} == 1 )) ; then
		if (  (				  $(ver_test "${gcc_pv}"   "-ge" "9.1") ) \
		   || ( [[ -n "${clang_pv}" ]] && $(ver_test "${clang_pv}" "-ge" "10.0") ) \
		   ) \
			&& test -f "${EDISTDIR}/${KCP_9_1_BN}-${KCP_COMMIT_SNAPSHOT:0:7}.patch" ; \
		then
einfo "Queuing the kernel_compiler_patch for use under gcc >= 9.1 or clang >= 10.0."
			patches+=( "${EDISTDIR}/${KCP_9_1_BN}-${KCP_COMMIT_SNAPSHOT:0:7}.patch")
			export GCC_COMPAT_KPC=( $(seq ${gcc_pv%%.*} -1 9 ) )
			export LLVM_COMPAT_KPC=( $(seq ${clang_pv%%.*} -1 9 ) )
		elif ( tc-is-gcc && $(ver_test "${gcc_pv}" "-ge" "8.1") ) \
			&& test -f "${EDISTDIR}/${KCP_8_1_BN}-${KCP_COMMIT_SNAPSHOT:0:7}.patch" ; \
		then
einfo "Queuing the kernel_compiler_patch for use under gcc >= 8.1"
			patches+=( "${EDISTDIR}/${KCP_8_1_BN}-${KCP_COMMIT_SNAPSHOT:0:7}.patch" )
			export GCC_COMPAT_KPC=( $(seq ${gcc_pv%%.*} -1 8 ) )
			export LLVM_COMPAT_KPC=( $(seq ${clang_pv%%.*} -1 9 ) ) # Undefined for this release
		elif ( tc-is-gcc && $(ver_test "${gcc_pv}" "-ge" "4.9") ) \
			&& test -f "${EDISTDIR}/${KCP_4_9_BN}-${KCP_COMMIT_SNAPSHOT:0:7}.patch" ; \
		then
einfo "Queuing the kernel_compiler_patch for use under gcc >= 4.9"
			patches+=( "${EDISTDIR}/${KCP_4_9_BN}-${KCP_COMMIT_SNAPSHOT:0:7}.patch" )
			export GCC_COMPAT_KPC=( $(seq ${gcc_pv%%.*} -1 4 ) )
			export LLVM_COMPAT_KPC=( $(seq ${clang_pv%%.*} -1 9 ) ) # Undefined for this release
		else
ewarn
ewarn "Cannot find a compatible kernel_compiler_patch for gcc_pv = ${gcc_pv}"
ewarn "and kernel ${KV_MAJOR_MINOR}.  Skipping the kernel_compiler_patch."
ewarn
		fi
	else
		export GCC_COMPAT_KPC=( )
		export LLVM_COMPAT_KPC=( )
	fi

	# KCP-RPI is applied globally
	if (( ${wants_kcp_cortex_a72} == 1 )) ; then
einfo "Queuing the kernel_compiler_patch for the Cortex A72"
		patches+=( "${EDISTDIR}/${KCP_CORTEX_A72_BN}-${KCP_COMMIT_SNAPSHOT:0:7}.patch" )
	fi

	if (( ${#patches[@]} > 0 )) ; then
		eapply ${patches[@]}

		# Hint for determining toolchain minimum slot requirements.
		local key="str_${KV_MAJOR_MINOR//./_}_${extraversion}"
		KCP_PATH["${key}"]="${patches[@]}"
	fi
}


# @FUNCTION: ot-kernel_src_unpack
# @DESCRIPTION:
# Applies patch sets in order.
ot-kernel_src_unpack() {
	local EDISTDIR="${PORTAGE_ACTUAL_DISTDIR:-${DISTDIR}}"

	export BUILD_DIR="${WORKDIR}/linux-${UPSTREAM_PV}-${EXTRAVERSION}"
	if [[ "${PV}" =~ "9999" ]] ; then
		ot-kernel_unpack_live
	else
		ot-kernel_unpack_tarball
		mv "linux-${KV_MAJOR_MINOR}" "${BUILD_DIR}" || die
		apply_vanilla_point_releases
	fi
einfo "Done unpacking."
	if ! [[ "${PV}" =~ "9999" ]] ; then
		verify_point_release
	fi
}

# @FUNCTION: apply_nest
# @DESCRIPTION:
# Apply the Nest scheduler.
apply_nest() {
einfo "Applying the Nest scheduler patch"
	if [[ "${NEST_SPINNING:-1}" == "0" ]] ; then
		_fpatch "${DISTDIR}/${NEST_FN_ALT}"
	else
		_fpatch "${DISTDIR}/${NEST_FN}"
	fi
}

# @FUNCTION: ot-kernel_apply_kcmdline_for_sanitizers
# @DESCRIPTION:
# Add patch to avoid panic_on_warn for sanitizers
ot-kernel_apply_kcmdline_for_sanitizers() {
	if in_iuse "debug" && ot-kernel_use "debug" ; then
ewarn "Detected debug USE flag.  Skipping sanitizers-kcmdline-panic patch."
		return
	fi
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.16" ; then
		_fpatch "${FILESDIR}/sanitizers-kcmdline-panic-for-6.16.1.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-gt" "6.6" ; then
		_fpatch "${FILESDIR}/sanitizers-kcmdline-panic-for-6.14.6.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" ; then
		_fpatch "${FILESDIR}/sanitizers-kcmdline-panic-for-6.6.90.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.1" ; then
		_fpatch "${FILESDIR}/sanitizers-kcmdline-panic-for-6.1.138.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
		_fpatch "${FILESDIR}/sanitizers-kcmdline-panic-for-5.15.182.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.10" ; then
		_fpatch "${FILESDIR}/sanitizers-kcmdline-panic-for-5.10.237.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
		_fpatch "${FILESDIR}/sanitizers-kcmdline-panic-for-5.4.293.patch"
	else
ewarn "QA:  Update sanitizer patch for kernel ${KV_MAJOR_MINOR}."
	fi
}

# @FUNCTION: _has_security_critical_type
# @DESCRIPTION:
# Checks if OT_KERNEL_SECURITY_CRITICAL_TYPES contains type
_has_security_critical_type() {
	local type="${1}"
	local types=${OT_KERNEL_SECURITY_CRITICAL_TYPES}
	local x
	for x in ${types} ; do
		if [[ "${x}" == "${type}" ]] ; then
			return 0
		fi
	done
	return 1
}

# @FUNCTION: ot-kernel_apply_fixes
# @DESCRIPTION:
# Apply additional patch fixes to address build failures.
ot-kernel_apply_fixes() {
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "7.0" ; then
		_fpatch "${FILESDIR}/linux-7.0.3-objtool-include-limits.patch"
	fi
}

# @FUNCTION: ot-kernel_apply_rtw88_fixes
# @DESCRIPTION:
# Apply additional patch fixes to fix deadlocks and forced reboot less than 30 day uptime
ot-kernel_apply_rtw88_fixes() {
	if [[ "${PV}" =~ "9999" ]] ; then
		_fpatch "${FILESDIR}/linux-204d9a6-rtw88-deadlock-fix.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "7.4" ; then
		_fpatch "${FILESDIR}/linux-7.4-rtw88-deadlock-fix.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "7.1" ; then
		_fpatch "${FILESDIR}/linux-7.1.9-rtw88-deadlock-fix.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.18" ; then
		_fpatch "${FILESDIR}/linux-6.18.45-rtw88-deadlock-fix.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" ; then
		_fpatch "${FILESDIR}/linux-6.12.103-rtw88-deadlock-fix.patch"
	fi
}

# @FUNCTION: apply_all_patchsets
# @DESCRIPTION:
# Apply the patches conditionally based on extraversion or cpu_sched
apply_all_patchsets() {
	if in_iuse "rt" && use rt ; then
		if ot-kernel_use "rt" ; then
			apply_rt
		fi
	fi

	if in_iuse "uksm" && use uksm ; then
		if ot-kernel_use "uksm" ; then
			apply_uksm
		fi
	fi

	if in_iuse "multigen_lru" && use multigen_lru ; then
		if ot-kernel_use "multigen_lru" ; then
			apply_multigen_lru
		fi
	fi

	if in_iuse "zen-multigen_lru" && use zen-multigen_lru ; then
		if ot-kernel_use "zen-multigen_lru" ; then
			apply_zen_multigen_lru
		fi
	fi

	if in_iuse "bmq" && use bmq ; then
		if ot-kernel_use "bmq" && [[ "${cpu_sched}" == "bmq" ]] ; then
			apply_bmq
		fi
	fi

	if in_iuse "pds" && use pds ; then
		if ot-kernel_use "pds" && [[ "${cpu_sched}" == "pds" ]] ; then
			apply_pds
		fi
	fi

	if in_iuse "prjc" && use prjc ; then
		if \
		ot-kernel_use "prjc" \
		&& \
		[[ \
			   "${cpu_sched}" == "prjc" \
			|| "${cpu_sched}" == "prjc-bmq" \
			|| "${cpu_sched}" == "prjc-pds" \
		]] ; then
			apply_prjc
		fi
	fi

	if in_iuse "muqss" && use muqss ; then
		if \
			ot-kernel_use "muqss" \
				&& \
			[[ \
				   "${cpu_sched}" == "muqss" \
				|| "${cpu_sched}" == "muqss-latency" \
				|| "${cpu_sched}" == "muqss-throughput" \
			]] \
		; then
			apply_ck
		fi
	fi

	if in_iuse "zen-muqss" && use zen-muqss ; then
		if ot-kernel_use "zen-muqss" && [[ "${cpu_sched}" == "zen-muqss" ]] ; then
			apply_zen_muqss
		fi
	fi

	if in_iuse "tresor" && use tresor ; then
		if ot-kernel_use "tresor" ; then
			apply_tresor
		fi
	fi

	if in_iuse "genpatches" && use genpatches ; then
		if ot-kernel_use "genpatches" ; then
			apply_genpatches
		fi
	fi

	if [[ "${CFLAGS}" =~ "-O3" ]] ; then
		apply_o3
	fi

	if in_iuse "zen-sauce" && use zen-sauce ; then
		if ot-kernel_use "zen-sauce" ; then
			apply_zen_sauce
		fi
	fi

	if in_iuse "bbrv2" && use bbrv2 ; then
		if ot-kernel_use "bbrv2" ; then
			apply_bbrv2
		fi
	fi

	if in_iuse "bbrv3" && use bbrv3 ; then
		if ot-kernel_use "bbrv3" ; then
			apply_bbrv3
		fi
	fi

	if in_iuse "clang" && use clang && ot-kernel_use "clang" ; then
		if use pgo && ot-kernel_use "pgo" ; then
			apply_clang_pgo
		fi
	fi

	if in_iuse "cfi" && use cfi ; then
		if _has_security_critical_type "cfi" && [[ "${arch}" == "x86_64" ]] ; then
			apply_cfi
		fi
	fi

	if in_iuse "kcfi" && use kcfi ; then
		if _has_security_critical_type "kcfi" && [[ "${arch}" == "x86_64" ]] ; then
			apply_kcfi
		fi
	fi

	if \
		   ( in_iuse "c2tcp"  && use c2tcp && ot-kernel_use "c2tcp" ) \
		|| ( in_iuse "deepcc" && use deepcc && ot-kernel_use "deepcc" ) \
		|| ( in_iuse "orca"   && use orca && ot-kernel_use "orca" ) \
	; then
		if [[ "${C2TCP_MAJOR_VER}" == "2" ]] ; then
			apply_c2tcp_v2
		fi
	fi

	if in_iuse "nest" && use nest ; then
		if ot-kernel_use "nest" && [[ "${cpu_sched}" == "nest" ]] ; then
			apply_nest
		fi
	fi

	apply_custom_logo

	ot-kernel_apply_kcp
	ot-kernel_apply_kcmdline_for_sanitizers
	ot-kernel_apply_noturbo
	ot-kernel_apply_fixes
	ot-kernel_apply_rtw88_fixes

	if [[ "${PV}" =~ "9999" ]] ; then
		# Disable + suffix
		sed -i -e "s|echo \"+\"|#echo \"+\"|g" "scripts/setlocalversion" || die

		# Disable -dirty
		sed -i -e "s|\${scm_version}||" "scripts/setlocalversion" || die
	fi
}

# @FUNCTION: ot-kernel_rm_exfat
# @DESCRIPTION:
# Deletes the exFAT filesystem from the source code.
ot-kernel_rm_exfat() {
einfo "Removing exFAT"
	sed -i -e "\|fs/exfat/Kconfig|d" \
		"fs/Kconfig" || die
	sed -i -e "/CONFIG_EXFAT_FS/d" \
		"fs/Makefile" || die
	sed -i -e "s|/EXFAT/|/|g" \
		"fs/Kconfig" || die
	rm -rf "fs/exfat" || die
	local path
	for path in $(find "arch" -name "*_defconfig") ; do
		sed -i -e "/CONFIG_EXFAT_FS/d" "${path}" \
			|| die
	done
}

# @FUNCTION: ot-kernel_rm_reiserfs
# @DESCRIPTION:
# Deletes references to both ReiserFS and Reiser4 filesystems from
# the source code.
ot-kernel_rm_reiserfs() {
einfo "Canceling ReiserFS"
	sed -i \
		-e "\|fs/reiserfs/Kconfig|d" \
		"fs/Kconfig" \
		|| die
	sed -i \
		-e "/CONFIG_REISERFS_FS/d" \
		"fs/Makefile" \
		|| die

	sed -i \
		-e "/REISER/d" \
		"include/uapi/linux/magic.h" \
		|| die
	sed -i \
		-e "/__reiserfs_panic/d" \
		"tools/objtool/check.c" \
		|| die
	sed -i \
		-e "s|, reiserfs||g" \
		"fs/btrfs/tree-log.c" \
		|| die

	sed -i \
		-e "s|and reiserfs||g" \
		"fs/quota/Kconfig" \
		|| die
	sed -i \
		-e "s/|reiserfs//g" \
		"scripts/selinux/install_policy.sh" \
		|| die
	sed -i \
		-e "/reiserfs/d" \
		"include/linux/stringhash.h" \
		|| die

	sed -i \
		-e "/Reiserfs/d" \
		"scripts/ver_linux" \
		|| die

	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.3" ; then
		sed -i \
			-e "/reiserfs/d" \
			"Documentation/kbuild/makefiles.rst" \
			|| die
	else
		sed -i \
			-e "/reiserfs/d" \
			"Documentation/kbuild/makefiles.txt" \
			|| die
	fi

	sed -i -r \
		-e "s|. We use \"r5\" hash borrowed from reiserfs||g" \
		-e "s| \(borrowed from reiserfs\)||g" \
		"fs/ubifs/key.h" || die

	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.3" ; then
		sed -i \
			-e "s|/reiserfs||" \
			-e "s|or ReiserFS filesystems||" \
			-e "s|\"reiserfs\"||g" \
			"Documentation/admin-guide/laptops/laptop-mode.rst" \
			|| die
	else
		sed -i \
			-e "s|/reiserfs||" \
			-e "s|or ReiserFS filesystems||" \
			-e "s|\"reiserfs\"||g" \
			"Documentation/laptops/laptop-mode.txt" \
			|| die
	fi

	cat "Documentation/process/changes.rst" \
		| sed -e "/reiserfsprogs/d" \
		| sed -e "0,/^Reiserfsprogs/ s|^Reiserfsprogs|1Reiserfsprogs|" \
		| sed -e "0,/^Reiserfsprogs/ s|^Reiserfsprogs|2Reiserfsprogs|" \
		| sed -e "/1Reiserfsprogs/,/reiserfsck/d" -e "/2Reiserfsprogs/,/reiserfs/d" \
			> \
		"Documentation/process/changes.rst.t" \
		|| die
	mv "Documentation/process/changes.rst"{".t",""} || die
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.1" ; then
		cat "Documentation/translations/it_IT/process/changes.rst" \
			| sed -e "/reiserfsprogs/d" \
			| sed -e "0,/^Reiserfsprogs/ s|^Reiserfsprogs|1Reiserfsprogs|" \
			| sed -e "0,/^Reiserfsprogs/ s|^Reiserfsprogs|2Reiserfsprogs|" \
			| sed -e "/1Reiserfsprogs/,/reiserfsck/d" -e "/2Reiserfsprogs/,/reiserfs/d" \
				> \
			"Documentation/translations/it_IT/process/changes.rst.t" \
			|| die
		mv "Documentation/translations/it_IT/process/changes.rst"{".t",""} || die
	fi

	sed -i \
		-e "s|;.*reiserfs does this.*|;|" \
		"fs/buffer.c" \
		|| die
	sed -i \
		-e "s|blockdev.  Not true|blockdev.|" \
		-e "/reiserfs/d" \
		"fs/buffer.c" \
		|| die

	if ver_test "${KV_MAJOR_MINOR}" "-ge" "4.17" ; then
		sed -i -e "s|reiserfs_||g" \
			"Documentation/trace/ftrace.rst" \
			|| die
	else
		sed -i -e "s|reiserfs_||g" \
			"Documentation/trace/ftrace.txt" \
			|| die
	fi

	if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.7" ; then
		sed -i -e "s|Reiserfs does not tolerate errors returned from the block device.||g" \
			"Documentation/arch/powerpc/eeh-pci-error-recovery.rst" \
			|| die
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.0" && [[ "${PV}" =~ "9999" ]] ; then
		sed -i -e "s|Reiserfs does not tolerate errors returned from the block device.||g" \
			"Documentation/arch/powerpc/eeh-pci-error-recovery.rst" \
			|| die
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.3" ; then
		sed -i -e "s|Reiserfs does not tolerate errors returned from the block device.||g" \
			"Documentation/powerpc/eeh-pci-error-recovery.rst" \
			|| die
	else
		sed -i -e "s|Reiserfs does not tolerate errors returned from the block device.||g" \
			"Documentation/powerpc/eeh-pci-error-recovery.txt" \
			|| die
	fi
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "4.20" ; then
		sed -i -e "s|, JFS, and ReiserFS| and JFS|g" \
			"Documentation/admin-guide/ext4.rst" \
			|| die
	elif ver_test "${KV_MAJOR_MINOR}" "-eq" "4.19" ; then
		sed -i -e "s|, JFS, and ReiserFS| and JFS|g" \
			"Documentation/filesystems/ext4/ext4.rst" \
			|| die
	elif ver_test "${KV_MAJOR_MINOR}" "-le" "4.18" ; then
		sed -i -e "s|, JFS, and ReiserFS| and JFS|g" \
			"Documentation/filesystems/ext4.txt" \
			|| die
	fi
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.5" ; then
		sed -i -e "s|linux/reiserfs_fs.h|Reserved|g" \
			"Documentation/userspace-api/ioctl/ioctl-number.rst" \
			|| die
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.3" \
		&& ver_test "${KV_MAJOR_MINOR}" "-le" "5.4" ; then
		sed -i -e "s|linux/reiserfs_fs.h|Reserved|g" \
			"Documentation/ioctl/ioctl-number.rst" \
			|| die
	else
		sed -i -e "s|linux/reiserfs_fs.h|Reserved|g" \
			"Documentation/ioctl/ioctl-number.txt" \
			|| die
	fi
	sed -i \
		-e "/REISERFS/,/\/reiserfs/d" \
		"MAINTAINERS" \
		|| die
	sed -i \
		-e "s|like reiserfs, ||g" \
		"drivers/block/Kconfig" \
		|| die
	sed -i \
		-e "s|ifdef CONFIG_REISERFS_FS_SECURITY|if 0|g" \
		"scripts/selinux/mdp/mdp.c" \
		|| die
	sed -i \
		-e "/reiserfs/d" \
		"scripts/selinux/mdp/mdp.c" \
		|| die
	rm -rf \
		"fs/reiserfs" \
		"include/uapi/linux/reiserfs_xattr.h" \
		"include/uapi/linux/reiserfs_fs.h" \
		|| die
		for path in $(find "arch" -name "*_defconfig") ; do
			sed -i -e "/CONFIG_REISERFS_FS/d" "${path}" \
				|| die
		done

einfo "Canceling Reiser4"
	sed -i \
		-e "/Reiser4/d" \
		"scripts/ver_linux" \
		|| die
	sed -i \
		-e "/The Reiser4/,/kernel\./d" \
		"Documentation/process/3.Early-stage.rst" \
		|| die
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.0" ; then
		sed -i \
			-e "/Il filesystem Reiser4/,/kernel./d" \
			"Documentation/translations/it_IT/process/3.Early-stage.rst" \
			|| die
	fi
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
		sed -i \
			-e "/Reiser4文/,/Reiser4置/d" \
			"Documentation/translations/zh_TW/process/3.Early-stage.rst" \
			|| die
	fi
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.2" ; then
		sed -i \
			-e "/Reiser4文/,/Reiser4置/d" \
			"Documentation/translations/zh_CN/process/3.Early-stage.rst" \
			|| die
	fi
}

# @FUNCTION: ot-kernel_src_prepare
# @DESCRIPTION:
# Patch the kernel a bit
ot-kernel_src_prepare() {
	local EDISTDIR="${PORTAGE_ACTUAL_DISTDIR:-${DISTDIR}}"
	export BUILD_DIR_MASTER="${WORKDIR}/linux-${UPSTREAM_PV}-${EXTRAVERSION}" # No hyphen prefix for EXTRAVERSION
	export BUILD_DIR="${WORKDIR}/linux-${UPSTREAM_PV}-${EXTRAVERSION}"

	cd "${BUILD_DIR}" || die

	if in_iuse "tresor_sysfs" ; then
		if use tresor_sysfs ; then
			cat "${EDISTDIR}/tresor_sysfs.c" > "tresor_sysfs.c"
		fi
	fi

	if ! use debug ; then
einfo "Copying disable_debug to ${BUILD_DIR}"
		cat "${FILESDIR}/disable_debug_v${DISABLE_DEBUG_PV}" \
			> "disable_debug" \
			|| die
	fi

	cat "${FILESDIR}/all-kernel-options-as-modules" \
		> "all-kernel-options-as-modules" \
		|| die
	cat "${FILESDIR}/all-kernel-options-as-yes" \
		> "all-kernel-options-as-yes" \
		|| die

	if use pgo ; then
		cat "${FILESDIR}/pgo-trainer.sh" \
			> "pgo-trainer.sh" \
			|| die
	fi

	cat "${FILESDIR}/ep800/ep800.c" \
		> "drivers/media/usb/gspca/ep800.c" \
		|| die
	cat "${FILESDIR}/ep800/ep800.h" \
		> "drivers/media/usb/gspca/ep800.h" \
		|| die

	# Patch for the nv driver.
	sed -i -e "s|select FB_CMDLINE|select FB_CMDLINE\n\tselect DRM_KMS_HELPER|" \
		"drivers/gpu/drm/Kconfig" \
		|| die

	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.7" \
		&& in_iuse "exfat" \
		&& ! use exfat ; then
		ot-kernel_rm_exfat
	fi

	if ! use reiserfs \
		&& [[ -e "fs/reiserfs" ]] ; then
		ot-kernel_rm_reiserfs
	fi

	eapply_user

	#if [[ -e "/lib/firmware/regulatory.db.p7s" ]] ; then
	#	cp -a "/lib/firmware/regulatory.db.p7s" "${BUILD_DIR}/"
	#fi

	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.18" ; then
		eapply "${FILESDIR}/ep800/add-ep800-to-build-for-5.18.patch"
	else
		eapply "${FILESDIR}/ep800/add-ep800-to-build.patch"
	fi

	if [[ "${PV}" =~ "9999" ]] ; then
	# It needs review because profile-arcs was removed in Makefile.
		:
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "7.4" ; then
		:
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "7.3" ; then
		eapply "${FILESDIR}/gcc-pgo-flags-7.2.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.18" ; then
		eapply "${FILESDIR}/gcc-pgo-flags-7.2.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.4" ; then
		eapply "${FILESDIR}/gcc-pgo-flags-5.6.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
		eapply "${FILESDIR}/gcc-pgo-flags-5.15.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.10" ; then
		eapply "${FILESDIR}/gcc-pgo-flags-5.4.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
		eapply "${FILESDIR}/gcc-pgo-flags-5.4.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.19" ; then
		eapply "${FILESDIR}/gcc-pgo-flags-4.19.patch"
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.14" ; then
		eapply "${FILESDIR}/gcc-pgo-flags-4.14.patch"
	fi

	local moved=0

	mkdir -p "${WORKDIR}/pgodata" || die

	local env_path
	for env_path in $(ot-kernel_get_envs) ; do
		[[ -e "${env_path}" ]] || continue
		ot-kernel_clear_env
		declare -A OT_KERNEL_KCONFIG
		declare -A OT_KERNEL_PKGFLAGS_ACCEPT
		declare -A OT_KERNEL_PKGFLAGS_REJECT
		ot-kernel_load_config
		check_zen_tune_deps
		[[ "${OT_KERNEL_DISABLE}" == "1" ]] && continue
		local extraversion="${OT_KERNEL_EXTRAVERSION}" # No hyphen prefix for OT_KERNEL_EXTRAVERSION
		local arch="${OT_KERNEL_ARCH}" # ARCH in raw form.

		if use pgo ; then
			if [[ -e "${OT_KERNEL_PGO_DATA_DIR}/${extraversion}-${arch}" ]] ; then
				cp -a \
					"${OT_KERNEL_PGO_DATA_DIR}/${extraversion}-${arch}" \
					"${WORKDIR}/pgodata" || die
			fi
		fi

		BUILD_DIR="${WORKDIR}/linux-${UPSTREAM_PV}-${extraversion}"
		if (( ${moved} == 0 )) ; then
einfo "Renaming for -${extraversion}"
			if [[ "${extraversion}" == "${EXTRAVERSION}" ]] ; then
				: # Avoid copy into self error
			else
				mv "${BUILD_DIR_MASTER}" "${BUILD_DIR}" || die
			fi
			mkdir -p "${S}" || die # Dummy dir for portage... Do not remove.
			export BUILD_DIR_MASTER="${WORKDIR}/linux-${UPSTREAM_PV}-${extraversion}"
			moved=1
		else
einfo
einfo "Copying sources for -${extraversion}"
einfo "${BUILD_DIR_MASTER} -> ${BUILD_DIR}"
einfo
			cp -a "${BUILD_DIR_MASTER}" "${BUILD_DIR}" || die
		fi
	done

	if (( ${moved} == 0 )) ; then
eerror
eerror "You need to enable a new extraversion profile, and also to enable at least"
eerror "one extraversion profile enabled with OT_KERNEL_DISABLE=\"0\"."
eerror
eerror "It is discussed in \"The config file-directory structure\" section of"
eerror "the metadata.xml"
eerror
eerror "Steps:"
eerror
eerror "1. mkdir -p /etc/portage/ot-sources/${KV_MAJOR_MINOR}/<extraversion>/<arch>"
eerror "2. touch /etc/portage/ot-sources/${KV_MAJOR_MINOR}/<extraversion>/<arch>/env"
eerror "3. Edit /etc/portage/ot-sources/${KV_MAJOR_MINOR}/<extraversion>/<arch>/env"
eerror "   using one of the templates."
eerror "4. Copy and paste the section \"An example of a *builder* env file located"
eerror "   in /etc/portage/ot-sources/6.18/builder/x86_64/env\" and change it."
eerror "5. Set OT_KERNEL_DISABLE=\"0\" to at least one of the extraversion profiles."
eerror
		die
	fi

	if [[ "${OT_KERNEL_SIGN_KERNEL}" =~ ("uefi"|"efi"|"kexec") ]] ; then
eerror
eerror "OT_KERNEL_SIGN_KERNEL=${OT_KERNEL_SIGN_KERNEL} is incomplete."
eerror "Fork or submit patch."
eerror
		die
	fi

	for env_path in $(ot-kernel_get_envs) ; do
		[[ -e "${env_path}" ]] || continue
		ot-kernel_clear_env
		declare -A OT_KERNEL_KCONFIG
		declare -A OT_KERNEL_PKGFLAGS_ACCEPT
		declare -A OT_KERNEL_PKGFLAGS_REJECT
		ot-kernel_load_config
		[[ "${OT_KERNEL_DISABLE}" == "1" ]] && continue
		local extraversion="${OT_KERNEL_EXTRAVERSION}"
		local arch="${OT_KERNEL_ARCH}" # ARCH in raw form.
		local cpu_sched="${OT_KERNEL_CPU_SCHED}"
		local cpu_sched_name="cfs"
		ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" && cpu_sched_name="eevdf"
		[[ -z "${cpu_sched}" ]] && cpu_sched="${cpu_sched_name}"
		ot-kernel_use "rt" && cpu_sched="${cpu_sched_name}"
		BUILD_DIR="${WORKDIR}/linux-${UPSTREAM_PV}-${extraversion}"
		cd "${BUILD_DIR}" || die
einfo
einfo "Applying patchsets for -${extraversion}"
einfo
		apply_all_patchsets
		cd "${BUILD_DIR}" || die

einfo "Setting the EXTRAVERSION for the -${extraversion} build"
		if [[ "${PV}" =~ "9999" ]] ; then
			sed -i -r \
				-e "s|EXTRAVERSION =[ rc0-9-]*\$|EXTRAVERSION = -${extraversion}|g" \
				"Makefile" \
				|| die
		elif [[ "${PV}" =~ "_rc" ]] ; then
			sed -i -r \
				-e "s|EXTRAVERSION =[ rc0-9-]+\$|EXTRAVERSION = -${RC_PV}-${extraversion}|g" \
				"Makefile" \
				|| die
		else
			sed -i \
				-e "s|EXTRAVERSION =\$|EXTRAVERSION = -${extraversion}|g" \
				"Makefile" \
				|| die
		fi

		if [[ "${PV}" =~ "9999" ]] ; then
einfo "Setting the SUBLEVEL to 9999"
			sed -i -r \
				-e "s|SUBLEVEL = [0-9]+\$|SUBLEVEL = 9999|g" \
				"Makefile" \
				|| die
		fi

		if ! use debug && ! ot-kernel_use "debug" ; then
			chmod +x "disable_debug" || die
		fi
		if [[ -n "${OT_KERNEL_PRIVATE_KEY}" ]] ; then
			[[ -e "${OT_KERNEL_PRIVATE_KEY}" ]] || die "Missing .pem private key"
			[[ -e "${OT_KERNEL_SHARED_KEY}" ]] || die "Missing .x509 shared key"
einfo "Copying private/shared signing keys"
			cp -a "${OT_KERNEL_PRIVATE_KEY}" "certs/signing_key.pem" \
				|| die "Cannot copy private key"
			cp -a "${OT_KERNEL_SHARED_KEY}" "certs/signing_key.x509" \
				|| die "Cannot copy shared key"
		fi
		if ot-kernel_is_full_sources_required ; then
			:
		elif [[ "${OT_KERNEL_PRUNE_EXTRA_ARCHES}" == "1" ]] \
			&& ! [[ "${OT_KERNEL_INSTALL_SOURCE_CODE:-1}" =~ ("1"|"y") ]] ; then
			# This is allowed if no external modules.

			# We can't prune earlier than multi arch patches.
			# Prune now for a faster source code install

			rm -rf "${T}/pruned"
			# Save Kconfig* for make olddefconfig.
			# Save arch/um/scripts/Makefile.rules for make mrproper.
			mkdir -p "${T}/pruned"
			cp \
				--parents \
				-a \
				$(find "arch" -name "Kconfig*") \
				"${T}/pruned" \
				|| die
			cp \
				--parents \
				-a \
				"arch/um/scripts/Makefile.rules" \
				"${T}/pruned" \
				|| die

			ot-kernel_prune_arches

			# Restore Kconfig for make olddefconfig.
			# Restore arch/um/scripts/Makefile.rules for make mrproper.
			cp -aT "${T}/pruned" \
				"${BUILD_DIR}" || die
		fi
	done

	if [[ -n "${PEM_PATH}" ]] ; then
		register_die_hook ot-kernel_clear_keys
	fi
}

# @FUNCTION:  ot-kernel_clear_keys
# @DESCRIPTION:
# Wipe the keys upon build failure
ot-kernel_clear_keys() {
	# The private Key is stored in and reasons:
	# 1:  ${BUILD_DIR}/certs/signing_key.pem -- by either auto generated, or user supplied
	# 2:  ${T}/keys/${extraversion}-${arch}/certs/signing_key.pem -- temporary moved here before calling `make mrproper`
	# 3:  /usr/src/linux/certs/signing_key.pem -- stored by install for signing external modules but should be removed in within 24 hours.
	# 4:  Secured storage -- secured from malicious user or forensics

	# HOWEVER, it will not wipe all keys in a power outage.  One solution is storing
	# the private key first in a temporary secured storage, but it is in the clear
	# in unprotected unencrypted memory through the compilation process.  The
	# solution has not been implemented but may require Makefile changes to mitigate
	# plaintext private key extracted through forensics in blackout scenario.  This
	# is necessary if the key is a user supplied one.
	# TODO/FIXME:  Secure the private key on brownout

	local keys=()
	local env_path
	for env_path in $(ot-kernel_get_envs) ; do
		[[ -e "${env_path}" ]] || continue
		ot-kernel_clear_env
		declare -A OT_KERNEL_KCONFIG
		declare -A OT_KERNEL_PKGFLAGS_ACCEPT
		declare -A OT_KERNEL_PKGFLAGS_REJECT
		ot-kernel_load_config
		[[ "${OT_KERNEL_DISABLE}" == "1" ]] && continue
		local extraversion="${OT_KERNEL_EXTRAVERSION}"
		BUILD_DIR="${WORKDIR}/linux-${UPSTREAM_PV}-${extraversion}"
		local p="${BUILD_DIR}/certs/signing_key.pem"
		if [[ -e "${p}" ]] ; then
ewarn "Securely wiping private keys for ${extraversion}"
			shred -f "${p}"
		fi
		local k="${T}/keys/${extraversion}-${arch}/certs/signing_key.pem"
		[[ -e "${k}" ]] && shred -f "${k}"
	done
	sync
}

# @FUNCTION: is_clang_ready
# @DESCRIPTION:
# Checks if the compiler has no problems
is_clang_ready() {
	if [[ -z "${llvm_slot}" ]] ; then
eerror "QA:  llvm_slot is empty.  "
eerror "Set OT_KERNEL_USE with at least one llvm_slot_<ver>."
eerror "Both USE and OT_KERNEL_USE should have the same llvm_slot_<ver>."
		die
	fi
einfo "Testing llvm slot ${llvm_slot}"
	which "clang-${llvm_slot}" >/dev/null 2>&1 || return 1
	local has_error=0
	if "clang-${llvm_slot}" --help | grep -q -F -e "symbol lookup error" ; then
ewarn "Found clang error"
		has_error=1
	fi
	if "clang-${llvm_slot}" --help | grep -q -F -e "undefined symbol:" ; then
ewarn "Found library error"
		has_error=1
	fi
	if (( ${has_error} == 1 )) ; then
ewarn
ewarn "Found missing symbols in either in Clang or one of the libraries it is using."
ewarn "The library or Clang needs to be rebuild in order to properly continue."
ewarn
		return 1
	fi
	return 0
}

# @FUNCTION: is_gcc_ready
# @DESCRIPTION:
# Checks if the compiler has no problems
is_gcc_ready() {
	if [[ -z "${gcc_slot}" ]] ; then
eerror "QA:  gcc_slot is empty."
eerror "Set OT_KERNEL_USE with at least one gcc_slot_<ver>."
eerror "Both USE and OT_KERNEL_USE should have the same gcc_slot_<ver>."
		die
	fi
einfo "Testing gcc slot ${gcc_slot}"
	which "gcc-${gcc_slot}" >/dev/null 2>&1 || return 1
	local has_error=0
	if "gcc-${gcc_slot}" --help | grep -q -F -e "symbol lookup error" ; then
ewarn "Found gcc error"
		has_error=1
	fi
	if "gcc-${gcc_slot}" --help | grep -q -F -e "undefined symbol:" ; then
ewarn "Found library error"
		has_error=1
	fi
	if (( ${has_error} == 1 )) ; then
ewarn
ewarn "Found missing symbols in either in GCC or one of the libraries it is using."
ewarn "The library or GCC needs to be rebuild in order to properly continue."
ewarn
		return 1
	fi
	return 0
}

# @FUNCTION: is_firmware_ready
# @DESCRIPTION:
# Checks if all firmware is installed to avoid build time failure
is_firmware_ready() {
einfo
einfo "Performing a firmware roll call"
einfo
	local fw_relpaths=(
		$(grep "CONFIG_EXTRA_FIRMWARE" "${BUILD_DIR}/.config" \
			| head -n 1 | cut -f 2 -d "\"")
	)
	local found_missing=0
	local p
	for p in ${fw_relpaths[@]} ; do
		[[ "${p}" =~ "amdgpu-" ]] && continue
		if [[ ! -e "/lib/firmware/${p}" ]] ; then
eerror "Missing firmware file for /lib/firmware/${p}"
			found_missing=1
		else
einfo "/lib/firmware/${p} is present"
		fi
	done
	if (( ${found_missing} == 1 )) ; then
eerror "Remove the entries from CONFIG_EXTRA_FIRMWARE in ${config}"
		die
	fi

	local fw_abspaths=()
	for p in ${fw_relpaths[@]} ; do
		fw_abspaths+=(
			"/lib/firmware/${p}"
		)
	done

	# This scan is done because of the existence of non distro overlays,
	# local repos, live ebuilds.
	security-scan_avscan "${fw_abspaths[@]}"
}

# Remove blacklisted firmware relpath.
_remove_blacklisted_firmware_paths() {
	local ARG=$(</dev/stdin)
	local BLACKLISTED
	local BLACKLISTED=(
		${OT_KERNEL_BLACKLIST_FIRMWARE_PATHS}
	)
	local x
	for x in ${ARG} ; do
		local blacklisted=0
		local b
		for b in ${BLACKLISTED[@]} ; do
			[[ "${x#./}" == "${b}" ]] && blacklisted=1
		done
		(( ${blacklisted} == 1 )) && continue
	        echo -e "${x}"
	done
}

# @FUNCTION: ot-kernel_set_kconfig_firmware
# @DESCRIPTION:
# Adds firmware to the kernel config
ot-kernel_set_kconfig_firmware() {
	# OT_KERNEL_FIRMWARE recognizes the wildcard patterns:
	# 1. Add by wildcard.  file*.bin dir* d*r
	# 2. Add by literal.  file.bin dir/file.bin

	# When you use OT_KERNEL_FIRMWARE envvar, it is implied it will wipe the
	# previous setting.
	#

	local ot_kernel_firmware="${OT_KERNEL_FIRMWARE}"
	if [[ -n "${ot_kernel_firmware}" ]] ; then
		local firmware=()
		if ! ot-kernel_has_version "sys-kernel/linux-firmware" ; then
ewarn "sys-kernel/linux-firmware should be installed first"
		fi
einfo "Adding firmware"
		pushd /lib/firmware >/dev/null 2>&1 || die "Missing firmware"
			for l in $(echo ${ot_kernel_firmware} | tr " " "\n") ; do
				firmware+=(
					$(find . -path "*${l}*" \
						| _remove_blacklisted_firmware_paths \
						| sed -e "s|^\./||g")
				)
			done
		popd >/dev/null 2>&1 || die
		firmware=($(echo "${firmware[@]}" | tr " " "\n" | sort))
		firmware="${firmware[@]}" # bash problems
		firmware=$(echo "${firmware}" \
			| sed -r \
				-e "s|[ ]+| |g" \
				-e "s|^[ ]+||g" \
				-e 's|[ ]+$||g') # Trim mid/left/right spaces
		ot-kernel_set_configopt "CONFIG_EXTRA_FIRMWARE" "\"${firmware}\""

		# Removes slotted firmware
		firmware=$(echo "${firmware}" \
			| tr " " "\n" \
			| sed -e "/amdgpu-/d" \
			| tr "\n" " " )
		ot-kernel_set_configopt "CONFIG_EXTRA_FIRMWARE" "\"${firmware}\""

		local list=$(grep "CONFIG_EXTRA_FIRMWARE" \
			"${BUILD_DIR}/.config" \
			| head -n 1 \
			| cut -f 2 -d "\"")
einfo "CONFIG_EXTRA_FIRMWARE:  ${list}"
	fi
}

# @FUNCTION: ot-kernel_check_firmware
# @DESCRIPTION:
# Check firmware for vulnerability fixes
ot-kernel_check_firmware() {
	[[ "${OT_KERNEL_CHECK_FIRMWARE_VULNERABILITY_FIXES:-1}" == "1" ]] || return
	if has_version "=sys-kernel/linux-firmware-99999999" ; then
		local current_firmware_update=$(cat "${EROOT}/var/db/pkg/sys-kernel/linux-firmware"*"/BUILD_TIME")
		local fix_firmware_date=$(date -d "${LINUX_FIRMWARE_PV}" "+%s")
		if (( ${current_firmware_update} < ${fix_firmware_date} )) ; then
eerror
eerror "Re-emerge =sys-kernel/linux-firmware-99999999 for CPU microcode security"
eerror "updates."
eerror
			die
		fi
	fi
}

# @FUNCTION: ot-kernel_get_envs
# @DESCRIPTION:
# Gets list of envs
ot-kernel_get_envs() {
	# The envs /etc/portage/ot-sources/${KV_MAJOR_MINOR}/${extraversion}/${arch}/env
	find "/etc/portage/ot-sources/${KV_MAJOR_MINOR}/" -type f -name "env"
}

# @FUNCTION: check_environment_variable_renames
# @DESCRIPTION:
# Check if the variable name is still being used.
check_environment_variable_renames() {
	if [[ -n "${OT_KERNEL_EP800}" ]] ; then
eerror "OT_KERNEL_EP800 new name is now CAMERAS=\"ep800\".  Please rename to continue."
		die
	fi
	if [[ -n "${WEBCAMS}" ]] ; then
eerror "WEBCAMS new name is now CAMERAS.  Please rename to continue."
		die
	fi
	if [[ -n "${WEBCAMS_UVC_SNAPSHOT_BUTTON}" ]] ; then
eerror "WEBCAMS_UVC_SNAPSHOT_BUTTON new name is now CAMERAS_SNAPSHOT_BUTTON.  Please rename to continue."
		die
	fi
	if [[ -n "${ZENSAUCE_BLACKLIST}" || -n "${ZENSAUCE_WHITELIST}" ]] ; then
eerror
eerror "ZENSAUCE_BLACKLIST new name is now ZEN_SAUCE_BLACKLIST.  Please rename to continue."
eerror "ZENSAUCE_WHITELIST new name is now ZEN_SAUCE_WHITELIST.  Please rename to continue."
eerror "See metadata.xml (or \`epkginfo -x ${PN}::oiledmachine-overlay\`) for"
eerror "details."
eerror
		die
	fi

	if [[ -n "${SYSTEMD_FEATURE_TRAFFIC_CONTROL}" ]] ; then
eerror "SYSTEMD_FEATURE_TRAFFIC_CONTROL has removed."
		die
	fi

	if [[ -n "${SYSTEMD_FEATURE_SIGNED_DM_VERITY}" ]] ; then
eerror "SYSTEMD_FEATURE_SIGNED_DM_VERITY has been renamed to CRYPTSETUP_VERITY"
		die
	fi

	if [[ -n "${SYSTEMD_FEATURE_NET}" ]] ; then
eerror "SYSTEMD_FEATURE_NET has been renamed to SYSTEMD_FEATURE_BPF"
		die
	fi

	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BAD}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BAD has been removed."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BROADCAST}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BROADCAST has been renamed to OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BROADCAST_HOME.  Please rename to continue."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BULK_FG}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BULK_FG has been removed."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BULK_SEND}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BULK_SEND has been removed."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_FAIR_SERVER}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_FAIR_SERVER has been renamed to OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HOME_SERVER_FAIR.  Please rename to continue."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_FTP}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_FTP has been renamed to OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_FILE.  Please rename to continue."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_GAMING_CLIENT}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_GAMING_CLIENT has been renamed to OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_GAMES.  Please rename to continue."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_GAMES}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_GAMES has been renamed to OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_GAMING.  Please rename to continue."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_LTE}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_LTE has been renamed to OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MOBILE.  Please rename to continue."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MULTI_BG}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MULTI_BG has been removed."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MULTI_LARGE}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MULTI_LARGE has been removed."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MULTI_SMALL}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MULTI_SMALL has been removed."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_POWER}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_POWER has been renamed to OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_GREEN.  Please rename to continue"
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_REC}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_REC has been renamed to OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_VOIP.  Please rename to continue."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_RELIABLE}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_RELIABLE has been removed."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_RURAL}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_RURAL has been removed."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_RESET}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_RESET has been removed."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_THROUGHPUT_SERVER}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_THROUGHPUT_SERVER has been renamed to OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HOME_SERVER_THROUGHPUT.  Please rename to continue."
		die
	fi
	if [[ -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_WWW_CLIENT}" ]] ; then
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_WWW_CLIENT has been renamed to OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_WWW.  Please rename to continue."
		die
	fi

	if [[ -n "${DSS_COMPAT}" ]] ; then
eerror "DSS_COMPAT has been renamed to TLS.  Please rename to continue."
		die
	fi
	if [[ -n "${KTLS_COMPAT}" ]] ; then
eerror "KTLS_COMPAT has been renamed to TLS.  Please rename to continue."
		die
	fi
	if [[ -n "${KTLS_REGION}" ]] ; then
eerror "KTLS_REGION has been renamed to TLS_REGION.  Please rename to continue."
		die
	fi

	if [[ -n "${OT_KERNEL_SECURITY_CRITICAL_SCHEMES}" ]] ; then
eerror "OT_KERNEL_SECURITY_CRITICAL_SCHEMES has been renamed to OT_KERNEL_SECURITY_CRITICAL_TYPES.  Please rename to continue."
		die
	fi

	if [[ "${OT_KERNEL_SECURITY_CRITICAL_TYPES}" =~ "cfi-5.15" ]] ; then
eerror "The cfi-5.15 option has been renamed to cfi in OT_KERNEL_SECURITY_CRITICAL_TYPES.  Please rename to continue."
		die
	fi

	if [[ -n "${CPU_MFG}" ]] ; then
eerror "CPU_MFG has been renamed to CPU_VENDOR.  Rename to continue"
		die
	fi
	if [[ -n "${CPU_HETEROGENEOUS_POWER_CORES}" ]] ; then
eerror "OT_KERNEL_HETEROGENEOUS_POWER_CORES has been renamed to CPU_HETEROGENEOUS_POWER_CORES.  Please rename to continue."
		die
	fi

	if [[ -n "${OT_KERNEL_PROCESSOR_CLASS}" ]] ; then
eerror "OT_KERNEL_PROCESSOR_CLASS has been renamed to CPU_SYSTEM.  Please set CPU_CORES, CPU_HETEROGENEOUS_POWER_CORES, CPU_L3_CACHE_SIZE, CPU_NUMA_NODES, CPU_SOCKETS, CPU_SYSTEM, CPU_TPC.  Rename to continue."
		die
	fi
	if [[ -n "${OT_KERNEL_N_CPUS}" ]] ; then
eerror "OT_KERNEL_N_CPUS has been removed.  Please set CPU_SOCKETS, CPU_TPC and delete OT_KERNEL_N_CPUS to continue."
		die
	fi

	if [[ "${TBM}" == "1" ]] ; then
eerror "The TBM has different semantics.  Use 3 for TBM 3.0, 2 for TBM 2.0, 0 for disable TBM."
		die
	fi

ewarn
ewarn "The interpretation of the OT_KERNEL_HARDENING_LEVEL values has changed."
ewarn "See metadata.xml (or \`epkginfo -x ${PN}::oiledmachine-overlay\`) for"
ewarn "details."
ewarn
}

# @FUNCTION: ot-kernel_clear_env
# @DESCRIPTION:
# Clears the configuration environment variables for the next
# buildconfig being evaluated.
ot-kernel_clear_env() {
	check_environment_variable_renames

	# The OT_KERNEL_ prefix is to avoid naming collisions.
	unset OT_KERNEL_ARCH
	unset OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS
	unset OT_KERNEL_AUTOSUSPEND_SECONDS_AUDIO
	unset OT_KERNEL_AUTOSUSPEND_SECONDS_USB
	unset OT_KERNEL_BOOT_ARGS
	unset OT_KERNEL_BOOT_ARGS_LOCKDOWN
	unset OT_KERNEL_BOOT_DECOMPRESSOR
	unset OT_KERNEL_BOOT_KOPTIONS
	unset OT_KERNEL_BOOT_KOPTIONS_APPEND
	unset OT_KERNEL_BOOT_SUBSYSTEMS
	unset OT_KERNEL_BOOT_SUBSYSTEMS_APPEND
	unset OT_KERNEL_BUILD
	unset OT_KERNEL_BUILD_ALL_MODULES_AS
	unset OT_KERNEL_BUILD_CHECK_MOUNTED
	unset OT_KERNEL_CHECK_FIRMWARE_VULNERABILITY_FIXES
	unset OT_KERNEL_COLD_BOOT_MITIGATIONS
	unset OT_KERNEL_CONFIG
	unset OT_KERNEL_CONFIG_MODE
	unset OT_KERNEL_CPU_MICROCODE
	unset OT_KERNEL_CPU_SCHED
        unset OT_KERNEL_CPU_TAGS
	unset OT_KERNEL_DISABLE
	unset OT_KERNEL_DMA_ATTACK_MITIGATIONS
	unset OT_KERNEL_DMESG
	unset OT_KERNEL_DRIVER_BUNDLE
	unset OT_KERNEL_EARLY_KMS
	unset OT_KERNEL_EFI_PARTITION
	unset OT_KERNEL_EP800
	unset OT_KERNEL_EXTRAVERSION
	unset OT_KERNEL_FAST_SOURCE_CODE_INSTALL
	unset OT_KERNEL_FIRMWARE
	unset OT_KERNEL_FIRMWARE_AVSCAN
	unset OT_KERNEL_FORCE_APPLY_DISABLE_DEBUG
#	unset OT_KERNEL_HALT_ON_LOWERED_SECURITY		# global var
	unset OT_KERNEL_HARDENING_LEVEL
	unset OT_KERNEL_HDD
	unset OT_KERNEL_HWRAID
	unset OT_KERNEL_IMA
	unset OT_KERNEL_IMA_HASH_ALG
	unset OT_KERNEL_IMA_POLICIES
	unset OT_KERNEL_INIT
	unset OT_KERNEL_INSTALL_SOURCE_CODE
	unset OT_KERNEL_IOMMU
	unset OT_KERNEL_IOSCHED
	unset OT_KERNEL_IOSCHED_OPENRC
	unset OT_KERNEL_IOSCHED_OVERRIDE
	unset OT_KERNEL_IOSCHED_SYSTEMD
	unset OT_KERNEL_KCONFIG
	unset OT_KERNEL_KERNEL_COMPILER_PATCH_GENERIC_LEVEL
	unset OT_KERNEL_KERNEL_COMPILER_PATCH_PROVIDER
	unset OT_KERNEL_KERNEL_DIR
	unset OT_KERNEL_KEXEC
	unset OT_KERNEL_LOGO_COUNT
	unset OT_KERNEL_LOGO_FOOTNOTES
	unset OT_KERNEL_LOGO_FOOTNOTES_ON_INIT
	unset OT_KERNEL_LOGO_LICENSE_URI
	unset OT_KERNEL_LOGO_MAGICK_ARGS
	unset OT_KERNEL_LOGO_MAGICK_PACKAGE
	unset OT_KERNEL_LOGO_URI
	unset OT_KERNEL_LOGO_PREPROCESS_PATH
	unset OT_KERNEL_LOGO_PREPROCESS_SHA512
	unset OT_KERNEL_LOGO_PREPROCESS_BLAKE2B
	unset OT_KERNEL_LSMS
	unset OT_KERNEL_MAX_UPTIME
	unset OT_KERNEL_MENUCONFIG_COLORS
	unset OT_KERNEL_MENUCONFIG_RUN_AT
	unset OT_KERNEL_MENUCONFIG_UI
	unset OT_KERNEL_MESSAGE
	unset OT_KERNEL_MODULE_SUPPORT
	unset OT_KERNEL_MODULES_COMPRESSOR
	unset OT_KERNEL_NEST_FREQ_GOV
	unset OT_KERNEL_NET_NETFILTER
	unset OT_KERNEL_NET_QOS_ACTIONS
	unset OT_KERNEL_NET_QOS_CLASSIFIERS
	unset OT_KERNEL_NET_QOS_SCHEDULERS
	unset OT_KERNEL_PAGE_SIZE
	unset OT_KERNEL_PCIE_MPS
	unset OT_KERNEL_PGO_FLAVOR
	unset OT_KERNEL_PHYS_MEM_TOTAL_GIB
	unset OT_KERNEL_PKGFLAGS_ACCEPT
	unset OT_KERNEL_PKGFLAGS_REJECT
	unset OT_KERNEL_PKU
	unset OT_KERNEL_POWER_LEVEL_AUDIO
	unset OT_KERNEL_POWER_LEVEL_BT_USB
	unset OT_KERNEL_POWER_LEVEL_CPU
	unset OT_KERNEL_POWER_LEVEL_DISPLAY
	unset OT_KERNEL_POWER_LEVEL_DISPLAY_BACKLIGHT
	unset OT_KERNEL_POWER_LEVEL_IO
	unset OT_KERNEL_POWER_LEVEL_LED
	unset OT_KERNEL_POWER_LEVEL_PCI
	unset OT_KERNEL_POWER_LEVEL_SATA
	unset OT_KERNEL_POWER_LEVEL_USB
	unset OT_KERNEL_POWER_LEVEL_WIFI
#	unset OT_KERNEL_PRIMARY_EXTRAVERSION			# global var
#	unset OT_KERNEL_PRIMARY_EXTRAVERSION_WITH_TRESOR	# global var
	unset OT_KERNEL_PRIVATE_KEY
	unset OT_KERNEL_PRESERVE_HEADER_NOTICES
	unset OT_KERNEL_PRESERVE_HEADER_NOTICES_CACHED
	unset OT_KERNEL_PRUNE_EXTRA_ARCHES
	unset OT_KERNEL_PUBLIC_KEY
	unset OT_KERNEL_REISUB
	unset OT_KERNEL_SATA_LPM
	unset OT_KERNEL_SECURITY_CRITICAL
	unset OT_KERNEL_SECURITY_CRITICAL_TYPES
	unset OT_KERNEL_SGX
	unset OT_KERNEL_SLAB_ALLOCATOR
	unset OT_KERNEL_SME
	unset OT_KERNEL_SME_DEFAULT_ON
	unset OT_KERNEL_SHARED_KEY
	unset OT_KERNEL_SIGN_KERNEL
	unset OT_KERNEL_SIGN_MODULES
	unset OT_KERNEL_SSD
	unset OT_KERNEL_SWAP
	unset OT_KERNEL_SWAP_COMPRESSION
	unset OT_KERNEL_TARGET_TRIPLE
	unset OT_KERNEL_THERMAL_GOVERNORS
	unset OT_KERNEL_USE_LSM_UPSTREAM_ORDER

	unset OT_KERNEL_HAVE_CRYPTO_DEV_AES
	unset OT_KERNEL_HAVE_CRYPTO_DEV_ARIA
	unset OT_KERNEL_HAVE_CRYPTO_DEV_ANUBIS
	unset OT_KERNEL_HAVE_CRYPTO_DEV_BLAKE2B
	unset OT_KERNEL_HAVE_CRYPTO_DEV_BLAKE2S
	unset OT_KERNEL_HAVE_CRYPTO_DEV_CAMELLIA
	unset OT_KERNEL_HAVE_CRYPTO_DEV_CAST6
	unset OT_KERNEL_HAVE_CRYPTO_DEV_CHACHA20
	unset OT_KERNEL_HAVE_CRYPTO_DEV_CRC32
	unset OT_KERNEL_HAVE_CRYPTO_DEV_CRC32C
	unset OT_KERNEL_HAVE_CRYPTO_DEV_CURVE25519
	unset OT_KERNEL_HAVE_CRYPTO_DEV_DES
	unset OT_KERNEL_HAVE_CRYPTO_DEV_DES3_EDE
	unset OT_KERNEL_HAVE_CRYPTO_DEV_GCM
	unset OT_KERNEL_HAVE_CRYPTO_DEV_KUZNYECHIK
	unset OT_KERNEL_HAVE_CRYPTO_DEV_MD5
	unset OT_KERNEL_HAVE_CRYPTO_DEV_NHPOLY1305
	unset OT_KERNEL_HAVE_CRYPTO_DEV_POLY1305
	unset OT_KERNEL_HAVE_CRYPTO_DEV_SHA1
	unset OT_KERNEL_HAVE_CRYPTO_DEV_SHA256
	unset OT_KERNEL_HAVE_CRYPTO_DEV_SHA3
	unset OT_KERNEL_HAVE_CRYPTO_DEV_SHA512
	unset OT_KERNEL_HAVE_CRYPTO_DEV_SERPENT
	unset OT_KERNEL_HAVE_CRYPTO_DEV_SM3
	unset OT_KERNEL_HAVE_CRYPTO_DEV_SM4
	unset OT_KERNEL_HAVE_CRYPTO_DEV_TWOFISH

	unset OT_KERNEL_TCP_CONGESTION_CONTROLS
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BGDL
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BROADCAST
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BROADCAST_HOME
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BROADCAST_MOBILE
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_GREEN
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_FILE
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_GAMING
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MUSIC
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MOBILE
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_P2P
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_PODCAST
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_PODCAST_UPLOAD
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_SOCIAL_GAMES
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_STREAMING
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_TORRENT
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_VIDEO_CHAT
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_VIDEO_UPLOAD
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_VOIP
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_WWW

	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HS_FAIR
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HS_REALTIME
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HS_THROUGHPUT

	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_LCDC_FAIR
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_LCDC_REALTIME
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_LCDC_THROUGHPUT
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MCDC_FAIR
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MCDC_REALTIME
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MCDC_THROUGHPUT
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HCDC_FAIR
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HCDC_REALTIME
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HCDC_THROUGHPUT
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_UCDC_FAIR
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_UCDC_REALTIME
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_UCDC_THROUGHPUT

	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HIGH_BDP
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_INTRA_DC
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_INTER_DC
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_SATELLITE
	unset OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_WIRELESS_DC

	unset OT_KERNEL_USE
	unset OT_KERNEL_VERBOSITY
	unset OT_KERNEL_WORK_PROFILE
	unset OT_KERNEL_ABIS
	unset OT_KERNEL_ZSWAP_ALLOCATOR
	unset OT_KERNEL_ZSWAP_COMPRESSOR
	unset PERMIT_NETFILTER_SYMBOL_REMOVAL

	# Unset ot-kernel-pkgflags.
	# These fields toggle the building of additional sets of kernel configs.
	unset AMDGPU_DEEP_COLOR
	unset AMDGPU_DIRECT_DMA_FOR_SSG
	unset AMDGPU_EXP_HW_SUPPORT
	unset AMDGPU_OVERDRIVE
	unset AMDGPU_SVM
	unset AMDGPU_VM_FRAGMENT_SIZE
	unset CPU_CORES
	unset CPU_HETEROGENEOUS_POWER_CORES
	unset CPU_L3_CACHE_SIZE
	unset CPU_MODEL
	unset CPU_NUMA_NODES
	unset CPU_SOCKETS
	unset CPU_SYSTEM
	unset CPU_TPC
	unset CPU_VENDOR
	unset CRYPTSETUP_CIPHERS
	unset CRYPTSETUP_INTEGRITIES
	unset CRYPTSETUP_HASHES
	unset CRYPTSETUP_MODES
	unset CRYPTSETUP_TCRYPT
	unset DSS_DISK_ENCRYPTION
	unset DSS_FIREWALL_TYPE
	unset DSS_REGION
	unset DSS_ROLE
	unset EMU_16BIT
	unset FB_EARLY_BOOT_DRIVER
	unset FB_EARLY_BOOT_MODE
	unset HPLIP_PARPORT
	unset HPLIP_USB
	unset I915_GEN9_HWACCEL_LOW_POWER_VIDEO_ENCODING
	unset IPTABLES_CLIENT
	unset IPTABLES_ROUTER
	unset TLS
	unset TLS_REGION
	unset KASAN_SAMPLE_INTERVAL
	unset KFENCE_SAMPLE_INTERVAL
	unset KVM_GUEST_MEM_HOTPLUG
	unset KVM_GUEST_PCI_HOTPLUG
	unset KVM_GUEST_VIRTIO_BALLOON
	unset KVM_GUEST_VIRTIO_CONSOLE_DEVICE
	unset KVM_GUEST_VIRTIO_MEM
	unset MEMCARD_MMC
	unset MEMCARD_SDIO
	unset MEMCARD_SD
	unset MEMSTICK
	unset MDADM_RAID
	unset MICROCODE_SIGNATURES
	unset MICROCODE_BLACKLIST
	unset NEST_SPINNING
	unset NFS_CLIENT
	unset NFS_SERVER
	unset OSS
	unset OSS_MIDI
	unset RADEON_DEEP_COLOR
	unset SANE_SCSI
	unset SANE_USB
	unset SQUASHFS_4K_BLOCK_SIZE
	unset SQUASHFS_DECOMPRESSORS_PER_CORE
	unset SQUASHFS_NFRAGS_CACHED
	unset SQUASHFS_NSTEP_DECOMPRESS
	unset SQUASHFS_XATTR
	unset SQUASHFS_ZLIB
	unset SYSTEMD_FEATURE_AUTOFS
	unset SYSTEMD_FEATURE_BPF
	unset SYSTEMD_FEATURE_CPUSHARES
	unset SYSTEMD_FEATURE_CPUQUOTA
	unset SYSTEMD_FEATURE_SIGNED_DM_VERITY
	unset SYSTEMD_FEATURE_IPV6
	unset SYSTEMD_FEATURE_PRIVATENETWORK
	unset SYSTEMD_FEATURE_PRIVATEUSERS
	unset SYSTEMD_FEATURE_RESTRICT_FS
	unset SYSTEMD_FEATURE_SCSI
	unset SYSTEMD_FEATURE_SMBIOS
	unset SYSTEMD_OPTIONAL
	unset SYSTEMD_UEFI
	unset TBM
	unset TRESOR_MAX_KEY_SIZE
	unset TRESOR_TARGET_OVERRIDE
	unset QEMU_GUEST_LINUX
	unset QEMU_HOST
	unset QEMU_KVMGT
	unset SEV
	unset USB_FLASH_EXT2
	unset USB_FLASH_EXT4
	unset USB_FLASH_F2FS
	unset USB_FLASH_UDF
	unset USB_MASS_STORAGE
	unset USE_SUID_SANDBOX
	unset VIRTUALBOX_GUEST_LINUX
	unset VM_GPU_ACCELERATED
	unset VSYSCALL_MODE
	unset WATCHDOG_DRIVERS
	unset X86_MICROARCH_OVERRIDE
	unset XEN_PCI_PASSTHROUGH
	unset YUBIKEY
	unset ZEN_DOM0
	unset ZEN_DOMU

	unset DISABLE_DEBUG_EXCLUDES

	unset GENPATCHES_BLACKLIST

	unset ZEN_SAUCE_BLACKLIST
	unset ZEN_SAUCE_WHITELIST
}

# @FUNCTION: ot-kernel_load_config
# @DESCRIPTION:
# Clear load config
ot-kernel_load_config() {
	source "${env_path}"

	if declare -p OT_KERNEL_PKGFLAGS_ACCEPT >/dev/null 2>&1 \
		&& [[ "${!OT_KERNEL_PKGFLAGS_ACCEPT[@]}" == "0" ]] ; then
eerror
eerror "The OT_KERNEL_PKGFLAGS_ACCEPT has been changed from a string to an"
eerror "associative array (for faster O(1) lookups)."
eerror
eerror "See metadata.xml (or \`epkginfo -x ${PN}::oiledmachine-overlay\`) for"
eerror "details."
eerror
		die
	fi

	if declare -p OT_KERNEL_PKGFLAGS_REJECT >/dev/null 2>&1 \
		&& [[ "${!OT_KERNEL_PKGFLAGS_REJECT[@]}" == "0" ]] ; then
eerror
eerror "The OT_KERNEL_PKGFLAGS_REJECT has been changed from a string to an"
eerror "associative array (for faster O(1) lookups)."
eerror
eerror "See metadata.xml (or \`epkginfo -x ${PN}::oiledmachine-overlay\`) for"
eerror "details."
eerror
		die
	fi

	if [[ -z "${OT_KERNEL_USE}" ]] ; then
		export OT_KERNEL_USE="${PKGUSE}"
	fi

	if [[ -z "${OT_KERNEL_BUILD}" ]] && ( use build || ot-kernel_use "build" ) ; then
		export OT_KERNEL_BUILD=1
	fi

	local kcp_provider=$(ot-kernel_get_kcp_provider)
	if [[ "${kcp_provider}" =~ ("graysky2"|"zen-sauce") ]] && [[ "${PV}" =~ "9999" ]] ; then
# Actually for live sources no provider supports live.
eerror
eerror "The current value of OT_KERNEL_KERNEL_COMPILER_PATCH_PROVIDER is not"
eerror "acceptable for live sources."
eerror
eerror "Allowed values:  disable, none"
eerror "Actual value:  ${kcp_provider}"
eerror
		die
	fi

	if [[ "${kcp_provider}" =~ ("zen-sauce") ]] && ! use zen-sauce ; then
eerror
eerror "The zen-sauce USE flag must be enabled for"
eerror "OT_KERNEL_KERNEL_COMPILER_PATCH_PROVIDER=\"zen-sauce\""
eerror
		die
	fi
	if [[ "${kcp_provider}" =~ ("genpatches") ]] && ! use genpatches ; then
eerror
eerror "The zen-sauce USE flag must be enabled for"
eerror "OT_KERNEL_KERNEL_COMPILER_PATCH_PROVIDER=\"genpatches\""
eerror
		die
	fi
}

# @FUNCTION: ot-kernel_is_build
# @DESCRIPTION:
# Checks if build flag is set per build
ot-kernel_is_build() {
	[[ "${OT_KERNEL_BUILD}" == "1" ]] && return 0
	[[ "${OT_KERNEL_BUILD,,}" == "yes" ]] && return 0
	[[ "${OT_KERNEL_BUILD,,}" == "true" ]] && return 0
	[[ "${OT_KERNEL_BUILD,,}" == "build" ]] && return 0
	return 1
}

# ot-kernel_set_kconfig_mem need rework

# @FUNCTION: ot-kernel_validate_tcp_congestion_controls_default
# @DESCRIPTION:
# Check if the default for TCP Congestion Control is valid
ot-kernel_validate_tcp_congestion_controls_default() {
	local DEFAULT_ALGS=(
		BIC
		CUBIC
		HTCP
		HYBLA
		VEGAS
		VENO
		WESTWOOD
		DCTCP
		CDG
		BBR
		BBR2
		BBR3
		RENO
	)
	local picked_alg=$(echo "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" \
		| tr " " "\n" \
		| head -n 1)
	local found=0
	local alg
	for alg in ${DEFAULT_ALGS[@]} ; do
		if [[ "${alg}" == "${picked_alg^^}" ]] ; then
			found=1
			break
		fi
	done
	if (( ${found} == 0 )) ; then
eerror
eerror "${picked_alg} cannot be used as a default TCP Congestion Control"
eerror "algorithm."
eerror
eerror "OT_KERNEL_TCP_CONGESTION_CONTROLS:  ${OT_KERNEL_TCP_CONGESTION_CONTROLS}"
eerror
		die
	fi
}

# @FUNCTION: ot-kernel_get_tcp_congestion_controls_default
# @DESCRIPTION:
# Gets the default TCP Congestion Control algorithm from
# OT_KERNEL_TCP_CONGESTION_CONTROLS.
#
# The result is the non-canonical name.
ot-kernel_get_tcp_congestion_controls_default() {
	local picked_alg=$(echo "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" \
		| tr " " "\n" \
		| head -n 1)
	echo "${picked_alg}"
}

# @FUNCTION: _ot-kernel_set_kconfig_get_init_tcp_congestion_controls
# @DESCRIPTION:
# Get the initial defaults for OT_KERNEL_TCP_CONGESTION_CONTROLS
_ot-kernel_set_kconfig_get_init_tcp_congestion_controls() {
	local v

	if [[ \
		   "${work_profile}" == "custom" \
		|| "${work_profile}" == "manual" \
	]] ; then
		:
	elif [[ \
		   "${work_profile}" == "dss" \
	]] ; then
	# Optimize for security.
	# BBRv1 is not DoS resistant because ECN is ineffective.
	# Cubic is the fallback if ECN is not supported by router.
		if   in_iuse "bbrv3" && ot-kernel_use "bbrv3" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr3 cubic"}
		elif in_iuse "bbrv2" && ot-kernel_use "bbrv2" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr2 cubic"}
		else
# TODO:  Update BBRv2, BBRv3 patches
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"cubic"}
#eerror "Enable bbrv2 or bbrv3 from OT_KERNEL_USE for OT_KERNEL_WORK_PROFILE=${work_profile} for DoS mitigation."
#			die
		fi
	elif [[ \
		   "${work_profile}" == "database-server" \
		|| "${work_profile}" == "datacenter-backend" \
		|| "${work_profile}" == "hpc" \
		|| "${work_profile}" == "hpc-realtime" \
		|| "${work_profile}" == "hpc-throughput" \
	]] ; then
		v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"dctcp"}
	elif [[ \
		   "${work_profile}" == "hpc-green" \
	]] ; then
	# Optimize for power savings.
		if in_iuse "bbrv3" && ot-kernel_use "bbrv3" ; then
	# bbrv3 Energy savings is unknown.
	# Deterministic power savings allowed only.
eerror "Remove bbrv3 from OT_KERNEL_USE for OT_KERNEL_WORK_PROFILE=${work_profile}.  Use bbr or dctcp instead."
			die
		elif in_iuse "bbrv2" && ot-kernel_use "bbrv3" ; then
	# Patching may cause an unintended consequence (e.g. increased energy use).
eerror "Remove bbrv2 from OT_KERNEL_USE for OT_KERNEL_WORK_PROFILE=${work_profile}.  Use bbr or dctcp instead"
			die
		else
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr dctcp"}
		fi
	elif [[ \
		   "${work_profile}" == "website-enterprise" \
		|| "${work_profile}" == "website-interactive" \
	]] ; then
	# Optimize for maximum capacity and security.
	# BBRv2 is resistant to DoS if ECN supported by router.
	# Cubic is fallback if ECN is not supported by router.
		if   in_iuse "bbrv3" && ot-kernel_use "bbrv3" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr3 cubic"}
		elif in_iuse "bbrv2" && ot-kernel_use "bbrv2" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr2 cubic"}
		else
eerror "Enable bbrv2 or bbrv3 from OT_KERNEL_USE for OT_KERNEL_WORK_PROFILE=${work_profile} for DoS mitigation."
			die
		fi
	elif [[ \
		"${work_profile}" == "website-small" \
	]] ; then
	# Optimize for security.
	# BBRv2 is resistant to DoS if ECN supported by router.
	# Cubic is fallback if ECN is not supported by router.
		if   in_iuse "bbrv3" && ot-kernel_use "bbrv3" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr3 cubic"}
		elif in_iuse "bbrv2" && ot-kernel_use "bbrv2" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr2 cubic"}
		else
eerror "Enable bbrv2 or bbrv3 from OT_KERNEL_USE for OT_KERNEL_WORK_PROFILE=${work_profile} for DoS mitigation."
			die
		fi
	elif [[ \
		   "${work_profile}" == "game-server" \
	]] ; then
	# Optimize for low latency.  Vegas for production mode.
	# Optimize for high throughput. BBRv2 for maintenace mode and fallback if under DoS.
	# If router doesn't support ECN, fallback to Cubic for DoS mitigation.
		if   in_iuse "bbrv3" && ot-kernel_use "bbrv3" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"vegas bbr3 cubic"}
		elif in_iuse "bbrv2" && ot-kernel_use "bbrv2" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"vegas bbr2 cubic"}
		else
eerror "Enable bbrv2 or bbrv3 from OT_KERNEL_USE for OT_KERNEL_WORK_PROFILE=${work_profile} for fallback DoS mitigation."
			die
		fi
	elif [[ \
		   "${work_profile}" == "distributed-computing-server" \
		|| "${work_profile}" == "file-server" \
	]] ; then
	# Optimize for throughput.
		v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"cubic"}
	elif [[ \
		   "${work_profile}" == "dvr" \
		|| "${work_profile}" == "jukebox" \
		|| "${work_profile}" == "media-server" \
		|| "${work_profile}" == "pi-audio-player" \
		|| "${work_profile}" == "pi-video-player" \
		|| "${work_profile}" == "pi-web-browser" \
		|| "${work_profile}" == "sdr" \
	]] ; then
	# Optimize for low jitter.
		if   in_iuse "bbrv3" && ot-kernel_use "bbrv3" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr3"}
		elif in_iuse "bbrv2" && ot-kernel_use "bbrv2" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr2"}
		else
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr"}
		fi
	elif [[ \
		   "${work_profile}" == "smartphone" \
		|| "${work_profile}" == "smartphone-voice" \
		|| "${work_profile}" == "tablet" \
		|| "${work_profile}" == "video-smartphone" \
		|| "${work_profile}" == "video-tablet" \
	]] ; then
	# Optimize for power savings.
		if   in_iuse "bbrv3" && ot-kernel_use "bbrv3" ; then
eerror "Remove bbrv3 from OT_KERNEL_USE for OT_KERNEL_WORK_PROFILE=${work_profile}.  Use bbr instead."
			die
		elif in_iuse "bbrv2" && ot-kernel_use "bbrv2" ; then
eerror "Remove bbrv2 from OT_KERNEL_USE for OT_KERNEL_WORK_PROFILE=${work_profile}.  Use bbr instead"
			die
		else
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr htcp hybla vegas westwood"}
		fi
	elif [[ \
		   "${work_profile}" == "casual-gaming-laptop" \
		|| "${work_profile}" == "cryptocurrency-miner-dedicated" \
		|| "${work_profile}" == "cryptocurrency-miner-workstation" \
		|| "${work_profile}" == "green-pc" \
		|| "${work_profile}" == "gpu-gaming-laptop" \
		|| "${work_profile}" == "laptop" \
		|| "${work_profile}" == "solar-desktop" \
		|| "${work_profile}" == "solar-gaming" \
		|| "${work_profile}" == "touchscreen-laptop" \
	]] ; then
	# Optimize for power savings.
		if   in_iuse "bbrv3" && ot-kernel_use "bbrv3" ; then
eerror "Remove bbrv3 from OT_KERNEL_USE for OT_KERNEL_WORK_PROFILE=${work_profile}.  Use bbr instead."
			die
		elif in_iuse "bbrv2" && ot-kernel_use "bbrv2" ; then
eerror "Remove bbrv2 from OT_KERNEL_USE for OT_KERNEL_WORK_PROFILE=${work_profile}.  Use bbr instead."
			die
		else
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr htcp hybla lp vegas westwood"}
		fi
	elif [[ \
		   "${work_profile}" == "red-team-devlab-baremetal-mem" \
		|| "${work_profile}" == "red-team-devlab-baremetal-cpu" \
		|| "${work_profile}" == "red-team-devlab-baremetal-vm" \
	]] ; then
	# Optimize to prevent incast (50% throughput drop) for flooding.
	# Flooding is not the most popular attack by red teamers.
	# The use for bbr is for stealth.  Pacing + rq qdisc is required for
	# proper implementation of stealth with bbrv1 as mitigation against
	# EDR suspicious behavior detection on both CPU and network.
		if   in_iuse "bbrv3" && ot-kernel_use "bbrv3" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr3"}
		elif in_iuse "bbrv2" && ot-kernel_use "bbrv2" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr2"}
		else
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr"}
		fi
	else
	# Optimize for capabilities.
		if   in_iuse "bbrv3" && ot-kernel_use "bbrv3" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr3 htcp hybla lp vegas westwood"}
		elif in_iuse "bbrv2" && ot-kernel_use "bbrv2" ; then
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr2 htcp hybla lp vegas westwood"}
		else
			v=${OT_KERNEL_TCP_CONGESTION_CONTROLS:-"bbr htcp hybla lp vegas westwood"}
		fi
	fi

	echo "${v}"
}

# @FUNCTION: ot-kernel_set_kconfig_set_tcp_congestion_controls
# @DESCRIPTION:
# Sets the kernel config for selecting multiple TCP congestion controls for
# different scenaros.
ot-kernel_set_kconfig_set_tcp_congestion_controls() {
	# Design note:
	# The work profile may alter the tcp_congestion_controls to benefit
	# certain scenarios but has been dropped.
	OT_KERNEL_TCP_CONGESTION_CONTROLS=$(_ot-kernel_set_kconfig_get_init_tcp_congestion_controls)
	local DEFAULT_ALGS=(
		BIC
		CUBIC
		HTCP
		HYBLA
		VEGAS
		VENO
		WESTWOOD
		DCTCP
		CDG
		BBR
		BBR2
		BBR3
		RENO
	)
	local ALGS=(
		BIC
		CUBIC
		WESTWOOD
		HTCP
		HSTCP
		HYBLA
		VEGAS
		NV
		SCALABLE
		LP
		VENO
		YEAH
		ILLINOIS
		DCTCP
		CDG
		BBR
		BBR2
		BBR3
	)
	local alg
	for alg in ${DEFAULT_ALGS[@]} ; do
		ot-kernel_unset_configopt "CONFIG_DEFAULT_${alg}"
	done

	for alg in ${ALGS[@]} ; do
		ot-kernel_unset_configopt "CONFIG_TCP_CONG_${alg}"
	done

	# clear is for configurations without network.
	if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" != "clear" ]] ; then
		for alg in ${OT_KERNEL_TCP_CONGESTION_CONTROLS} ; do
	#
	# Non-canonical means what the ebuild accepts to easily identify the
	# exact needs of the user.  It is the informal name.
	#
	# Canonical means what the kernel formally accepts or only accepts.
	#
			local alg_canonical="${alg}"
			if [[ "${alg}" == "bbr3" ]] ; then
				alg_canonical="bbr"
			fi
			if [[ "${alg}" == "bbr2" ]] ; then
				if in_iuse "bbrv2" && ! ot-kernel_use "bbrv2" ; then
					# Skip it if not patched.
					continue
				fi
			fi
			ot-kernel_y_configopt "CONFIG_NET"
			ot-kernel_y_configopt "CONFIG_INET"
			[[ "${alg}" == "pcc" ]] && continue
			if [[ "${ALGS[@]}" =~ "${alg^^}"( |$) ]] ; then
einfo "Adding ${alg}"
				# reno is only a default not advanced option
				ot-kernel_y_configopt "CONFIG_TCP_CONG_ADVANCED"
				ot-kernel_y_configopt "CONFIG_TCP_CONG_${alg_canonical^^}"
			fi
		done

		ot-kernel_validate_tcp_congestion_controls_default
		local picked_alg=$(ot-kernel_get_tcp_congestion_controls_default)
		picked_alg="${picked_alg,,}"
		local picked_alg_canonical="${picked_alg}"
		if [[ "${picked_alg}" == "bbr3" ]] ; then
			picked_alg_canonical="bbr"
		fi
		if [[ "${picked_alg}" == "bbr2" ]] ; then
			if in_iuse "bbrv2" && ! ot-kernel_use "bbrv2" ; then
				# Skip it if not patched.
				return
			fi
		fi
einfo "Using ${picked_alg} as the default TCP congestion control"
		ot-kernel_y_configopt "CONFIG_DEFAULT_${picked_alg_canonical^^}"
		ot-kernel_set_configopt "CONFIG_DEFAULT_TCP_CONG" "\"${picked_alg_canonical}\""
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_set_tcp_congestion_control_default
# @DESCRIPTION:
# Sets the kernel config for the TCP congestion control making it the default.
ot-kernel_set_kconfig_set_tcp_congestion_control_default() {
	local picked_alg="${1^^}" # non-canonical
einfo "Using ${picked_alg} as the default TCP congestion control"
	local picked_alg_canonical="${picked_alg}"
	if [[ "${picked_alg}" == "bbr3" ]] ; then
		picked_alg_canonical="bbr"
	fi
	ot-kernel_y_configopt "CONFIG_NET"
	ot-kernel_y_configopt "CONFIG_INET"
	ot-kernel_y_configopt "CONFIG_TCP_CONG_ADVANCED"
	ot-kernel_y_configopt "CONFIG_TCP_CONG_${picked_alg_canonical}"
	ot-kernel_y_configopt "CONFIG_DEFAULT_${picked_alg_canonical}"
	ot-kernel_set_configopt "CONFIG_DEFAULT_TCP_CONG" "\"${picked_alg_canonical,,}\""
}

# @FUNCTION: ot-kernel_validate_net_qos_schedulers_default
# @DESCRIPTION:
# Does validity checks the default net QoS default
ot-kernel_validate_net_qos_schedulers_default() {
	local DEFAULT_ALGS=(
		FQ
		CODEL
		FQ_CODEL
		FQ_PIE
		SFQ
		PFIFO_FAST
	)
	local picked_alg=$(echo "${OT_KERNEL_NET_QOS_SCHEDULERS}" \
		| tr " " "\n" \
		| head -n 1)

	local found=0
	local alg
	for alg in ${DEFAULT_ALGS[@]} ; do
		if [[ "${alg}" == "${picked_alg^^}" ]] ; then
			found=1
			break
		fi
	done
	if (( ${found} == 0 )) ; then
eerror
eerror "${picked_alg} cannot be used as a default network QoS"
eerror "algorithm."
eerror
eerror "OT_KERNEL_NET_QOS_SCHEDULERS:  ${OT_KERNEL_NET_QOS_SCHEDULERS}"
eerror
		die
	fi
}

# @FUNCTION: ot-kernel_get_net_qos_schedulers_default
# @DESCRIPTION:
# Get the default net QoS default which is the first one on the list
ot-kernel_get_net_qos_schedulers_default() {
	local picked_alg=$(echo "${OT_KERNEL_NET_QOS_SCHEDULERS}" \
		| tr " " "\n" \
		| head -n 1)
	echo "${picked_alg}"
}

# @FUNCTION: ot-kernel_set_kconfig_set_net_qos_actions
# @DESCRIPTION:
# Setup network QoS classifier support
ot-kernel_set_kconfig_set_net_qos_actions() {
	[[ -z "${OT_KERNEL_NET_QOS_ACTIONS}" ]] && return
	local ALGS=(
		POLICE
		GACT
		MIRRED
		SAMPLE
		IPT
		NAT
		PEDIT
		SIMP
		SKBEDIT
		CSUM
		MPLS
		VLAN
		BPF
		SKBMOD
		IFE
		TUNNEL_KEY
		GATE
	)
	local alg
	for alg in ${DEFAULT_ALGS[@]} ; do
		ot-kernel_unset_configopt "CONFIG_NET_ACT_${alg}"
	done
	if [[ "${OT_KERNEL_NET_QOS_ACTIONS}" != "clear" ]] ; then
		ot-kernel_y_configopt "CONFIG_NET_CLS_ACT"
		for alg in ${OT_KERNEL_NET_QOS_ACTIONS} ; do
			ot-kernel_y_configopt "CONFIG_NET_ACT_${alg^^}"
		done
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_set_net_qos_classifiers
# @DESCRIPTION:
# Setup network QoS classifier support
ot-kernel_set_kconfig_set_net_qos_classifiers() {
	[[ -z "${OT_KERNEL_NET_QOS_CLASSIFIERS}" ]] && return
	local ALGS=(
		BASIC
		TCINDEX
		ROUTE4
		FW
		U32
		RSVP
		RSVP6
		FLOW
		CGROUP
		BPF
		FLOWER
		MATCHALL

		EMATCH
	)
	local alg
	for alg in ${DEFAULT_ALGS[@]} ; do
		if [[ "${alg}" == "EMATCH" ]] ; then
			ot-kernel_unset_configopt "CONFIG_NET_EMATCH"
			continue
		fi
		ot-kernel_unset_configopt "CONFIG_NET_CLS_${alg}"
		if [[ "${alg}" == "U32" ]] ; then
			ot-kernel_unset_configopt "CONFIG_CLS_U32_PERF"
			ot-kernel_unset_configopt "CONFIG_CLS_U32_MARK"
		fi
	done
	ot-kernel_unset_configopt "CONFIG_NET_EMATCH"
	if [[ "${OT_KERNEL_NET_QOS_CLASSIFIERS}" != "clear" ]] ; then
		for alg in ${OT_KERNEL_NET_QOS_CLASSIFIERS} ; do
			if [[ "${alg,,}" == "ematch" ]] ; then
				ot-kernel_y_configopt "CONFIG_CONFIG_NET_EMATCH"
				continue
			fi
			ot-kernel_y_configopt "CONFIG_NET_CLS_${alg^^}"
			if [[ "${alg,,}" == "u32" ]] ; then
				ot-kernel_y_configopt "CONFIG_CLS_U32_PERF"
				ot-kernel_y_configopt "CONFIG_CLS_U32_MARK"
			fi
		done
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_set_net_qos_schedulers
# @DESCRIPTION:
# Setup network QoS to reduce jitter or latency classification
ot-kernel_set_kconfig_set_net_qos_schedulers() {
	[[ -z "${OT_KERNEL_NET_QOS_SCHEDULERS}" ]] && return
	[[ "${OT_KERNEL_NET_QOS_SCHEDULERS}" == "custom" ]] && return
	local DEFAULT_ALGS=(
		FQ
		CODEL
		FQ_CODEL
		FQ_PIE
		SFQ
		PFIFO_FAST
	)
	local ALGS=(
		CBQ
		HTB
		HFSC
		ATM
		PRIO
		MULTIQ
		RED
		SFB
		SFQ
		TEQL
		TBF
		CBS
		ETF
		TAPRIO
		GRED
		DSMARK
		NETEM
		DRR
		MQPRIO
		SKBPRIO
		CHOKE
		QFQ
		CODEL
		FQ_CODEL
		CAKE
		FQ
		HHF
		PIE
		FQ_PIE
		INGRESS
		PLUG
		ETS
	)

	# Reset
	local alg
	for alg in ${DEFAULT_ALGS[@]} ; do
		ot-kernel_unset_configopt "CONFIG_DEFAULT_${alg}"
	done
	for alg in ${ALGS[@]} ; do
		ot-kernel_unset_configopt "CONFIG_NET_SCH_${alg^^}"
	done

	if [[ "${OT_KERNEL_NET_QOS_SCHEDULERS}" == "clear" ]] ; then
eerror "The value clear for OT_KERNEL_NET_QOS_SCHEDULERS has been changed to disable."
		die
	fi

	local tcc="${OT_KERNEL_TCP_CONGESTION_CONTROLS}"

	local bbr_default=0

	if [[ "${tcc}" =~ "bbr" ]] ; then
		local picked_alg=$(ot-kernel_get_net_qos_schedulers_default)
		if [[ "${picked_alg}" =~ "bbr" ]] ; then
			bbr_default=1
		fi

		local qdiscs="${OT_KERNEL_NET_QOS_SCHEDULERS}"

		local need_hrtimers=0
		local has_pacing=0
		local x
		for x in ${qdiscs} ; do
			if [[ "${x}" == "fq" ]] ; then
				has_pacing=1
			elif [[ "${x}" == "fq_pie" ]] ; then
				has_pacing=1
				need_hrtimers=1
			elif [[ "${x}" == "fq_codel" ]] ; then
				has_pacing=1
				need_hrtimers=1
			elif [[ "${x}" == "cake" ]] ; then
				has_pacing=1
				need_hrtimers=1
			fi
		done

		if (( ${need_hrtimers} == 1 )) ; then
	# Enable internal pacing fallback for alternative qdiscs.
			ot-kernel_y_configopt "CONFIG_GENERIC_CLOCKEVENTS"
			ot-kernel_y_configopt "CONFIG_HIGH_RES_TIMERS"
		fi

		if (( ${has_pacing} == 0 )) ; then
			if (( ${bbr_default} == 1 )) ; then
einfo "Adding fq for bbr for pacing as init default"
	# Force pacing because TCP congestion is reported in the news more than queue discipline.
				OT_KERNEL_NET_QOS_SCHEDULERS="fq ${qdiscs}"
			else
einfo "Respecting choice of QoS schedulers.  You must manually switch to fq for BBR with one of the following:"
einfo "\`sudo sysctl -w net.core.default_qdisc=fq\`"
einfo "\`sudo tc qdisc replace dev <IFNAME> root fq\`, replacing <IFNAME> with eth0, wlan0, wlp0s18f2u2, etc."
	# Respect the power user's choice for default.
				OT_KERNEL_NET_QOS_SCHEDULERS="${qdiscs} fq"
			fi
		fi
	fi


	if [[ "${work_profile}" =~ ("red-team-devlab"|"red-team-prey") ]] ; then
	# Avoid triggering EDR on both CPU and network.
einfo "Detected ${work_profile}.  Forcing fq for bbr to improve stealth."
		ot-kernel_y_configopt "CONFIG_NET"
		ot-kernel_y_configopt "CONFIG_NET_SCHED"
		ot-kernel_y_configopt "CONFIG_NET_SCH_FQ"
		ot-kernel_y_configopt "CONFIG_NET_SCH_DEFAULT"
		ot-kernel_y_configopt "CONFIG_DEFAULT_FQ"
	elif [[ "${OT_KERNEL_NET_QOS_SCHEDULERS}" == "disable" ]] ; then
		ot-kernel_unset_configopt "CONFIG_NET_SCHED"
	else
		for alg in ${OT_KERNEL_NET_QOS_SCHEDULERS} ; do
			[[ "${alg,,}" == "pfifo_fast" ]] && continue
			ot-kernel_y_configopt "CONFIG_NET_SCH_${alg^^}"
		done

		ot-kernel_y_configopt "CONFIG_NET"
		ot-kernel_y_configopt "CONFIG_NET_SCHED"
		ot-kernel_y_configopt "CONFIG_NET_SCH_DEFAULT"

		ot-kernel_validate_net_qos_schedulers_default
		local picked_alg=$(ot-kernel_get_net_qos_schedulers_default)
		picked_alg="${picked_alg,,}"
einfo "Using ${picked_alg} as the default network QoS"
		ot-kernel_y_configopt "CONFIG_DEFAULT_${picked_alg^^}"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_boot_args
# @DESCRIPTION:
# Sets the kernel config for boot_args
ot-kernel_set_kconfig_boot_args() {
	local cmd
	if [[ -n "${OT_KERNEL_BOOT_ARGS}" ]] ; then
		ot-kernel_set_kconfig_kernel_cmdline "${OT_KERNEL_BOOT_ARGS}"
	fi
	if [[ "${OT_KERNEL_BOOT_ARGS_LOCKDOWN}" == "1" ]] ; then
		ot-kernel_y_configopt "CONFIG_CMDLINE_OVERRIDE"
	elif [[ "${OT_KERNEL_BOOT_ARGS_LOCKDOWN}" == "0" ]] ; then
		ot-kernel_unset_configopt "CONFIG_CMDLINE_OVERRIDE"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_cfi
# @DESCRIPTION:
# Sets the kernel config for Control Flow Integrity (CFI) using the non-production patches
ot-kernel_set_kconfig_cfi() {
	local enable=${1:-1}
	if (( ${enable} == 1 )) && in_iuse "cfi" && ot-kernel_use "cfi" ; then
		if [[ "${arch}" == "arm64" ]] && (( ${llvm_slot} < 12 )) ; then
eerror
eerror "CFI requires LLVM >= 12 on arm64"
eerror
			die
		fi
		if [[ "${arch}" == "x86_64" ]] && (( ${llvm_slot} < 13 )) ; then
eerror
eerror "CFI requires LLVM >= 13.0.1 on x86_64"
eerror
			die
		fi
einfo "Enabling CFI support in the in the .config."
		ot-kernel_y_configopt "CONFIG_ARCH_SUPPORTS_CFI_CLANG"
		ot-kernel_y_configopt "CONFIG_CFI_CLANG"
		ot-kernel_unset_configopt "CONFIG_CFI_PERMISSIVE"
		ban_dma_attack_use "cfi" "CONFIG_KALLSYMS"
		ot-kernel_y_configopt "CONFIG_KALLSYMS"
	else
einfo "Disabling CFI support in the in the .config."
		ot-kernel_unset_configopt "CONFIG_CFI_CLANG"
	fi
	# Recheck if arm64 needs still manually set KCFI.
}

# @FUNCTION: ot-kernel_set_kconfig_kcfi
# @DESCRIPTION:
# Sets the kernel config for Kernel Control Flow Integrity (KCFI)
ot-kernel_set_kconfig_kcfi() {
	local enable=${1:-1}
	if (( ${enable} == 1 )) && in_iuse "kcfi" && use kcfi && _has_security_critical_type "kcfi" ; then
		if [[ "${arch}" == "arm64" ]] && (( ${llvm_slot} < 15 )) ; then
eerror
eerror "CFI requires LLVM >= 15 on arm64"
eerror
			die
		fi
		if [[ "${arch}" == "x86_64" ]] && (( ${llvm_slot} < 15 )) ; then
eerror
eerror "CFI requires LLVM >= 15 on x86_64"
eerror
			die
		fi
		if ! test-flags -fsanitize=kcfi >/dev/null 2>&1 ; then
eerror
eerror "Both >=llvm-core/clang-15 and >=llvm-core/llvm-15 must be patched for"
eerror "-fsanitize=kcfi support."
eerror
eerror "See https://reviews.llvm.org/D119296 for details."
eerror "See also https://wiki.gentoo.org/wiki//etc/portage/patches"
eerror
			die
		fi
einfo "Enabling KCFI support in the in the .config."
		ot-kernel_y_configopt "CONFIG_ARCH_SUPPORTS_CFI_CLANG"
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.18" ; then
			ot-kernel_y_configopt "CONFIG_CFI"
		fi
		ot-kernel_y_configopt "CONFIG_CFI_CLANG"
		ot-kernel_unset_configopt "CONFIG_CFI_PERMISSIVE"
		ban_dma_attack_use "cfi" "CONFIG_KALLSYMS"
		ot-kernel_y_configopt "CONFIG_KALLSYMS"
		local clang_slot
		if tc-is-clang ; then
			clang_slot=$(clang-major-version)
		else
			clang_slot=0
		fi
		if ot-kernel_use "rust" && ver_test "${KV_MAJOR_MINOR}" "-ge" "6.12" && tc-is-clang && (( ${clang_slot} >= 19 )) ; then
einfo "Enabling CFI support for Rust"
			ot-kernel_y_configopt "CONFIG_CFI_ICALL_NORMALIZE_INTEGERS"
		else
einfo "Disabling CFI support for Rust"
			ot-kernel_unset_configopt "CONFIG_CFI_ICALL_NORMALIZE_INTEGERS"
		fi
	else
einfo "Disabling KCFI support in the in the .config."
		ot-kernel_unset_configopt "CONFIG_CFI"
		ot-kernel_unset_configopt "CONFIG_CFI_CLANG"
einfo "Disabling CFI support for Rust"
		ot-kernel_unset_configopt "CONFIG_CFI_ICALL_NORMALIZE_INTEGERS"
	fi
	# Recheck if arm64 needs still manually set KCFI.
}

# @FUNCTION: ot-kernel_set_kconfig_kexec
# @DESCRIPTION:
# Sets kexec in the kernel
ot-kernel_set_kconfig_kexec() {
	if [[ "${OT_KERNEL_KEXEC}" == "1" ]] ; then
einfo "Enabling kexec"
		ot-kernel_y_configopt "CONFIG_KEXEC"
	elif [[ "${OT_KERNEL_KEXEC}" == "0" ]] ; then
einfo "Disabling kexec"
		ot-kernel_unset_configopt "CONFIG_KEXEC"
	else
einfo "Using manual settings for kexec"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_reisub
# @DESCRIPTION:
# Allow REISUB in the kernel.
ot-kernel_set_kconfig_reisub() {
	if [[ "${OT_KERNEL_REISUB:-0}" == "1" ]] ; then
einfo "Enabling REISUB"
		ot-kernel_y_configopt "CONFIG_MAGIC_SYSRQ"
	else
einfo "Disabling REISUB"
		ot-kernel_unset_configopt "CONFIG_MAGIC_SYSRQ"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_dma_attack_mitigation
# @DESCRIPTION:
# Sets the kernel config to mitigate against DMA attacks.
ot-kernel_set_kconfig_dma_attack_mitigation() {
	local ot_kernel_dma_attack_mitigations=${OT_KERNEL_DMA_ATTACK_MITIGATIONS:-1}
	if (( "${ot_kernel_dma_attack_mitigations}" >= 1 )) ; then
		export _OT_KERNEL_DMA_ATTACK_MITIGATIONS_ENABLED=1
einfo "Mitigating against DMA attacks (EXPERIMENTAL / WORK IN PROGRESS)"

		if grep -q -E -e "(CONFIG_IOMMU_DEFAULT_DMA_STRICT=y|CONFIG_IOMMU_DEFAULT_DMA_LAZY=y)" "${path_config}" ; then
			:
		else
einfo "Using lazy as the default IOMMU domain type for mitigation against DMA attack."
			ot-kernel_unset_configopt "CONFIG_IOMMU_DEFAULT_PASSTHROUGH"
			ot-kernel_y_configopt "CONFIG_IOMMU_DEFAULT_DMA_LAZY"
			ot-kernel_unset_configopt "CONFIG_IOMMU_DEFAULT_DMA_STRICT"
		fi

		# Don't use lscpu/cpuinfo autodetect if using distcc or
		# Cross-compile but use the config itself to guestimate.
		if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] && ot-kernel_has_acpi_support ; then
			local found=0
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
einfo "Adding IOMMU support (VT-d)"
				ot-kernel_y_configopt "CONFIG_MMU"
				ot-kernel_y_configopt "CONFIG_IOMMU_SUPPORT"
				ot-kernel_y_configopt "CONFIG_ACPI"
				ot-kernel_y_configopt "CONFIG_PCI"
				ot-kernel_y_configopt "CONFIG_PCI_MSI"
				ot-kernel_y_configopt "CONFIG_IOMMU_SUPPORT"
				ot-kernel_y_configopt "CONFIG_INTEL_IOMMU"
				found=1
			fi
			if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
einfo "Adding IOMMU support (Vi)"
				ot-kernel_y_configopt "CONFIG_MMU"
				ot-kernel_y_configopt "CONFIG_IOMMU_SUPPORT"
				ot-kernel_y_configopt "CONFIG_ACPI"
				ot-kernel_y_configopt "CONFIG_PCI"
				ot-kernel_y_configopt "CONFIG_IOMMU_SUPPORT"
				ot-kernel_y_configopt "CONFIG_AMD_IOMMU"
				found=1
			fi
			if (( ${found} == 0 )) ; then
eerror
eerror "Failed to set IOMMU for DMA mitigation.  Set the CPU_VENDOR environment"
eerror "variable."
eerror
eerror "See metadata.xml (or \`epkginfo -x ${PN}::oiledmachine-overlay\`) for"
eerror "details."
eerror
				die
			fi
		fi

		# The set below breaks the bootstrapping shellcode process or
		# necessary prerequiste details for the attack.
		ot-kernel_unset_configopt "CONFIG_KALLSYMS"

ewarn "Coredump is going to be disabled"
		ot-kernel_unset_configopt "CONFIG_COREDUMP"

ewarn "KDB/KGDB_KDB is going to be disabled."
		ot-kernel_unset_configopt "CONFIG_KGDB"
		ot-kernel_unset_configopt "CONFIG_KGDB_KDB"

		# Prevent obtaining addresses
		ot-kernel_set_kconfig_dmesg "0"
		ot-kernel_y_configopt "CONFIG_SECURITY_DMESG_RESTRICT"

		if [[ "${OT_KERNEL_KEXEC}" == "0" ]] ; then
			:
		elif [[ "${OT_KERNEL_IMA}" == "fix" ]] \
			&& grep -q -E -e "^CONFIG_KEXEC=y" "${path_config}" ; then
ewarn
ewarn "Allowing kexec during fixing of IMA appraisal, but these unknown kernels"
ewarn "need to have the same DMA mitigation settings.  See the ot-kernel eclass"
ewarn "for details."
ewarn
		elif [[ "${OT_KERNEL_IMA_POLICIES}" =~ "secure_boot" ]] ; then
ewarn
ewarn "Using signed IMA kernels but you are responsible for those kernels"
ewarn "having the same DMA mitigation settings.  See the ot-kernel eclass."
ewarn "for details."
ewarn
		else
einfo "Disabling kexec"
			ot-kernel_unset_configopt "CONFIG_KEXEC"
		fi

ewarn "Disabling hotplug"
		ot-kernel_unset_configopt "CONFIG_HOTPLUG_PCI_SHPC" # 2001, PCI, PCI-X
		ot-kernel_unset_configopt "CONFIG_HOTPLUG_PCI_PCIE" # 2004, PCIe
	fi
	if ${EPYTHON} -c "import sys; sys.exit(0) if (${ot_kernel_dma_attack_mitigations}>=1.5) else sys.exit(1)" ; then
einfo "Using strict as the default IOMMU domain type for mitigation against DMA attack."
		ot-kernel_unset_configopt "CONFIG_IOMMU_DEFAULT_PASSTHROUGH"
		ot-kernel_unset_configopt "CONFIG_IOMMU_DEFAULT_DMA_LAZY"
		ot-kernel_y_configopt "CONFIG_IOMMU_DEFAULT_DMA_STRICT"
	fi
	if (( "${ot_kernel_dma_attack_mitigations}" >= 2 )) ; then
		# This level is a preventative measure, but some attacks do not require these
		# settings below as a prerequisite or maybe assume they are automatically enabled
		# and active.

		# TODO:  Disable all DMA devices and ports.
		# This list is incomplete
ewarn "USB4 is going to be disabled."
		ot-kernel_unset_configopt "CONFIG_USB4"
ewarn "XHCI USB3 is going to be disabled."
		ot-kernel_unset_configopt "CONFIG_USB_XHCI_HCD"
ewarn "USB Type-C is going to be disabled."
		ot-kernel_unset_configopt "CONFIG_TYPEC"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_cold_boot_mitigation
# @DESCRIPTION:
# Sets the kernel config to mitigate against cold boot attacks
ot-kernel_set_kconfig_cold_boot_mitigation() {
	# See also ot-kernel-pkgflags_tboot in ot-kernel-pkgflags

	# Cold boot attack mitigation
	# This section is incomplete and a Work In Progress (WIP)
	# The problem is common to many full disk encryption implementations.
	local ot_kernel_cold_boot_mitigations=${OT_KERNEL_COLD_BOOT_MITIGATIONS:-1}
	if (( "${ot_kernel_cold_boot_mitigations}" >= 1 )) ; then
einfo "Hardening kernel against cold boot attacks. (EXPERIMENTAL / WORK IN PROGRESS)"

		# These two may need a separate option.  We assume desktop,
		# but some users may use the kernel on laptop.  For now,
		# every user must cold-boot in suspend times 1-15 minutes.
ewarn "Suspend is going to be disabled."
		ot-kernel_unset_configopt "CONFIG_SUSPEND"
ewarn "Hibernation is going to be disabled."
		ot-kernel_unset_configopt "CONFIG_HIBERNATION"

ewarn "Enabling memory sanitation for faster clearing of sensitive data and keys"
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.9" ; then
			if [[ $(test-flags-CC "-ftrivial-auto-var-init=zero") == "-ftrivial-auto-var-init=zero" ]] ; then
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_y_configopt     "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_ALL_ZERO" # Needs >= GCC 12
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			elif [[ $(test-flags-CC "-ftrivial-auto-var-init=pattern") == "-ftrivial-auto-var-init=pattern" ]] ; then
				ot-kernel_y_configopt     "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO" # Needs >= GCC 12
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			else
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_NONE"
			fi
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
			if [[ $(test-flags-CC "-ftrivial-auto-var-init=pattern") == "-ftrivial-auto-var-init=pattern" ]] ; then
				ot-kernel_y_configopt     "CONFIG_CC_HAS_AUTO_VAR_INIT"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_ALL"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			else
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_NONE"
			fi
		fi
		ot-kernel_y_configopt "CONFIG_INIT_ON_ALLOC_DEFAULT_ON"
		ot-kernel_y_configopt "CONFIG_INIT_ON_FREE_DEFAULT_ON"	# Production symbol.  The option's help does mention cold boot attacks.
		ot-kernel_unset_configopt "CONFIG_PAGE_POISONING"	# Test symbol.
		# CONFIG_PAGE_POISONING uses a fixed pattern and slower compared
		# to CONFIG_INIT_ON_FREE_DEFAULT_ON.
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_compiler_toolchain
# @DESCRIPTION:
# Sets the kernel config using the compiler toolchain
ot-kernel_set_kconfig_compiler_toolchain() {
	if ot-kernel_use "clang" ; then
einfo "Using Clang ${llvm_slot}"
		if ! ot-kernel_has_version "llvm-core/llvm:${llvm_slot}" ; then
eerror "llvm-core/llvm:${llvm_slot} is missing"
			die
		fi
		ot-kernel_y_configopt "CONFIG_AS_IS_LLVM"
		ot-kernel_set_configopt "CONFIG_AS_VERSION" "${llvm_slot}0000"
		ot-kernel_y_configopt "CONFIG_CC_IS_CLANG"
		ot-kernel_set_configopt "CONFIG_CC_VERSION_TEXT" "\"clang version ${llvm_slot}.0.0\""
		ot-kernel_set_configopt "CONFIG_GCC_VERSION" "0"
		ot-kernel_set_configopt "CONFIG_CLANG_VERSION" "${llvm_slot}0000"
		ot-kernel_y_configopt "CONFIG_LD_IS_LLD"
		ot-kernel_set_configopt "CONFIG_LD_VERSION" "0"
		ot-kernel_set_configopt "CONFIG_LLD_VERSION" "${llvm_slot}0000"
	else
einfo "Using GCC ${gcc_slot}"
		ot-kernel_unset_configopt "CONFIG_AS_IS_LLVM"
		ot-kernel_unset_configopt "CONFIG_CC_IS_CLANG"
		ot-kernel_unset_configopt "CONFIG_LD_IS_LLD"
		local gcc_pv=$(gcc --version \
			| head -n 1 \
			| grep -o -E -e " [0-9]+.[0-9]+.[0-9]+" \
			| head -n 1 \
			| sed -e "s|[ ]*||g")
		local gcc_pv_major=$(printf "%02d" $(echo "${gcc_pv}" | cut -f 1 -d "."))
		local gcc_pv_minor=$(printf "%02d" $(echo "${gcc_pv}" | cut -f 2 -d "."))
		ot-kernel_set_configopt "CONFIG_GCC_VERSION" "${gcc_pv_major}${gcc_pv_minor}00"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_compressors
# @DESCRIPTION:
# Sets the kernel config for compressor related options specifically initramfs
# decompression, module (de)compression, verification of readiness, applying
# architecture optimizations
ot-kernel_set_kconfig_compressors() {
	# The default profile sets this to none by default.
	local ot_kernel_modules_compressor="${OT_KERNEL_MODULES_COMPRESSOR}"
	if [[ -n "${ot_kernel_modules_compressor}" ]] ; then
		local alg
		local mod_comp_algs=(
			NONE
			GZIP
			XZ
			ZSTD
		)
		for alg in ${mod_comp_algs[@]} ; do
			ot-kernel_n_configopt "CONFIG_MODULE_COMPRESS_${alg}" # Reset
		done
		if ver_test "${KV_MAJOR_MINOR}" "-le" "5.10" ; then
			if [[ "${ot_kernel_modules_compressor^^}" == "ZSTD" ]] ; then
eerror "ZSTD is not supported for ${KV_MAJOR_MINOR} in OT_KERNEL_MODULES_COMPRESSOR."
				die
			fi
einfo "Changing config to compress modules with ${ot_kernel_modules_compressor}"
			if [[ "${ot_kernel_modules_compressor^^}" == "NONE" ]] ; then
				ot-kernel_n_configopt "CONFIG_MODULE_COMPRESS"
			else
				ot-kernel_y_configopt "CONFIG_MODULE_COMPRESS"
				ot-kernel_y_configopt "CONFIG_MODULE_COMPRESS_${ot_kernel_modules_compressor^^}" # Reset
			fi
		else
einfo "Changing config to compress modules with ${ot_kernel_modules_compressor}"
			ot-kernel_y_configopt "CONFIG_MODULE_COMPRESS_${ot_kernel_modules_compressor^^}" # Reset
		fi
	else
einfo "Using manual setting for compressed modules"
	fi

	local decompressors=(
		BZIP2
		GZIP
		LZ4
		LZMA
		LZ4
		LZO
		UNCOMPRESSED
		XZ
		ZSTD
	)
	if ver_test "${KV_MAJOR_MINOR}" "-lt" "5.10" && [[ "${boot_decomp^^}" == "ZSTD" ]] ; then
eerror "ZSTD is only supported in 5.10+"
		die
	fi
	local d
	for d in ${decompressors[@]} ; do
		# Reset settings
		d="${d^^}"
		ot-kernel_n_configopt "CONFIG_KERNEL_${d}"
		if [[ "${d}" != "UNCOMPRESSED" ]] ; then
			ot-kernel_n_configopt "CONFIG_RD_${d}"
			# If another module needs a compressor, it really should
			# not be disabled.
			ot-kernel_n_configopt "CONFIG_DECOMPRESS_${d}"
			if [[ "${d}" =~ ("LZ4"|"ZSTD") ]] ; then
				:
			#elif [[ "${d}" =~ ("XZ") ]] ; then
			#	# Used by multiple drivers.
			#	ot-kernel_n_configopt "CONFIG_XZ_DEC"
			elif [[ "${d}" =~ ("GZIP") ]] ; then
			#	# Used by multiple drivers.
				ot-kernel_n_configopt "CONFIG_DECOMPRESS_GZIP"
			#	ot-kernel_n_configopt "CONFIG_ZLIB_INFLATE"
			fi
		fi
	done
	if [[ "${boot_decomp}" == "default" ]] ; then
ewarn "Using the default boot decompressor settings"
		ot-kernel_y_configopt "CONFIG_KERNEL_GZIP"
		for d in ${decompressors[@]} ; do
			if [[ "${d}" != "UNCOMPRESSED" ]] ; then
				ot-kernel_y_configopt "CONFIG_RD_${d}"
				ot-kernel_y_configopt "CONFIG_DECOMPRESS_${d}"
				if [[ "${d}" =~ ("LZ4"|"ZSTD") ]] ; then
					:
				elif [[ "${d}" =~ ("XZ") ]] ; then
					ot-kernel_y_configopt "CONFIG_XZ_DEC"
					ot-kernel_y_configopt "CONFIG_CRC32"
					ot-kernel_y_configopt "CONFIG_BITREVERSE"
				elif [[ "${d}" =~ ("GZIP") ]] ; then
					ot-kernel_y_configopt "CONFIG_ZLIB_INFLATE"
				fi
			fi
		done
	elif [[ "${boot_decomp}" == "manual" ]] ; then
einfo "Using the manually chosen boot decompressor settings"
	else
einfo "Using the ${boot_decomp} boot decompressor settings"
		d="${boot_decomp^^}"
		ot-kernel_y_configopt "CONFIG_KERNEL_${d}"
		if [[ "${d}" != "UNCOMPRESSED" ]] ; then
			ot-kernel_y_configopt "CONFIG_RD_${d}"
			ot-kernel_y_configopt "CONFIG_DECOMPRESS_${d}"
			if [[ "${d}" =~ ("LZ4"|"ZSTD") ]] ; then
				:
			elif [[ "${d}" =~ ("XZ") ]] ; then
				ot-kernel_y_configopt "CONFIG_XZ_DEC"
				ot-kernel_y_configopt "CONFIG_CRC32"
				ot-kernel_y_configopt "CONFIG_BITREVERSE"
			elif [[ "${d}" =~ ("GZIP") ]] ; then
				ot-kernel_y_configopt "CONFIG_ZLIB_INFLATE"
			fi
		fi
	fi

	local XZ_DECS=(
		ARM
		ARMTHUMB
		POWERPC
		SPARC
		X86
	)

	local x
	for x in ${XZ_DECS[@]} ; do
		ot-kernel_unset_configopt "CONFIG_XZ_DEC_${x}"
	done

	# The BCJ filters improves compression ratios.
	if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] && grep -q -E -e "^CONFIG_XZ_DEC=y" "${path_config}" ; then
		ot-kernel_y_configopt "CONFIG_XZ_DEC_X86"
	fi

	if [[ "${arch}" == "powerpc" ]] && grep -q -E -e "^CONFIG_XZ_DEC=y" "${path_config}" ; then
		ot-kernel_y_configopt "CONFIG_XZ_DEC_POWERPC"
	fi

	if [[ "${arch}" == "arm" || "${arch}" == "arm64" ]] && grep -q -E -e "^CONFIG_XZ_DEC=y" "${path_config}" ; then
		ot-kernel_y_configopt "CONFIG_XZ_DEC_ARM"
	fi

	if [[ "${arch}" == "arm" ]] && ot-kernel_use "cpu_flags_arm_thumb" ; then
		ot-kernel_y_configopt "CONFIG_XZ_DEC_ARMTHUMB"
	fi

	if [[ "${arch}" == "sparc" || "${arch}" == "sparc32" || "${arch}" == "sparc64" ]] && grep -q -E -e "^CONFIG_XZ_DEC=y" "${path_config}" ; then
		ot-kernel_y_configopt "CONFIG_XZ_DEC_SPARC"
	fi

	if grep -q -E -e "^CONFIG_MODULE_COMPRESS_GZIP=y" "${path_config}" ; then
		use gzip || die "Enable the gzip USE flag"
	fi
	if grep -q -E -e "^CONFIG_MODULE_COMPRESS_XZ=y" "${path_config}" ; then
		use xz || die "Enable the xz USE flag"
	fi
	if grep -q -E -e "^CONFIG_MODULE_COMPRESS_ZSTD=y" "${path_config}" ; then
		use zstd || die "Enable the zstd USE flag"
	fi

	if grep -q -E -e "^CONFIG_RD_BZIP2=y" "${path_config}" ; then
		use bzip2 || die "Enable the bzip2 USE flag"
	fi
	if grep -q -E -e "^CONFIG_RD_LZ4=y" "${path_config}" ; then
		use lz4 || die "Enable the lz4 USE flag"
	fi
	if grep -q -E -e "^CONFIG_RD_LZMA=y" "${path_config}" ; then
		use lzma || die "Enable the lzma USE flag"
	fi
	if grep -q -E -e "^CONFIG_RD_LZO=y" "${path_config}" ; then
		use lzo || die "Enable the lzo USE flag"
	fi
	if grep -q -E -e "^CONFIG_RD_GZIP=y" "${path_config}" ; then
		use gzip || die "Enable the gzip USE flag"
	fi
	if grep -q -E -e "^CONFIG_RD_ZSTD=y" "${path_config}" ; then
		use zstd || die "Enable the zstd USE flag"
	fi
	if grep -q -E -e "^CONFIG_RD_XZ=y" "${path_config}" ; then
		use xz || die "Enable the xz USE flag"
	fi
}

# @FUNCTION: _ot-kernel_set_kconfig_muqss
# @DESCRIPTION:
# Set muqss kernel config flags
_ot-kernel_set_kconfig_muqss() {
	if in_iuse "muqss" && ot-kernel_use "muqss" ; then
		:
	else
		return
	fi

	if [[ \
		   "${arch}" == "alpha" \
		|| "${arch}" == "arm" \
		|| "${arch}" == "arm64" \
		|| "${arch}" == "powerpc" \
		|| "${arch}" == "x86" \
		|| "${arch}" == "x86_64" \
	]] ; then
		:
	else
eerror
eerror "MuQSS is not supported on ARCH=${arch}.  Remove muqss from"
eerror "OT_KERNEL_USE."
eerror
		die
	fi

	# Drop references to dl_bw_free, dl_bw_alloc from kernel/sched/deadline.c
	ot-kernel_unset_configopt "CONFIG_CPUSETS"
	ot-kernel_unset_configopt "CONFIG_PROC_PID_CPUSET"

einfo "Changed .config to use MuQSS"
	ot-kernel_y_configopt "CONFIG_SCHED_MUQSS"
	cpu_sched_config_applied=1

	ot-kernel_unset_pat_kconfig_kernel_cmdline "rqshare=(none|smt|mc|llc|smp|all)"

	_set_muqss_mc() {
		ot-kernel_unset_configopt "CONFIG_RQ_NONE"
		ot-kernel_unset_configopt "CONFIG_RQ_SMT"
		ot-kernel_y_configopt "CONFIG_RQ_MC"
		ot-kernel_unset_configopt "CONFIG_RQ_MC_LLC"
		ot-kernel_unset_configopt "CONFIG_RQ_SMP"
		ot-kernel_unset_configopt "CONFIG_RQ_ALL"
		ot-kernel_set_kconfig_kernel_cmdline "rqshare=none"
	}
	_set_muqss_mc_llc() {
		ot-kernel_unset_configopt "CONFIG_RQ_NONE"
		ot-kernel_unset_configopt "CONFIG_RQ_SMT"
		ot-kernel_unset_configopt "CONFIG_RQ_MC"
		ot-kernel_y_configopt "CONFIG_RQ_MC_LLC"
		ot-kernel_unset_configopt "CONFIG_RQ_SMP"
		ot-kernel_unset_configopt "CONFIG_RQ_ALL"
		ot-kernel_set_kconfig_kernel_cmdline "rqshare=llc"
	}
	_set_muqss_none() {
		ot-kernel_y_configopt "CONFIG_RQ_NONE"
		ot-kernel_unset_configopt "CONFIG_RQ_SMT"
		ot-kernel_unset_configopt "CONFIG_RQ_MC"
		ot-kernel_unset_configopt "CONFIG_RQ_MC_LLC"
		ot-kernel_unset_configopt "CONFIG_RQ_SMP"
		ot-kernel_unset_configopt "CONFIG_RQ_ALL"
		ot-kernel_set_kconfig_kernel_cmdline "rqshare=none"
	}
	_set_muqss_numa() {
		ot-kernel_unset_configopt "CONFIG_RQ_NONE"
		ot-kernel_unset_configopt "CONFIG_RQ_SMT"
		ot-kernel_unset_configopt "CONFIG_RQ_MC"
		ot-kernel_unset_configopt "CONFIG_RQ_MC_LLC"
		ot-kernel_unset_configopt "CONFIG_RQ_SMP"
		ot-kernel_y_configopt "CONFIG_RQ_ALL" # 1 runqueue period
		ot-kernel_set_kconfig_kernel_cmdline "rqshare=all"
	}
	_set_muqss_smp() {
		ot-kernel_unset_configopt "CONFIG_RQ_NONE"
		ot-kernel_unset_configopt "CONFIG_RQ_SMT"
		ot-kernel_unset_configopt "CONFIG_RQ_MC"
		ot-kernel_unset_configopt "CONFIG_RQ_MC_LLC"
		ot-kernel_y_configopt "CONFIG_RQ_SMP"
		ot-kernel_unset_configopt "CONFIG_RQ_ALL"
		ot-kernel_set_kconfig_kernel_cmdline "rqshare=smp"
	}
	_set_muqss_smt() {
		ot-kernel_unset_configopt "CONFIG_RQ_NONE"
		ot-kernel_y_configopt "CONFIG_RQ_SMT"
		ot-kernel_unset_configopt "CONFIG_RQ_MC"
		ot-kernel_unset_configopt "CONFIG_RQ_MC_LLC"
		ot-kernel_unset_configopt "CONFIG_RQ_SMP"
		ot-kernel_unset_configopt "CONFIG_RQ_ALL"
		ot-kernel_set_kconfig_kernel_cmdline "rqshare=smt"
	}

	local cores # Cores per socket
	local l3_cache_size
	local numa_nodes
	local cpu_system="${CPU_SYSTEM,,}"
	local sockets
	local tpc # Threads per core
	local lcpus # Logical CPUs

	if [[ -z "${cpu_system}" ]] ; then
		cpu_system="auto"
	fi

	if [[ \
		   "${cpu_system}" == "auto" \
	]] ; then
einfo "You are using CPU_SYSTEM=auto which is not portable.  Portable users set CPU_CORES, CPU_NUMA_NODES, CPU_SOCKETS, CPU_SYSTEM, CPU_TPC"
		cores=$(lscpu \
			| sed -r -e "s|^[ ]+||g" \
			| grep "^Core(s) per socket:" \
			| head -n 1 \
			| grep -o -E -e "[0-9]+")
		numa_nodes=$(lscpu \
			| sed -r -e "s|^[ ]+||g" \
			| grep "^NUMA node(s):" \
			| head -n 1 \
			| grep -o -E -e "[0-9]+")
		sockets=$(lscpu \
			| sed -r -e "s|^[ ]+||g" \
			| grep "^Socket(s):" \
			| head -n 1 \
			| grep -o -E -e "[0-9]+")
		tpc=$(lscpu \
			| sed -r -e "s|^[ ]+||g" \
			| grep "^Thread(s) per core:" \
			| head -n 1 \
			| grep -o -E -e "[0-9]+")
		local _lcpus=$(lscpu \
			| sed -r -e "s|^[ ]+||g" \
			| grep "^CPU(s):" \
			| head -n 1 \
			| grep -o -E -e "[0-9]+") # cores * sockets * tpc

		lcpus=$(( ${cores} * ${sockets} * ${tpc} ))

		if lscpu | grep -E "L3.*[0-9]+ MiB" ; then
			l3_cache_size=$(( $(lscpu | sed -r -e "s|^[ ]+||g" | grep -E "^L3.*[0-9]+ (KiB|MiB)" | sed -E "s|[ ]+| |g" | cut -f 3 -d " ") * 1024 ))
		elif lscpu | grep -E "L3.*[0-9]+ KiB" ; then
			l3_cache_size=$(lscpu | sed -r -e "s|^[ ]+||g" | grep -E "^L3.*[0-9]+ (KiB|MiB)" | sed -E "s|[ ]+| |g" | cut -f 3 -d " ")
		else
			l3_cache_size=0
		fi

	else
		cores=${CPU_CORES:-1}
		l3_cache_size=${CPU_L3_CACHE_SIZE:-0}
		numa_nodes=${CPU_NUMA_NODES:-1}
		sockets=${CPU_SOCKETS:-1}
		tpc=${CPU_TPC:-1}
		lcpus=$(( ${cores} * ${sockets} * ${tpc} ))
	fi

	local cpu_system="${CPU_SYSTEM,,}"

	local multicore=0
	local multicore_with_level3_cache=0
	local smp=0
	local smt=0

	(( ${lcpus} > 1 )) && smp=1
	(( ${tpc} > 1 )) && smt=1
	(( ${cores} > 1 )) && multicore=1
	(( ${cores} > 1 && ${l3_cache_size} > 0 )) && multicore_with_level3_cache=1

	if (( ${l3_cache_size} > 0 )) && (( ${multicore} > 0 )) ; then
		multicore_with_level3_cache=1
	fi

	if [[ \
		   "${work_profile}" == "hpc-realtime" \
	]] ; then
	# Low latency
		_set_muqss_numa
	elif [[ \
		   "${work_profile}" == "gamedev" \
		|| "${work_profile}" == "hpc" \
		|| "${work_profile}" == "hpc-throughput" \
		|| "${work_profile}" == "workstation" \
	]] ; then
	# Throughput
		_set_muqss_none
	elif [[ \
		   "${work_profile}" == "digital-audio-workstation" \
		|| "${work_profile}" == "musical-live-performance" \
		|| "${work_profile}" == "live-video-reporter" \
		|| "${work_profile}" == "radio-broadcaster" \
		|| "${work_profile}" == "video-conferencing" \
		|| "${work_profile}" == "voip" \
	]] ; then
	# Low latency
		if _ot-kernel_is_hardening_level_least_secure ; then
			if \
				[[ \
					   "${cpu_system}" == "multicore-smt" \
					|| "${smt}" == "1" \
				]] \
			; then
				_set_muqss_smt
			elif \
				[[ \
					   "${cpu_system}" =~ "multicore" \
					|| "${multicore}" == "1" \
				]] \
			; then
				_set_muqss_mc
			elif \
				[[ \
					   "${cpu_system}" =~ "smp" \
					|| "${smp}" == "1" \
				]] \
			; then
				_set_muqss_smp
			else
				_set_muqss_none
			fi
		elif \
			[[ \
				"${multicore_with_level3_cache}" == "1" \
			]] \
		; then
	# The documentation is kind of cryptic.
			_set_muqss_mc_llc
		elif \
			[[ \
				   "${cpu_system}" =~ "multicore" \
				|| "${multicore}" == "1" \
			]] \
		; then
			_set_muqss_mc
		elif \
			[[ \
				   "${cpu_system}" =~ "smp" \
				|| "${smp}" == "1" \
			]] \
		; then
			_set_muqss_smp
		else
			_set_muqss_none
		fi
	else
		if [[ "${cpu_sched}" == "muqss" || "${cpu_sched}" == "muqss-latency" ]] ; then
			if \
				[[ \
					   "${cpu_system}" =~ "numa" \
					|| "${numa_nodes}" -gt "1" \
				]] \
			; then
				_set_muqss_numa
			elif \
				[[ \
					( \
						_ot-kernel_is_hardening_level_least_secure \
					) \
						&& \
					( \
						   "${cpu_system}" == "multicore-smt" \
						|| "${smt}" == "1" \
					) \
				]] \
			; then
				_set_muqss_smt
			elif \
				[[ \
					   "${multicore_with_level3_cache}" == "1" \
				]] \
			; then
				_set_muqss_mc_llc
			elif \
				[[ \
					   "${cpu_system}" =~ "multicore" \
					|| "${multicore}" == "1" \
				]] \
			; then
				_set_muqss_mc
			elif \
				[[ \
					   "${cpu_system}" =~ "smp" \
					|| "${smp}" == "1" \
				]] \
			; then
				_set_muqss_smp
			else
				_set_muqss_none
			fi
		else
			_set_muqss_none
		fi
	fi
}

# @FUNCTION: _ot-kernel_set_kconfig_prjc
# @DESCRIPTION:
# Set prjc kernel config flags
_ot-kernel_set_kconfig_prjc() {
	if in_iuse "prjc" && ot-kernel_use "prjc" ; then
		:
	else
		return
	fi

	if [[ \
		   "${cpu_sched}" == "prjc" \
		|| "${cpu_sched}" == "prjc-bmq" \
	]] ; then
einfo "Changed .config to use Project C with BMQ"
		ot-kernel_y_configopt "CONFIG_SCHED_ALT"
		ot-kernel_y_configopt "CONFIG_SCHED_BMQ"
		ot-kernel_unset_configopt "CONFIG_SCHED_PDS"
		cpu_sched_config_applied=1
ewarn
ewarn "Changed .config to disable SCHED_CORE on Project C (unsupported by project)"
ewarn "Lowers security in SMT/HT"
ewarn
		ot-kernel_unset_configopt "CONFIG_SCHED_CORE"
	elif [[ "${cpu_sched}" == "prjc-pds" ]] ; then
einfo "Changed .config to use Project C with PDS"
		ot-kernel_y_configopt "CONFIG_SCHED_ALT"
		ot-kernel_unset_configopt "CONFIG_SCHED_BMQ"
		ot-kernel_y_configopt "CONFIG_SCHED_PDS"
		cpu_sched_config_applied=1
ewarn
ewarn "Changed .config to disable SCHED_CORE on Project C (unsupported by project)"
ewarn "Lowers security in SMT/HT"
ewarn
		ot-kernel_unset_configopt "CONFIG_SCHED_CORE"
	fi
}

# @FUNCTION: _ot-kernel_set_kconfig_bmq
# @DESCRIPTION:
# Set bmq kernel config flags
_ot-kernel_set_kconfig_bmq() {
	if \
		in_iuse "bmq" && ot-kernel_use "bmq" \
			&& \
		[[ "${cpu_sched}" == "bmq" ]] \
	; then
einfo "Changed .config to use BMQ"
		ot-kernel_y_configopt "CONFIG_SCHED_BMQ"
		cpu_sched_config_applied=1
	fi
}

# @FUNCTION: _ot-kernel_set_kconfig_pds
# @DESCRIPTION:
# Set pds kernel config flags
_ot-kernel_set_kconfig_pds() {
	if \
		in_iuse "pds" && ot-kernel_use "pds" \
			&& \
		[[ "${cpu_sched}" == "pds" ]] \
	; then
einfo "Changed .config to use PDS"
		ot-kernel_y_configopt "CONFIG_SCHED_PDS"
		cpu_sched_config_applied=1
	fi
}

# @FUNCTION: _ot-kernel_set_kconfig_cfs
# @DESCRIPTION:
# Set CFS or EEVDF kernel config flags
_ot-kernel_set_kconfig_cfs() {
	if   in_iuse "cfs"   && ot-kernel_use "cfs"   ; then
		:
	elif in_iuse "eevdf" && ot-kernel_use "eevdf" ; then
		:
	else
		return
	fi

	local cpu_sched_name="CFS"
	ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" && cpu_sched_name="EEVDF"

	if [[ \
		   "${cpu_sched}" == "cfs-throughput" \
		|| "${cpu_sched}" == "cfs-interactive" \
		|| "${cpu_sched}" == "cfs-autogroup" \
		|| "${cpu_sched}" == "eevdf-throughput" \
		|| "${cpu_sched}" == "eevdf-interactive" \
		|| "${cpu_sched}" == "eevdf-autogroup" \
	]] ; then
		ot-kernel_unset_configopt "CONFIG_SCHED_ALT"
		ot-kernel_unset_configopt "CONFIG_SCHED_BMQ"
		ot-kernel_unset_configopt "CONFIG_SCHED_PDS"
		ot-kernel_unset_configopt "CONFIG_SCHED_MUQSS"
	fi

	if [[ \
		   "${cpu_sched}" == "cfs-autogroup" \
		|| "${cpu_sched}" == "cfs-interactive" \
		|| "${cpu_sched}" == "eevdf-autogroup" \
		|| "${cpu_sched}" == "eevdf-interactive" \
	]] ; then
einfo "Changed .config to use ${cpu_sched_name} with autogroup"
		ot-kernel_y_configopt "CONFIG_SCHED_AUTOGROUP"
		ot-kernel_y_configopt "CONFIG_CGROUPS"
		ot-kernel_y_configopt "CONFIG_CGROUP_SCHED"
		ot-kernel_y_configopt "CONFIG_FAIR_GROUP_SCHED"
		cpu_sched_config_applied=1
	elif [[ \
		   "${cpu_sched}" == "cfs-throughput" \
		|| "${cpu_sched}" == "eevdf-throughput" \
	]] ; then
einfo "Changed .config to use ${cpu_sched_name} without autogroup"
		ot-kernel_unset_configopt "CONFIG_SCHED_AUTOGROUP"
		cpu_sched_config_applied=1
	fi
}

# @FUNCTION: ot-kernel_unset_all_cpu_freq_default_gov
# @DESCRIPTION:
# Unset all cpu freq default gov
ot-kernel_unset_all_cpu_freq_default_gov() {
	ot-kernel_unset_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_CONSERVATIVE"
	ot-kernel_unset_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_ONDEMAND"
	ot-kernel_unset_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE"
	ot-kernel_unset_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_POWERSAVE"
	ot-kernel_unset_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_SCHEDUTIL"
	ot-kernel_unset_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_USERSPACE"
}

# @FUNCTION: ot-kernel_set_kconfig_cpu_scheduler_post
# @DESCRIPTION:
# Unbreak build for incompatible flags
ot-kernel_set_kconfig_cpu_scheduler_post() {
	local cpu_sched_name="cfs"
	ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" && cpu_sched_name="eevdf"

	if [[ "${cpu_sched}" =~ "muqss" ]] ; then
		if grep -q -E -e "^CONFIG_CPUSETS=y" "${path_config}" ; then
ewarn "Dropping CONFIG_CPUSETS for muqss.  If you do not like this, switch to change to ${cpu_sched_name} or other scheduler."
			# Drop references to dl_bw_free, dl_bw_alloc from kernel/sched/deadline.c
			ot-kernel_unset_configopt "CONFIG_CPUSETS"
		fi
		if grep -q -E -e "^CONFIG_PROC_PID_CPUSET=y" "${path_config}" ; then
ewarn "Dropping CONFIG_PROC_PID_CPUSET for muqss.  If you do not like this, switch to change to ${cpu_sched_name} or other scheduler."
			ot-kernel_unset_configopt "CONFIG_PROC_PID_CPUSET"
		fi
	fi
	if [[ "${cpu_sched}" == "nest" ]] ; then
# Based on the graphs, schedutil has 6 highest bars versus performance with 3
# highest bars.  Both are provided for flexiblity during runtime.  The best
# choice between schedutil and performance depends on the application,  but it
# is marginal.
		local freq_gov="${OT_KERNEL_NEST_FREQ_GOV:-schedutil}"
		if [[ "${freq_gov}" == "schedutil" ]] ; then
einfo "Optimizing Nest with OT_KERNEL_NEST_FREQ_GOV=schedutil"
			ot-kernel_y_configopt "CONFIG_SMP"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ"
			ot-kernel_unset_all_cpu_freq_default_gov
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_SCHEDUTIL"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_PERFORMANCE"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_SCHEDUTIL"
		else
einfo "Optimizing Nest with OT_KERNEL_NEST_FREQ_GOV=performance"
			ot-kernel_y_configopt "CONFIG_SMP"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ"
			ot-kernel_unset_all_cpu_freq_default_gov
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_PERFORMANCE"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_SCHEDUTIL"
		fi
	fi
}

# @FUNCTION: _ot-kernel_set_kconfig_nest
# @DESCRIPTION:
# Set CPU scheduler to Nest for low latency
_ot-kernel_set_kconfig_nest() {
	[[ "${cpu_sched}" =~ "nest" ]] || return
	if ! grep -q -E -e "^CONFIG_SMP=y" "${path_config}" ; then
eerror
eerror "Problem:"
eerror
eerror "  Nest requires SMP."
eerror
eerror
eerror "Solutions:"
eerror
eerror "  Remove nest from OT_KERNEL_USE and OT_KERNEL_CPU_SCHED."
eerror
eerror "    or"
eerror
eerror "  Pick another CPU scheduler."
eerror
		die
	fi
	if ! grep -q -E -e "^CONFIG_SCHED_MC=y" "${path_config}" ; then
eerror
eerror "Problem:"
eerror
eerror "  Nest requires SCHED_MC."
eerror
eerror
eerror "Solutions:"
eerror
eerror "  Remove nest from OT_KERNEL_USE and OT_KERNEL_CPU_SCHED."
eerror
eerror "    or"
eerror
eerror "  Pick another CPU scheduler."
eerror
		die
	fi

	ot-kernel_unset_configopt "CONFIG_SCHED_ALT"
	ot-kernel_unset_configopt "CONFIG_SCHED_BMQ"
	ot-kernel_unset_configopt "CONFIG_SCHED_PDS"
	ot-kernel_unset_configopt "CONFIG_SCHED_MUQSS"
# Same as grid5000_config.patch
einfo "Changed .config to use NEST with autogroup"
	ot-kernel_y_configopt "CONFIG_SCHED_AUTOGROUP"
	ot-kernel_y_configopt "CONFIG_CGROUPS"
	ot-kernel_y_configopt "CONFIG_CGROUP_SCHED"
	ot-kernel_y_configopt "CONFIG_FAIR_GROUP_SCHED"
	cpu_sched_config_applied=1
}

# @FUNCTION: ot-kernel_set_kconfig_cpu_scheduler
# @DESCRIPTION:
# Sets the CPU scheduler kernel config
ot-kernel_set_kconfig_cpu_scheduler() {
	local cpu_sched_config_applied=0

	_ot-kernel_set_kconfig_bmq
	_ot-kernel_set_kconfig_cfs
	_ot-kernel_set_kconfig_muqss
	_ot-kernel_set_kconfig_nest
	_ot-kernel_set_kconfig_pds
	_ot-kernel_set_kconfig_prjc

	if [[ "${cpu_sched}" =~ ("muqss"|"prjc"|"bmq"|"pds") ]] ; then
einfo "Changed .config to disable autogroup"
		ot-kernel_unset_configopt "CONFIG_SCHED_AUTOGROUP"
	fi

	if (( ${cpu_sched_config_applied} == 0 )) && [[ "${cpu_sched}" == "cfs" ]] ; then
		:
	elif (( ${cpu_sched_config_applied} == 0 )) && [[ "${cpu_sched}" == "eevdf" ]] ; then
		:
	elif (( ${cpu_sched_config_applied} == 0 )) ; then
ewarn
ewarn "No cpu_sched ${cpu_sched} config was applied because the USE flag and"
ewarn "OT_KERNEL_USE are both missing ${cpu_sched%%-*} as enabled."
ewarn
	fi

	if \
		   [[ "${cpu_sched}" == "cfs" ]] \
		|| [[ "${cpu_sched}" == "eevdf" ]] \
		|| (( ${cpu_sched_config_applied} == 0 )) \
	; then
		if [[ "${cpu_sched}" == "cfs" ]] ; then
einfo "Changed .config to use CFS (Completely Fair Scheduler)"
		fi
		if [[ "${cpu_sched}" == "eevdf" ]] ; then
einfo "Changed .config to use EEVDF (Earliest Eligible Virtual Deadline First)"
		fi
		ot-kernel_unset_configopt "CONFIG_SCHED_ALT"
		ot-kernel_unset_configopt "CONFIG_SCHED_BMQ"
		ot-kernel_unset_configopt "CONFIG_SCHED_MUQSS"
		ot-kernel_unset_configopt "CONFIG_SCHED_PDS"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_dmesg
# @DESCRIPTION:
# Shows or hides early printk or dmesg
ot-kernel_set_kconfig_dmesg() {
	local dmesg
	local override="${1}"
	if [[ -n "${override}" ]] ; then
		dmesg="${override}"
	else
		dmesg="${OT_KERNEL_DMESG:-0}"
	fi
	ot-kernel_y_configopt "CONFIG_EXPERT"
	if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
		ot-kernel_unset_configopt "CONFIG_EARLY_PRINTK"
		ot-kernel_unset_configopt "CONFIG_X86_VERBOSE_BOOTUP"
	fi
	if [[ "${work_profile}" == "dss" ]] ; then
	# Increase the logging for apparmor
		ot-kernel_y_configopt "CONFIG_PRINTK"
		ot-kernel_y_configopt "CONFIG_EARLY_PRINTK"
		ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_DEFAULT" "7"
		ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_QUIET" "7"
		ot-kernel_set_configopt "CONFIG_MESSAGE_LOGLEVEL_DEFAULT" "7"
		ot-kernel_set_configopt "CONFIG_LOG_BUF_SHIFT" "25"
	elif [[ "${dmesg}" == "1" ]] ; then
	# Settings based on disabled default
		ot-kernel_y_configopt "CONFIG_PRINTK"
	elif [[ "${dmesg}" == "0" ]] ; then
		ot-kernel_unset_configopt "CONFIG_PRINTK"
		if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
			ot-kernel_unset_configopt "CONFIG_EARLY_PRINTK"
			ot-kernel_unset_configopt "CONFIG_X86_VERBOSE_BOOTUP"
		fi
		_OT_KERNEL_PRINK_DISABLED=1
	elif [[ "${dmesg}" == "default" ]] ; then
		ot-kernel_y_configopt "CONFIG_PRINTK"
		# See https://www.kernel.org/doc/html/latest/core-api/printk-basics.html
		ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_DEFAULT" "7" # Excludes >= pr_info
		ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_QUIET" "4"
		ot-kernel_set_configopt "CONFIG_MESSAGE_LOGLEVEL_DEFAULT" "4"
		ot-kernel_set_configopt "CONFIG_LOG_BUF_SHIFT" "17"
	elif [[ "${dmesg}" == "debug" ]] ; then
		ot-kernel_y_configopt "CONFIG_PRINTK"
		ot-kernel_y_configopt "CONFIG_EARLY_PRINTK"
		ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_DEFAULT" "7" # For console output
		ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_QUIET" "4" # For quiet kernel command line
		ot-kernel_set_configopt "CONFIG_MESSAGE_LOGLEVEL_DEFAULT" "7" # For printk
		ot-kernel_set_configopt "CONFIG_LOG_BUF_SHIFT" "25"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_ep800
# @DESCRIPTION:
# Sets the kernel config for the ep800 driver
ot-kernel_set_kconfig_ep800() {
	[[ -e "${BUILD_DIR}/drivers/media/usb/gspca/ep800.c" ]] || return
	if [[ "${CAMERAS,,}" =~ "ep800" ]] ; then
		# Added driver to test driver across all LTS versions
einfo "Enabled the ep800 driver"
		ot-kernel_y_configopt "CONFIG_INPUT"
		ot-kernel_y_configopt "CONFIG_USB"
		ot-kernel_y_configopt "CONFIG_MEDIA_SUPPORT"
		ot-kernel_y_configopt "CONFIG_MEDIA_USB_SUPPORT"
		ot-kernel_y_configopt "CONFIG_MEDIA_CAMERA_SUPPORT"
		ot-kernel_y_configopt "CONFIG_VIDEO_V4L2"
		ot-kernel_y_configopt "CONFIG_USB_GSPCA"
		ot-kernel_y_configopt "CONFIG_USB_GSPCA_EP800"
	else
		ot-kernel_unset_configopt "CONFIG_USB_GSPCA_EP800"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_exfat
# @DESCRIPTION:
# Sets the kernel config for the exFAT driver
ot-kernel_set_kconfig_exfat() {
	if in_iuse "exfat" && ot-kernel_use "exfat" ; then
		ot-kernel_y_configopt "CONFIG_EXFAT_FS"
	else
		ot-kernel_unset_configopt "CONFIG_EXFAT_FS"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_l1tf_mitigations
# @DESCRIPTION:
# Set or remove the l1tf mitigation.
ot-kernel_set_kconfig_l1tf_mitigations() {
	local mode="${1}" # 1=enable, 0=disable
	[[ $(ot-kernel_get_cpu_vendor) != "intel" ]] && return
	if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
		local family
		if tc-is-cross-compiler ; then
			family=6
		else
			family=$(cat "/proc/cpuinfo" \
				| grep "cpu family" \
				| grep -Eo "[0-9]+" \
				| head -n 1)
		fi
		if (( ${family} != 6 )) ; then
			ot-kernel_unset_pat_kconfig_kernel_cmdline "l1tf=off"
			return
		fi

		if [[ "${mode}" == "1" ]] ; then
	# SMT off, full hypervisor mitigation
			ot-kernel_unset_pat_kconfig_kernel_cmdline "l1tf=full,force"
		elif [[ "${mode}" == "0.5" ]] ; then
	# SMT on, default hypervisor mitigation
			ot-kernel_unset_pat_kconfig_kernel_cmdline "l1tf=flush"
		else
	# SMT on, no mitigation
			ot-kernel_unset_pat_kconfig_kernel_cmdline "l1tf=off"
		fi
	# Upstream uses SMT on, partial hypervisor mitigation.
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_hardening_level
# @DESCRIPTION:
# Disable flags that may interfere with OT_KERNEL_HARDENING_LEVEL or
# OT_KERNEL_MAX_UPTIME.
ot-kernel_disable_gentoo_self_protection() {
	# Disabled for fine grained customization.
	ot-kernel_unset_configopt "CONFIG_GENTOO_KERNEL_SELF_PROTECTION"
	ot-kernel_unset_configopt "CONFIG_GENTOO_KERNEL_SELF_PROTECTION_COMMON"
	ot-kernel_unset_configopt "CONFIG_GENTOO_KERNEL_SELF_PROTECTION_X86_64"
	ot-kernel_unset_configopt "CONFIG_GENTOO_KERNEL_SELF_PROTECTION_X86_32"
	ot-kernel_unset_configopt "CONFIG_GENTOO_KERNEL_SELF_PROTECTION_ARM64"
	ot-kernel_unset_configopt "CONFIG_GENTOO_KERNEL_SELF_PROTECTION_ARM"
}

# @FUNCTION: ot-kernel_set_kconfig_hardening_level
# @DESCRIPTION:
# Sets the kernel config related to kernel hardening
ot-kernel_set_kconfig_hardening_level() {
	_ot-kernel_validate_hardening_level
einfo "Using ${hardening_level} hardening level"
	ot-kernel_y_configopt "CONFIG_EXPERT"

	local gcc_pv_major
	local gcc_pv_minor
	local clang_major_v
	local clang_minor_v
	if tc-is-gcc ; then
		local gcc_pv=$(gcc --version \
			| head -n 1 \
			| grep -o -E -e " [0-9]+.[0-9]+.[0-9]+" \
			| head -n 1 \
			| sed -e "s|[ ]*||g")
		gcc_pv_major=$(printf "%02d" $(echo ${gcc_pv} | cut -f 1 -d "."))
		gcc_pv_minor=$(printf "%02d" $(echo ${gcc_pv} | cut -f 2 -d "."))
	fi
	if tc-is-clang ; then
		local clang_pv=$(clang-${llvm_slot} --version | head -n 1 | cut -f 3 -d " ")
		clang_major_v=$(echo "${clang_pv}" | cut -f 1 -d ".")
		clang_minor_v=$(echo "${clang_pv}" | cut -f 2 -d ".")
	fi

	if _ot-kernel_is_hardening_level_custom ; then
		:
	else
	# See also https://github.com/torvalds/linux/blob/master/Documentation/admin-guide/kernel-parameters.txt
		ot-kernel_unset_pat_kconfig_kernel_cmdline "mitigations=(off|auto|auto,nosmt)" # no mitigations=full?
		ot-kernel_unset_pat_kconfig_kernel_cmdline "gather_data_sampling=(force|off)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kpti=(1|0)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kvm-intel.vmentry_l1d_flush=(always|cond|never)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kvm.nx_huge_pages=(force|off|auto)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "l1d_flush=on"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "l1tf=(full|full,force|flush|flush,nosmt|flush,nowarn|off)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "no_entry_flush"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "no_uaccess_flush"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "mds=(full|full,nosmt|off)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "mmio_stale_data=(full|full,nosmt|off)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nobp=(0|1)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nosmt=force"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nosmt"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nopti"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nospec_store_bypass_disable" # Same as spec_store_bypass_disable=off
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nospectre_bhb"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nospectre_v1"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nospectre_v2"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "pti=(on|off|auto)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "reg_file_data_sampling=(on|off)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "retbleed=(off|auto|auto,nosmt|ibpb|ibpb,nosmt|unret|unret,nosmt)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "retbleed=(off|auto)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "smt=(-1|[0-9]+)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "srbds=off"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "spec_store_bypass_disable=(on|off|auto|prctl|seccomp)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "spectre_v2=(on|off|auto)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "spectre_v2=(retpoline|retpoline,generic|retpoline,lfence|retpoline,amd|eibrs|eibrs,retpoline|eibrs,lfence|ibrs)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "spectre_v2_user=(on|off|prctl|prctl,ibpb|seccomp|seccomp,ibpb|auto)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "spec_rstack_overflow=(off|microcode|safe-ret|ibpb|ibpb-vmexit)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "spectre_bhi=(on|off)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "ssbd=(force-on|force-off|kernel)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "tsx=(on|off|auto)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "tsx_async_abort=(full|full,nosmt|off)"
	# For setters, it is stated twice for CONFIG_CMDLINE_FORCE=y.
	fi

	_y_retpoline() {
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.9" ; then
			ot-kernel_y_configopt "CONFIG_MITIGATION_RETPOLINE"
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.15" ; then
			ot-kernel_y_configopt "CONFIG_RETPOLINE"
		else
ewarn "Retpoline not supported for < 4.15"
			return
		fi
		local ready=0
		if tc-is-gcc && ver_test $(gcc-version) "-ge" "7.3" ; then
			ready=1
		elif tc-is-clang && ver_test $(clang-fullversion) "-ge" "5.0.2" ; then
			ready=1
		fi
		if (( ${ready} == 0 )) ; then
			local gcc_version=$(gcc-version)
			local clang_version=$(clang-version)
eerror
eerror "Switch to >=gcc-7.3 or >=clang-5.0.2 for retpoline support"
eerror
eerror "Actual GCC version:  ${gcc_version}"
eerror "Actual Clang version:  ${clang_version}"
eerror
eerror "Tip:  Add/remove clang in both OT_KERNEL_USE and in USE."
eerror
			die
		fi
	}

	_y_cet_ibt() {
		ot-kernel_y_configopt "CONFIG_X86_KERNEL_IBT"
		local ready=0
		local gcc_version=$(gcc-version)
		local clang_version=$(clang-version)
		if tc-is-gcc && ver_test "${gcc_version}" "-ge" "9" && ot-kernel_has_version ">=sys-devel/binutils-2.29" ; then
			ready=1
		elif tc-is-clang && ver_test "${clang_version}" "-ge" "14" && ot-kernel_has_version ">=llvm-core/lld-${clang_version}" ; then
			ready=1
		fi
		if (( ${ready} == 0 )) ; then
eerror
eerror "For CET-IBT (Indirect Branch Tracking) support for hardware forward edge CFI, switch to"
eerror
eerror "  >=gcc-9 with >=binutils-2.29"
eerror
eerror "    or"
eerror
eerror "  >=clang-14 with >=lld-14"
eerror
eerror "Actual GCC version:  ${gcc_version}"
eerror "Actual Clang version:  ${clang_version}"
eerror
eerror "Tip:  Add/remove clang in OT_KERNEL_USE and in USE."
eerror
			if in_iuse "cet" && ot-kernel_use "cet" ; then
				die
			else
				:
			fi
		fi
	}
	_y_cet_ss() {
		ot-kernel_y_configopt "CONFIG_X86_USER_SHADOW_STACK"
		local ready=0
		local gcc_version=$(gcc-version)
		local clang_version=$(clang-version)
		if tc-is-gcc && ver_test "${gcc_version}" "-ge" "8" && ot-kernel_has_version ">=sys-devel/binutils-2.31" ; then
			ready=1
		elif tc-is-clang && ver_test "${clang_version}" "-ge" "6" && ot-kernel_has_version ">=llvm-core/lld-6" ; then
			ready=1
		fi
		if (( ${ready} == 0 )) ; then
eerror
eerror "For CET-SS User Shadow Stack support for hardware backward edge CFI, switch to"
eerror
eerror "  >=gcc-8 with >=binutils-2.31"
eerror
eerror "    or"
eerror
eerror "  >=clang-6 with >=lld-6"
eerror
eerror "Actual GCC version:  ${gcc_version}"
eerror "Actual Clang version:  ${clang_version}"
eerror
eerror "Tip:  Add/remove clang in OT_KERNEL_USE and in USE."
eerror
			if in_iuse "cet" && ot-kernel_use "cet" ; then
				die
			else
				:
			fi
		fi
	}


	if _ot-kernel_is_hardening_level_custom ; then
		:
	elif _ot-kernel_is_hardening_level_least_secure ; then
	# Disable all hardening
	# All randomization is disabled because it increases instruction latency
	# or adds more noise to the pipeline.
	# CFI and SCS handled later
		ot-kernel_y_configopt "CONFIG_COMPAT_BRK"
		ot-kernel_set_configopt "CONFIG_DEFAULT_MMAP_MIN_ADDR" "0"
		ot-kernel_unset_configopt "CONFIG_FORTIFY_SOURCE"
		ot-kernel_disable_gentoo_self_protection
		ot-kernel_unset_configopt "CONFIG_HARDENED_USERCOPY"
		ot-kernel_unset_configopt "CONFIG_INIT_ON_ALLOC_DEFAULT_ON"
		ot-kernel_unset_configopt "CONFIG_INIT_ON_FREE_DEFAULT_ON"

		ot-kernel_unset_configopt "CONFIG_GCC_PLUGINS"

		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
			ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
			ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STACKLEAK"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
			ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
			ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO"
			ot-kernel_y_configopt     "CONFIG_INIT_STACK_NONE"
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.9" ; then
			ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
			ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STACKLEAK"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
			ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
			ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO"
			ot-kernel_y_configopt     "CONFIG_INIT_STACK_NONE"
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
			ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT"
			ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
			ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL"
			ot-kernel_y_configopt     "CONFIG_INIT_STACK_NONE"
		fi

		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.19" ; then
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_RANDSTRUCT"
			ot-kernel_y_configopt "CONFIG_RANDSTRUCT_NONE"
			ot-kernel_unset_configopt "CONFIG_RANDSTRUCT"
			ot-kernel_unset_configopt "CONFIG_RANDSTRUCT_FULL"
			ot-kernel_unset_configopt "CONFIG_RANDSTRUCT_PERFORMANCE"
		fi
		ot-kernel_y_configopt "CONFIG_EXPERT"
		ot-kernel_unset_configopt "CONFIG_MODIFY_LDT_SYSCALL"
		ot-kernel_unset_configopt "CONFIG_RELOCATABLE"
		ot-kernel_unset_configopt "CONFIG_RANDOMIZE_BASE"
		ot-kernel_unset_configopt "CONFIG_RANDOMIZE_KSTACK_OFFSET"
		ot-kernel_unset_configopt "CONFIG_RANDOMIZE_KSTACK_OFFSET_DEFAULT"
		if [[ "${arch}" == "s390" ]] ; then
			ot-kernel_unset_configopt "CONFIG_EXPOLINE"
			ot-kernel_y_configopt "CONFIG_EXPOLINE_OFF"
			ot-kernel_unset_configopt "CONFIG_EXPOLINE_AUTO"
			ot-kernel_unset_configopt "CONFIG_EXPOLINE_ON"
		elif [[ "${arch}" == "x86"  || "${arch}" == "x86_64" ]] ; then
			ot-kernel_unset_configopt "CONFIG_RANDOMIZE_MEMORY"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.9" ; then
			ot-kernel_unset_configopt "CONFIG_MITIGATION_RETPOLINE"
		else
			ot-kernel_unset_configopt "CONFIG_RETPOLINE"
		fi
		ot-kernel_y_configopt "CONFIG_SHUFFLE_PAGE_ALLOCATOR"
		ot-kernel_unset_configopt "CONFIG_SLAB_FREELIST_HARDENED"
		ot-kernel_unset_configopt "CONFIG_SLAB_FREELIST_RANDOM"
		ot-kernel_y_configopt "CONFIG_SLAB_MERGE_DEFAULT"
		ot-kernel_unset_configopt "CONFIG_STACKPROTECTOR"
		ot-kernel_unset_configopt "CONFIG_STACKPROTECTOR_STRONG"
		ot-kernel_unset_configopt "CONFIG_STRICT_KERNEL_RWX"
		ot-kernel_unset_configopt "CONFIG_CC_HAS_ZERO_CALL_USED_REGS"

		ot-kernel_unset_configopt "CONFIG_ZERO_CALL_USED_REGS"
		ot-kernel_unset_configopt "CONFIG_SCHED_CORE"
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "4.14" ; then
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_unset_configopt "CONFIG_GDS_FORCE_MITIGATION"
			fi
			if [[ "${arch}" == "arm64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "kpti=0"
				ot-kernel_set_kconfig_kernel_cmdline "nospectre_v2"
				ot-kernel_set_kconfig_kernel_cmdline "ssbd=force-off"
			fi

			if [[ "${arch}" == "powerpc" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "nopti"
				if grep -q -E -e "^CONFIG_PPC_E500=y" "${path_config}" ; then # >= 6.2
					ot-kernel_set_kconfig_kernel_cmdline "nospectre_v1"
				elif grep -q -E -e "^CONFIG_PPC_FSL_BOOK3E=y" "${path_config}" ; then # < 6.1
					ot-kernel_set_kconfig_kernel_cmdline "nospectre_v1"
				fi
				ot-kernel_set_kconfig_kernel_cmdline "nospectre_v2"
				ot-kernel_set_kconfig_kernel_cmdline "no_entry_flush"
				ot-kernel_set_kconfig_kernel_cmdline "no_uaccess_flush"
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=off" # Based on mitigations=off documentation
			fi

			if [[ "${arch}" == "s390" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "nospectre_v2"
				ot-kernel_unset_configopt "CONFIG_KERNEL_NOBP"
				ot-kernel_set_kconfig_kernel_cmdline "nobp=0"
			fi

			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "nospectre_v1"
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=off" # Based on mitigations=off documentation
				ot-kernel_set_kconfig_kernel_cmdline "spectre_v2_user=off"
				if grep -q -E -e "^CONFIG_KVM=y" "${path_config}" ; then
					ot-kernel_set_kconfig_kernel_cmdline "kvm.nx_huge_pages=off"
				fi
				if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
					ot-kernel_unset_configopt "CONFIG_X86_INTEL_TSX_MODE_OFF"
					ot-kernel_y_configopt "CONFIG_X86_INTEL_TSX_MODE_ON"
					ot-kernel_unset_configopt "CONFIG_X86_INTEL_TSX_MODE_AUTO"
					ot-kernel_set_kconfig_kernel_cmdline "gather_data_sampling=off"
					ot-kernel_set_kconfig_kernel_cmdline "mds=off"
					ot-kernel_set_kconfig_kernel_cmdline "mmio_stale_data=off"
					ot-kernel_set_kconfig_kernel_cmdline "srbds=off"
					ot-kernel_set_kconfig_kernel_cmdline "tsx=on"
					ot-kernel_set_kconfig_kernel_cmdline "tsx_async_abort=off"
					if grep -q -E -e "^CONFIG_KVM=y" "${path_config}" ; then
						ot-kernel_set_kconfig_kernel_cmdline "kvm-intel.vmentry_l1d_flush=never"
					fi
				fi
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "4.15" ; then
			if [[ "${arch}" == "x86" ]] && grep -q -E -e "^CONFIG_X86_PAE=y" "${path_config}" ; then
				ot-kernel_unset_configopt "CONFIG_PAGE_TABLE_ISOLATION"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_unset_configopt "CONFIG_PAGE_TABLE_ISOLATION"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.8" ; then
			if [[ "${arch}" == "amd64" ]] ; then
				ot-kernel_unset_configopt "CONFIG_ARM64_BTI_KERNEL"
				ot-kernel_unset_configopt "CONFIG_ARM64_BTI"
				ot-kernel_unset_configopt "CONFIG_ARM64_PTR_AUTH"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.10" ; then
			ot-kernel_unset_configopt "CONFIG_CPU_MITIGATIONS"
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_unset_configopt "CONFIG_MITIGATION_RFDS"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
					ot-kernel_unset_configopt "CONFIG_CPU_SRSO"
					ot-kernel_unset_configopt "CONFIG_CPU_UNRET_ENTRY"
					ot-kernel_set_kconfig_kernel_cmdline "spec_rstack_overflow=off"
				fi
				ot-kernel_unset_configopt "CONFIG_SPECULATION_MITIGATIONS"
			fi
			ot-kernel_unset_configopt "CONFIG_RETHUNK"
			ot-kernel_unset_configopt "CONFIG_CPU_IBPB_ENTRY"
			ot-kernel_unset_configopt "CONFIG_CPU_IBRS_ENTRY"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.14" ; then
			ot-kernel_set_kconfig_l1tf_mitigations "0"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_unset_configopt "CONFIG_MITIGATION_SPECTRE_BHI"
			fi
			if [[ "${arch}" == "powerpc" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=off"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "retbleed=off"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spectre_bhi=off"
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=off" # Matches mitigations=off list
			fi
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.14" ; then
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "retbleed=off"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.17" ; then
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_unset_configopt "CONFIG_CC_HAS_SLS"
				ot-kernel_unset_configopt "CONFIG_SLS"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.18" ; then
			ot-kernel_unset_configopt "CONFIG_SPECULATION_MITIGATIONS"
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_unset_configopt "CONFIG_X86_KERNEL_IBT"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.1" ; then
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "reg_file_data_sampling=off"
				ot-kernel_unset_configopt "CONFIG_MITIGATION_RFDS"
			fi
			if [[ "${arch}" == "arm64" ]] ; then
				ot-kernel_unset_pat_kconfig_kernel_cmdline "nospectre_bhb"
			fi
			if [[ "${arch}" == "x86_64" ]] ; then
				if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
					ot-kernel_unset_configopt "CONFIG_SRSO"
				fi
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.2" ; then
			ot-kernel_unset_configopt "CONFIG_CALL_DEPTH_TRACKING"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.4" ; then
			if [[ "${arch}" == "x86_64" ]] ; then
				ot-kernel_y_configopt "CONFIG_ADDRESS_MASKING" # SLAM
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.5" ; then
			ot-kernel_unset_configopt "CONFIG_CPU_SRSO"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" ; then
			if [[ "${arch}" == "x86_64" ]] ; then
				ot-kernel_unset_configopt "CONFIG_X86_CET"
				ot-kernel_unset_configopt "CONFIG_X86_KERNEL_IBT"
				ot-kernel_unset_configopt "CONFIG_X86_USER_SHADOW_STACK"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.8" ; then
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_unset_configopt "CONFIG_MITIGATION_SPECTRE_BHI"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spectre_bhi=off"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.9" ; then
			ot-kernel_unset_configopt "CONFIG_MITIGATION_RETPOLINE"
			if [[ "${arch}" == "x86_64" ]] ; then
				ot-kernel_unset_configopt "CONFIG_CC_HAS_SLS"
				ot-kernel_unset_configopt "CONFIG_MITIGATION_PAGE_TABLE_ISOLATION"
				ot-kernel_unset_configopt "CONFIG_MITIGATION_SLS"
				ot-kernel_unset_configopt "CONFIG_MITIGATION_RETHUNK"
				if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
					ot-kernel_unset_configopt "CONFIG_MITIGATION_SRSO"
					ot-kernel_unset_configopt "CONFIG_MITIGATION_UNRET_ENTRY"
					ot-kernel_unset_configopt "CONFIG_MITIGATION_IBPB_ENTRY"
				fi
				if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
					ot-kernel_unset_configopt "CONFIG_MITIGATION_CALL_DEPTH_TRACKING"
					ot-kernel_unset_configopt "CONFIG_MITIGATION_IBRS_ENTRY"
					ot-kernel_unset_configopt "CONFIG_MITIGATION_GDS_FORCE"
				fi
			fi
		fi
	elif _ot-kernel_is_hardening_level_secure ; then
	# Resets back to upstream defaults.

		ot-kernel_y_configopt "CONFIG_COMPAT_BRK"
		ot-kernel_set_configopt "CONFIG_DEFAULT_MMAP_MIN_ADDR" "4096"
		ot-kernel_unset_configopt "CONFIG_FORTIFY_SOURCE"
		ot-kernel_disable_gentoo_self_protection
		ot-kernel_unset_configopt "CONFIG_HARDENED_USERCOPY"
		ot-kernel_unset_configopt "CONFIG_INIT_ON_ALLOC_DEFAULT_ON"
		ot-kernel_unset_configopt "CONFIG_INIT_ON_FREE_DEFAULT_ON"

		if \
			tc-is-gcc \
				&& \
			test -e $("${CHOST}-gcc-${gcc_slot}" -print-file-name=plugin)"/include/plugin-version.h" \
				&& \
			grep -q -E -e "^CONFIG_HAVE_GCC_PLUGINS=y" "${path_config}" \
				&& \
			! ot-kernel_use "rust" \
		; then
			ot-kernel_y_configopt "CONFIG_GCC_PLUGINS"
		else
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGINS"
		fi

		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
			if [[ $(test-flags-CC "-ftrivial-auto-var-init=zero") == "-ftrivial-auto-var-init=zero" ]] ; then
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_y_configopt     "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_ALL_ZERO" # Needs >= GCC 12
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			else
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_NONE"
			fi
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STACKLEAK"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.9" ; then
			ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
			ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STACKLEAK"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
			ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
			ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO"
			ot-kernel_y_configopt     "CONFIG_INIT_STACK_NONE"
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
			ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
			ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL"
			ot-kernel_y_configopt     "CONFIG_INIT_STACK_NONE"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.19" ; then
			# CONFIG_COMPILE_TEST is not default ON.
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_RANDSTRUCT"
			ot-kernel_unset_configopt "CONFIG_RANDSTRUCT"
			ot-kernel_y_configopt     "CONFIG_RANDSTRUCT_NONE"
			ot-kernel_unset_configopt "CONFIG_RANDSTRUCT_FULL"
			ot-kernel_unset_configopt "CONFIG_RANDSTRUCT_PERFORMANCE"
		fi
		ot-kernel_y_configopt "CONFIG_EXPERT"
		ot-kernel_y_configopt "CONFIG_MODIFY_LDT_SYSCALL"
		ot-kernel_y_configopt "CONFIG_RELOCATABLE"
		ot-kernel_y_configopt "CONFIG_RANDOMIZE_BASE"
		ot-kernel_y_configopt "CONFIG_RANDOMIZE_KSTACK_OFFSET"
		ot-kernel_unset_configopt "CONFIG_RANDOMIZE_KSTACK_OFFSET_DEFAULT"
		if [[ "${arch}" == "s390" ]] ; then
			ot-kernel_y_configopt "CONFIG_EXPOLINE"
			ot-kernel_unset_configopt "CONFIG_EXPOLINE_OFF"
			ot-kernel_y_configopt "CONFIG_EXPOLINE_AUTO"
			ot-kernel_unset_configopt "CONFIG_EXPOLINE_ON"
		elif [[ "${arch}" == "x86"  || "${arch}" == "x86_64" ]] ; then
			ot-kernel_y_configopt "CONFIG_RANDOMIZE_MEMORY"
		fi
		_y_retpoline
		ot-kernel_unset_configopt "CONFIG_SHUFFLE_PAGE_ALLOCATOR"
		ot-kernel_unset_configopt "CONFIG_SLAB_FREELIST_HARDENED"
		ot-kernel_unset_configopt "CONFIG_SLAB_FREELIST_RANDOM"
		ot-kernel_y_configopt "CONFIG_SLAB_MERGE_DEFAULT"
		ot-kernel_y_configopt "CONFIG_STACKPROTECTOR"
		ot-kernel_y_configopt "CONFIG_STACKPROTECTOR_STRONG"
		if [[ \
			   "${arch}" == "arm" \
			|| "${arch}" == "arm64" \
			|| "${arch}" == "parisc" \
			|| "${arch}" == "parisc64" \
			|| "${arch}" == "powerpc" \
			|| "${arch}" == "riscv" \
			|| "${arch}" == "s390" \
			|| "${arch}" == "x86" \
			|| "${arch}" == "x86_64" \
		]]  ; then
			ot-kernel_y_configopt "CONFIG_STRICT_KERNEL_RWX"
		else
			ot-kernel_unset_configopt "CONFIG_STRICT_KERNEL_RWX"
		fi
		if [[ $(test-flags-CC "-fzero-call-used-regs=used-gpr") == "-fzero-call-used-regs=used-gpr" ]] ; then
			ot-kernel_y_configopt "CONFIG_CC_HAS_ZERO_CALL_USED_REGS"
			ot-kernel_y_configopt "CONFIG_ZERO_CALL_USED_REGS"
		else
			ot-kernel_unset_configopt "CONFIG_CC_HAS_ZERO_CALL_USED_REGS"
			ot-kernel_unset_configopt "CONFIG_ZERO_CALL_USED_REGS"
		fi
		ot-kernel_unset_configopt "CONFIG_SCHED_CORE"
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "4.14" ; then
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
	# GDS:  Rely on automagic
				ot-kernel_unset_configopt "CONFIG_GDS_FORCE_MITIGATION"
			fi
			if [[ "${arch}" == "arm64" ]] ; then
	# KPTI:  This assumes unforced default
	# SSBD:  Rely on automagic
				:
			fi

			if [[ "${arch}" == "powerpc" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=auto"
			fi

			if [[ "${arch}" == "s390" ]] ; then
				ot-kernel_unset_configopt "CONFIG_KERNEL_NOBP"
				#ot-kernel_set_kconfig_kernel_cmdline "nobp=0"
			fi

			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=auto"
				ot-kernel_set_kconfig_kernel_cmdline "spectre_v2=auto"
				ot-kernel_set_kconfig_kernel_cmdline "spectre_v2_user=auto"
				if grep -q -E -e "^CONFIG_KVM=y" "${path_config}" ; then
					ot-kernel_set_kconfig_kernel_cmdline "kvm.nx_huge_pages=auto"
				fi
				if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
					ot-kernel_y_configopt "CONFIG_X86_INTEL_TSX_MODE_OFF"
					ot-kernel_unset_configopt "CONFIG_X86_INTEL_TSX_MODE_ON"
					ot-kernel_unset_configopt "CONFIG_X86_INTEL_TSX_MODE_AUTO"
					ot-kernel_set_kconfig_kernel_cmdline "mds=full"
					ot-kernel_set_kconfig_kernel_cmdline "mmio_stale_data=full"
					ot-kernel_set_kconfig_kernel_cmdline "tsx=off"
					ot-kernel_set_kconfig_kernel_cmdline "tsx_async_abort=full"
					if grep -q -E -e "^CONFIG_KVM=y" "${path_config}" ; then
						ot-kernel_set_kconfig_kernel_cmdline "kvm-intel.vmentry_l1d_flush=cond"
					fi
				fi
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "4.15" ; then
			if [[ "${arch}" == "x86" ]] && grep -q -E -e "^CONFIG_X86_PAE=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_PAGE_TABLE_ISOLATION"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_y_configopt "CONFIG_PAGE_TABLE_ISOLATION"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.8" ; then
			if [[ "${arch}" == "arm64" ]] && ot-kernel_use "cpu_flags_arm_bti" ; then
				ot-kernel_y_configopt "CONFIG_ARM64_VHE"
				ot-kernel_y_configopt "CONFIG_ARM64_PTR_AUTH"
				ot-kernel_y_configopt "CONFIG_ARM64_BTI_KERNEL"
				ot-kernel_unset_configopt "CONFIG_GCOV_KERNEL"
				ot-kernel_unset_configopt "CONFIG_FUNCTION_GRAPH_TRACER"
				ot-kernel_y_configopt "CONFIG_ARM64_BTI"
			elif [[ "${arch}" == "arm64" ]] && ot-kernel_use "cpu_flags_arm_pac" ; then
# TODO:  Make it a fatal errror based on /proc/cpuinfo or lscpu.
ewarn "cpu_flags_arm_bti is default ON for ARMv8.5.  Set OT_KERNEL_USE=cpu_flags_arm_bti and USE=cpu_flags_arm_bti."
			fi
			if [[ "${arch}" == "arm64" ]] && ot-kernel_use "cpu_flags_arm_pac" ; then
				ot-kernel_unset_configopt "CONFIG_FUNCTION_GRAPH_TRACER"
				ot-kernel_y_configopt "CONFIG_ARM64_VHE"
				ot-kernel_y_configopt "CONFIG_ARM64_PTR_AUTH"
			elif [[ "${arch}" == "arm64" ]] && ot-kernel_use "cpu_flags_arm_pac" ; then
# TODO:  Make it a fatal errror based on /proc/cpuinfo or lscpu.
ewarn "cpu_flags_arm_pac is default ON for ARMv8.5.  Set OT_KERNEL_USE=cpu_flags_arm_pac and USE=cpu_flags_arm_pac."
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.10" ; then
			ot-kernel_y_configopt "CONFIG_CPU_MITIGATIONS"
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_y_configopt "CONFIG_MITIGATION_RFDS"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
					ot-kernel_y_configopt "CONFIG_CPU_SRSO"
					ot-kernel_y_configopt "CONFIG_CPU_UNRET_ENTRY"
					ot-kernel_set_kconfig_kernel_cmdline "spec_rstack_overflow=safe-ret"
				fi
				ot-kernel_y_configopt "CONFIG_SPECULATION_MITIGATIONS"
			fi
			ot-kernel_y_configopt "CONFIG_RETHUNK"
			ot-kernel_y_configopt "CONFIG_CPU_IBPB_ENTRY"
			ot-kernel_y_configopt "CONFIG_CPU_IBRS_ENTRY"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.14" ; then
			ot-kernel_set_kconfig_l1tf_mitigations "0.5"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_y_configopt "CONFIG_MITIGATION_SPECTRE_BHI"
			fi
			if [[ "${arch}" == "powerpc" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=auto"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "retbleed=auto"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spectre_bhi=on"
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=auto"
			fi
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.14" ; then
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "retbleed=auto"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.17" ; then
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				if [[ $(test-flags-CC "-mharden-sls=all") == "-mharden-sls=all" ]] ; then
					ot-kernel_y_configopt "CONFIG_CC_HAS_SLS"
					ot-kernel_y_configopt "CONFIG_SLS" # Needs >= GCC 12
				else
					ot-kernel_unset_configopt "CONFIG_CC_HAS_SLS"
					ot-kernel_unset_configopt "CONFIG_SLS"
				fi
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.18" ; then
			ot-kernel_y_configopt "CONFIG_SPECULATION_MITIGATIONS"
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				_y_cet_ibt
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.1" ; then
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
					ot-kernel_set_kconfig_kernel_cmdline "reg_file_data_sampling=on"
					ot-kernel_y_configopt "CONFIG_MITIGATION_RFDS"
				fi
			fi
			if [[ "${arch}" == "x86_64" ]] ; then
				if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
					ot-kernel_y_configopt "CONFIG_SRSO"
				fi
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.2" ; then
			ot-kernel_y_configopt "CONFIG_CALL_DEPTH_TRACKING"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.4" ; then
			if [[ "${arch}" == "x86_64" ]] ; then
				ot-kernel_unset_configopt "CONFIG_ADDRESS_MASKING" # SLAM
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.5" ; then
			ot-kernel_y_configopt "CONFIG_CPU_SRSO"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" ; then
			if [[ "${arch}" == "x86_64" ]] ; then
				ot-kernel_unset_configopt "CONFIG_X86_CET"
				_y_cet_ibt  # Forward-edge CFI
				_y_cet_ss   # Backward-edge CFI
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.8" ; then
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_y_configopt "CONFIG_MITIGATION_SPECTRE_BHI"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spectre_bhi=on"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.9" ; then
			if [[ "${arch}" == "x86_64" ]] ; then
				ot-kernel_y_configopt "CONFIG_MITIGATION_PAGE_TABLE_ISOLATION"
				if [[ $(test-flags-CC "-mharden-sls=all") == "-mharden-sls=all" ]] ; then
					ot-kernel_y_configopt "CONFIG_CC_HAS_SLS"
					ot-kernel_y_configopt "CONFIG_MITIGATION_SLS" # Needs >= GCC 12
				else
					ot-kernel_unset_configopt "CONFIG_CC_HAS_SLS"
					ot-kernel_unset_configopt "CONFIG_MITIGATION_SLS"
				fi
				ot-kernel_y_configopt "CONFIG_MITIGATION_RETHUNK"
				if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
					ot-kernel_y_configopt "CONFIG_MITIGATION_SRSO"
					ot-kernel_y_configopt "CONFIG_MITIGATION_UNRET_ENTRY"
					ot-kernel_y_configopt "CONFIG_MITIGATION_IBPB_ENTRY"
				fi
				if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
					ot-kernel_y_configopt "CONFIG_MITIGATION_CALL_DEPTH_TRACKING"
					ot-kernel_y_configopt "CONFIG_MITIGATION_IBRS_ENTRY"
					ot-kernel_unset_configopt "CONFIG_MITIGATION_GDS_FORCE"
				fi
			fi
		fi
	elif _ot-kernel_is_hardening_level_most_secure ; then
	# CFI and SCS handled later

	# Mitigate against ROP attack.
		if   in_iuse "cet"  && ot-kernel_use "cet" ; then
			: # Hardware based
		elif in_iuse "cfi"  && [[ "${OT_KERNEL_SECURITY_CRITICAL}" == "1" ]] && [[ "${OT_KERNEL_SECURITY_CRITICAL_TYPES}" =~ (" "|^)"cfi"(" "|$)  ]] ; then
			: # Software based
		elif in_iuse "kcfi" && [[ "${OT_KERNEL_SECURITY_CRITICAL}" == "1" ]] && [[ "${OT_KERNEL_SECURITY_CRITICAL_TYPES}" =~ (" "|^)"kcfi"(" "|$) ]] ; then
			: # Software based
		elif in_iuse "cpu_flags_arm_bti" && ot-kernel_use "cpu_flags_arm_bti" ; then
			: # JOP mitigation, but implies use of pac
	# For reassurance, see https://github.com/torvalds/linux/blob/v6.10/arch/arm64/Makefile#L77
		elif in_iuse "cpu_flags_arm_pac" && ot-kernel_use "cpu_flags_arm_pac" ; then
			: # ROP mitigation
		else
			if [[ "${arch}" == "x86_64" ]] && ( in_iuse "cet" || in_iuse "cfi" || in_iuse "kcfi" ) ; then
eerror
eerror "Enable either one of the following CFI providers to mitigate against ROP attacks:"
eerror
eerror "KCFI:  OT_KERNEL_SECURITY_CRITICAL=1, OT_KERNEL_SECURITY_CRITICAL_TYPES=\"kcfi\" USE=\"kcfi\""
eerror "CFI:  OT_KERNEL_SECURITY_CRITICAL=1, OT_KERNEL_SECURITY_CRITICAL_TYPES=\"cfi\" USE=\"cfi\""
eerror "CET:  OT_KERNEL_USE=\"cet\" USE=\"cfi\""
eerror
eerror "KCFI+CET can be combined and are complementary."
eerror
				die
			elif [[ "${arch}" == "arm64" ]] && ( in_iuse "cpu_flags_arm_bti" || in_iuse "cpu_flags_arm_pac" || in_iuse "cfi" || in_iuse "kcfi" ) ; then
eerror
eerror "Enable either one of the following CFI providers to mitigate against ROP attacks:"
eerror
eerror "KCFI:  OT_KERNEL_SECURITY_CRITICAL=1, OT_KERNEL_SECURITY_CRITICAL_TYPES=\"kcfi\" USE=\"kcfi\""
eerror "CFI:  OT_KERNEL_SECURITY_CRITICAL=1, OT_KERNEL_SECURITY_CRITICAL_TYPES=\"cfi\" USE=\"cfi\""
eerror "BTI:  OT_KERNEL_USE=\"cpu_flags_arm_bti\" USE=\"cpu_flags_arm_bti\""
eerror "PAC:  OT_KERNEL_USE=\"cpu_flags_arm_pac\" USE=\"cpu_flags_arm_pac\""
eerror
eerror "BTI+PAC has a higher security score than KCFI."
eerror "BTI+PAC is recommended over individual BTI and PAC."
eerror "KCFI+BTI+PAC can be combined and are complementary."
eerror
				die
			elif [[ "${arch}" == "arm" ]] && in_iuse "kcfi" ; then
eerror
eerror "Enable either one of the following CFI providers to mitigate against ROP attacks:"
eerror
eerror "KCFI:  OT_KERNEL_SECURITY_CRITICAL=1, OT_KERNEL_SECURITY_CRITICAL_TYPES=\"kcfi\" USE=\"kcfi\""
eerror
				die
			elif [[ "${arch}" == "riscv" ]] && in_iuse "kcfi" ; then
eerror
eerror "Enable either one of the following CFI providers to mitigate against ROP attacks:"
eerror
eerror "KCFI:  OT_KERNEL_SECURITY_CRITICAL=1, OT_KERNEL_SECURITY_CRITICAL_TYPES=\"kcfi\" USE=\"kcfi\""
eerror
				die
			else
ewarn
ewarn "No mitigation for ROP applied.  Consider either using a newer kernel,"
ewarn "using only 64-bit mode, or moving services to ROP mitigated arches."
ewarn "ROP mitigations are available on arm, arm64, riscv, x86_64 arches."
ewarn
			fi
		fi

		ot-kernel_unset_configopt "CONFIG_COMPAT_BRK"

		if \
			[[ \
				   "${arch}" == "alpha" \
				|| "${arch}" == "arm64" \
				|| "${arch}" == "sparc64" \
				|| "${arch}" == "parisc64" \
				|| "${arch}" == "x86_64" \
			]] \
				|| \
			( [[ "${arch}" == "loong" ]] && grep -q -e "^CONFIG_64BIT=y" "${BUILD_DIR}/.config" ) \
				|| \
			( [[ "${arch}" == "mips" ]] && grep -q -e "^CONFIG_64BIT=y" "${BUILD_DIR}/.config" ) \
				|| \
			( [[ "${arch}" == "parisc" ]] && grep -q -e "^CONFIG_64BIT=y" "${BUILD_DIR}/.config" ) \
				|| \
			( [[ "${arch}" == "powerpc" ]] && grep -q -e "^CONFIG_64BIT=y" "${BUILD_DIR}/.config" ) \
				|| \
			( [[ "${arch}" == "riscv" ]] && grep -q -e "^CONFIG_64BIT=y" "${BUILD_DIR}/.config" ) \
				|| \
			( [[ "${arch}" == "s390" ]] && grep -q -e "^CONFIG_64BIT=y" "${BUILD_DIR}/.config" ) \
				|| \
			( [[ "${arch}" == "x86" ]] && grep -q -e "^CONFIG_X86_64=y" "${BUILD_DIR}/.config" ) \
		; then
			ot-kernel_set_configopt "CONFIG_DEFAULT_MMAP_MIN_ADDR" "65536"
		else
			ot-kernel_set_configopt "CONFIG_DEFAULT_MMAP_MIN_ADDR" "32768"
		fi

		ot-kernel_y_configopt "CONFIG_FORTIFY_SOURCE"
		ot-kernel_disable_gentoo_self_protection
		ot-kernel_y_configopt "CONFIG_HARDENED_USERCOPY"
		ot-kernel_y_configopt "CONFIG_INIT_ON_ALLOC_DEFAULT_ON"
		ot-kernel_y_configopt "CONFIG_INIT_ON_FREE_DEFAULT_ON"

		if \
			tc-is-gcc \
				&& \
			test -e $(${CHOST}-${gcc_slot} -print-file-name=plugin)/include/plugin-version.h \
				&& \
			grep -q -E -e "^CONFIG_HAVE_GCC_PLUGINS=y" "${path_config}" \
				&& \
			! ot-kernel_use "rust" \
		; then
			ot-kernel_y_configopt "CONFIG_GCC_PLUGINS"
		else
			ot-kernel_unset_configopt "CONFIG_GCC_PLUGINS"
		fi

		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
			if [[ $(test-flags-CC "-ftrivial-auto-var-init=zero") == "-ftrivial-auto-var-init=zero" ]] ; then
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_y_configopt     "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STACKLEAK"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_ALL_ZERO" # Needs >= GCC 12
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			elif [[ $(test-flags-CC "-ftrivial-auto-var-init=pattern") == "-ftrivial-auto-var-init=pattern" ]] ; then
				ot-kernel_y_configopt     "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STACKLEAK"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO" # Needs >= GCC 12
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			elif grep -q -E -e "^CONFIG_GCC_PLUGINS=y" "${path_config}" ; then
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_y_configopt     "CONFIG_GCC_PLUGIN_STACKLEAK"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
				ot-kernel_y_configopt     "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			else
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STACKLEAK"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_NONE"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO"
			fi
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.9" ; then
			if [[ $(test-flags-CC "-ftrivial-auto-var-init=zero") == "-ftrivial-auto-var-init=zero" ]] ; then
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_y_configopt     "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STACKLEAK"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_ALL_ZERO" # Needs >= GCC 12
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			elif [[ $(test-flags-CC "-ftrivial-auto-var-init=pattern") == "-ftrivial-auto-var-init=pattern" ]] ; then
				ot-kernel_y_configopt     "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STACKLEAK"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO" # Needs >= GCC 12
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			elif grep -q -E -e "^CONFIG_GCC_PLUGINS=y" "${path_config}" ; then
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_y_configopt     "CONFIG_GCC_PLUGIN_STACKLEAK"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
				ot-kernel_y_configopt     "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			else
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_PATTERN"
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT_ZERO"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STACKLEAK"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_PATTERN"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL_ZERO"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_NONE"
			fi
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
			if [[ $(test-flags-CC "-ftrivial-auto-var-init=pattern") == "-ftrivial-auto-var-init=pattern" ]] ; then
				ot-kernel_y_configopt     "CONFIG_CC_HAS_AUTO_VAR_INIT"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_ALL"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			elif grep -q -E -e "^CONFIG_GCC_PLUGINS=y" "${path_config}" ; then
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT"
				ot-kernel_y_configopt     "CONFIG_GCC_PLUGIN_STRUCTLEAK"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
				ot-kernel_y_configopt     "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_NONE"
			else
				ot-kernel_unset_configopt "CONFIG_CC_HAS_AUTO_VAR_INIT"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL"
				ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_STRUCTLEAK_USER"
				ot-kernel_unset_configopt "CONFIG_INIT_STACK_ALL"
				ot-kernel_y_configopt     "CONFIG_INIT_STACK_NONE"
			fi
		fi

		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.19" ; then
			# ot-kernel_y_configopt "CONFIG_COMPILE_TEST" # Disabled line for Rust support
			if tc-is-gcc && grep -q -E -e "^CONFIG_GCC_PLUGINS=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_GCC_PLUGIN_RANDSTRUCT"
				ot-kernel_unset_configopt "CONFIG_RANDSTRUCT_NONE"
				ot-kernel_y_configopt "CONFIG_RANDSTRUCT"
				ot-kernel_y_configopt "CONFIG_RANDSTRUCT_FULL"
				ot-kernel_unset_configopt "CONFIG_RANDSTRUCT_PERFORMANCE"
			elif tc-is-clang && ver_test $(clang-major-version) "-ge" "16" ; then
				ot-kernel_unset_configopt "CONFIG_RANDSTRUCT_NONE"
				ot-kernel_y_configopt "CONFIG_RANDSTRUCT"
				ot-kernel_y_configopt "CONFIG_RANDSTRUCT_FULL"
				ot-kernel_unset_configopt "CONFIG_RANDSTRUCT_PERFORMANCE"
			else
				if tc-is-gcc ; then
					ot-kernel_y_configopt "CONFIG_GCC_PLUGIN_RANDSTRUCT"
				else
					ot-kernel_unset_configopt "CONFIG_GCC_PLUGIN_RANDSTRUCT"
				fi
				ot-kernel_y_configopt "CONFIG_RANDSTRUCT"
				ot-kernel_y_configopt "CONFIG_RANDSTRUCT_NONE"
				ot-kernel_unset_configopt "CONFIG_RANDSTRUCT_FULL"
				ot-kernel_unset_configopt "CONFIG_RANDSTRUCT_PERFORMANCE"
			fi
		fi
		ot-kernel_y_configopt "CONFIG_EXPERT"
		ot-kernel_unset_configopt "CONFIG_MODIFY_LDT_SYSCALL"
		ot-kernel_y_configopt "CONFIG_RELOCATABLE"
		ot-kernel_y_configopt "CONFIG_RANDOMIZE_BASE"
		ot-kernel_y_configopt "CONFIG_RANDOMIZE_KSTACK_OFFSET"
		ot-kernel_y_configopt "CONFIG_RANDOMIZE_KSTACK_OFFSET_DEFAULT"
		if [[ "${arch}" == "s390" ]] ; then
			ot-kernel_y_configopt "CONFIG_EXPOLINE"
			ot-kernel_unset_configopt "CONFIG_EXPOLINE_OFF"
			ot-kernel_y_configopt "CONFIG_EXPOLINE_AUTO"
			ot-kernel_unset_configopt "CONFIG_EXPOLINE_ON"
		elif [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
			ot-kernel_y_configopt "CONFIG_RANDOMIZE_MEMORY"
		fi
		_y_retpoline

		if grep -q -E -e "^CONFIG_SLUB=y" "${path_config}" \
			&& grep -q -E -e "^CONFIG_SLUB_TINY=y" "${path_config}" ; then
#
# In the documentation they said they sacrified features.  This also may likely
# mean security as well.
#
eerror
eerror "Using slub-tiny is disallowed for OT_KERNEL_HARDENING_LEVEL=\"secure-af\"."
eerror "Use OT_KERNEL_SLAB_ALLOCATOR=\"slub\" instead."
eerror
			die
		fi

		ot-kernel_y_configopt "CONFIG_SHUFFLE_PAGE_ALLOCATOR"
		ot-kernel_y_configopt "CONFIG_SLAB_FREELIST_HARDENED"
		ot-kernel_unset_configopt "CONFIG_SLAB_MERGE_DEFAULT"
		ot-kernel_y_configopt "CONFIG_SLAB_FREELIST_RANDOM"
		ot-kernel_y_configopt "CONFIG_STACKPROTECTOR"
		ot-kernel_y_configopt "CONFIG_STACKPROTECTOR_STRONG"
		ot-kernel_y_configopt "CONFIG_STRICT_KERNEL_RWX"
		if [[ $(test-flags-CC "-fzero-call-used-regs=used-gpr") == "-fzero-call-used-regs=used-gpr" ]] ; then
			ot-kernel_y_configopt "CONFIG_CC_HAS_ZERO_CALL_USED_REGS"
			ot-kernel_y_configopt "CONFIG_ZERO_CALL_USED_REGS"
		else
			ot-kernel_unset_configopt "CONFIG_CC_HAS_ZERO_CALL_USED_REGS"
			ot-kernel_unset_configopt "CONFIG_ZERO_CALL_USED_REGS"
		fi
		if [[ "${cpu_sched}" =~ ("cfs"|"eevdf") && "${HT:-3}" =~ ("1"|"2"|"3"|"custom"|"manual") ]] ; then
			ot-kernel_y_configopt "CONFIG_SCHED_CORE"
ewarn
ewarn "The behavior the HT environment variable has changed.  See metadata.xml"
ewarn "(or \`epkginfo -x ${PN}::oiledmachine-overlay\`) for details."
ewarn
			if [[ "${HT}" =~ ("custom"|"manual") ]] ; then
				:
			elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" && [[ "${HT}" =~ ("2") ]] && [[ "${arch}" == "powerpc" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "nosmt"
			elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" && [[ "${HT}" =~ ("3") ]] && [[ "${arch}" == "powerpc" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "nosmt=force"
			elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.5" && [[ "${HT}" =~ ("2"|"3") ]] && [[ "${arch}" == "mips" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "nosmt"
			elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.10" && [[ "${HT}" =~ ("2"|"3") ]] && [[ "${arch}" == "s390" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "nosmt"
			elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.14" && [[ "${HT}" =~ ("3") ]] && [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "nosmt=force"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "4.14" ; then
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_y_configopt "CONFIG_GDS_FORCE_MITIGATION"
			fi
			if [[ "${arch}" == "arm64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "kpti=1"
				ot-kernel_set_kconfig_kernel_cmdline "ssbd=force-on"
			fi

			if [[ "${arch}" == "powerpc" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=auto"
			fi

			if [[ "${arch}" == "s390" ]] ; then
				ot-kernel_y_configopt "CONFIG_KERNEL_NOBP"
				ot-kernel_set_kconfig_kernel_cmdline "nobp=1"
			fi

			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_y_configopt "CONFIG_X86_INTEL_TSX_MODE_OFF"
				ot-kernel_unset_configopt "CONFIG_X86_INTEL_TSX_MODE_ON"
				ot-kernel_unset_configopt "CONFIG_X86_INTEL_TSX_MODE_AUTO"
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=auto"
				ot-kernel_set_kconfig_kernel_cmdline "spectre_v2=auto"
				ot-kernel_set_kconfig_kernel_cmdline "spectre_v2_user=auto"
				ot-kernel_set_kconfig_kernel_cmdline "tsx=off"
				if grep -q -E -e "^CONFIG_KVM=y" "${path_config}" ; then
					ot-kernel_set_kconfig_kernel_cmdline "kvm.nx_huge_pages=auto"
				fi
				if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
					ot-kernel_set_kconfig_kernel_cmdline "mds=full"
					ot-kernel_set_kconfig_kernel_cmdline "mmio_stale_data=full,nosmt"
					ot-kernel_set_kconfig_kernel_cmdline "tsx_async_abort=full,nosmt"
					if grep -q -E -e "^CONFIG_KVM=y" "${path_config}" ; then
						ot-kernel_set_kconfig_kernel_cmdline "kvm-intel.vmentry_l1d_flush=always"
					fi
				fi
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "4.15" ; then
			if [[ "${arch}" == "x86" ]] && grep -q -E -e "^CONFIG_X86_PAE=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_PAGE_TABLE_ISOLATION"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_y_configopt "CONFIG_PAGE_TABLE_ISOLATION"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.8" ; then
			if [[ "${arch}" == "arm64" ]] && ot-kernel_use "cpu_flags_arm_bti" ; then
				ot-kernel_y_configopt "CONFIG_ARM64_VHE"
				ot-kernel_y_configopt "CONFIG_ARM64_PTR_AUTH"
				ot-kernel_y_configopt "CONFIG_ARM64_BTI_KERNEL"
				ot-kernel_unset_configopt "CONFIG_GCOV_KERNEL"
				ot-kernel_unset_configopt "CONFIG_FUNCTION_GRAPH_TRACER"
				ot-kernel_y_configopt "CONFIG_ARM64_BTI"
			elif [[ "${arch}" == "arm64" ]] && ot-kernel_use "cpu_flags_arm_pac" ; then
# TODO:  Make it a fatal errror based on /proc/cpuinfo or lscpu.
ewarn "cpu_flags_arm_bti is default ON for ARMv8.5.  Set OT_KERNEL_USE=cpu_flags_arm_bti and USE=cpu_flags_arm_bti."
			fi
			if [[ "${arch}" == "arm64" ]] && ot-kernel_use "cpu_flags_arm_bti" ; then
				ot-kernel_unset_configopt "CONFIG_FUNCTION_GRAPH_TRACER"
				ot-kernel_y_configopt "CONFIG_ARM64_VHE"
				ot-kernel_y_configopt "CONFIG_ARM64_PTR_AUTH"
			elif [[ "${arch}" == "arm64" ]] && ot-kernel_use "cpu_flags_arm_pac" ; then
# TODO:  Make it a fatal errror based on /proc/cpuinfo or lscpu.
ewarn "cpu_flags_arm_pac is default ON for ARMv8.5.  Set OT_KERNEL_USE=cpu_flags_arm_pac and USE=cpu_flags_arm_pac."
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.10" ; then
			ot-kernel_y_configopt "CONFIG_CPU_MITIGATIONS"
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_y_configopt "CONFIG_MITIGATION_RFDS"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
					ot-kernel_y_configopt "CONFIG_CPU_SRSO"
					ot-kernel_y_configopt "CONFIG_CPU_UNRET_ENTRY"
					ot-kernel_set_kconfig_kernel_cmdline "spec_rstack_overflow=safe-ret"
				fi
				ot-kernel_y_configopt "CONFIG_SPECULATION_MITIGATIONS"
			fi
			ot-kernel_y_configopt "CONFIG_RETHUNK"
			if ! test-flags "-mfunction-return=thunk-extern" >/dev/null 2>&1 ; then
				# For rethunk
				local gcc_version=$(gcc-version)
				local clang_version=$(clang-version)
eerror
eerror "Please rebuild =clang-15.0.0.9999 or switch to >= gcc-8.1"
eerror
eerror "Actual GCC version:  ${gcc_version}"
eerror "Actual Clang version:  ${clang_version}"
eerror
eerror "Tip:  Add/remove clang in OT_KERNEL_USE and in USE."
eerror
				die
			fi
			if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
				ot-kernel_y_configopt "CONFIG_CPU_IBPB_ENTRY"
			elif [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_y_configopt "CONFIG_CPU_IBRS_ENTRY"
			elif [[ $(ot-kernel_get_cpu_vendor) == "hygon" ]] ; then
				ot-kernel_y_configopt "CONFIG_CPU_UNRET_ENTRY"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.14" ; then
			ot-kernel_set_kconfig_l1tf_mitigations "1"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
			ot-kernel_set_kconfig_kernel_cmdline "l1d_flush=on"
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_y_configopt "CONFIG_MITIGATION_SPECTRE_BHI"
			fi
			if [[ "${arch}" == "powerpc" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=auto"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "retbleed=auto"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spectre_bhi=on"
				ot-kernel_set_kconfig_kernel_cmdline "spec_store_bypass_disable=auto"
			fi
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.14" ; then
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "retbleed=auto"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.17" ; then
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				if [[ $(test-flags-CC "-mharden-sls=all") == "-mharden-sls=all" ]] ; then
					ot-kernel_y_configopt "CONFIG_CC_HAS_SLS"
					ot-kernel_y_configopt "CONFIG_SLS" # Needs >= GCC 12
				else
					ot-kernel_unset_configopt "CONFIG_CC_HAS_SLS"
					ot-kernel_unset_configopt "CONFIG_SLS"
				fi
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.18" ; then
			ot-kernel_y_configopt "CONFIG_SPECULATION_MITIGATIONS"
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				_y_cet_ibt
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.1" ; then
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
					ot-kernel_set_kconfig_kernel_cmdline "reg_file_data_sampling=on"
					ot-kernel_y_configopt "CONFIG_MITIGATION_RFDS"
				fi
			fi
			if [[ "${arch}" == "x86_64" ]] ; then
				if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
					ot-kernel_y_configopt "CONFIG_SRSO"
				fi
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.2" ; then
			ot-kernel_y_configopt "CONFIG_CALL_DEPTH_TRACKING"
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.4" ; then
			if [[ "${arch}" == "x86_64" ]] ; then
				ot-kernel_unset_configopt "CONFIG_ADDRESS_MASKING" # SLAM
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.5" ; then
			if [[ "${arch}" == "x86_64" ]] && grep -q -E -e "^CONFIG_RETHUNK=y" "${path_config}" ; then
				if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
					ot-kernel_y_configopt "CONFIG_CPU_SRSO"
				fi
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" ; then
			if [[ "${arch}" == "x86_64" ]] ; then
				ot-kernel_unset_configopt "CONFIG_X86_CET"
				_y_cet_ibt  # Forward-edge CFI
				_y_cet_ss   # Backward-edge CFI
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.8" ; then
			if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
				ot-kernel_y_configopt "CONFIG_MITIGATION_SPECTRE_BHI"
			fi
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "spectre_bhi=on"
			fi
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.9" ; then
			if [[ "${arch}" == "x86_64" ]] ; then
				ot-kernel_y_configopt "CONFIG_MITIGATION_PAGE_TABLE_ISOLATION"
				if [[ $(test-flags-CC "-mharden-sls=all") == "-mharden-sls=all" ]] ; then
					ot-kernel_y_configopt "CONFIG_CC_HAS_SLS"
					ot-kernel_y_configopt "CONFIG_MITIGATION_SLS"
				else
					ot-kernel_unset_configopt "CONFIG_CC_HAS_SLS"
					ot-kernel_unset_configopt "CONFIG_MITIGATION_SLS"
				fi
				ot-kernel_y_configopt "CONFIG_MITIGATION_RETHUNK"
				if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
					ot-kernel_y_configopt "CONFIG_MITIGATION_SRSO"
					ot-kernel_y_configopt "CONFIG_MITIGATION_UNRET_ENTRY"
					ot-kernel_y_configopt "CONFIG_MITIGATION_IBPB_ENTRY"
				fi
				if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
					ot-kernel_y_configopt "CONFIG_MITIGATION_CALL_DEPTH_TRACKING"
					ot-kernel_y_configopt "CONFIG_MITIGATION_IBRS_ENTRY"
					ot-kernel_unset_configopt "CONFIG_MITIGATION_GDS_FORCE"
				fi
			fi
		fi
	# See https://en.wikipedia.org/wiki/Kernel_same-page_merging#Security_risks
		ot-kernel_unset_configopt "CONFIG_KSM"
		ot-kernel_unset_configopt "CONFIG_UKSM"
		if in_iuse "uksm" && ot-kernel_use "uksm" ; then
# This disables patching with uksm or unintended consequences of patching with"
# it.
eerror
eerror "Please disable uksm for OT_KERNEL_HARDENING_LEVEL=${hardening_level}"
eerror "for OT_KERNEL_EXTRAVERSION=\"${extraversion}\"."
eerror
			die
		fi
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_ima
# @DESCRIPTION:
# Configures IMA (Integrity Measurement Architecture) used to protect
# root and boot files and customized setups
ot-kernel_set_kconfig_ima() {
	[[ -z "${OT_KERNEL_IMA}" ]] && return
einfo "Configuring IMA"
	local algs=(
		sha1
		sha256
		sha512
		wp512
	)
	local a
	for a in ${algs[@]} ; do
		ot-kernel_unset_configopt "CONFIG_IMA_DEFAULT_HASH_${a^^}"
	done
	ot-kernel_y_configopt "CONFIG_INTEGRITY"
	ot-kernel_y_configopt "CONFIG_IMA"
	ot-kernel_y_configopt "CONFIG_IMA_APPRAISE"
	local hash_alg="${OT_KERNEL_IMA_HASH_ALG^^}"
	if [[ "${hash_alg}" == "default" ]] ; then
einfo "Using sha1 for IMA hashing"
		ot-kernel_y_configopt "CONFIG_IMA_DEFAULT_HASH_SHA1"
		ot-kernel_y_configopt "CONFIG_SHA1"
	elif [[ "${hash_alg}" == "manual" ]] ; then
einfo "Using manual for IMA hashing"
	elif [[ -n "${hash_alg}" ]] ; then
einfo "Using ${hash_alg,,} for IMA hashing"
		ot-kernel_y_configopt "CONFIG_IMA_DEFAULT_HASH_${hash_alg}"
		ot-kernel_y_configopt "CONFIG_${hash_alg}"
		if [[ "${hash_alg}" != "SHA1" ]] ; then
			ot-kernel_unset_configopt "CONFIG_IMA_TEMPLATE"
		fi
	else
einfo "Using manual for IMA hashing"
	fi
	if [[ "${OT_KERNEL_IMA}" == "fix" ]] ; then
einfo "Using fix for IMA mode"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "ima_appraise=(fix|enforce|off)"
		ot-kernel_set_kconfig_kernel_cmdline "ima_appraise=fix"
		export _OT_KERNEL_IMA_USED=1
	elif [[ "${OT_KERNEL_IMA}" == "enforce" ]] ; then
einfo "Using enforce for IMA mode"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "ima_appraise=(fix|enforce|off)"
		ot-kernel_set_kconfig_kernel_cmdline "ima_appraise=enforce"
		export _OT_KERNEL_IMA_USED=1
	elif [[ "${OT_KERNEL_IMA}" == "off" ]] ; then
einfo "Disabling IMA"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "ima_appraise=(fix|enforce|off)"
		ot-kernel_set_kconfig_kernel_cmdline "ima_appraise=off"
	fi
	ot-kernel_unset_pat_kconfig_kernel_cmdline "appraise_tcb" # Reset
	ot-kernel_unset_pat_kconfig_kernel_cmdline "critical_data"
	ot-kernel_unset_pat_kconfig_kernel_cmdline "secure_boot"
	ot-kernel_unset_pat_kconfig_kernel_cmdline "tcb"
	local ima_policies=""
	if [[ "${OT_KERNEL_IMA_POLICIES}" =~ "appraise_tcb" ]] ; then
einfo "Using appraise_tcb IMA policy"
		ima_policies+=" ima_policy=appraise_tcb"
	fi
	if [[ "${OT_KERNEL_IMA_POLICIES}" =~ "critical_data" ]] ; then
einfo "Using critical_data IMA policy"
		ima_policies+=" ima_policy=critical_data"
	fi
	if [[ "${OT_KERNEL_IMA_POLICIES}" =~ "fail_securely" ]] ; then
einfo "Using fail_securely IMA policy"
		ima_policies+=" ima_policy=fail_securely"
	fi
	if [[ "${OT_KERNEL_IMA_POLICIES}" =~ "secure_boot" ]] ; then
einfo "Using secure_boot IMA policy"
		ima_policies+=" ima_policy=secure_boot"
	fi
	if [[ "${OT_KERNEL_IMA_POLICIES}" =~ "tcb" ]] ; then
einfo "Using tcb IMA policy"
		ima_policies+=" ima_policy=tcb"
	fi
	if [[ -n "${OT_KERNEL_IMA_POLICIES}" ]] ; then
		ot-kernel_set_kconfig_kernel_cmdline "${ima_policies}"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_iommu_domain_type
# @DESCRIPTION:
# Sets the default IOMMU domain_type
ot-kernel_set_kconfig_iommu_domain_type() {
	local iommu="${OT_KERNEL_IOMMU}"
	if [[ "${iommu}" =~ ("custom"|"manual") ]] ; then
		:
	elif [[ "${iommu}" == "disable" ]] ; then
		ot-kernel_unset_configopt "CONFIG_IOMMU_SUPPORT"
	elif [[ "${iommu}" == "pt" ]] ; then
		ot-kernel_unset_configopt "CONFIG_IOMMU_DEFAULT_DMA_STRICT"
		ot-kernel_unset_configopt "CONFIG_IOMMU_DEFAULT_DMA_LAZY"
		ot-kernel_y_configopt "CONFIG_IOMMU_DEFAULT_PASSTHROUGH"
	elif [[ "${iommu}" == "lazy" ]] ; then
		ot-kernel_unset_configopt "CONFIG_IOMMU_DEFAULT_DMA_STRICT"
		ot-kernel_y_configopt "CONFIG_IOMMU_DEFAULT_DMA_LAZY"
		ot-kernel_unset_configopt "CONFIG_IOMMU_DEFAULT_PASSTHROUGH"
	elif [[ "${iommu}" == "strict" ]] ; then
		ot-kernel_y_configopt "CONFIG_IOMMU_DEFAULT_DMA_STRICT"
		ot-kernel_unset_configopt "CONFIG_IOMMU_DEFAULT_DMA_LAZY"
		ot-kernel_unset_configopt "CONFIG_IOMMU_DEFAULT_PASSTHROUGH"
	fi
	if [[ "${iommu}" =~ ("pt"|"lazy"|"strict") ]] ; then
		ot-kernel_y_configopt "CONFIG_MMU"
		ot-kernel_y_configopt "CONFIG_IOMMU_SUPPORT"
		if [[ "${arch}" == "x86_64" && "${OT_KERNEL_IRQ_REMAP:-1}" == "1" ]] ; then
			ot-kernel_y_configopt "CONFIG_MMU"
			ot-kernel_y_configopt "CONFIG_IOMMU_SUPPORT"
			ot-kernel_y_configopt "CONFIG_PCI_MSI"
			ot-kernel_y_configopt "CONFIG_ACPI"
			ot-kernel_y_configopt "CONFIG_IRQ_REMAP"
		fi
	fi
	if [[ "${OT_KERNEL_IRQ_REMAP}" == "0" ]] ; then
		ot-kernel_unset_configopt "CONFIG_IRQ_REMAP"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_march
# @DESCRIPTION:
# Sets the kernel config for the -march associated with the microarchitecture.
# Takes in consideration the kernel_compiler_patch.
ot-kernel_set_kconfig_march() {
	if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
		if [[ "${X86_MICROARCH_OVERRIDE}" =~ ("manual"|"custom") ]] ; then
einfo "Setting .config with ${X86_MICROARCH_OVERRIDE} march setting"
		else
			local microarches=(
				$(grep -r -e "config M" "${BUILD_DIR}/arch/x86/Kconfig.cpu" | sed -e "s|config ||g")
			)
			local m
			for m in ${microarches[@]} ; do
				# Reset to avoid ambiguous config
				ot-kernel_unset_configopt "CONFIG_${m}"
			done
			local march_flags=()
			local kflag="CONFIG_GENERIC_CPU"
			ot-kernel_unset_configopt "${kflag}"
			if [[ -n "${X86_MICROARCH_OVERRIDE}" ]] ; then
einfo "Setting .config with CONFIG_${X86_MICROARCH_OVERRIDE}=y"
				kflag="CONFIG_${KCP_MICROARCH_OVERRIDE}"
			elif grep -q -E -e "MNATIVE_" "${BUILD_DIR}/arch/x86/Kconfig.cpu" ; then
				local vendor=$(ot-kernel_get_cpu_vendor)
				vendor=${vendor^^}
				kflag="CONFIG_MNATIVE_${vendor}"
			elif grep -q -F -e "MNATIVE" "${BUILD_DIR}/arch/x86/Kconfig.cpu" ; then
einfo "Setting .config with -march=native"
				kflag="CONFIG_MNATIVE"
			elif grep -q -F -e "GENERIC_CPU" "${BUILD_DIR}/arch/x86/Kconfig.cpu" ; then
ewarn
ewarn "Setting .config with -march=generic"
ewarn
ewarn "See X86_MICROARCH_OVERRIDE in metadata.xml"
ewarn "(or \`epkginfo -x ${PN}::oiledmachine-overlay\`) to optimize."
ewarn
				kflag="CONFIG_GENERIC_CPU"
			else
ewarn "Falling back to ${kflag}"
			fi
			ot-kernel_y_configopt "${kflag}"

			local march_flags=($(cat arch/x86/Makefile{,_32.cpu} \
				| sed -e "s|call tune,|-mtune=|g" \
				| grep -E  -e "CONFIG.*(march|mtune)=" \
				| grep -E -e "(march|mtune)" \
				| grep -e "${kflag}" \
				| grep -E -o -e "(-march=|-mtune=)[a-z0-9_.-]+"))
			for x in ${march_flags[@]} ; do
				if ! test-flags "${x}" >/dev/null 2>&1 ; then
					# This test is for kernel_compiler_patch.
eerror
eerror "Failed compiler flag test for ${x}."
eerror
eerror "You need to make sure the compiler for that any slot install does"
eerror "support the failed compiler flag."
eerror
					die
				else
einfo "Passed check for ${x}"
				fi
			done
		fi
	fi

	if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
		if tc-is-cross-compiler ; then
			# Cannot use -march=native if doing distcc.
			if grep -q "^CONFIG_MNATIVE" "${path_config}" ; then
einfo
einfo "Detected cross-compiling.  Converting -march=native -> -mtune=generic"
einfo "In the future, change the setting to the microarchitecture instead."
einfo
				ot-kernel_unset_configopt "CONFIG_MNATIVE_AMD"
				ot-kernel_unset_configopt "CONFIG_MNATIVE_INTEL"
				ot-kernel_unset_configopt "CONFIG_MNATIVE"
				ot-kernel_y_configopt "CONFIG_GENERIC_CPU"
			else
einfo
einfo "Detected cross-compiling.  Using previous generic or microarchitecture"
einfo "setting."
einfo
			fi
		fi
	fi

	if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
		if grep -q "^CONFIG_GENERIC_CPU" "${path_config}" ; then
			local march_flags=($(echo "${CFLAGS}" \
				| grep -E -e "(-mtune=generic|-march=x86-64-v2|-march=x86-64-v3)"))
			if [[ "${march_flags[@]}" =~ "-march=x86-64-v3" ]] ; then
einfo "Detected -march=x86-64-v3"
				ot-kernel_set_configopt "CONFIG_X86_64_VERSION" "\"3\""
			elif [[ "${march_flags[@]}" =~ "-march=x86-64-v2" ]] ; then
einfo "Detected -march=x86-64-v2"
				ot-kernel_set_configopt "CONFIG_X86_64_VERSION" "\"2\""
			elif [[ "${march_flags[@]}" =~ "-mtune=generic" ]] ; then
einfo "Detected -mtune=generic"
				ot-kernel_set_configopt "CONFIG_X86_64_VERSION" "\"1\""
			else
				ot-kernel_set_configopt "CONFIG_X86_64_VERSION" "\"1\""
			fi
		fi
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_init_systems
# @DESCRIPTION:
# Sets the kernel config for the init systems
ot-kernel_set_kconfig_init_systems() {
	if in_iuse "genpatches" && ot-kernel_use "genpatches" ; then
		ot-kernel_unset_configopt "CONFIG_GENTOO_PRINT_FIRMWARE_INFO" # For debug only not production.
		if ot-kernel_has_version "sys-apps/openrc" ; then
			ot-kernel_y_configopt "CONFIG_GENTOO_LINUX_INIT_SCRIPT"
		else
			ot-kernel_unset_configopt "CONFIG_GENTOO_LINUX_INIT_SCRIPT"
		fi
		if ot-kernel_has_version "sys-apps/systemd" ; then
			ot-kernel_y_configopt "CONFIG_GENTOO_LINUX_INIT_SYSTEMD"
		else
			ot-kernel_unset_configopt "CONFIG_GENTOO_LINUX_INIT_SYSTEMD"
		fi
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_lsms
# @DESCRIPTION:
# Sets the kernel config for Linux Security Modules (LSM) selection.
ot-kernel_set_kconfig_lsms() {
	# Allow to customize and trim LSMs without running the menuconfig in unattended install.
	local ot_kernel_lsms_choice
	if (( ${is_default_config} == 1 )) && [[ -z "${OT_KERNEL_LSMS}" ]] ; then
		ot_kernel_lsms_choice="auto"
	elif [[ "${OT_KERNEL_LSMS}" == "auto" ]] ; then
		ot_kernel_lsms_choice="auto"
	else
		ot_kernel_lsms_choice="${OT_KERNEL_LSMS:-manual}"
	fi
	local ot_kernel_lsms=()

	unset LSM_MODULES
	declare -A LSM_MODULES=(
	# These are marked with DEFINE_LSM()
	# [ebuild_name]="CONFIG_SECURITY_${X}"
		[apparmor]="CONFIG_SECURITY_APPARMOR"
		[capability]="CONFIG_SECURITY" # Loaded first
		[bpf]="CONFIG_BPF_LSM"
		[integrity]="CONFIG_INTEGRITY" # Loaded last
		[landlock]="CONFIG_SECURITY_LANDLOCK"
		[loadpin]="CONFIG_SECURITY_LOADPIN"
		[lockdown]="CONFIG_SECURITY_LOCKDOWN_LSM"
		[safesetid]="CONFIG_SECURITY_SAFESETID"
		[selinux]="CONFIG_SECURITY_SELINUX"
		[selinux]="CONFIG_SECURITY_SELINUX"
		[tomoyo]="CONFIG_SECURITY_TOMOYO"
		[yama]="CONFIG_SECURITY_YAMA"
	)

	unset LSM_LEGACY
	declare -A LSM_LEGACY=(
		[apparmor]="CONFIG_DEFAULT_SECURITY_APPARMOR"
		[dac]="CONFIG_DEFAULT_SECURITY_DAC"
		[smack]="CONFIG_DEFAULT_SECURITY_SMACK"
		[selinux]="CONFIG_DEFAULT_SECURITY_SELINUX"
		[tomoyo]="CONFIG_DEFAULT_SECURITY_TOMOYO"
	)

	#
	# warn_lsm_changes is used when not OT_KERNEL_LSMS=auto.
	#
	# manual/default/custom assume full control or value integrity for
	# preferences to a developer's background, or to avoid compromised
	# or backdoored LSMs.
	#
	warn_lsm_changes() {
		if [[ "${_OT_KERNEL_LSM_ADD_APPARMOR}" == "1" ]] && ! [[ "${lsms}" =~ "apparmor" ]] ; then
ewarn "You must manually add apparmor to CONFIG_LSM which was requested by an ebuild-package by OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS=1."
		fi
		if [[ "${_OT_KERNEL_LSM_ADD_BPF}" == "1" ]] && ! [[ "${lsms}" =~ "bpf" ]] ; then
ewarn "You must manually add bpf to CONFIG_LSM which was requested by an ebuild-package by OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS=1."
		fi
		if [[ "${_OT_KERNEL_LSM_ADD_LANDLOCK}" == "1" ]] && ! [[ "${lsms}" =~ "landlock" ]] ; then
ewarn "You must manually add landlock to CONFIG_LSM which was requested by an ebuild-package by OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS=1."
		fi
		if [[ "${_OT_KERNEL_LSM_ADD_LOCKDOWN}" == "1" ]] && ! [[ "${lsms}" =~ "lockdown" ]] ; then
ewarn "You must manually add lockdown to CONFIG_LSM which was requested by an ebuild-package or to prevent loading unsigned modules by OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS=1."
		fi
		if [[ "${_OT_KERNEL_LSM_ADD_SELINUX}" == "1" ]] && ! [[ "${lsms}" =~ "selinux" ]] ; then
ewarn "You must manually add selinux to CONFIG_LSM which was requested by an ebuild-package by OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS=1."
		fi
		if [[ "${_OT_KERNEL_LSM_ADD_SAFESETID}" == "1" ]] && ! [[ "${lsms}" =~ "safesetid" ]] ; then
ewarn "You must manually add safesetid to CONFIG_LSM which was requested by an ebuild-package by OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS=1."
		fi
		if [[ "${_OT_KERNEL_LSM_ADD_SMACK}" == "1" ]] && ! [[ "${lsms}" =~ "smack" ]] ; then
ewarn "You must manually add smack to CONFIG_LSM which was requested by an ebuild-package by OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS=1."
		fi
		if [[ "${_OT_KERNEL_LSM_ADD_YAMA}" == "1" ]] && ! [[ "${lsms}" =~ "yama" ]] ; then
ewarn "You must manually add yama to CONFIG_LSM which was requested by an ebuild-package by OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS=1."
		fi
	}

	local lsms=$(grep -r -e "CONFIG_LSM=" "${path_config}" | cut -f 2 -d "\"")
	if [[ "${ot_kernel_lsms_choice}" == "manual" ]] ; then
einfo "OT_KERNEL_LSMS=manual (from kernel .config)"
einfo "LSMs:  ${lsms}"
		warn_lsm_changes
	elif [[ "${hardening_level}" =~ ("red-team-devlab"|"red-team-prey") ]] ; then
einfo "Detected ${hardening_level}.  Enabling bpf for debugging payloads"
		ot_kernel_lsms="bpf"
		ot-kernel_set_configopt "CONFIG_LSM" "\"bpf\""

		local l
		for l in ${LSM_MODULES[@]} ; do
			ot-kernel_unset_configopt "${l}" # Reset
		done

		for l in ${LSM_LEGACY[@]} ; do
			ot-kernel_unset_configopt "${l}" # Reset
		done

		ot-kernel_y_configopt "CONFIG_DEFAULT_SECURITY_DAC"
	elif [[ "${ot_kernel_lsms_choice}" == "default" ]] ; then
einfo "OT_KERNEL_LSMS=default"
		OT_KERNEL_USE_LSM_UPSTREAM_ORDER="1"

	# Equivalent to upstream settings
		ot_kernel_lsms="selinux"
		ot-kernel_y_configopt "CONFIG_SECURITY"
		ot-kernel_y_configopt "CONFIG_INTEGRITY"

		warn_lsm_changes
	elif \
		[[ "${ot_kernel_lsms_choice}" == "auto" ]] \
			&& \
		_ot-kernel_is_hardening_level_least_secure \
	; then
einfo "OT_KERNEL_LSMS=auto (fast mode)"
		if grep -q -E -e "^CONFIG_SECURITY=y" "${path_config}" ; then
eerror
eerror "CONFIG_SECURITY=y will be disabled.  This may break dm-verity or"
eerror "netfilter."
eerror
eerror "To continue, choose one of the following:"
eerror
eerror "  1. Disable CONFIG_SECURITY"
eerror "  2. OT_KERNEL_HARDENING_LEVEL=secure"
eerror "  3. OT_KERNEL_HARDENING_LEVEL=secure-af"
eerror "  4. OT_KERNEL_HARDENING_LEVEL=blue-team"
eerror "  5. OT_KERNEL_HARDENING_LEVEL=red-team-homebase"
eerror
			die
		fi
		if [[ "${OT_KERNEL_IMA}" == "off" ]] ; then
			:
		elif grep -q -E -e "^CONFIG_IMA=y" "${path_config}" ; then
eerror
eerror "CONFIG_INTEGRITY=y will be disabled.  This may break IMA."
eerror
eerror "To continue, choose one of the following:"
eerror
eerror "  1. Disable CONFIG_IMA"
eerror "  2. OT_KERNEL_IMA=off"
eerror "  3. OT_KERNEL_HARDENING_LEVEL=secure"
eerror "  4. OT_KERNEL_HARDENING_LEVEL=secure-af"
eerror "  5. OT_KERNEL_HARDENING_LEVEL=blue-team"
eerror "  6. OT_KERNEL_HARDENING_LEVEL=red-team-homebase"
eerror
			die
		fi
		ot_kernel_lsms=""
		ot-kernel_set_configopt "CONFIG_LSM" "\"\""

		local l
		for l in ${LSM_MODULES[@]} ; do
			ot-kernel_unset_configopt "${l}" # Reset
		done

		for l in ${LSM_LEGACY[@]} ; do
			ot-kernel_unset_configopt "${l}" # Reset
		done

		ot-kernel_y_configopt "CONFIG_DEFAULT_SECURITY_DAC"

	elif [[ "${ot_kernel_lsms_choice}" == "auto" ]] ; then
	# This section adds auto-discovered lsms before order selection.
einfo "OT_KERNEL_LSMS=auto (secure mode)"
		OT_KERNEL_USE_LSM_UPSTREAM_ORDER="1"
		# yama is not default enabled upstream but in major distros
		# landlock is not diefault enabled upstream

		ot-kernel_y_configopt "CONFIG_SECURITY"

		if [[ "${_OT_KERNEL_LSM_ADD_LANDLOCK}" == "1" ]] ; then
			ot_kernel_lsms+=",landlock"
		fi

	# Repeated when OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS=0.
		if \
			[[ "${work_profile}" == "dss" ]] \
				||
			_ot-kernel_is_hardening_level_most_secure \
		; then
	# Prevent loading of unsigned modules.
	# The upstream default is that lockdown is disabled.
			if grep -q -E -e "^CONFIG_MODULES=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_MODULE_SIG"
				_OT_KERNEL_LSM_ADD_LOCKDOWN=1
			fi
		fi

		if [[ "${_OT_KERNEL_LSM_ADD_LOCKDOWN}" == "1" ]] ; then
			ot_kernel_lsms+=",lockdown"
		fi

		if [[ "${_OT_KERNEL_LSM_ADD_YAMA}" == "1" ]] ; then
			ot_kernel_lsms+=",yama"
		fi

		if [[ "${_OT_KERNEL_LSM_ADD_SAFESETID}" == "1" ]] ; then
			ot_kernel_lsms+=",safesetid"
		fi

		if ot-kernel_has_version "sec-policy/selinux-base" ; then
			ot_kernel_lsms+=",selinux"
			if ot-kernel_has_version "sys-apps/smack-utils" ; then
				ot_kernel_lsms+=",smack"
			fi
			if ot-kernel_has_version "sys-apps/tomoyo-tools" ; then
				ot_kernel_lsms+=",tomoyo"
			fi
			if ot-kernel_has_version "sys-apps/apparmor" ; then
				ot_kernel_lsms+=",apparmor"
			fi
		elif ot-kernel_has_version "sys-apps/smack-utils" ; then
			ot_kernel_lsms+=",smack"
			if ot-kernel_has_version "sec-policy/selinux-base" ; then
				ot_kernel_lsms+=",selinux"
			fi
			if ot-kernel_has_version "sys-apps/tomoyo-tools" ; then
				ot_kernel_lsms+=",tomoyo"
			fi
			if ot-kernel_has_version "sys-apps/apparmor" ; then
				ot_kernel_lsms+=",apparmor"
			fi
		elif ot-kernel_has_version "sys-apps/tomoyo-tools" ; then
			ot_kernel_lsms+=",tomoyo"
		elif ot-kernel_has_version "sys-apps/apparmor" ; then
			ot_kernel_lsms+=",apparmor"
			if ot-kernel_has_version "sec-policy/selinux-base" ; then
				ot_kernel_lsms+=",selinux"
			fi
			if ot-kernel_has_version "sys-apps/smack-utils" ; then
				ot_kernel_lsms+=",smack"
			fi
			if ot-kernel_has_version "sys-apps/tomoyo-tools" ; then
				ot_kernel_lsms+=",tomoyo"
			fi
		fi

		if [[ "${_OT_KERNEL_LSM_ADD_BPF}" == "1" ]] ; then
			ot_kernel_lsms+=",bpf"
		fi

		if [[ "${ot_kernel_lsms}" =~ ^"," ]] ; then
			ot_kernel_lsms="${ot_kernel_lsms:1}"
		fi

		ot-kernel_y_configopt "CONFIG_INTEGRITY"

		if [[ "${_OT_KERNEL_LSM_ADD_APPARMOR}" == "1" ]] && ! has_version "sys-apps/apparmor" ; then
ewarn "Adding apparmor was skipped but requested by a ebuild-package.  Install sys-apps/apparmor to add the AppArmor LSM and re-emerge again."
		fi
		if [[ "${_OT_KERNEL_LSM_ADD_SELINUX}" == "1" ]] && ! has_version "sec-policy/selinux-base" ; then
ewarn "Adding selinux was skipped but requested by a ebuild-package.  Install sec-policy/selinux-base to add the SELinux LSM and re-emerge again."
		fi
		if [[ "${_OT_KERNEL_LSM_ADD_SMACK}" == "1" ]] && ! has_version "sys-apps/smack-utils" ; then
ewarn "Adding smack was skipped but requested by a ebuild-package.  Install sys-apps/smack-utils to add the SMACK LSM and re-emerge again."
		fi

	else
		ot_kernel_lsms="${OT_KERNEL_LSMS}"
		ot_kernel_lsms="${ot_kernel_lsms,,}"
		ot_kernel_lsms="${ot_kernel_lsms// /}"
einfo "OT_KERNEL_LSMS:  ${ot_kernel_lsms}"
		warn_lsm_changes
	fi

	if [[ -n "${ot_kernel_lsms}" ]] ; then

		ot-kernel_unset_configopt "CONFIG_LSM"

		local l
		for l in ${LSM_MODULES[@]} ; do
	# Skip over LSMs that are kernel config dependencies.
			[[ "${l^^}" =~ ("capability"|"integrity") ]] && continue

			ot-kernel_unset_configopt "${l}" # Reset
		done

		ot-kernel_y_configopt "CONFIG_SYSFS"
		ot-kernel_y_configopt "CONFIG_MULTIUSER"
		ot-kernel_y_configopt "CONFIG_SECURITY" # Same as capability LSM

		IFS=','
		for l in ${ot_kernel_lsms[@]} ; do
			[[ -z "${l}" ]] && continue
			local k="${LSM_MODULES[${l}]}"

			if [[ "${l}" == "apparmor" ]] ; then
				ot-kernel_y_configopt "CONFIG_NET"
				ot-kernel_y_configopt "CONFIG_SECURITY_APPARMOR"
			elif [[ "${l}" == "bpf" ]] ; then
			# Use automagic, 32-bit with cbpf, 64-bit with ebpf
				ot-kernel_unset_configopt "CONFIG_HAVE_CBPF_JIT"
				ot-kernel_unset_configopt "CONFIG_HAVE_EBPF_JIT"

				ot-kernel_y_configopt "CONFIG_NET" # Enables BPF
				ot-kernel_y_configopt "CONFIG_BPF" # Not enabled directly
				ot-kernel_y_configopt "CONFIG_BPF_JIT"
				ot-kernel_y_configopt "CONFIG_BPF_SYSCALL"
				ot-kernel_y_configopt "CONFIG_BPF_EVENTS"
				ot-kernel_y_configopt "CONFIG_BPF_LSM"
			elif [[ "${l}" == "loadpin" ]] ; then
				ot-kernel_y_configopt "CONFIG_BLOCK"
				ot-kernel_y_configopt "CONFIG_SECURITY_LOADPIN"
			elif [[ "${l}" == "lockdown" ]] ; then
				ot-kernel_y_configopt "CONFIG_SECURITY_LOCKDOWN_LSM"
			elif [[ "${l}" == "landlock" ]] ; then
				ot-kernel_y_configopt "CONFIG_SECURITY_LANDLOCK"
			elif [[ "${l}" == "safesetid" ]] ; then
				ot-kernel_y_configopt "CONFIG_SECURITY_SAFESETID"
			elif [[ "${l}" == "selinux" ]] ; then
				ot-kernel_y_configopt "CONFIG_SECURITY_NETWORK"
				ot-kernel_y_configopt "CONFIG_AUDIT"
				ot-kernel_y_configopt "CONFIG_NET"
				ot-kernel_y_configopt "CONFIG_INET"
				ot-kernel_y_configopt "CONFIG_SECURITY_SELINUX"
			elif [[ "${l}" == "smack" ]] ; then
				ot-kernel_y_configopt "CONFIG_NET"
				ot-kernel_y_configopt "CONFIG_INET"
				ot-kernel_y_configopt "CONFIG_SECURITY_SMACK"
			elif [[ "${l}" == "tomoyo" ]] ; then
				ot-kernel_y_configopt "CONFIG_NET"
				ot-kernel_y_configopt "CONFIG_SECURITY_TOMOYO"
			elif [[ "${l}" == "yama" ]] ; then
				ot-kernel_y_configopt "CONFIG_SECURITY_YAMA"
			fi
		done
		IFS=$' \t\n'

		for l in ${LSM_LEGACY[@]} ; do
			ot-kernel_unset_configopt "${l}" # Reset
		done

		# Pick the default legacy
		l=$(echo "${ot_kernel_lsms,,}" \
			| sed -e "s| ||g" \
			| grep -E -o -e "(selinux|smack|tomoyo|apparmor)" \
			| head -n 1)
		[[ -z "${l}" ]] && l="dac"
einfo "ot_kernel_lsms=${ot_kernel_lsms,,}"
einfo "Default LSM: ${l}"
		ot-kernel_y_configopt "${LSM_LEGACY[${l}]}" # Implied

		lsms=()
		# This is the upstream order but allow user to customize it
		[[ "${ot_kernel_lsms}" =~ "landlock" ]] && lsms+=( "landlock" )
		[[ "${ot_kernel_lsms}" =~ "lockdown" ]] && lsms+=( "lockdown" )
		[[ "${ot_kernel_lsms}" =~ "yama" ]] && lsms+=( "yama" )
		[[ "${ot_kernel_lsms}" =~ "loadpin" ]] && lsms+=( "loadpin" )
		[[ "${ot_kernel_lsms}" =~ "safesetid" ]] && lsms+=( "safesetid" )
		if [[ "${ot_kernel_lsms}" =~ "selinux" ]] ; then
			lsms+=( "selinux" )
			[[ "${ot_kernel_lsms}" =~ "smack" ]] && lsms+=( "smack" )
			[[ "${ot_kernel_lsms}" =~ "tomoyo" ]] && lsms+=( "tomoyo" )
			[[ "${ot_kernel_lsms}" =~ "apparmor" ]] && lsms+=( "apparmor" )
			[[ "${ot_kernel_lsms}" =~ "bpf" ]] && lsms+=( "bpf" )
		elif [[ "${ot_kernel_lsms}" =~ "smack" ]] ; then
			lsms+=( "smack" )
			[[ "${ot_kernel_lsms}" =~ "selinux" ]] && lsms+=( "selinux" )
			[[ "${ot_kernel_lsms}" =~ "tomoyo" ]] && lsms+=( "tomoyo" )
			[[ "${ot_kernel_lsms}" =~ "apparmor" ]] && lsms+=( "apparmor" )
			[[ "${ot_kernel_lsms}" =~ "bpf" ]] && lsms+=( "bpf" )
		elif [[ "${ot_kernel_lsms}" =~ "tomoyo" ]] ; then
			lsms+=( "tomoyo" )
			[[ "${ot_kernel_lsms}" =~ "bpf" ]] && lsms+=( "bpf" )
		elif [[ "${ot_kernel_lsms}" =~ "apparmor" ]] ; then
			lsms+=( "apparmor" )
			[[ "${ot_kernel_lsms}" =~ "selinux" ]] && lsms+=( "selinux" )
			[[ "${ot_kernel_lsms}" =~ "smack" ]] && lsms+=( "smack" )
			[[ "${ot_kernel_lsms}" =~ "tomoyo" ]] && lsms+=( "tomoyo" )
			[[ "${ot_kernel_lsms}" =~ "bpf" ]] && lsms+=( "bpf" )
		elif [[ "${ot_kernel_lsms}" =~ "bpf" ]] ; then
			lsms+=( "bpf" )
		fi

		local arg
		if [[ "${OT_KERNEL_USE_LSM_UPSTREAM_ORDER}" == "1" ]] ; then
			arg=$(echo "${lsms[@]}" | tr " " ",")
			ot-kernel_set_configopt "CONFIG_LSM" "\"${arg}\""
		else
			arg="${ot_kernel_lsms}"
			ot-kernel_set_configopt "CONFIG_LSM" "\"${arg}\""
		fi
einfo "LSMs:  ${arg}"
	fi
}

# @FUNCTION: ban_dma_attack_use
# @DESCRIPTION:
# Warn of the use of kernel options that may used for DMA attacks.
ban_dma_attack_use() {
	local u="${1}"
	local kopt="${2}"
	[[ -n "${OT_KERNEL_DMA_ATTACK_MITIGATIONS}" ]] \
		&& (( ${OT_KERNEL_DMA_ATTACK_MITIGATIONS} == 0 )) \
		&& return
eerror
eerror "The ${kopt} kernel option may be used as a possible prerequisite for"
eerror "DMA side-channel attacks."
eerror
eerror "Set OT_KERNEL_DMA_ATTACK_MITIGATIONS=0 to continue or disable the"
eerror "${u} USE flag."
eerror
	die
}

# @FUNCTION: ot-kernel_show_llvm_requirement
# @DESCRIPTION:
# Show LLVM toolchain requirements and quit
ot-kernel_show_llvm_requirement() {
	local _llvm_min_slot=${1}
	local _llvm_max_slot=$(ot-kernel_get_llvm_max_slot)
	local msg="${2}"
eerror
eerror "Make sure the following valid slots is installed:"
eerror
eerror "LLVM_MIN_SLOT: ${_llvm_min_slot}"
eerror "LLVM_MAX_SLOT: ${_llvm_max_slot}"
eerror
eerror "Reason:  ${msg}"
eerror
#	die
}


# @FUNCTION: ot-kernel_set_kconfig_lto
# @DESCRIPTION:
# Sets the kernel config for Link Time Optimization (LTO)
ot-kernel_set_kconfig_lto() {
	if in_iuse "lto" && ot-kernel_use "lto" ; then
		if (( ${llvm_slot} < 11 )) ; then
			if [[ ! -e "/usr/lib/llvm/${slot}/bin/clang" ]] ; then
				ot-kernel_show_llvm_requirement 11 "Missing clang"
			fi
			ot-kernel_show_llvm_requirement 11 "LTO requires clang:\${SLOT} == llvm:\${SLOT} and \${SLOT} >= 11"
		fi
einfo "Enabling LTO"
		ot-kernel_y_configopt "CONFIG_ARCH_SUPPORTS_LTO_CLANG"
		ot-kernel_y_configopt "CONFIG_ARCH_SUPPORTS_LTO_CLANG_THIN"
		ot-kernel_unset_configopt "CONFIG_FTRACE_MCOUNT_USE_RECORDMCOUNT"
		ot-kernel_unset_configopt "CONFIG_GCOV_KERNEL"
		ot-kernel_y_configopt "CONFIG_HAS_LTO_CLANG"
		ban_dma_attack_use "lto" "CONFIG_KALLSYMS"
		ot-kernel_y_configopt "CONFIG_KALLSYMS"

	if grep -q -E -e "^CONFIG_DEBUG_INFO=y" "${path_config}" ; then
ewarn "LTO is mutually exclusive with debug."
	fi

	# DEBUG_INFO xor KASAN
		ot-kernel_unset_configopt "CONFIG_DEBUG_INFO"
#		ot-kernel_unset_configopt "CONFIG_KASAN"
#		ot-kernel_unset_configopt "CONFIG_KASAN_HW_TAGS"

		ot-kernel_y_configopt "CONFIG_LTO"
		ot-kernel_y_configopt "CONFIG_LTO_CLANG"
		ot-kernel_unset_configopt "CONFIG_LTO_CLANG_FULL"
		ot-kernel_y_configopt "CONFIG_LTO_CLANG_THIN"
		ot-kernel_unset_configopt "CONFIG_LTO_NONE"
	else
einfo "Disabling LTO"
		ot-kernel_unset_configopt "CONFIG_HAS_LTO_CLANG"
		ot-kernel_unset_configopt "CONFIG_LTO"
		ot-kernel_unset_configopt "CONFIG_LTO_CLANG_FULL"
		ot-kernel_unset_configopt "CONFIG_LTO_CLANG_THIN"
		ot-kernel_y_configopt "CONFIG_LTO_NONE"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_memory_protection
# @DESCRIPTION:
# Sets the memory protection for mitigation against cold boot attacks
# or for required access to DRM (premium content).
ot-kernel_set_kconfig_memory_protection() {
	if [[ "${arch}" == "x86_64" ]] ; then
		local has_sgx=0
		if [[ "${OT_KERNEL_SGX:-auto}" == "auto" ]] ; then
			if !  tc-is-cross-compiler  \
			   && grep -q -e " sgx " "/proc/cpuinfo" ; then
				has_sgx=1
			fi
		fi
		if [[ "${OT_KERNEL_SGX}" == "1" || "${has_sgx}" == "1" ]] ; then
einfo "Enabling SGX"
			ot-kernel_y_configopt "CONFIG_X86_SGX"
		else
einfo "Disabling SGX"
			ot-kernel_unset_configopt "CONFIG_X86_SGX"
		fi
		ot-kernel_unset_configopt "CONFIG_AMD_MEM_ENCRYPT_ACTIVE_BY_DEFAULT"
		local has_sme=0
		if [[ "${OT_KERNEL_SME:-auto}" == "auto" ]] ; then
			if !  tc-is-cross-compiler  \
			   && grep -q -e " sme " "/proc/cpuinfo" ; then
				has_sme=1
			fi
		fi
		if [[ "${OT_KERNEL_SME}" == "1" || "${has_sme}" == "1" ]] ; then
einfo "Allowing SME"
			ot-kernel_y_configopt "CONFIG_AMD_MEM_ENCRYPT"
			if [[ "${OT_KERNEL_SME_DEFAULT_ON}" == "1" ]] ; then
				ot-kernel_set_kconfig_kernel_cmdline "mem_encrypt=on"
				ot-kernel_y_configopt "CONFIG_CMDLINE_OVERRIDE" # Disallow changing
			else
ewarn "Set OT_KERNEL_SME_DEFAULT_ON=1 when testing is successful."
			fi
		else
einfo "Disabling SME"
			ot-kernel_unset_configopt "CONFIG_AMD_MEM_ENCRYPT"
		fi
		local has_pku=0
		if [[ "${OT_KERNEL_PKU:-auto}" == "auto" ]] ; then
			if ! tc-is-cross-compiler \
			   && grep -q -e " pku " "/proc/cpuinfo" ; then
				has_pku=1
			fi
		fi
		if [[ "${OT_KERNEL_PKU}" == "1" || "${has_pku}" == "1" ]] ; then
einfo "Enabling PKU"
			ot-kernel_y_configopt "CONFIG_X86_INTEL_MEMORY_PROTECTION_KEYS"
		else
einfo "Disabling PKU"
			ot-kernel_unset_configopt "CONFIG_X86_INTEL_MEMORY_PROTECTION_KEYS"
		fi
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_memstick
# @DESCRIPTION:
# Add mem stick support
ot-kernel_set_kconfig_memstick() {
	[[ "${MEMSTICK:-0}" == "1" ]] || return
einfo "Adding Memory Stick support"
	local hosts=(
		$(grep -r "config " drivers/memstick/host/Kconfig \
			| cut -f 2 -d " ")
	)
	local x
	ot-kernel_set_configopt "CONFIG_MEMSTICK" "m"
	ot-kernel_y_configopt "CONFIG_BLOCK"
	ot-kernel_y_configopt "CONFIG_MS_BLOCK"
	ot-kernel_y_configopt "CONFIG_MSPRO_BLOCK"
	for x in ${hosts[@]} ; do
		ot-kernel_set_configopt "CONFIG_${x}" "m"
	done
	ot-kernel_unset_configopt "CONFIG_MEMSTICK_UNSAFE_RESUME"

	# Depends
	ot-kernel_y_configopt "CONFIG_PCI"
}

# @FUNCTION: ot-kernel_set_kconfig_mmc_sd_sdio
# @DESCRIPTION:
# Add support for MMC/SD/SDIO support
ot-kernel_set_kconfig_mmc_sd_sdio() {
	[[ "${MEMCARD_MMC:-0}" == "1" || "${MEMCARD_SD:-0}" == "1" || "${MEMCARD_SDIO:-0}" == "1" ]] || return
	if [[ "${MEMCARD_MMC}" == "1" ]] ; then
einfo "Adding MMC support"
	fi
	if [[ "${MEMCARD_SD}" == "1" ]] ; then
einfo "Adding SD support"
	fi
	if [[ "${MEMCARD_SDIO}" == "1" ]] ; then
einfo "Adding SDIO support"
	fi
	local hosts=(
		$(grep -r "config " drivers/mmc/host/Kconfig \
			| cut -f 2 -d " ")
	)
	local x
	ot-kernel_set_configopt "CONFIG_MMC" "m"
	for x in ${hosts[@]} ; do
		ot-kernel_set_configopt "CONFIG_${x}" "m"
	done

	# Depends
	local deps=(
		$(grep -r -e "depends on"  drivers/mmc/host/Kconfig \
			| sed -e "s|depends on|;|g" \
			| cut -f 2 -d " " \
			| sort \
			| uniq \
			| sed -e "s#[\(\|\)]##g")
	)
	local skippable=(
		ARCH_
		ARC
		ARM
		ARM64
		PPC
		MIPS
	)
	for x in ${deps[@]} ; do
		local skip=0
		for y in ${skippable[@]} ; do
			[[ "${x}" == "${y}" ]] && skip=1
			[[ "${x}" == "ARCH_" ]] && skip=1
		done
		(( ${skip} )) && continue
		ot-kernel_y_configopt "CONFIG_${x}"
	done
}

# @FUNCTION: ot-kernel_set_kconfig_module_signing
# @DESCRIPTION:
# Sets the kernel config for signed kernel modules
ot-kernel_set_kconfig_module_signing() {
	grep -q -e "^CONFIG_MODULES=y" "${BUILD_DIR}/.config" || return
	# The default profile does not have module signing default on.

	local sign_modules_raw="${OT_KERNEL_SIGN_MODULES}"
	local sign_modules_lower="${OT_KERNEL_SIGN_MODULES,,}"
	local sign_modules_upper="${OT_KERNEL_SIGN_MODULES^^}"

	local lockdown_lsm=0
	if [[ "${hardening_level}" =~ ("red-team-devlab"|"red-team-prey") ]] ; then
einfo "Detected ${hardening_level} forcing disabling signed modules"
		sign_modules=0
		lockdown_lsm=0
	elif [[ "${OT_KERNEL_LSMS}" =~ "lockdown" || "${work_profile}" == "dss" ]] ; then
einfo "Detected lockdown LSM, forcing auto signed modules"
		lockdown_lsm=1
	fi

	if [[ ( -n "${sign_modules}" && "${sign_modules}" != "0" ) || "${lockdown_lsm}" == "1" ]] ; then
	# Validate quantum resistant secure options
		if [[ "${sign_modules_lower}" =~ ("sha384"|"sha512"|"sha3_256"|"sha3_384"|"sha3_512") ]] ; then
			:
		else
			OT_KERNEL_SIGN_MODULES="sha512" # Upstream default
			sign_modules_raw="${OT_KERNEL_SIGN_MODULES}"
			sign_modules_lower="${OT_KERNEL_SIGN_MODULES,,}"
			sign_modules_upper="${OT_KERNEL_SIGN_MODULES^^}"
		fi

einfo "Changing config to auto-signed modules with ${sign_modules_upper}"
		ot-kernel_y_configopt "CONFIG_MODULE_SIG_FORMAT"
		ot-kernel_y_configopt "CONFIG_MODULE_SIG"
		ot-kernel_y_configopt "CONFIG_MODULE_SIG_ALL"
		ot-kernel_y_configopt "CONFIG_MODULE_SIG_FORCE"
		local alg
		local sign_algs=(
			"SHA1"
			"SHA224"
			"SHA256"
			"SHA384"
			"SHA512"
			"SHA3_256"
			"SHA3_384"
			"SHA3_512"
		)
		for alg in ${sign_algs[@]} ; do
			# Reset
			ot-kernel_n_configopt "CONFIG_MODULE_SIG_${alg}"
			#ot-kernel_n_configopt "CONFIG_CRYPTO_${alg}" # Disabled because it can interfere with other modules.
		done
		ot-kernel_y_configopt "CONFIG_MODULE_SIG_${sign_modules_upper}"
		ot-kernel_y_configopt "CONFIG_CRYPTO_${sign_modules_upper}"
		ot-kernel_set_configopt "CONFIG_MODULE_SIG_HASH" "\"${sign_modules_lower}\""
		SIGNED_MODULE_EXTRAVERSIONS+=( "${extraversion}" )

		local orig="${BUILD_DIR}/.config"
		ot-kernel_fix_config_for_boot		# Force m -> y for the stupid config verifier for dm-crypt.  Prevent lockout.
		ot-kernel_convert_tristate_fix		# Part 2 of fixes.
	elif [[ "${sign_modules}" == "0" ]] ; then
einfo "Disabling auto-signed modules"
		ot-kernel_unset_configopt "CONFIG_MODULE_SIG_FORMAT"
		ot-kernel_unset_configopt "CONFIG_MODULE_SIG"
		ot-kernel_unset_configopt "CONFIG_MODULE_SIG_ALL"
		ot-kernel_unset_configopt "CONFIG_MODULE_SIG_FORCE"
	elif [[ "${sign_modules_lower}" == "manual" ]] ; then
einfo "Using the manual setting for auto-signed modules"
	else
einfo "Using the manual setting for auto-signed modules"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_module_support
# @DESCRIPTION:
# Sets module support
ot-kernel_set_kconfig_module_support() {
	if [[ -z "${OT_KERNEL_MODULES_SUPPORT}" ]] ; then
einfo "Using manual settings for modules support"
	elif [[ "${OT_KERNEL_MODULES_SUPPORT}" =~ ("y"|"1") ]] \
		&& grep -q -e "^.*=m" "${BUILD_DIR}/.config" ; then
einfo "Modules support enabled"
		ot-kernel_y_configopt "CONFIG_MODULES"
	else
einfo "Modules support disabled"
		ot-kernel_unset_configopt "CONFIG_MODULES"
		ot-kernel_unset_configopt "CONFIG_MODULE_FORCE_LOAD"
		ot-kernel_unset_configopt "CONFIG_MODULE_UNLOAD"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_multigen_lru
# @DESCRIPTION:
# Sets the kernel config for Multi-Gen LRU
ot-kernel_set_kconfig_multigen_lru() {
	if ( in_iuse "multigen_lru" && ot-kernel_use "multigen_lru" ) \
		|| ( in_iuse "zen-multigen_lru" && ot-kernel_use "zen-multigen_lru" ) ; then
einfo "Changed .config to use Multi-Gen LRU"
		ot-kernel_y_configopt "CONFIG_LRU_GEN"
		ot-kernel_y_configopt "CONFIG_LRU_GEN_ENABLED"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_oflag
# @DESCRIPTION:
# Sets the kernel config for the compiler flag based on CFLAGS.
#
# Precondition:
# Place after ot-kernel_set_kconfig_work_profile
ot-kernel_set_kconfig_oflag() {
	# Normalize
	local O_last=$(echo "${CFLAGS}" \
		| grep -o -E -e "-O(0|g|1|z|s|2|3|4|fast)" \
		| tr " " "\n" \
		| tail -n 1)
	replace-flags '-O*' "${O_last}"

	if [[ "${work_profile}" == "dss" ]] ; then
		replace-flags '-O*' "-O2"
	elif [[ "${work_profile}" == "gaming-tournament" ]] ; then
		replace-flags '-O*' "-O3"
	elif [[ "${work_profile}" == "pro-gaming" ]] ; then
		replace-flags '-O*' "-O3"
	fi

	if [[ \
		   "${OT_KERNEL_MAX_UPTIME}" == "1" \
		|| "${_OT_KERNEL_FORCE_STABILITY}" == "1" \
	]] ; then
	# Prevent crashes from bad code generation.
		replace-flags '-O*' '-O2'
	fi

	ot-kernel_unset_configopt "CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE"
	ot-kernel_unset_configopt "CONFIG_CC_OPTIMIZE_FOR_SIZE"
	ot-kernel_unset_configopt "CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE_O3"
	local key="str_${KV_MAJOR_MINOR//./_}_${extraversion}"
	if [[ "${CFLAGS}" =~ "Ofast" && -n "${_OT_KERNEL_O3_PROVIDER[${key}]}" ]] ; then
ewarn "Downgrading to -Ofast -> -O3"
einfo "Setting .config with -O3 from CFLAGS"
		replace-flags '-O*' '-O3'
		ot-kernel_y_configopt "CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE_O3"
	elif [[ "${CFLAGS}" =~ "O4" && -n "${_OT_KERNEL_O3_PROVIDER[${key}]}" ]] ; then
ewarn "Downgrading to -O4 -> -O3"
einfo "Setting .config with -O3 from CFLAGS"
		replace-flags '-O*' '-O3'
		ot-kernel_y_configopt "CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE_O3"
	elif [[ "${CFLAGS}" =~ "O3" && -n "${_OT_KERNEL_O3_PROVIDER[${key}]}" ]] ; then
einfo "Setting .config with -O3 from CFLAGS"
		ot-kernel_y_configopt "CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE_O3"
	elif [[ "${CFLAGS}" =~ "O2" ]] ; then
einfo "Setting .config with -O2 from CFLAGS"
		ot-kernel_y_configopt "CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE"
	elif [[ "${CFLAGS}" =~ "Oz" ]] ; then
ewarn "Changing to -Oz -> -Os"
einfo "Setting .config with -Os from CFLAGS"
		replace-flags '-O*' '-Os'
		ot-kernel_y_configopt "CONFIG_CC_OPTIMIZE_FOR_SIZE"
	elif [[ "${CFLAGS}" =~ "Os" ]] ; then
einfo "Setting .config with -Os from CFLAGS"
		ot-kernel_y_configopt "CONFIG_CC_OPTIMIZE_FOR_SIZE"
	elif [[ "${CFLAGS}" =~ "Ofast" && -z "${_OT_KERNEL_O3_PROVIDER[${key}]}" ]] ; then
ewarn
ewarn "-O3 requires at least one of the following:"
ewarn
ewarn "1. zen-sauce in both OT_KERNEL_USE and USE."
ewarn "2. clear in both OT_KERNEL_USE and USE"
ewarn
ewarn "Downgrading to -Ofast -> -O2"
einfo "Setting .config with -O2 from CFLAGS"
		replace-flags '-O*' '-O2'
		ot-kernel_y_configopt "CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE"
	elif [[ "${CFLAGS}" =~ "O4" && -z "${_OT_KERNEL_O3_PROVIDER[${key}]}" ]] ; then
ewarn
ewarn "-O3 requires at least one of the following:"
ewarn
ewarn "1. zen-sauce in both OT_KERNEL_USE and USE."
ewarn "2. clear in both OT_KERNEL_USE and USE"
ewarn
ewarn "Downgrading to -O4 -> -O2"
einfo "Setting .config with -O2 from CFLAGS"
		replace-flags '-O*' '-O2'
		ot-kernel_y_configopt "CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE"
	elif [[ "${CFLAGS}" =~ "O3" && -z "${_OT_KERNEL_O3_PROVIDER[${key}]}" ]] ; then
ewarn
ewarn "-O3 requires at least one of the following:"
ewarn
ewarn "1. zen-sauce in both OT_KERNEL_USE and USE."
ewarn "2. clear in both OT_KERNEL_USE and USE"
ewarn
ewarn "Downgrading to -O3 -> -O2"
einfo "Setting .config with -O2 from CFLAGS"
		replace-flags '-O*' '-O2'
		ot-kernel_y_configopt "CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE"
	else
einfo "Setting .config with -O2 from CFLAGS"
		replace-flags '-O*' '-O2'
		ot-kernel_y_configopt "CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_page_size
# @DESCRIPTION:
# Controls the page size.  This setting has security and performance
# implications.
# High values - lowered security, less page faults, more energy savings
# Low values - higher security, more overhead, more energy waste
ot-kernel_set_kconfig_page_size() {
	local page_size
	if [[ -n "${1}" ]] ; then
		page_size="${1}"
	else
		page_size="${OT_KERNEL_PAGE_SIZE:-custom}"
	fi
	if [[ "${page_size}" == "custom" || "${page_size}" =~ "disable" ]] ; then
		return
	fi
	if [[ "${arch}" == "alpha" ]] ; then
einfo "Page size:  8 KB"
	fi
	if [[ "${arch}" == "arm" ]] ; then
einfo "Page size:  4 KB"
	fi
	if [[ "${arch}" == "arm64" ]] ; then
		if [[ \
			   "${page_size}" == "4" \
			|| "${page_size}" == "compact" \
			|| "${page_size}" == "default" \
			|| "${page_size}" == "min" \
			|| "${page_size}" == "pgsql" \
			|| "${page_size}" == "security" \
		]] ; then
einfo "Page size:  4 KB"
			ot-kernel_y_configopt "CONFIG_ARM64_4K_PAGES"
			ot-kernel_unset_configopt "CONFIG_ARM64_16K_PAGES"
			ot-kernel_unset_configopt "CONFIG_ARM64_64K_PAGES"
		elif [[ \
			   "${page_size}" == "16" \
			|| "${page_size}" == "sql" \
		]] ; then
einfo "Page size:  16 KB"
			ot-kernel_unset_configopt "CONFIG_ARM64_4K_PAGES"
			ot-kernel_y_configopt "CONFIG_ARM64_16K_PAGES"
			ot-kernel_uset_configopt "CONFIG_ARM64_64K_PAGES"
		elif [[ \
			   "${page_size}" == "64" \
			|| "${page_size}" == "big-data" \
			|| "${page_size}" == "max" \
			|| "${page_size}" == "low-power" \
		]] ; then
einfo "Page size:  64 KB"
			ot-kernel_unset_configopt "CONFIG_ARM64_4K_PAGES"
			ot-kernel_unset_configopt "CONFIG_ARM64_16K_PAGES"
			ot-kernel_y_configopt "CONFIG_ARM64_64K_PAGES"
		else
eerror
eerror "Incorrect value for OT_KERNEL_PAGE_SIZE."
eerror
eerror "Actual:  ${OT_KERNEL_PAGE_SIZE}"
eerror "Expected:  default, min, max, big-data, security, low-power, 4, 16, 64"
eerror
			die
		fi
	fi
	if [[ "${arch}" == "loongarch" ]] ; then
		if [[ \
			   "${page_size}" == "4" \
			|| "${page_size}" == "compact" \
			|| "${page_size}" == "min" \
			|| "${page_size}" == "pgsql" \
			|| "${page_size}" == "security" \
		]] ; then
einfo "Page size:  4 KB"
			ot-kernel_unset_configopt "CONFIG_4KB_3LEVEL"
			ot-kernel_unset_configopt "CONFIG_4KB_4LEVEL"
			ot-kernel_unset_configopt "CONFIG_16KB_2LEVEL"
			ot-kernel_unset_configopt "CONFIG_16KB_3LEVEL"
			ot-kernel_unset_configopt "CONFIG_64KB_2LEVEL"
			ot-kernel_unset_configopt "CONFIG_64KB_3LEVEL"

			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_4KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_16KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_64KB"
			ot-kernel_unset_configopt "CONFIG_PGTABLE_2LEVEL"
			ot-kernel_unset_configopt "CONFIG_PGTABLE_3LEVEL"
			ot-kernel_unset_configopt "CONFIG_PGTABLE_4LEVEL"

			if grep -q -E -e "^CONFIG_64BIT=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_4KB_3LEVEL"
				ot-kernel_y_configopt "CONFIG_PAGE_SIZE_4KB"
				ot-kernel_y_configopt "CONFIG_PGTABLE_3LEVEL"
			else
				ot-kernel_y_configopt "CONFIG_4KB_4LEVEL"
				ot-kernel_y_configopt "CONFIG_PAGE_SIZE_4KB"
				ot-kernel_y_configopt "CONFIG_PGTABLE_4LEVEL"
			fi
		elif [[ \
			   "${page_size}" == "16" \
			|| "${page_size}" == "default" \
			|| "${page_size}" == "sql" \
		]] ; then
einfo "Page size:  16 KB"
			ot-kernel_unset_configopt "CONFIG_4KB_3LEVEL"
			ot-kernel_unset_configopt "CONFIG_4KB_4LEVEL"
			ot-kernel_unset_configopt "CONFIG_16KB_2LEVEL"
			ot-kernel_unset_configopt "CONFIG_16KB_3LEVEL"
			ot-kernel_unset_configopt "CONFIG_64KB_2LEVEL"
			ot-kernel_unset_configopt "CONFIG_64KB_3LEVEL"

			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_4KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_16KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_64KB"
			ot-kernel_unset_configopt "CONFIG_PGTABLE_2LEVEL"
			ot-kernel_unset_configopt "CONFIG_PGTABLE_3LEVEL"
			ot-kernel_unset_configopt "CONFIG_PGTABLE_4LEVEL"

			if grep -q -E -e "^CONFIG_64BIT=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_16KB_3LEVEL"
				ot-kernel_y_configopt "CONFIG_PAGE_SIZE_16KB"
				ot-kernel_y_configopt "CONFIG_PGTABLE_3LEVEL"
			else
				ot-kernel_y_configopt "CONFIG_16KB_2LEVEL"
				ot-kernel_y_configopt "CONFIG_PAGE_SIZE_16KB"
				ot-kernel_y_configopt "CONFIG_PGTABLE_2LEVEL"
			fi
		elif [[ \
			   "${page_size}" == "64" \
			|| "${page_size}" == "big-data" \
			|| "${page_size}" == "low-power" \
			|| "${page_size}" == "max" \
		]] ; then
einfo "Page size:  64 KB"
			ot-kernel_unset_configopt "CONFIG_4KB_3LEVEL"
			ot-kernel_unset_configopt "CONFIG_4KB_4LEVEL"
			ot-kernel_unset_configopt "CONFIG_16KB_2LEVEL"
			ot-kernel_unset_configopt "CONFIG_16KB_3LEVEL"
			ot-kernel_unset_configopt "CONFIG_64KB_2LEVEL"
			ot-kernel_unset_configopt "CONFIG_64KB_3LEVEL"

			ot-kernel_unser_configopt "CONFIG_PAGE_SIZE_4KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_16KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_64KB"
			ot-kernel_unset_configopt "CONFIG_PGTABLE_2LEVEL"
			ot-kernel_unset_configopt "CONFIG_PGTABLE_3LEVEL"
			ot-kernel_unset_configopt "CONFIG_PGTABLE_4LEVEL"

			if grep -q -E -e "^CONFIG_64BIT=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_64KB_2LEVEL"
				ot-kernel_y_configopt "CONFIG_PAGE_SIZE_64KB"
				ot-kernel_y_configopt "CONFIG_PGTABLE_2LEVEL"
			else
				ot-kernel_y_configopt "CONFIG_64KB_3LEVEL"
				ot-kernel_y_configopt "CONFIG_PAGE_SIZE_64KB"
				ot-kernel_y_configopt "CONFIG_PGTABLE_3LEVEL"
			fi
		else
eerror
eerror "Incorrect value for OT_KERNEL_PAGE_SIZE."
eerror
eerror "Actual:  ${OT_KERNEL_PAGE_SIZE}"
eerror "Expected:  default, min, max, big-data, security, low-power, 4, 16, 64"
eerror
			die
		fi
	fi
	if [[ "${arch}" == "m68k" ]] ; then
		if grep -q -E -e "^CONFIG_SUN3=y" "${path_config}" \
		|| grep -q -E -e "^CONFIG_COLDFIRE=y" "${path_config}" ; then
einfo "Page size:  8 KB"
		else
einfo "Page size:  4 KB"
		fi
	fi
	if [[ "${arch}" == "parisc" || "${arch}" == "parisc64" ]] ; then
		# hppa
		if [[ \
			   "${page_size}" == "4" \
			|| "${page_size}" == "compact" \
			|| "${page_size}" == "default" \
			|| "${page_size}" == "min" \
			|| "${page_size}" == "pgsql" \
			|| "${page_size}" == "security" \
		]] ; then
einfo "Page size:  4 KB"
			ot-kernel_y_configopt "CONFIG_PARISC_PAGE_SIZE_4KB"
			ot-kernel_unset_configopt "CONFIG_PARISC_PAGE_SIZE_16KB"
			ot-kernel_unset_configopt "CONFIG_PARISC_PAGE_SIZE_64KB"
		elif [[ \
			   "${page_size}" == "16" \
			|| "${page_size}" == "sql" \
		]] ; then
			if grep -q -E -e "^CONFIG_PA8X00=y" "${path_config}" ; then
ewarn "Page size:  16 KB.  Marked broken upstream."
				ot-kernel_unset_configopt "CONFIG_PARISC_PAGE_SIZE_4KB"
				ot-kernel_y_configopt "CONFIG_PARISC_PAGE_SIZE_16KB"
				ot-kernel_unset_configopt "CONFIG_PARISC_PAGE_SIZE_64KB"
				ot-kernel_y_configopt "CONFIG_BROKEN"
			fi
		elif [[ \
			   "${page_size}" == "64" \
			|| "${page_size}" == "big-data" \
			|| "${page_size}" == "low-power" \
			|| "${page_size}" == "max" \
		]] ; then
			if grep -q -E -e "^CONFIG_PA8X00=y" "${path_config}" ; then
ewarn "Page size:  64 KB.  Marked broken upstream."
				ot-kernel_unset_configopt "CONFIG_PARISC_PAGE_SIZE_4KB"
				ot-kernel_unset_configopt "CONFIG_PARISC_PAGE_SIZE_16KB"
				ot-kernel_y_configopt "CONFIG_PARISC_PAGE_SIZE_64KB"
				ot-kernel_y_configopt "CONFIG_BROKEN"
			fi
		else
eerror
eerror "Incorrect value for OT_KERNEL_PAGE_SIZE."
eerror
eerror "Actual:  ${OT_KERNEL_PAGE_SIZE}"
eerror "Expected:  default, min, max, big-data, security, low-power, 4, 16, 64"
eerror
			die
		fi
	fi
	if [[ "${arch}" == "powerpc" ]] ; then
		if [[ \
			   "${page_size}" == "4" \
			|| "${page_size}" == "compact" \
			|| "${page_size}" == "min" \
			|| "${page_size}" == "pgsql" \
			|| "${page_size}" == "security" \
		]] ; then
einfo "Page size:  4 KB"
			ot-kernel_y_configopt "CONFIG_PPC_4K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_16K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_64K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_256K_PAGES"
		elif [[ \
			   "${page_size}" == "16" \
			|| "${page_size}" == "sql" \
		]] ; then
einfo "Page size:  16 KB"
			ot-kernel_unset_configopt "CONFIG_PPC_4K_PAGES"
			ot-kernel_y_configopt "CONFIG_PPC_16K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_64K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_256K_PAGES"
			if grep -q -E -e "^CONFIG_44x=y" "${path_config}" \
			|| grep -q -E -e "^CONFIG_PPC_8xx=y" "${path_config}" ; then
				:
			else
eerror
eerror "16 KB pages not supported and it requires CONFIG_44x=y or"
eerror "CONFIG_PPC_8xx=y"
eerror
				die
			fi
		elif [[ \
			   "${page_size}" == "64" \
			|| "${page_size}" == "big-data" \
			|| "${page_size}" == "low-power" \
		]] ; then
einfo "Page size:  64 KB"
			ot-kernel_unset_configopt "CONFIG_PPC_4K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_16K_PAGES"
			ot-kernel_y_configopt "CONFIG_PPC_64K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_256K_PAGES"
			if grep -q -E -e "^CONFIG_44x=y" "${path_config}" \
			|| grep -q -E -e "^CONFIG_PPC_BOOK3S_64=y" "${path_config}" ; then
				:
			else
eerror
eerror "64 KB pages not supported and it requires CONFIG_44x=y or"
eerror "CONFIG_PPC_BOOK3S_64=y"
eerror
				die
			fi
		elif [[ \
			"${page_size}" == "256" \
		]] ; then
ewarn
ewarn "Page size:  256 KB.  This requires a crossdev built binutils with"
ewarn "bfd/elf32-ppc.c modifications for MAXPAGESIZE=0x40000."
ewarn
ewarn "Please use 64 KB instead if the system was built with the distro's"
ewarn "stage3 tarball."
ewarn
			ot-kernel_unset_configopt "CONFIG_PPC_4K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_16K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_64K_PAGES"
			ot-kernel_y_configopt "CONFIG_PPC_256K_PAGES"
			if   grep -q -E -e "^CONFIG_44x=y" "${path_config}" \
			&& ! grep -q -E -e "^CONFIG_PPC_47x=y" "${path_config}" ; then
				:
			else
eerror
eerror "256 KB pages not supported and it requires CONFIG_44x=y and"
eerror "CONFIG_PPC_47x=n"
eerror
				die
			fi
		elif [[ \
			"${page_size}" == "default" \
		]] ; then
			ot-kernel_unset_configopt "CONFIG_PPC_4K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_16K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_64K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_256K_PAGES"

			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_4KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_16KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_64KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_256KB"

			if grep -q -E -e "^CONFIG_PPC_BOOK3S_64=y" "${path_config}" ; then
einfo "Page size:  64 KB"
				ot-kernel_y_configopt "CONFIG_PPC_64K_PAGES"
				ot-kernel_y_configopt "CONFIG_PAGE_SIZE_64KB"
			else
einfo "Page size:  4 KB"
				ot-kernel_y_configopt "CONFIG_PPC_4K_PAGES"
				ot-kernel_y_configopt "CONFIG_PAGE_SIZE_4KB"
			fi
		elif [[ \
			   "${page_size}" == "max" \
		]] ; then
			ot-kernel_unset_configopt "CONFIG_PPC_4K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_16K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_64K_PAGES"
			ot-kernel_unset_configopt "CONFIG_PPC_256K_PAGES"
			if   grep -q -E -e "^CONFIG_44x=y" "${path_config}" \
			&& ! grep -q -E -e "^CONFIG_PPC_47x=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_PPC_256K_PAGES"
ewarn
ewarn "Page size:  256 KB.  This requires a crossdev built binutils with"
ewarn "bfd/elf32-ppc.c modifications for MAXPAGESIZE=0x40000."
ewarn
ewarn "Please use 64 KB instead if the system was built with the distro's"
ewarn "stage3 tarball."
ewarn
			elif grep -q -E -e "^CONFIG_44x=y" "${path_config}" \
			||   grep -q -E -e "^CONFIG_PPC_BOOK3S_64=y" "${path_config}" ; then
				ot-kernel_unset_configopt "CONFIG_PPC_64K_PAGES"
			elif grep -q -E -e "^CONFIG_44x=y" "${path_config}" \
			||   grep -q -E -e "^CONFIG_PPC_8xx=y" "${path_config}" ; then
einfo "Page size:  16 KB"
				ot-kernel_unset_configopt "CONFIG_PPC_16K_PAGES"
			else
einfo "Page size:  4 KB"
				ot-kernel_unset_configopt "CONFIG_PPC_4K_PAGES"
			fi
		else
eerror
eerror "Incorrect value for OT_KERNEL_PAGE_SIZE."
eerror
eerror "Actual:  ${OT_KERNEL_PAGE_SIZE}"
eerror "Expected:  default, min, max, big-data, security, low-power, 4, 16, 64, 256"
eerror
			die
		fi
	fi
	if [[ "${arch}" == "mips" ]] ; then
		if [[ \
			   "${page_size}" == "4" \
			|| "${page_size}" == "compact" \
			|| "${page_size}" == "default" \
			|| "${page_size}" == "min" \
			|| "${page_size}" == "security" \
		]] ; then
einfo "Page size:  4 KB"
			ot-kernel_y_configopt "CONFIG_PAGE_SIZE_4KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_8KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_16KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_32KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_64KB"

			# Conflict
			ot-kernel_unset_configopt "CONFIG_CPU_MIPS32_R5_XPA"
ewarn
ewarn "Disabling CONFIG_CPU_MIPS32_R5_XPA.  This will affect allocation and"
ewarn "indexing."
ewarn

			if grep -q -E -e "^CONFIG_CPU_LOONGSON2=y" "${path_config}" ; then
eerror
eerror "4 KB pages are not suppored with CONFIG_CPU_LOONGSON2=y"
eerror
				die
			fi
			if grep -q -E -e "^CONFIG_CPU_LOONGSON3=y" "${path_config}" ; then
eerror
eerror "4 KB pages are not suppored with CONFIG_CPU_LOONGSON3=y"
eerror
				die
			fi
		elif [[ \
			   "${page_size}" == "8" \
			|| "${page_size}" == "pgsql" \
		]] ; then
einfo "Page size:  8 KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_4KB"
			ot-kernel_y_configopt "CONFIG_PAGE_SIZE_8KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_16KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_32KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_64KB"

			# Conflict
			ot-kernel_unset_configopt "CONFIG_MIPS_VA_BITS_48"

			if ! grep -q -E -e "^CONFIG_CPU_CAVIUM_OCTEON=y" "${path_config}" ; then
eerror
eerror "8 KB pages requires CONFIG_CPU_CAVIUM_OCTEON=y"
eerror
				die
			fi
		elif [[ \
			   "${page_size}" == "16" \
			|| "${page_size}" == "sql" \
		]] ; then
einfo "Page size:  16 KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_4KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_8KB"
			ot-kernel_y_configopt "CONFIG_PAGE_SIZE_16KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_32KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_64KB"

			if grep -q -E -e "^CONFIG_CPU_R3000=y" "${path_config}" ; then
eerror
eerror "16 KB pages is not suppored for CONFIG_CPU_R3000=y"
eerror
				die
			fi
			if grep -q -E -e "^CONFIG_CPU_TX39XX=y" "${path_config}" ; then
eerror
eerror "16 KB pages is not suppored for CONFIG_CPU_TX39XX=y"
eerror
				die
			fi
		elif [[ \
			"${page_size}" == "32" \
		]] ; then
einfo "Page size:  32 KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_4KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_8KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_16KB"
			ot-kernel_y_configopt "CONFIG_PAGE_SIZE_32KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_64KB"

			# Conflict
			ot-kernel_unset_configopt "CONFIG_MIPS_VA_BITS_48"

			if ! grep -q -E -e "^CONFIG_CPU_CAVIUM_OCTEON=y" "${path_config}" ; then
eerror
eerror "8 KB pages requires CONFIG_CPU_CAVIUM_OCTEON=y"
eerror
				die
			fi
		elif [[ \
			   "${page_size}" == "64" \
			|| "${page_size}" == "big-data" \
			|| "${page_size}" == "low-power" \
			|| "${page_size}" == "max" \
		]] ; then
einfo "Page size:  64 KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_4KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_8KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_16KB"
			ot-kernel_unset_configopt "CONFIG_PAGE_SIZE_32KB"
			ot-kernel_y_configopt "CONFIG_PAGE_SIZE_64KB"

			if grep -q -E -e "^CONFIG_CPU_R3000=y" "${path_config}" ; then
eerror
eerror "64 KB pages is not suppored for CONFIG_CPU_R3000=y"
eerror
				die
			fi
			if grep -q -E -e "^CONFIG_CPU_TX39XX=y" "${path_config}" ; then
eerror
eerror "64 KB pages is not suppored for CONFIG_CPU_TX39XX=y"
eerror
				die
			fi
		else
eerror
eerror "Incorrect value for OT_KERNEL_PAGE_SIZE."
eerror
eerror "Actual:  ${OT_KERNEL_PAGE_SIZE}"
eerror "Expected:  default, min, max, big-data, security, low-power, 4, 8, 16, 64"
eerror
			die
		fi
	fi
	if [[ "${arch}" == "riscv" ]] ; then
einfo "Page size:  4 KB"
	fi
	if [[ "${arch}" == "s390" ]] ; then
einfo "Page size:  4 KB"
	fi
	if [[ "${arch}" == "sparc" || "${arch}" == "sparc32" || "${arch}" == "sparc64" ]] ; then
# Based on the compiler
		if tc-cpp-is-true "defined(__sparc__) && defined(__arch64__)" ; then
einfo "Page size:  8 KB" # 64-bit
		else
einfo "Page size:  4 KB" # 32-bit
		fi
	fi
	if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
einfo "Page size:  4 KB"
	fi
	if [[ -n "${AMDGPU_VM_FRAGMENT_SIZE}" ]] ; then
		ot-kernel_unset_pat_kconfig_kernel_cmdline "amdgpu.vm_fragment_size=(-1|4|5|6|7|8|9)"
		if [[ "${AMDGPU_VM_FRAGMENT_SIZE}" == "clear" ]] ; then
einfo "amdgpu.vm_fragment_size:   (autodetect, cleared)"
		elif [[ "${AMDGPU_VM_FRAGMENT_SIZE}" == "-1" ]] ; then
einfo "amdgpu.vm_fragment_size:  -1 (autodetect)"
			ot-kernel_set_kconfig_kernel_cmdline "amdgpu.vm_fragment_size=-1"
		elif [[ "${AMDGPU_VM_FRAGMENT_SIZE}" == "4" ]] ; then
einfo "amdgpu.vm_fragment_size:  4 (64 KB)"
			ot-kernel_set_kconfig_kernel_cmdline "amdgpu.vm_fragment_size=4"
		elif [[ "${AMDGPU_VM_FRAGMENT_SIZE}" == "5" ]] ; then
einfo "amdgpu.vm_fragment_size:  5 (128 KB)"
			ot-kernel_set_kconfig_kernel_cmdline "amdgpu.vm_fragment_size=5"
		elif [[ "${AMDGPU_VM_FRAGMENT_SIZE}" == "6" ]] ; then
einfo "amdgpu.vm_fragment_size:  6 (256 KB)"
			ot-kernel_set_kconfig_kernel_cmdline "amdgpu.vm_fragment_size=6"
		elif [[ "${AMDGPU_VM_FRAGMENT_SIZE}" == "7" ]] ; then
einfo "amdgpu.vm_fragment_size:  7 (512 KB)"
			ot-kernel_set_kconfig_kernel_cmdline "amdgpu.vm_fragment_size=7"
		elif [[ "${AMDGPU_VM_FRAGMENT_SIZE}" == "8" ]] ; then
einfo "amdgpu.vm_fragment_size:  8 (1 MB)"
			ot-kernel_set_kconfig_kernel_cmdline "amdgpu.vm_fragment_size=8"
		elif [[ "${AMDGPU_VM_FRAGMENT_SIZE}" == "9" ]] ; then
einfo "amdgpu.vm_fragment_size:  9 (2 MB)"
			ot-kernel_set_kconfig_kernel_cmdline "amdgpu.vm_fragment_size=9"
		else
einfo "amdgpu.vm_fragment_size:   (autodetect, default)"
		fi
	else
		ot-kernel_unset_pat_kconfig_kernel_cmdline "amdgpu.vm_fragment_size=(-1|4|5|6|7|8|9)"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_pcie_mps
# @DESCRIPTION:
# Sets the kernel config for MPS (Max Payload Size) for performance or stability
ot-kernel_set_kconfig_pcie_mps() {
	grep -q -E -e "^CONFIG_PCI=y" "${path_config}" || return
	if [[ "${OT_KERNEL_PCIE_MPS}" =~ ("p2p-safe"|"hotplug-safe") ]] ; then
		ot-kernel_y_configopt "CONFIG_PCIE_BUS_PEER2PEER"
	elif [[ "${OT_KERNEL_PCIE_MPS}" == "performance" ]] ; then
		ot-kernel_y_configopt "CONFIG_PCIE_BUS_PERFORMANCE"
	elif [[ "${OT_KERNEL_PCIE_MPS}" == "safe" ]] ; then
		ot-kernel_y_configopt "CONFIG_PCIE_BUS_SAFE"
	elif [[ "${OT_KERNEL_PCIE_MPS}" =~ ("default"|"hotplug-optimal") ]] ; then
		ot-kernel_y_configopt "CONFIG_PCIE_BUS_DEFAULT"
	elif [[ "${OT_KERNEL_PCIE_MPS}" == "bios" ]] ; then
		ot-kernel_y_configopt "CONFIG_PCIE_BUS_TUNE_OFF"
	fi
}

# @FUNCTION: _ot-kernel_disable_clang_pgi
# @DESCRIPTION:
# Disable Clang PGO and debugfs.
_ot-kernel_disable_clang_pgi() {
	if [[ "${_OT_KERNEL_NEEDS_DEBUGFS}" == "1" ]] ; then
#
# debugfs is not so easy to disable.
#
# Consumed by:
#
# bpftrace
# ipt-netflow
# opal-utils
# powertop
# qemu
# rasdaemon
# systemtap
# usbview
#
# See also ot-kernel-pkgflags.eclass.
#
ewarn "debugfs disabled failed.  Unfortunately, a package still requires it."
	else
einfo "debugfs disabled success"
		ot-kernel_unset_configopt "CONFIG_DEBUG_FS"
	fi

	ot-kernel_unset_configopt "CONFIG_PGO_CLANG"
}

# @FUNCTION: ot-kernel_set_kconfig_clang
# @DESCRIPTION:
# Sets the kernel config for Profile Guided Optimizations (PGO) for the configure phase.
_ot-kernel_set_kconfig_pgo_clang() {
	[[ "${CLANG_PGO_SUPPORTED}" == "1" ]] || return
	local pgo_compiler_fingerprint_file="${WORKDIR}/pgodata/${extraversion}-${arch}/llvm/compiler_fingerprint"
	local pgo_phase_statefile="${WORKDIR}/pgodata/${extraversion}-${arch}/llvm/pgophase"
	local profraw_dpath="${WORKDIR}/pgodata/${extraversion}-${arch}/llvm/vmlinux.profraw"
	local profdata_dpath="${WORKDIR}/pgodata/${extraversion}-${arch}/llvm/vmlinux.profdata"
	if in_iuse "clang" && ot-kernel_use "clang" && ot-kernel_use "pgo" ; then
		(( ${llvm_slot} < 13 )) && die "PGO requires LLVM >= 13"
		local clang_pv=$("clang-${llvm_slot}" --version \
			| head -n 1 \
			| cut -f 3 -d " ")
		local clang_pv_major=$(echo "${clang_pv}" \
			| cut -f 1 -d ".")
		#ot-kernel_y_configopt "CONFIG_PGO_CLANG_LLVM_SELECT"
		ot-kernel_n_configopt "CONFIG_PROFRAW_V8" # Reset
		ot-kernel_n_configopt "CONFIG_PROFRAW_V7_LLVM14"
		ot-kernel_n_configopt "CONFIG_PROFRAW_V7_LLVM13"
		ot-kernel_n_configopt "CONFIG_PROFRAW_V6"
		ot-kernel_n_configopt "CONFIG_PROFRAW_V5"
		# See grep -r -e "INSTR_PROF_RAW_VERSION" "/usr/lib/llvm/${llvm_slot}/include/llvm/ProfileData/InstrProfData.inc"
		if (( ${llvm_slot} == 19 && ${clang_pv_major} == 19 )) ; then
einfo "Using profraw v9 for LLVM 19"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V9"
		elif (( ${llvm_slot} == 18 && ${clang_pv_major} == 18 )) ; then
einfo "Using profraw v9 for LLVM 18"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V9"
		elif (( ${llvm_slot} == 17 && ${clang_pv_major} == 17 )) ; then
einfo "Using profraw v8 for == LLVM 17"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V8"
		elif (( ${llvm_slot} == 16 && ${clang_pv_major} == 16 )) ; then
einfo "Using profraw v8 for == LLVM 16"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V8"
		elif (( ${llvm_slot} == 15 && ${clang_pv_major} == 15 )) ; then
einfo "Using profraw v8 for == LLVM 15"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V8"
		elif (( ${llvm_slot} == 14 && ${clang_pv_major} == 14 )) && ot-kernel_has_version "~llvm-core/clang-14.0.6" ; then
einfo "Using profraw v8 for LLVM 14"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V8"
		elif (( ${llvm_slot} == 14 && ${clang_pv_major} == 14 )) && ot-kernel_has_version "~llvm-core/clang-14.0.5" ; then
einfo "Using profraw v8 for LLVM 14"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V8"
		elif (( ${llvm_slot} == 14 && ${clang_pv_major} == 14 )) && ot-kernel_has_version "~llvm-core/clang-14.0.4" ; then
einfo "Using profraw v8 for LLVM 14"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V8"
		elif (( ${llvm_slot} == 14 && ${clang_pv_major} == 14 )) && ot-kernel_has_version "~llvm-core/clang-14.0.3" ; then
einfo "Using profraw v8 for LLVM 14"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V8"
		elif (( ${llvm_slot} == 14 && ${clang_pv_major} == 14 )) && ot-kernel_has_version "~llvm-core/clang-14.0.2" ; then
einfo "Using profraw v8 for LLVM 14"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V8"
		elif (( ${llvm_slot} == 14 && ${clang_pv_major} == 14 )) && ot-kernel_has_version "~llvm-core/clang-14.0.1" ; then
einfo "Using profraw v8 for LLVM 14"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V8"
		elif (( ${llvm_slot} == 14 && ${clang_pv_major} == 14 )) && ot-kernel_has_version "~llvm-core/clang-14.0.0" ; then
einfo "Using profraw v8 for LLVM 14"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V8"
		elif (( ${llvm_slot} == 13 && ${clang_pv_major} == 13 )) && ot-kernel_has_version "~llvm-core/clang-13.0.1" ; then
einfo "Using profraw v7 for LLVM 13"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V7"
		elif (( ${llvm_slot} == 13 && ${clang_pv_major} == 13 )) && ot-kernel_has_version "~llvm-core/clang-13.0.0" ; then
einfo "Using profraw v7 for LLVM 13"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V7"
		elif (( ${llvm_slot} <= 12 && ${clang_pv_major} == 12 )) && ot-kernel_has_version "~llvm-core/clang-12.0.1" ; then
einfo "Using profraw v5 for LLVM 12"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V5"
		elif (( ${llvm_slot} <= 12 && ${clang_pv_major} == 11 )) && ot-kernel_has_version "~llvm-core/clang-11.1.0" ; then
einfo "Using profraw v5 for LLVM 11"
			ot-kernel_y_configopt "CONFIG_PROFRAW_V5"
		else
eerror
eerror "PGO is not supported for ${clang_pv}.  Ask the ebuild maintainer to"
eerror "update ot-kernel.eclass with the exact version to match the profraw"
eerror "version, or update the patch for a newer profraw format. Currently only"
eerror "profraw versions 5 to 8 are support."
eerror
			die
		fi

		if [[ -n "${FORCE_PGO_PHASE}" ]] ; then
			pgo_phase="${FORCE_PGO_PHASE}"
		elif [[ -e "${pgo_phase_statefile}" ]] ; then
			pgo_phase=$(cat "${pgo_phase_statefile}")
		else
			pgo_phase="${PGO_PHASE_PGI}"
		fi
		# Convert deprecated
		[[ "${pgo_phase}" == "PDI" ]] && pgo_phase="PGI"
		[[ "${pgo_phase}" == "PDT" ]] && pgo_phase="PGT"
		[[ "${pgo_phase}" == "PDO" ]] && pgo_phase="PGO"
		[[ "${pgo_phase}" == "PD0" ]] && pgo_phase="PG0"

		if [[ -e "${profdata_dpath}" ]] ; then
			local clang_slot=$(clang-major-version)
			local sys_index_ver=$(grep -E \
				-e "INSTR_PROF_INDEX_VERSION [0-9]+" \
				"${ESYSROOT}/usr/lib/llvm/${clang_slot}/include/llvm/ProfileData/InstrProfData.inc" \
				| cut -f 3 -d " ")
			local pgo_slot="${sys_index_ver}" # For stable ABI.
			local triple=$(${CC} -dumpmachine) # For ABI and LIBC consistency.
			local actual="clang;${pgo_slot};${ABI};${triple}"
			local expected=$(cat "${profdata_dpath}")
			if [[ "${actual}" != "${expected}" ]] ; then
einfo "Detected compiler mismatch.  Restarting at PGI."
				pgo_phase="${PGO_PHASE_PGI}" # Restart
			fi
		fi

#
#            R          R          R                       R    = Resume
#	    ___        ___        ___                      S    = Start
#	    | V        | V        | V                     V(p) = Verify it is the same compiler major.minor or PGO profile compatibility of that phase
#	S-> PGI -----> PGT        PGO ------> DONE
#           ^          |            ^         |  ^
#           |          |            | y       |  |
#           |          |            |         |  | R|y
#           |          |----------> v(p) <----|  |
#           |                       | |          |
#           |_______________________| +----------+
#                      n
#
		if [[ "${pgo_phase}" == "${PGO_PHASE_PGI}" ]] ; then
einfo "Forcing PGI flags and config"
			ot-kernel_y_configopt "CONFIG_CC_HAS_NO_PROFILE_FN_ATTR"
			ot-kernel_y_configopt "CONFIG_CC_IS_CLANG"
			ot-kernel_y_configopt "CONFIG_DEBUG_FS"
			ot-kernel_y_configopt "CONFIG_PGO_CLANG"
ewarn
ewarn "The pgo USE flag uses debugfs and is a developer only config option.  It"
ewarn "should be disabled to prevent abuse and a possible prerequisite for"
ewarn "attacks.  It may be disabled in the PGO step if no dependency on this"
ewarn "kernel option."
ewarn

	# For ot_kernel_trainers_memory
			ot-kernel_set_kconfig_dmesg "default"

	# For profile compatibility checks
	# Profile compatibility based on either specific .profraw version or
	# flexible merged .prodata version.
			local clang_slot=$(clang-major-version)
			local sys_index_ver=$(grep -E \
				-e "INSTR_PROF_INDEX_VERSION [0-9]+" \
				"${ESYSROOT}/usr/lib/llvm/${clang_slot}/include/llvm/ProfileData/InstrProfData.inc" \
				| cut -f 3 -d " ")
			local pgo_slot="${sys_index_ver}" # For stable ABI.
			local triple=$(${CC} -dumpmachine) # For ABI and LIBC consistency.
			local fingerprint="clang;${pgo_slot};${ABI};${triple}"
			mkdir -p $(dirname "${pgo_compiler_fingerprint_file}")
			echo "${fingerprint}" > "${pgo_compiler_fingerprint_file}"
		elif [[ "${pgo_phase}" =~ ("${PGO_PHASE_PGO}"|"${PGO_PHASE_PGT}"|"${PGO_PHASE_DONE}") && -e "${profdata_dpath}" ]] ; then
einfo "Forcing PGO flags and config"
			_ot-kernel_disable_clang_pgi
		fi
	fi
}

# @FUNCTION: _ot-kernel_get_build_time
# @DESCRIPTION:
# Gets the build time
_ot-kernel_get_build_time() {
# Same as portageq metadata "/${BROOT}" "installed" "sys-devel/gcc-${raw_pv}" "BUILD_TIME"
	local root="${1}"
	local p="${2}"
	local fn="${3}"
	local f="/${BROOT}/var/db/pkg/sys-devel/gcc-${raw_pv}/BUILD_TIME"
	if [[ -e "${f}" ]] ; then
		cat "${f}"
	else
		echo "0"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_gcc
# @DESCRIPTION:
# Sets the kernel config for Profile Guided Optimizations (PGO) for the configure phase.
_ot-kernel_set_kconfig_pgo_gcc() {
	local pgo_compiler_fingerprint_file="${WORKDIR}/pgodata/${extraversion}-${arch}/gcc/compiler_fingerprint"
	local pgo_phase_statefile="${WORKDIR}/pgodata/${extraversion}-${arch}/gcc/pgophase"
	local n_gcda=$(find "${WORKDIR}/pgodata/${extraversion}-${arch}/gcc" -name "*.gcda" 2>/dev/null | wc -l)
	[[ -z "${n_gcda}" ]] && n_gcda=0
	if [[ -n "${FORCE_PGO_PHASE}" ]] ; then
		pgo_phase="${FORCE_PGO_PHASE}"
	elif [[ -e "${pgo_phase_statefile}" ]] ; then
		pgo_phase=$(cat "${pgo_phase_statefile}")
	else
		pgo_phase="${PGO_PHASE_PGI}"
	fi
	# Convert deprecated
	[[ "${pgo_phase}" == "PDI" ]] && pgo_phase="PGI"
	[[ "${pgo_phase}" == "PDT" ]] && pgo_phase="PGT"
	[[ "${pgo_phase}" == "PDO" ]] && pgo_phase="PGO"
	[[ "${pgo_phase}" == "PD0" ]] && pgo_phase="PG0"
#
#            R          R          R                       R    = Resume
#	    ___        ___        ___                      S    = Start
#	    | V        | V        | V                     V(p) = Verify it is the same compiler major.minor or PGO profile compatibility of that phase
#	S-> PGI -----> PGT        PGO ------> DONE
#           ^          |            ^         |  ^
#           |          |            | y       |  |
#           |          |            |         |  | R|y
#           |          |----------> v(p) <----|  |
#           |                       | |          |
#           |_______________________| +----------+
#                      n

	if [[ -e "${pgo_compiler_fingerprint_file}" ]] ; then
		local compile_major_pv="$(gcc-major-version)"
		local compiler_pv="$(gcc-version)" # major.minor
		local raw_pv=$(best_version "=sys-devel/gcc-${compile_major_pv}*" \
			| sed -e "s|sys-devel/gcc-||g")
		local pgo_slot=$(ver_cut "1-2" "${compiler_pv}") # For stable ABI.
		if [[ "${raw_pv}" =~ "9999" ]] ; then
			# Live unstable ABI.
			local build_timestamp=$(_ot-kernel_get_build_time)
			pgo_slot="${raw_pv}-${build_timestamp}"
		elif [[ "${raw_pv}" =~ "_pre" ]] ; then
			# Live snapshot with unstable ABI.
			pgo_slot="${raw_pv}"
		#elif [[ "${raw_pv}" =~ "_p"[0-9]+ ]] ; then
			# Weekly snapshot of a stable branch.  ABI change unlikely.
		fi
		local triple=$(${CC} -dumpmachine) # For ABI and LIBC consistency.
		local actual="gcc;${pgo_slot};${ABI};${triple}"
		local expected=$(cat "${pgo_compiler_fingerprint_file}")
		if [[ "${actual}" != "${expected}" ]] ; then
einfo "Detected compiler mismatch.  Restarting at PGI."
			pgo_phase="${PGO_PHASE_PGI}"
		fi
	fi

	if [[ "${pgo_phase}" == "${PGO_PHASE_PGI}" ]] ; then
		ot-kernel_y_configopt "CONFIG_DEBUG_FS"
		ot-kernel_y_configopt "CONFIG_GCOV_KERNEL"
		ot-kernel_y_configopt "CONFIG_GCOV_PROFILE_ALL"
		if ver_test "${KV_MAJOR_MINOR}" "-le" "4.17" ; then
			ot-kernel_y_configopt "CONFIG_GCOV_FORMAT_AUTODETECT"
		fi
		ot-kernel_unset_configopt "CONFIG_COMPILE_TEST"

	# For profile compatibility checks
	# Profile compatibility based on a bytestring of the compiler version.
	# 1 byte contains the hexadecimal major version.
	# 2 bytes contains the minor version.
	# 1 byte contains e for experimental build, or R for release version.
	# Examples:
	# 400e - 4.00.x experimental
	# A01R - 10.1.x release
		local compile_major_pv="$(gcc-major-version)"
		local compiler_pv="$(gcc-version)" # major.minor
		local raw_pv=$(best_version "=sys-devel/gcc-${compile_major_pv}*" \
			| sed -e "s|sys-devel/gcc-||g")
		local pgo_slot=$(ver_cut "1-2" "${compiler_pv}") # For stable ABI.
		if [[ "${raw_pv}" =~ "9999" ]] ; then
			# Live unstable ABI.
			local build_timestamp=$(_ot-kernel_get_build_time)
			pgo_slot="${raw_pv}-${build_timestamp}"
		elif [[ "${raw_pv}" =~ "_pre" ]] ; then
			# Live snapshot with unstable ABI.
			pgo_slot="${raw_pv}"
		#elif [[ "${raw_pv}" =~ "_p"[0-9]+ ]] ; then
			# Weekly snapshot of a stable branch.  ABI change unlikely.
		fi
		local triple=$(${CC} -dumpmachine) # For ABI and LIBC consistency.
		local fingerprint="gcc;${pgo_slot};${ABI};${triple}"
		mkdir -p $(dirname "${pgo_compiler_fingerprint_file}")
		echo "${fingerprint}" > "${pgo_compiler_fingerprint_file}"
	elif [[ "${pgo_phase}" =~ ("${PGO_PHASE_PGO}"|"${PGO_PHASE_PGT}"|"${PGO_PHASE_DONE}") ]] && (( ${n_gcda} > 0 )) ; then
		ot-kernel_y_configopt "CONFIG_DEBUG_FS"
		ot-kernel_n_configopt "CONFIG_GCOV_KERNEL"
		ot-kernel_n_configopt "CONFIG_GCOV_PROFILE_ALL"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_pgo
# @DESCRIPTION:
# Sets the kernel config for Profile Guided Optimizations (PGO) for the configure phase.
ot-kernel_set_kconfig_pgo() {
	if use pgo ; then
		:
	else
		return
	fi
	if in_iuse "clang" && use clang ; then
		_ot-kernel_set_kconfig_pgo_clang
	else
		_ot-kernel_set_kconfig_pgo_gcc
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_cpu_system
# @DESCRIPTION:
# Sets the kernel config for the cpu_system
ot-kernel_set_kconfig_cpu_system() {
	local cores # Cores per socket
	local sockets
	local numa_nodes
	local cpu_system="${CPU_SYSTEM,,}"
	local tpc # Threads per core
	local lcpus # Logical CPUs
	local l3_cache_size

	if [[ -z "${cpu_system}" ]] ; then
		cpu_system="auto"
	fi

	if [[ \
		   "${cpu_system}" == "auto" \
	]] ; then
einfo "You are using CPU_SYSTEM=auto which is not portable.  Portable users set CPU_CORES, CPU_NUMA_NODES, CPU_SOCKETS, CPU_SYSTEM, CPU_TPC"
		cores=$(lscpu \
			| sed -r -e "s|^[ ]+||g" \
			| grep "^Core(s) per socket:" \
			| head -n 1 \
			| grep -o -E -e "[0-9]+")
		numa_nodes=$(lscpu \
			| sed -r -e "s|^[ ]+||g" \
			| grep "^NUMA node(s):" \
			| head -n 1 \
			| grep -o -E -e "[0-9]+")
		sockets=$(lscpu \
			| sed -r -e "s|^[ ]+||g" \
			| grep "^Socket(s):" \
			| head -n 1 \
			| grep -o -E -e "[0-9]+")
		tpc=$(lscpu \
			| sed -r -e "s|^[ ]+||g" \
			| grep "^Thread(s) per core:" \
			| head -n 1 \
			| grep -o -E -e "[0-9]+")
		local _lcpus=$(lscpu \
			| sed -r -e "s|^[ ]+||g" \
			| grep "^CPU(s):" \
			| head -n 1 \
			| grep -o -E -e "[0-9]+") # cores * sockets * tpc
		lcpus=$(( ${cores} * ${sockets} * ${tpc} ))

		if lscpu | grep -E "L3.*[0-9]+ MiB" ; then
			l3_cache_size=$(( $(lscpu | sed -r -e "s|^[ ]+||g" | grep -E "^L3.*[0-9]+ (KiB|MiB)" | sed -E "s|[ ]+| |g" | cut -f 3 -d " ") * 1024 ))
		elif lscpu | grep -E "L3.*[0-9]+ KiB" ; then
			l3_cache_size=$(lscpu | sed -r -e "s|^[ ]+||g" | grep -E "^L3.*[0-9]+ (KiB|MiB)" | sed -E "s|[ ]+| |g" | cut -f 3 -d " ")
		else
			l3_cache_size=0
		fi
	else
		cores=${CPU_CORES:-1}
		sockets=${CPU_SOCKETS:-1}
		numa_nodes=${CPU_NUMA_NODES:-1}
		tpc=${CPU_TPC:-1}
		lcpus=$(( ${cores} * ${sockets} * ${tpc} ))
		l3_cache_size=${CPU_L3_CACHE_SIZE:-0}
	fi

	if (( ${l3_cache_size} == 0 && ${lcpus} != 1 )) ; then
ewarn "Your CPU_L3_CACHE_SIZE is too small for contemporary multicore CPUs.  Use \`lscpu\` to find the proper value."
	fi

einfo "CPU cores:  ${cores}"
einfo "CPU sockets:  ${sockets}"
einfo "CPU TPC:  ${tpc}"
einfo "Logical CPUs:  ${lcpus}"
einfo "NUMA nodes:  ${numa_nodes}"
einfo "L3 cache size:  ${l3_cache_size}"

	if [[ -z "${cpu_system}" ]] ; then
		:
	elif [[ \
		   "${cpu_system}" == "custom" \
		|| "${cpu_system}" == "manual" \
	]] ; then
		:
	elif [[ \
		   "${cpu_system}" == "auto" \
	]] ; then
		if (( ${lcpus} > 1 )) ; then
			ot-kernel_y_configopt "CONFIG_SMP"
		else
			ot-kernel_unset_configopt "CONFIG_SMP"
		fi
		if (( ${cores} > 1 )) ; then
			ot-kernel_y_configopt "CONFIG_SCHED_MC"
		fi
		if (( ${sockets} > 1 )) ; then
			ot-kernel_y_configopt "CONFIG_NUMA"
			if [[ "${arch}" == "x86_64" ]] ; then
				ot-kernel_y_configopt "CONFIG_X86_64_ACPI_NUMA"
			fi
			ot-kernel_set_configopt "CONFIG_NODES_SHIFT" \
				$(${EPYTHON} -c "import math; print(math.ceil(math.log(${sockets})/math.log(2)))")
		fi
	elif [[ \
		   "${cpu_system}" == "unicore" \
		|| "${cpu_system}" == "uniprocessor" \
	]] ; then
		ot-kernel_unset_configopt "CONFIG_NUMA"
		ot-kernel_unset_configopt "CONFIG_SCHED_MC"
		ot-kernel_unset_configopt "CONFIG_SMP"
	elif [[ \
		   "${cpu_system}" == "smp" \
		|| "${cpu_system}" == "smp-legacy" \
		|| "${cpu_system}" == "smp-unicore" \
	]] ; then
		ot-kernel_unset_configopt "CONFIG_NUMA"
		ot-kernel_unset_configopt "CONFIG_SCHED_MC"
		ot-kernel_y_configopt "CONFIG_SMP"
	elif [[ \
		   "${cpu_system}" == "multicore" \
		|| "${cpu_system}" == "multicore-smt" \
	]] ; then
		ot-kernel_unset_configopt "CONFIG_NUMA"
		ot-kernel_y_configopt "CONFIG_SCHED_MC"
		ot-kernel_y_configopt "CONFIG_SMP"
	elif [[ \
		   "${cpu_system}" == "numa-unicore" \
	]] ; then
		ot-kernel_y_configopt "CONFIG_NUMA"
		ot-kernel_unset_configopt "CONFIG_SCHED_MC"
		ot-kernel_y_configopt "CONFIG_SMP"
	elif [[ \
		   "${cpu_system}" == "numa" \
		|| "${cpu_system}" == "numa-multicore" \
	]] ; then
		ot-kernel_y_configopt "CONFIG_NUMA"
		ot-kernel_y_configopt "CONFIG_SCHED_MC"
		ot-kernel_y_configopt "CONFIG_SMP"
	fi
	[[ -z "${cpu_system}" ]] && cpu_system="not set (manual)"
einfo "CPU system is ${cpu_system}"
	ot-kernel_set_configopt "CONFIG_NR_CPUS" "${lcpus}"
	lcpus=$(grep -r -e "CONFIG_NR_CPUS=" "${BUILD_DIR}/.config" \
		| grep -o -E -e "[0-9]+")
einfo "Processor count maximum:  ${lcpus}"
}

# @FUNCTION: _ot-kernel_is_hardening_level_custom
# @DESCRIPTION:
# Check settings if the hardening is set to custom
_ot-kernel_is_hardening_level_custom() {
	if [[ \
		   "${hardening_level}" == "manual" \
		|| "${hardening_level}" == "custom" \
	]] ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION: _ot-kernel_is_hardening_level_least_secure
# @DESCRIPTION:
# Check settings if the hardening is set to performance
_ot-kernel_is_hardening_level_least_secure() {
	if [[ \
		   "${hardening_level}" == "fast" \
		|| "${hardening_level}" == "fast-af" \
		|| "${hardening_level}" == "fast-as-fuck" \
		|| "${hardening_level}" == "performance" \
		|| "${hardening_level}" == "easy-boss" \
		|| "${hardening_level}" == "dangerous" \
		|| "${hardening_level}" == "dangerous-af" \
		|| "${hardening_level}" == "dangerous-as-fuck" \
		|| "${hardening_level}" == "red-team-prey" \
		|| "${hardening_level}" == "red-team-devlab-baremetal" \
	]] ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION: _ot-kernel_is_hardening_level_secure
# @DESCRIPTION:
# Check settings if the hardening is set to balanced security.
_ot-kernel_is_hardening_level_secure() {
	if [[ \
		   "${hardening_level}" == "default" \
		|| "${hardening_level}" == "secure" \
		|| "${hardening_level}" == "practical" \
		|| "${hardening_level}" == "hard" \
		|| "${hardening_level}" == "red-team-devlab-vm" \
	]] ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION: _ot-kernel_is_hardening_level_most_secure
# @DESCRIPTION:
# Check settings if the hardening is set to most secure
_ot-kernel_is_hardening_level_most_secure() {
	if [[ \
		   "${hardening_level}" == "secure-af" \
		|| "${hardening_level}" == "secure-as-fuck" \
		|| "${hardening_level}" == "hard-af" \
		|| "${hardening_level}" == "hard-as-fuck" \
		|| "${hardening_level}" == "epic-boss" \
		|| "${hardening_level}" == "blue-team" \
		|| "${hardening_level}" == "red-team-homebase" \
	]] ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION: _ot-kernel_validate_hardening_level
# @DESCRIPTION:
# Check settings
_ot-kernel_validate_hardening_level() {
	if [[ -z "${hardening_level}" ]] ; then
eerror
eerror "QA:  Set hardening_level from OT_KERNEL_HARDENING_LEVEL."
eerror
		die
	fi
	if \
		   _ot-kernel_is_hardening_level_custom \
		|| _ot-kernel_is_hardening_level_least_secure \
		|| _ot-kernel_is_hardening_level_secure \
		|| _ot-kernel_is_hardening_level_most_secure \
	]] ; then
		:
	else
eerror
eerror "OT_KERNEL_HARDENING_LEVEL is invalid."
eerror
eerror "Acceptable values:"
eerror
eerror "  custom                    - User defined setting"
eerror "  default                   - Upstream defaults, practically secure"
eerror "  manual                    - Alias for custom"
eerror "  performance               - All mitigations disabled"
eerror "  practical                 - Practically secure or balanced security-performance (same as upstream defaults, alias for default)"
eerror "  secure-af                 - Mitigation against theoretical attacks, difficult to achieve attacks, data exfiltration"
eerror "  red-team-homebase         - Optimize for stopping a counterattack"
eerror "  red-team-devlab-baremetal - Optimize for debugging and development outside the vm"
eerror "  red-team-devlab-vm        - Optimize for debugging and development inside the vm"
eerror "  red-team-prey             - Optimize for stealth"
eerror "  blue-team                 - Same as secure-af"
eerror
eerror "Actual value:"
eerror
eerror "  ${hardening_level}"
eerror
		die
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_scs
# @DESCRIPTION:
# Sets the kernel config for ShadowCallStack (SCS)
ot-kernel_set_kconfig_scs() {
	local enable=${1:-1}
	if (( ${enable} == 1 )) && in_iuse "shadowcallstack" && ot-kernel_use "shadowcallstack" ; then
		if (( ${llvm_slot} < 10 )) && tc-is-clang ; then
eerror
eerror "Shadow Call Stack (SCS) requires LLVM >= 10"
eerror
			die
		elif (( ${gcc_slot} < 12 )) && tc-is-gcc && ver_test "${KV_MAJOR_MINOR}" "-ge" "6.0" ; then
eerror
eerror "Shadow Call Stack (SCS) requires GCC >= 12.1"
eerror
			die
		fi
einfo "Enabling SCS support in the in the .config."
		if tc-is-clang && ver_test "${KV_MAJOR_MINOR}" "-ge" "5.13" && ver_test "${KV_MAJOR_MINOR}" "-le" "6.0" ; then
			ot-kernel_y_configopt "CONFIG_CFI_CLANG_SHADOW"
			ot-kernel_y_configopt "CONFIG_MODULES"
		fi
	else
einfo "Disabling SCS support in the in the .config."
		ot-kernel_unset_configopt "CONFIG_CFI_CLANG_SHADOW"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_slab_allocator
# @DESCRIPTION:
# Sets the kernel config for a slab allocator
ot-kernel_set_kconfig_slab_allocator() {
	local alloc_name="${1^^}"
	ot-kernel_y_configopt "CONFIG_EXPERT"
	local slub_tiny=0
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.8" ; then
		alloc_name="SLUB"
		if [[ "${alloc_name}" == "SLAB" ]] ; then
ewarn "Changing SLAB -> SLUB.  SLAB has been removed.  Please update OT_KERNEL_SLAB_ALLOCATOR"
			alloc_name="SLUB"
		elif [[ "${alloc_name}" == "SLOB" ]] ; then
ewarn "Changing SLOB -> SLUB_TINY.  SLOB has been removed.  Please update OT_KERNEL_SLAB_ALLOCATOR"
			alloc_name="SLUB"
			slub_tiny=1
		fi
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.7" ; then
		if [[ "${alloc_name}" == "SLAB" ]] ; then
			alloc_name="SLAB_DEPRECATED"
		elif [[ "${alloc_name}" == "SLOB" ]] ; then
ewarn "Changing SLOB -> SLUB_TINY.  SLOB has been removed.  Please update OT_KERNEL_SLAB_ALLOCATOR"
			alloc_name="SLUB"
			slub_tiny=1
		fi
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.5" ; then
		if [[ "${alloc_name}" == "SLAB" ]] ; then
			alloc_name="SLAB_DEPRECATED"
		elif [[ "${alloc_name}" == "SLOB" ]] ; then
ewarn "Changing SLOB -> SLUB_TINY.  SLOB has been removed.  Please update OT_KERNEL_SLAB_ALLOCATOR"
			alloc_name="SLUB"
			slub_tiny=1
		fi
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.4" ; then
		if [[ "${alloc_name}" == "SLOB" ]] ; then
ewarn "Changing SLOB -> SLUB_TINY.  SLOB has been removed.  Please update OT_KERNEL_SLAB_ALLOCATOR"
			alloc_name="SLUB"
			slub_tiny=1
		fi
	elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.2" ; then
		if [[ "${alloc_name}" == "SLOB" ]] ; then
			alloc_name="SLOB_DEPRECATED"
		fi
	fi
	[[ "${alloc_name}" == "SLUB-TINY" ]] && slub_tiny=1
	ot-kernel_unset_configopt "CONFIG_SLUB_CPU_PARTIAL"
	ot-kernel_unset_configopt "CONFIG_SLUB_TINY"
	ot-kernel_unset_configopt "CONFIG_SLAB" # For cache benefits, < ~2% CPU usage and >= ~10% network throughput compared to slub
	ot-kernel_unset_configopt "CONFIG_SLAB_DEPRECATED"
	ot-kernel_unset_configopt "CONFIG_SLUB" # For mainframes
	ot-kernel_unset_configopt "CONFIG_SLUB_STATS"
	ot-kernel_unset_configopt "CONFIG_SLOB" # For embedded
	ot-kernel_unset_configopt "CONFIG_SLOB_DEPRECATED"
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.2" && (( ${slub_tiny} == 1 )) ; then
		alloc_name="SLUB"
		ot-kernel_y_configopt "CONFIG_EXPERT"
		ot-kernel_y_configopt "CONFIG_SLUB_TINY"
ewarn "Using slub-tiny lowers security."
	fi


	ot-kernel_y_configopt "CONFIG_${alloc_name}"
einfo "Using ${alloc_name}"
	if [[ "${alloc_name}" == "SLUB" ]] \
		&& (( ${slub_tiny} != 1 )) \
		&& grep -q -E -e "^CONFIG_SMP=y" "${path_config}" \
	; then
		ot-kernel_y_configopt "CONFIG_SLUB_CPU_PARTIAL" # Implies security
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_auto_set_slab_allocator
# @DESCRIPTION:
# Auto sets the slab allocator
ot-kernel_set_kconfig_auto_set_slab_allocator() {
	local slab_allocator="${OT_KERNEL_SLAB_ALLOCATOR:-auto}"
	if [[ "${slab_allocator}" =~ ("custom"|"manual") ]] ; then
		local x=$(grep -E -e "CONFIG_(SLAB|SLOB|SLUB|SLAB_DEPRECATED|SLOB_DEPRECATED)=y" "${BUILD_DIR}/.config" \
			| cut -f 2 -d "_" \
			| cut -f "1" -d "=")
einfo "Using ${x}"
	elif [[ "${slab_allocator}" == "auto" ]] ; then
		if grep -q -E -e "^CONFIG_EMBEDDED=y" "${path_config}" ; then
			if ver_test "${KV_MAJOR_MINOR}" "-lt" "6.4" ; then
				ot-kernel_set_kconfig_slab_allocator "slob"
			else
				ot-kernel_set_kconfig_slab_allocator "slub"
			fi
		elif grep -q -E -e "^CONFIG_NUMA=y" "${path_config}" \
			|| [[ "${cpu_system}" =~ "numa" ]] ; then
			ot-kernel_set_kconfig_slab_allocator "slub"
		else
			ot-kernel_set_kconfig_slab_allocator "slub"
		fi
	elif [[ \
		   "${slab_allocator}" == "slab" \
		|| "${slab_allocator}" == "slob" \
		|| "${slab_allocator}" == "slub" \
		|| "${slab_allocator}" == "slub-tiny" \
	]] ; then
		ot-kernel_set_kconfig_slab_allocator "${slab_allocator}"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_swap
# @DESCRIPTION:
# Sets the kernel config for swap file support
ot-kernel_set_kconfig_swap() {
	if [[ "${_OT_KERNEL_FORCE_SWAP_OFF}" == "1" ]] ; then
		OT_KERNEL_SWAP="0"
	fi
	if [[ "${OT_KERNEL_SWAP}" == "1" || "${OT_KERNEL_SWAP^^}" == "Y" ]] ; then
einfo "Swap enabled"
		ot-kernel_y_configopt "CONFIG_SWAP"
	elif [[ "${OT_KERNEL_SWAP}" == "0" || "${OT_KERNEL_SWAP^^}" == "N" ]] ; then
einfo "Swap disabled"
		ot-kernel_unset_configopt "CONFIG_SWAP"
	else
einfo "Using manual swap settings"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_tresor
# @DESCRIPTION:
# Sets the kernel config for TRESOR
ot-kernel_set_kconfig_tresor() {
	if in_iuse "tresor" && ot-kernel_use "tresor" && [[ "${arch}" == "x86" ]] ; then
einfo "Changed .config to use TRESOR (i686)"
		ot-kernel_y_configopt "CONFIG_CRYPTO"
		ot-kernel_y_configopt "CONFIG_CRYPTO_CBC"
		ot-kernel_y_configopt "CONFIG_CRYPTO_TRESOR"
		ot-kernel_y_configopt "CONFIG_CRYPTO_AES"
		ot-kernel_y_configopt "CONFIG_CRYPTO_ALGAPI"
		ot-kernel_y_configopt "CONFIG_CRYPTO_MANAGER"
		ot-kernel_y_configopt "CONFIG_CRYPTO_MANAGER2"
		if ot-kernel_use "tresor_prompt" ; then
			ot-kernel_y_configopt "CONFIG_CRYPTO_TRESOR_PROMPT" # default on upstream
einfo "Disabling boot output for TRESOR early prompt."
			ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_DEFAULT" "2" # 7 is default
			ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_QUIET" "2" # 4 is default
			ot-kernel_set_configopt "CONFIG_MESSAGE_LOGLEVEL_DEFAULT" "2" # 4 is default
		fi
	fi

	if in_iuse "tresor" && ot-kernel_use "tresor" && [[ "${arch}" == "x86_64" ]] ; then
einfo "Changed .config to use TRESOR (x86_64)"
		ot-kernel_y_configopt "CONFIG_CRYPTO"
		ot-kernel_y_configopt "CONFIG_CRYPTO_CBC"
		ot-kernel_y_configopt "CONFIG_CRYPTO_TRESOR"
		ot-kernel_y_configopt "CONFIG_CRYPTO_AES"
		ot-kernel_y_configopt "CONFIG_CRYPTO_ALGAPI"
		ot-kernel_y_configopt "CONFIG_CRYPTO_MANAGER"
		ot-kernel_y_configopt "CONFIG_CRYPTO_MANAGER2"
		if ot-kernel_use "tresor_prompt" ; then
			ot-kernel_y_configopt "CONFIG_CRYPTO_TRESOR_PROMPT" # default on upstream
		fi
	fi

	if in_iuse "tresor" && ot-kernel_use "tresor" && [[ "${arch}" == "x86_64" ]] && ot-kernel_use "cpu_flags_x86_aes" ; then
einfo "Changed .config to use TRESOR (AES-NI)"
		ot-kernel_y_configopt "CONFIG_CRYPTO"
		ot-kernel_y_configopt "CONFIG_CRYPTO_CBC"
		ot-kernel_y_configopt "CONFIG_CRYPTO_TRESOR"
		ot-kernel_y_configopt "CONFIG_CRYPTO_ALGAPI"
		ot-kernel_y_configopt "CONFIG_CRYPTO_MANAGER"
		ot-kernel_y_configopt "CONFIG_CRYPTO_MANAGER2"
		if ot-kernel_use "tresor_prompt" ; then
			ot-kernel_y_configopt "CONFIG_CRYPTO_TRESOR_PROMPT" # default on upstream
		fi
	fi

	if in_iuse "tresor_sysfs" && ot-kernel_use "tresor_sysfs" && [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
einfo "Changed .config to use the TRESOR sysfs interface"
		ot-kernel_y_configopt "CONFIG_CRYPTO_TRESOR_SYSFS"

ewarn
ewarn "The sysfs interface for TRESOR is not compatible with suspend or"
ewarn "hibernation, so disabling both of these."
ewarn
		ot-kernel_n_configopt "CONFIG_SUSPEND"
		ot-kernel_n_configopt "CONFIG_HIBERNATION"
	fi

	if in_iuse "tresor" && ot-kernel_use "tresor" && [[ "${arch}" == "x86_64" ]] ; then
		if ot-kernel_use "tresor_prompt" ; then
einfo "Disabling boot output for TRESOR early prompt."
			ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_DEFAULT" "2" # 7 is default
			ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_QUIET" "2" # 4 is default
			ot-kernel_set_configopt "CONFIG_MESSAGE_LOGLEVEL_DEFAULT" "2" # 4 is default
		fi
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_uksm
# @DESCRIPTION:
# Sets the kernel config for UKSM
ot-kernel_set_kconfig_uksm() {
	if [[ "${_OT_KERNEL_FORCE_SWAP_OFF}" == "1" ]] ; then
		OT_KERNEL_SWAP="0"
	fi
	if [[ "${OT_KERNEL_SWAP}" == "0" || "${OT_KERNEL_SWAP^^}" == "N" ]] ; then
einfo "Disabling UKSM"
		ot-kernel_unset_configopt "CONFIG_KSM"
		ot-kernel_unset_configopt "CONFIG_UKSM"
		if in_iuse "uksm" && ot-kernel_use "uksm" ; then
eerror
eerror "Please remove uksm from OT_KERNEL_USE for OT_KERNEL_USE=\"uksm\" for"
eerror "OT_KERNEL_SWAP=\"0\"."
eerror
			die
		fi

		return
	fi

	if \
		   _ot-kernel_is_hardening_level_secure \
		|| _ot-kernel_is_hardening_level_most_secure \
	; then
		if in_iuse "uksm" && ot-kernel_use "uksm" ; then
ewarn "KSM/UKSM is only allowed in OT_KERNEL_HARDENING_LEVEL=fast-af"
		fi
		ot-kernel_unset_configopt "CONFIG_KSM"
		ot-kernel_unset_configopt "CONFIG_UKSM"
	elif _ot-kernel_is_hardening_level_performance ; then
	# Allow in only performance
		ot-kernel_unset_configopt "CONFIG_KSM"
		ot-kernel_unset_configopt "CONFIG_UKSM"

		if in_iuse "uksm" && ot-kernel_use "uksm" && in_iuse "rt" && ot-kernel_use "rt" ; then
eerror
eerror "Please remove uksm from OT_KERNEL_USE for OT_KERNEL_USE=\"rt\" for"
eerror "OT_KERNEL_EXTRAVERSION=\"${extraversion}\"."
eerror
			die
		fi
		if in_iuse "uksm" && ot-kernel_use "uksm" ; then
einfo "Changed .config to use UKSM"
			if [[ "${arch}" == "arm" ]] ; then
				ot-kernel_y_configopt "CONFIG_MMU"
			elif [[ "${arch}" == "riscv" ]] ; then
				ot-kernel_y_configopt "CONFIG_MMU"
			fi
			ot-kernel_y_configopt "CONFIG_KSM"
			ot-kernel_y_configopt "CONFIG_UKSM"
		fi
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_usb_flash_disk
# @DESCRIPTION:
# Sets kernel config the USB flash disks
ot-kernel_set_kconfig_usb_flash_disk() {
	local usb_flash=0
	if [[ "${USB_FLASH_EXT2:-0}" == "1" ]] ; then
einfo "Adding EXT2 support"
		usb_flash=1
		ot-kernel_y_configopt "CONFIG_BLOCK"
		ot-kernel_y_configopt "CONFIG_EXT2_FS"
	fi
	if [[ "${USB_FLASH_EXT4:-1}" == "1" ]] ; then
einfo "Adding EXT4 support"
		usb_flash=1
		ot-kernel_y_configopt "CONFIG_BLOCK"
		ot-kernel_y_configopt "CONFIG_EXT4_FS"
	fi
	if [[ "${USB_FLASH_F2FS:-0}" == "1" ]] ; then
einfo "Adding F2FS support"
		usb_flash=1
		ot-kernel_y_configopt "CONFIG_BLOCK"
		ot-kernel_y_configopt "CONFIG_F2FS_FS"
		ot-kernel_y_configopt "CONFIG_F2FS_FS_XATTR"
		ot-kernel_y_configopt "CONFIG_F2FS_FS_POSIX_ACL"
		ot-kernel_y_configopt "CONFIG_F2FS_FS_SECURITY"

	fi
	if [[ "${USB_FLASH_UDF:-0}" == "1" ]] ; then
einfo "Adding UDF support"
		usb_flash=1
		ot-kernel_y_configopt "CONFIG_BLOCK"
		ot-kernel_y_configopt "CONFIG_UDF_FS"
	fi

	if [[ "${usb_flash}" == "1" ]] ; then
einfo "Adding USB thumb drive support"
		ot-kernel_y_configopt "CONFIG_SCSI"
		ot-kernel_y_configopt "CONFIG_USB"
		ot-kernel_y_configopt "CONFIG_USB_SUPPORT"
		ot-kernel_y_configopt "CONFIG_USB_STORAGE"
		ot-kernel_y_configopt "CONFIG_BLK_DEV_SD"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_usb_mass_storage
# @DESCRIPTION:
# Add support for USB mass storage
ot-kernel_set_kconfig_usb_mass_storage() {
	[[ "${USB_MASS_STORAGE:-0}" == "1" ]] || return
einfo "Adding USB mass storage support"
	local hosts=( $(grep -r "config "  | cut -f 2 -d " ") )
	local not_tristate=(
		REALTEK_AUTOPM
		USB_STORAGE_DEBUG
	)
	ot-kernel_y_configopt "CONFIG_USB"
	ot-kernel_y_configopt "CONFIG_USB_STORAGE"

	for x in ${hosts[@]} ; do
		local tristate=1
		for y in ${not_tristate[@]} ; do
			[[ "${x}" == "${y}" ]] && tristate=0
		done
		(( ${tristate} )) && ot-kernel_set_configopt "CONFIG_${x}" "m"
	done

	# Depends
	ot-kernel_y_configopt "CONFIG_SCSI"
	ot-kernel_y_configopt "CONFIG_USB_SUPPORT"
}

# @FUNCTION: ot-kernel_set_kconfig_reset_timer_hz_alpha
# @DESCRIPTION:
# Initializes the hz kernel config
ot-kernel_set_kconfig_reset_timer_hz_alpha() {
	local HZ=(
		HZ_32
		HZ_64
		HZ_128
		HZ_256
		HZ_1024
		HZ_1200
	)
	local hz
	for hz in ${HZ[@]} ; do
		ot-kernel_unset_configopt "CONFIG_${hz}"
	done
}

# @FUNCTION: ot-kernel_set_kconfig_reset_timer_hz_arm
# @DESCRIPTION:
# Initializes the hz kernel config
ot-kernel_set_kconfig_reset_timer_hz_arm() {
	local HZ=(
		HZ_100
		HZ_200
		HZ_250
		HZ_300
		HZ_350
		HZ_1000
	)
	local hz
	for hz in ${HZ[@]} ; do
		ot-kernel_unset_configopt "CONFIG_${hz}"
	done
}

# @FUNCTION: ot-kernel_set_kconfig_reset_timer_hz_mips
# @DESCRIPTION:
# Initializes the hz kernel config
ot-kernel_set_kconfig_reset_timer_hz_mips() {
	local HZ=(
		HZ_24
		HZ_48
		HZ_100
		HZ_128
		HZ_250
		HZ_256
		HZ_1000
		HZ_1024
	)
	local hz
	for hz in ${HZ[@]} ; do
		ot-kernel_unset_configopt "CONFIG_${hz}"
	done
}

# @FUNCTION: ot-kernel_set_kconfig_reset_timer_hz
# @DESCRIPTION:
# Initializes the hz kernel config
ot-kernel_set_kconfig_reset_timer_hz() {
	local HZ=(
		HZ_100
		HZ_250
		HZ_300
		HZ_1000
	)
	local hz
	for hz in ${HZ[@]} ; do
		ot-kernel_unset_configopt "CONFIG_${hz}"
	done
}

# @FUNCTION: ot-kernel_set_kconfig_set_default_timer_hz
# @DESCRIPTION:
# Initializes the hz to the default
ot-kernel_set_kconfig_set_default_timer_hz() {
	if [[ "${arch}" == "alpha" ]] ; then
		if grep -q -E -e "^CONFIG_ALPHA_QEMU=y" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_HZ_128"
			ot-kernel_set_configopt "CONFIG_HZ" "128"
		elif grep -q -E -e "^CONFIG_HZ_1200=y" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_HZ_1200"
			ot-kernel_set_configopt "CONFIG_HZ" "1200"
		else
			ot-kernel_y_configopt "CONFIG_HZ_1024"
			ot-kernel_set_configopt "CONFIG_HZ" "1024"
		fi
	elif [[ "${arch}" == "arm" ]] ; then
		if grep -q -E -e "^CONFIG_SOC_AT91RM9200=y" "${path_config}" ; then
			ot-kernel_set_configopt "CONFIG_HZ_FIXED" "128"
			ot-kernel_y_configopt "CONFIG_HZ_128"
			ot-kernel_set_configopt "CONFIG_HZ" "128"
		else
			ot-kernel_y_configopt "CONFIG_HZ_100"
			ot-kernel_set_configopt "CONFIG_HZ" "100"
		fi
	else
		ot-kernel_y_configopt "CONFIG_HZ_250"
		ot-kernel_set_configopt "CONFIG_HZ" "250"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_set_timer_hz
# @DESCRIPTION:
# Wrapper for setting the HZ
ot-kernel_set_kconfig_set_timer_hz() {
	local v="${1}"
	ot-kernel_y_configopt "CONFIG_HZ_${v}"
	ot-kernel_set_configopt "CONFIG_HZ" "${v}"
	local x=$(grep -r -e "CONFIG_HZ=" "${BUILD_DIR}/.config" | cut -f 2 -d "=")
einfo "Timer frequency is ${x} Hz"
}

# @FUNCTION: ot-kernel_set_kconfig_set_timer_hz
# @DESCRIPTION:
# Fits the HZ based on FPS
ot-kernel_set_kconfig_set_video_timer_hz() {
	if [[ \
		   "${OT_KERNEL_FPS}" == "30" \
		|| "${OT_KERNEL_FPS}" == "60" \
		|| "${OT_KERNEL_FPS}" == "90" \
		|| "${OT_KERNEL_FPS}" == "120" \
		|| "${OT_KERNEL_FPS}" == "150" \
		|| "${OT_KERNEL_FPS}" == "180" \
		|| "${OT_KERNEL_FPS}" == "210" \
		|| "${OT_KERNEL_FPS}" == "240" \
		|| "${OT_KERNEL_FPS}" == "300" \
	]] ; then
		ot-kernel_set_kconfig_set_timer_hz "300"
	elif [[ \
		   "${OT_KERNEL_FPS}" == "25" \
		|| "${OT_KERNEL_FPS}" == "50" \
		|| "${OT_KERNEL_FPS}" == "100" \
		|| "${OT_KERNEL_FPS}" == "200" \
		|| "${OT_KERNEL_FPS}" == "250" \
	]] ; then
		ot-kernel_set_kconfig_set_timer_hz "250"
	else
		if [[ "${arch}" == "mips" ]] ; then
			ot-kernel_set_kconfig_set_timer_hz "250"
		else
			ot-kernel_set_kconfig_set_timer_hz "300"
		fi
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_set_highest_timer_hz
# @DESCRIPTION:
# Fits the HZ to maximum
ot-kernel_set_kconfig_set_highest_timer_hz() {
	if [[ "${arch}" == "mips" ]] ; then
		ot-kernel_set_kconfig_set_timer_hz "1024"
	else
		ot-kernel_set_kconfig_set_timer_hz "1000"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_set_lowest_timer_hz
# @DESCRIPTION:
# Fits the HZ to maximum
ot-kernel_set_kconfig_set_lowest_timer_hz() {
	if [[ "${arch}" == "mips" ]] ; then
		ot-kernel_set_kconfig_set_timer_hz "24"
	else
		ot-kernel_set_kconfig_set_timer_hz "100"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_set_mouse_hz
# @DESCRIPTION:
# Fits the HZ to mouse scroll (>= 125 Hz)
ot-kernel_set_kconfig_set_mouse_hz() {
	if [[ "${arch}" == "alpha" ]] ; then
		ot-kernel_set_kconfig_set_timer_hz "128"
	elif [[ "${arch}" == "arm" ]] ; then
		ot-kernel_set_kconfig_set_timer_hz "100"
	elif [[ "${arch}" == "mips" ]] ; then
		ot-kernel_set_kconfig_set_timer_hz "128"
	else
		ot-kernel_set_kconfig_set_timer_hz "100"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_set_keypress_hz
# @DESCRIPTION:
# Fits the HZ to keypress (>= 15.6 Hz)
ot-kernel_set_kconfig_set_keypress_hz() {
	if [[ "${arch}" == "alpha" ]] ; then
		ot-kernel_set_kconfig_set_timer_hz "32"
	elif [[ "${arch}" == "arm" ]] ; then
		ot-kernel_set_kconfig_set_timer_hz "100"
	elif [[ "${arch}" == "mips" ]] ; then
		ot-kernel_set_kconfig_set_timer_hz "24"
	else
		ot-kernel_set_kconfig_set_timer_hz "100"
	fi
}

# @FUNCTION: _ot-kernel_fcmp
# @DESCRIPTION:
# Floating point compare.  Bash does not support floating point comparison
_ot-kernel_fcmp() {
        local a="${1}"
        local opt="${2}"
        local b="${3}"
        python -c "exit(0) if ${a} ${opt} ${b} else exit(1)"
        return $?
}

# @FUNCTION: ot-kernel_set_kconfig_set_user_capacity_hz
# @DESCRIPTION:
# Translates the HZ to user capacity
# Max capacity lowest
ot-kernel_set_kconfig_set_user_capacity_hz() {
	local capacity="${1}" # percent
	if [[ "${arch}" == "alpha" ]] ; then
		if _cflags-hardened_fcmp "${capacity}" ">=" "100" ; then
			ot-kernel_set_kconfig_set_timer_hz "32"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "95" ; then
			ot-kernel_set_kconfig_set_timer_hz "64"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "90" ; then
			ot-kernel_set_kconfig_set_timer_hz "128"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "85" ; then
			ot-kernel_set_kconfig_set_timer_hz "256"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "75" ; then
			ot-kernel_set_kconfig_set_timer_hz "1024"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "70" ; then
			ot-kernel_set_kconfig_set_timer_hz "1200"
		fi
	elif [[ "${arch}" == "arm" ]] ; then
		if _cflags-hardened_fcmp "${capacity}" ">=" "100" ; then
			ot-kernel_set_kconfig_set_timer_hz "100"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "95" ; then
			ot-kernel_set_kconfig_set_timer_hz "200"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "90" ; then
			ot-kernel_set_kconfig_set_timer_hz "250"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "85" ; then
			ot-kernel_set_kconfig_set_timer_hz "300"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "80" ; then
			ot-kernel_set_kconfig_set_timer_hz "1000"
		fi
	elif [[ "${arch}" == "mips" ]] ; then
		if _cflags-hardened_fcmp "${capacity}" ">=" "100" ; then
			ot-kernel_set_kconfig_set_timer_hz "24"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "96.7" ; then
			ot-kernel_set_kconfig_set_timer_hz "48"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "90" ; then
			ot-kernel_set_kconfig_set_timer_hz "100"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "86.7" ; then
			ot-kernel_set_kconfig_set_timer_hz "128"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "80" ; then
			ot-kernel_set_kconfig_set_timer_hz "250"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "70" ; then
			ot-kernel_set_kconfig_set_timer_hz "1000"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "66.7" ; then
			ot-kernel_set_kconfig_set_timer_hz "1024"
		fi
	else
		if _cflags-hardened_fcmp "${capacity}" ">=" "100" ; then
			ot-kernel_set_kconfig_set_timer_hz "100"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "95" ; then
			ot-kernel_set_kconfig_set_timer_hz "250"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "90" ; then
			ot-kernel_set_kconfig_set_timer_hz "300"
		elif _cflags-hardened_fcmp "${capacity}" ">=" "85" ; then
			ot-kernel_set_kconfig_set_timer_hz "1000"
		fi
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_clear_hz
# @DESCRIPTION:
# Clears the current hz setting
ot-kernel_set_kconfig_clear_hz() {
	if [[ \
		"${arch}" == "alpha" \
	]] ; then
		ot-kernel_set_kconfig_reset_timer_hz_alpha
	elif [[ \
		"${arch}" == "arm" \
	]] ; then
		ot-kernel_set_kconfig_reset_timer_hz_arm
	elif [[ \
		"${arch}" == "mips" \
	]] ; then
		ot-kernel_set_kconfig_reset_timer_hz_mips
	elif [[ \
		   "${arch}" == "arm64" \
		|| "${arch}" == "csky" \
		|| "${arch}" == "hexagon" \
		|| "${arch}" == "microblaze" \
		|| "${arch}" == "nds32" \
		|| "${arch}" == "nios2" \
		|| "${arch}" == "openrisc" \
		|| "${arch}" == "parisc" \
		|| "${arch}" == "parisc64" \
		|| "${arch}" == "powerpc" \
		|| "${arch}" == "riscv" \
		|| "${arch}" == "s390" \
		|| "${arch}" == "sh" \
		|| "${arch}" == "sparc" \
		|| "${arch}" == "sparc32" \
		|| "${arch}" == "sparc64" \
		|| "${arch}" == "x86" \
		|| "${arch}" == "x86_64" \
	]] ; then
		ot-kernel_set_kconfig_reset_timer_hz
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_work_profile_init
# @DESCRIPTION:
# Initializes the work kernel config
ot-kernel_set_kconfig_work_profile_init() {
	ot-kernel_set_kconfig_clear_hz

	local TIMERS=(
		HZ_PERIODIC
		NO_HZ_IDLE
		NO_HZ_FULL
	)

	local timer
	for timer in ${TIMERS[@]} ; do
		ot-kernel_unset_configopt "CONFIG_${timer}"
	done

	ot-kernel_unset_all_cpu_freq_default_gov

	local PCI_ASPM=(
		DEFAULT
		POWERSAVE
		POWER_SUPERSAVE
		PERFORMANCE
	)
	if grep -q -E -e "^CONFIG_PCI=y" "${path_config}" ; then
		ot-kernel_y_configopt "CONFIG_PCIEASPM"
		for s in ${PCI_ASPM[@]} ; do
			ot-kernel_unset_configopt "CONFIG_PCIEASPM_${s}"
		done
	fi

	local PCI_HEIR_OPT=(
		TUNE_OFF
		DEFAULT
		SAFE
		PERFORMANCE
		PEER2PEER
	)

	if grep -q -E -e "^CONFIG_PCI=y" "${path_config}" ; then
		ot-kernel_y_configopt "CONFIG_EXPERT"
		for s in ${PCI_HEIR_OPT[@]} ; do
			ot-kernel_unset_configopt "CONFIG_PCIE_BUS_${s}"
		done
	fi

	local PREEMPTION_MODELS=(
		PREEMPT_NONE
		PREEMPT_VOLUNTARY
		PREEMPT
	)

	for s in ${PREEMPTION_MODELS[@]} ; do
		ot-kernel_unset_configopt "CONFIG_${s}"
	done

	ot-kernel_unset_configopt "CONFIG_SUSPEND"
	ot-kernel_unset_configopt "CONFIG_HIBERNATION"
	if grep -q -E -e "^CONFIG_SND_AC97_CODEC=(y|m)" "${path_config}" ; then
		ot-kernel_unset_configopt "CONFIG_SND_AC97_POWER_SAVE"
	fi
	ot-kernel_unset_configopt "CONFIG_CFG80211_DEFAULT_PS"
	#ot-kernel_unset_configopt "CONFIG_PM" # Some drivers need this
	ot-kernel_unset_configopt "CONFIG_RCU_FAST_NO_HZ"
}

# @FUNCTION: ot-kernel_set_kconfig_endianess
# @DESCRIPTION:
# Sets the endianess (aka byte order) based on CHOST
ot-kernel_set_kconfig_endianess() {
	local endianess=$(tc-endian)
	if [[ "${endianess}" == "big" ]] ; then
		ot-kernel_y_configopt "CONFIG_CPU_BIG_ENDIAN"
		ot-kernel_n_configopt "CONFIG_CPU_LITTLE_ENDIAN"
	elif [[ "${endianess}" == "little" ]] ; then
		ot-kernel_n_configopt "CONFIG_CPU_BIG_ENDIAN"
		ot-kernel_y_configopt "CONFIG_CPU_LITTLE_ENDIAN"
	fi
einfo "Using ${endianess} endian"
}

# @FUNCTION: ot-kernel_get_lib_bitness
# @DESCRIPTION:
# Attempt to get the bitness of the parent arch.  If x32abi, it returns 64
# so that it can enable both 64bit and x32 compatibility.  Similar
# expectations with those that have the compat flag.
ot-kernel_get_lib_bitness() {
	local path="${1}"
	# See binutils/testsuite/binutils-all/objdump.exp in binutils package
	if objdump -f "${path}" | grep -q -e "file format .*x86-64" ; then
		echo "64"
	elif objdump -f "${path}" | grep -q -e "file format .*i386" ; then
		echo "32"
	elif objdump -f "${path}" | grep -q -e "file format .*aarch64" ; then
		echo "64"
	elif objdump -f "${path}" | grep -q -e "file format .*arm" ; then
		echo "32"
	elif objdump -f "${path}" | grep -q -e "file format elf64.*" ; then
		echo "64" # elf64-.*{alpha,hppa,mips,powerpc,riscv,sparc}.*
	elif objdump -f "${path}" | grep -q -e "file format elf32.*" ; then
		echo "32" # elf32-.*{m68k,hppa,mips,powerpc,riscv,sparc}.*
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_abis
# @DESCRIPTION:
# Adds support for ABIs
ot-kernel_set_kconfig_abis() {
	[[ "${OT_KERNEL_ABIS,,}" =~ "manual" ]] && return
	[[ -z "${OT_KERNEL_ABIS}" ]] && OT_KERNEL_ABIS="auto"
	local lib_bitness=""
	# Assumes stage3 tarball installed
	[[ -e "/usr/lib/libbz2.so" ]] && lib_bitness=$(ot-kernel_get_lib_bitness $(readlink -f "/usr/lib/libbz2.so"))
	if [[ "${arch}" == "alpha" ]] ; then
einfo "Added support for alpha"
		ot-kernel_y_configopt "CONFIG_64BIT"
	fi
	if [[ "${arch}" == "arm" || "${arch}" == "arm64" ]] ; then
		if [[ "${OT_KERNEL_ABIS,,}" == "arm64" \
			|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib" && "${lib_bitness}" == "64" ) \
			|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib64" ) ]] ; then
einfo "Added support for arm64"
			ot-kernel_y_configopt "CONFIG_64BIT"
			if [[ "${OT_KERNEL_ABIS,,}" =~ ("arm "|"arm"$) ]] ; then
einfo "Added support for arm"
				ot-kernel_y_configopt "CONFIG_COMPAT"
			fi
		else
einfo "Added support for arm"
			ot-kernel_n_configopt "CONFIG_64BIT"
		fi
		ot-kernel_set_kconfig_endianess
	fi
	if [[ "${arch}" == "i386" ]] ; then
eerror
eerror "OT_KERNEL_ARCH=\"i386\" is not supported.  Use OT_KERNEL_ARCH=\"x86\" instead."
eerror
		die
	fi
	if [[ "${arch}" == "m68k" ]] ; then
einfo "Added support for m68k"
		ot-kernel_unset_configopt "CONFIG_64BIT"
		ot-kernel_n_configopt "CONFIG_CPU_BIG_ENDIAN"
	fi
	if [[ "${arch}" == "mips" ]] ; then
		if [[ "${OT_KERNEL_ABIS,,}" =~ ("n32"|"n64")  \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib" && "${lib_bitness}" == "64" ) \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib64" ) ]] ; then
			ot-kernel_n_configopt "CONFIG_32BIT"
			ot-kernel_y_configopt "CONFIG_64BIT"
			if [[ "${OT_KERNEL_ABIS,,}" =~ "o32" \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib" ) ]] ; then
einfo "Added support for o32"
				ot-kernel_n_configopt "CONFIG_MIPS32_O32"
			fi
			if [[ "${OT_KERNEL_ABIS,,}" =~ "n32" \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib32" ) ]] ; then
einfo "Added support for n32"
				ot-kernel_n_configopt "CONFIG_MIPS32_N32"
			fi
			if [[ "${OT_KERNEL_ABIS,,}" =~ "n64" \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib64" ) ]] ; then
einfo "Added support for n64"
			fi
		else
			ot-kernel_y_configopt "CONFIG_32BIT"
			ot-kernel_n_configopt "CONFIG_64BIT"
		fi
		ot-kernel_set_kconfig_endianess
	fi
	if [[ "${arch}" == "parisc" || "${arch}" == "parisc64" ]] ; then
einfo "Added support for hppa"
		if [[ "${lib_bitness}" == "64" ]] ; then
			ot-kernel_y_configopt "CONFIG_PA8X00"
			ot-kernel_y_configopt "CONFIG_64BIT"
		fi
	fi
	if [[ "${arch}" == "powerpc" ]] ; then
		if [[ "${OT_KERNEL_ABIS,,}" =~ "ppc64" \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib" && "${lib_bitness}" == "64" ) \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib64" ) ]] ; then
einfo "Added support for ppc64"
			ot-kernel_y_configopt "CONFIG_64BIT"
			if [[ "${OT_KERNEL_ABIS,,}" =~ "ppc" \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib" && "${lib_bitness}" == "32" ) \
				]] ; then
einfo "Added support for ppc"
				ot-kernel_y_configopt "CONFIG_COMPAT"
			fi
		else
			ot-kernel_n_configopt "CONFIG_64BIT"
		fi
		ot-kernel_set_kconfig_endianess
	fi
	if [[ "${arch}" == "riscv" ]] ; then
		if [[ "${OT_KERNEL_ABIS,,}" =~ "lp64d" \
				|| "${OT_KERNEL_ABIS,,}" =~ "lp64" \
                                || ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib64/lp64d" ) \
                                || ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib64/lp64" ) \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib64" ) \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib" && "${lib_bitness}" == "64" ) \
			]] ; then
			ot-kernel_y_configopt "CONFIG_ARCH_RV64I"
			ot-kernel_n_configopt "CONFIG_ARCH_RV32I"
			if [[ "${OT_KERNEL_ABIS,,}" =~ "lp64d" \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib64/lp64d" ) ]] ; then
einfo "Added support for lp64d"
				ot-kernel_y_configopt "CONFIG_FPU"
			fi
			if [[ "${OT_KERNEL_ABIS,,}" =~ "lp64" \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib64/lp64" ) ]] ; then
einfo "Added support for lp64"
				:
			fi
			if [[ "${OT_KERNEL_ABIS,,}" =~ "ilp32d" \
					|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib32/ilp32d" ) ]] ; then
einfo "Added support for ilp32d"
				ot-kernel_y_configopt "CONFIG_FPU"
			fi
			if [[ "${OT_KERNEL_ABIS,,}" =~ "ilp32" \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib32/ilp32" ) ]] ; then
einfo "Added support for ilp32"
				:
			fi
		else
			ot-kernel_n_configopt "CONFIG_ARCH_RV64I"
			ot-kernel_y_configopt "CONFIG_ARCH_RV32I"
			if [[ "${OT_KERNEL_ABIS,,}" =~ "ilp32d" \
				|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib32/ilp32d" ) ]] ; then
einfo "Added support for ilp32d"
				ot-kernel_y_configopt "CONFIG_FPU"
			fi
		fi
	fi
	if [[ "${arch}" == "s390" ]] ; then
einfo "Added support for s390x"
		ot-kernel_y_configopt "CONFIG_64BIT"
		if [[ "${OT_KERNEL_ABIS,,}" =~ ("s390"$|"s390 ") \
			|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib" && "${lib_bitness}" == "32" ) \
			]] ; then
einfo "Added support for s390"
			ot-kernel_y_configopt "CONFIG_COMPAT"
		fi
		ot-kernel_y_configopt "CONFIG_CPU_BIG_ENDIAN"
		ot-kernel_unset_configopt "CONFIG_CPU_LITTLE_ENDIAN"
	fi
	if [[ "${arch}" == "sparc" || "${arch}" == "sparc64" ]] ; then
		if [[ "${OT_KERNEL_ABIS,,}" =~ "sparc64" \
			|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/lib" && "${lib_bitness}" == "64" ) \
			]] ; then
einfo "Added support for sparc64"
			ot-kernel_y_configopt "CONFIG_64BIT"
		else
einfo "Added support for sparc32"
			ot-kernel_n_configopt "CONFIG_64BIT"
		fi
		ot-kernel_y_configopt "CONFIG_CPU_BIG_ENDIAN"
		ot-kernel_unset_configopt "CONFIG_CPU_LITTLE_ENDIAN"
	fi
	if [[ "${arch}" == "x86_64" ]] ; then
einfo "Added support for x86_64"
		ot-kernel_y_configopt "CONFIG_64BIT"
		ot-kernel_y_configopt "CONFIG_X86_32"
		ot-kernel_unset_configopt "CONFIG_X86_64"
		if [[ "${OT_KERNEL_ABIS,,}" =~ "x32" \
			|| ( "${OT_KERNEL_ABIS,,}" =~ "auto" && -d "/usr/libx32" ) ]] ; then
einfo "Added support for x32"
			ot-kernel_y_configopt "CONFIG_X86_X32"
		fi
		if [[ \
		           ( "${OT_KERNEL_ABIS,,}" == "x86" ) \
		        || ( "${OT_KERNEL_ABIS,,}" == "x86_64" ) \
			|| ( "${OT_KERNEL_ABIS,,}" == "auto" && -e "/usr/lib32" ) \
			|| ( "${OT_KERNEL_ABIS,,}" == "auto" && -d "/usr/lib" && "${lib_bitness}" == "32" ) \
		]] ; then
			_ot-kernel_set_ia32_support
		fi
	fi
	if [[ "${arch}" == "x86" ]] ; then
einfo "Added support for x86"
		ot-kernel_unset_configopt "CONFIG_64BIT"
		ot-kernel_y_configopt "CONFIG_X86_32"
		ot-kernel_unset_configopt "CONFIG_X86_64"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_no_hz_full
# @DESCRIPTION:
# Sets the kernel command line to enable CONFIG_NO_HZ_FULL properly
ot-kernel_set_kconfig_no_hz_full() {
	ot-kernel_y_configopt "CONFIG_NO_HZ_FULL"
	ot-kernel_set_kconfig_kernel_cmdline "nohz_full=all"
}

# @FUNCTION: ot-kernel_set_rcu_powersave
# @DESCRIPTION:
# Saves more power at the expense of latency
ot-kernel_set_rcu_powersave() {
	if grep -q -E -e "^CONFIG_SMP=y" "${path_config}" ; then
		ot-kernel_y_configopt "CONFIG_NO_HZ_COMMON"
		ot-kernel_y_configopt "CONFIG_RCU_EXPERT"
		ot-kernel_y_configopt "CONFIG_RCU_FAST_NO_HZ"
	fi
}

# @FUNCTION: ot-kernel_have_nvme
# @DESCRIPTION:
# Checks if a NVMe is in the system
ot-kernel_have_nvme() {
	local option="${OT_KERNEL_NVME:-auto}"
	if [[ "${option}" == "1" ]] ; then
		return 0
	elif [[ "${option}" == "auto" ]] ; then
		if blkid | grep -q "nvme" ; then
			return 0
		fi
	fi
	return 1
}

# @FUNCTION: ot-kernel_have_ssd
# @DESCRIPTION:
# Checks if a ssd (non-rotational) is in the system
ot-kernel_have_ssd() {
	local option="${OT_KERNEL_SSD:-auto}"
	if [[ "${option}" == "1" ]] ; then
		return 0
	elif [[ "${option}" == "auto" ]] ; then
		grep -q "0" /sys/block/*/queue/rotational && return 0
	fi
	return 1
}

# @FUNCTION: ot-kernel_have_hdd
# @DESCRIPTION:
# Checks if a hdd (rotational) is in the system
ot-kernel_have_hdd() {
	local option="${OT_KERNEL_HDD:-auto}"
	if [[ "${option}" == "1" ]] ; then
		return 0
	elif [[ "${option}" == "auto" ]] ; then
		grep -q "1" /sys/block/*/queue/rotational && return 0
	fi
	return 1
}

ot-kernel_get_iosched_override_values() {
	local x
	for x in ${OT_KERNEL_IOSCHED_OVERRIDE} ; do
		local id="${x%:*}"
		local iosched="${x#*:}"
		echo "${iosched}"
	done
}

# @FUNCTION: ot-kernel_set_iosched
# @DESCRIPTION:
# Sets the I/O scheds(s).
# @USAGE: [ssd_iosched] [hdd_iosched]
ot-kernel_set_iosched() {
	local ssd_iosched="${1}"
	local hdd_iosched="${2}"
	# noop for guest vm to eliminate overhead.
	# Let the host handle IO scheduling.
	ot-kernel_unset_configopt "CONFIG_MQ_IOSCHED_DEADLINE"
	ot-kernel_unset_configopt "CONFIG_MQ_IOSCHED_KYBER"
	ot-kernel_unset_configopt "CONFIG_IOSCHED_BFQ"
	ot-kernel_unset_configopt "CONFIG_BFQ_GROUP_IOSCHED"
	if ver_test "${KV_MAJOR_MINOR}" "-lt" "5" ; then
		ot-kernel_y_configopt "CONFIG_IOSCHED_NOOP"
		ot-kernel_unset_configopt "CONFIG_IOSCHED_DEADLINE"
		ot-kernel_unset_configopt "CONFIG_IOSCHED_CFQ"
		ot-kernel_unset_configopt "CONFIG_CFQ_GROUP_IOSCHED"
		ot-kernel_unset_configopt "CONFIG_DEFAULT_IOSCHED"
	fi

	# Translate.  eclass simplifies to 5.x iosched
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5" ; then
		[[ "${ssd_iosched}" == "noop" ]] && ssd_iosched="none"
		[[ "${hdd_iosched}" == "noop" ]] && hdd_iosched="none"
	fi

	# Translate to 4.x iosched
	if ver_test "${KV_MAJOR_MINOR}" "-lt" "5" ; then
		[[ "${ssd_iosched}" == "none" ]] && ssd_iosched="noop"
		[[ "${hdd_iosched}" == "none" ]] && hdd_iosched="noop"
	fi

	[[ -z "${hdd_iosched}" ]] && hdd_iosched="${ssd_iosched}"
	[[ -z "${ssd_iosched}" ]] && ssd_iosched="${hdd_iosched}"

	local s_first=""
	local s
	for s in "${ssd_iosched}" "${hdd_iosched}" $(ot-kernel_get_iosched_override_values) ; do
		s="${s,,}"

		# Translate:
		[[ "${s}" == "rotational" ]] && s="${hdd_iosched}"
		[[ "${s}" == "flash" ]] && s="${ssd_iosched}"
		[[ "${s}" == "hdd" ]] && s="${hdd_iosched}"
		[[ "${s}" == "ssd" ]] && s="${ssd_iosched}"

		[[ -z "${s}" ]] && continue

		if [[ "${s}" == "bfq-low-latency" || "${s}" == "bfq" ]] ; then
			ot-kernel_y_configopt "CONFIG_IOSCHED_BFQ"
			s="bfq"
		elif [[ "${s}" == "bfq-throughput" ]] ; then
			ot-kernel_y_configopt "CONFIG_IOSCHED_BFQ"
			s="bfq"
		elif [[ "${s}" == "bfq-custom-interactive" ]] ; then
			ot-kernel_y_configopt "CONFIG_IOSCHED_BFQ"
			s="bfq"
		elif [[ "${s}" == "deadline" ]] && ver_test "${KV_MAJOR_MINOR}" "-lt" "5" ; then
			ot-kernel_y_configopt "CONFIG_IOSCHED_DEADLINE"
		elif [[ "${s}" == "mq-deadline" ]] ; then
			ot-kernel_y_configopt "CONFIG_MQ_IOSCHED_DEADLINE"
		elif [[ "${s}" == "cfq" ]] && ver_test "${KV_MAJOR_MINOR}" "-lt" "5" ; then
			ot-kernel_y_configopt "CONFIG_IOSCHED_CFQ"
		elif [[ "${s}" == "kyber" ]] ; then
			ot-kernel_y_configopt "CONFIG_MQ_IOSCHED_KYBER"
		elif [[ "${s}" == "noop" ]] && ver_test "${KV_MAJOR_MINOR}" "-lt" "5" ; then
			ot-kernel_y_configopt "CONFIG_IOSCHED_NOOP"
		elif [[ "${s}" == "none" ]] && ver_test "${KV_MAJOR_MINOR}" "-ge" "5" ; then
			:
		else
			continue
		fi
		if ver_test "${KV_MAJOR_MINOR}" "-lt" "5" \
			&& [[ -z "${s_first}" ]] \
			&& [[ "${s}" =~ ("cfq"|"deadline"|"noop") ]] ; then
			s_first="${s}"
		fi
einfo "Enabled ${s} as an I/O scheduler"
	done
	if ver_test "${KV_MAJOR_MINOR}" "-lt" "5" && [[ -n "${s_first}" ]] ; then
einfo "${s_first} is set as the default I/O scheduler"
		ot-kernel_set_configopt "CONFIG_DEFAULT_IOSCHED" "\"${s_first}\""
	elif ver_test "${KV_MAJOR_MINOR}" "-lt" "5" && [[ -z "${s_first}" ]] ; then
		#
		# We need either cfq, deadline, noop or it may result in a null
		# pointer dereference.
		#
		if ot-kernel_have_ssd ; then
			ot-kernel_y_configopt "CONFIG_IOSCHED_NOOP"
			s_first="noop"
		else
			ot-kernel_y_configopt "CONFIG_IOSCHED_CFQ"
			s_first="cfq"
		fi
einfo "${s_first} is set as the default I/O scheduler"
		ot-kernel_set_configopt "CONFIG_DEFAULT_IOSCHED" "\"${s_first}\""
	fi

	ot-kernel_gen_iosched_config
}

# @FUNCTION: ot-kernel_iosched_custom
# @DESCRIPTION:
# Configures the I/O scheduler for custom work profile
ot-kernel_iosched_custom() {
	if [[ -n "${OT_KERNEL_IOSCHED}" ]] ; then
		local scheds=(${OT_KERNEL_IOSCHED})
		local ssd_iosched=$(echo "${OT_KERNEL_IOSCHED[0]}")
		local hdd_iosched=$(echo "${OT_KERNEL_IOSCHED[1]}")
		ot-kernel_set_iosched "${ssd_iosched}" "${hdd_iosched}"
	fi
}

# @FUNCTION: ot-kernel_iosched_max_throughput_non_interactive
# @DESCRIPTION:
# Configures the I/O scheduler for high throughput in non interactive scenarios
ot-kernel_iosched_max_throughput_non_interactive() {
	if ot-kernel_have_nvme && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "mq-deadline"
	elif ot-kernel_have_ssd && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "mq-deadline"
	elif ot-kernel_have_ssd ; then
		ot-kernel_set_iosched "none" ""
	elif ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "" "mq-deadline"
	else
		ot-kernel_set_iosched "none" "none" # Reduce overhead
	fi
}

# @FUNCTION: ot-kernel_iosched_max_throughput_interactive
# @DESCRIPTION:
# Configures the I/O scheduler for high throughput in interactive scenarios
ot-kernel_iosched_max_throughput_interactive() {
	if ot-kernel_have_nvme && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "bfq-throughput"
	elif ot-kernel_have_ssd && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "bfq-throughput"
	elif ot-kernel_have_ssd ; then
		ot-kernel_set_iosched "none" ""
	elif ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "" "bfq-throughput"
	else
		ot-kernel_set_iosched "none" "none" # Reduce overhead
	fi
}

# @FUNCTION: ot-kernel_iosched_vm_baremetal_disks
# @DESCRIPTION:
# Configures the I/O scheduler for goodput in a vm with baremetal disks using pass through
ot-kernel_iosched_vm_baremetal_disks() {
	if ot-kernel_have_nvme && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "mq-deadline"
	elif ot-kernel_have_ssd && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "mq-deadline"
	elif ot-kernel_have_ssd ; then
		ot-kernel_set_iosched "none" ""
	elif ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "" "mq-deadline"
	else
		ot-kernel_set_iosched "none" "none" # Reduce overhead
	fi
}

# @FUNCTION: ot-kernel_iosched_vm_virtual_disks
# @DESCRIPTION:
# Configures the I/O scheduler for goodput in a vm with virtual disks (e.g. qcow2 or vmdk files)
ot-kernel_iosched_vm_virtual_disks() {
	if ot-kernel_have_nvme && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "none"
	elif ot-kernel_have_ssd && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "none"
	elif ot-kernel_have_ssd ; then
		ot-kernel_set_iosched "none" ""
	elif ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "" "none"
	else
		ot-kernel_set_iosched "none" "none" # Reduce overhead
	fi
}

# @FUNCTION: ot-kernel_iosched_low_latency_interactive
# @DESCRIPTION:
# Configures the I/O scheduler for saturated heavy I/O prioritizing web browsing I/O
ot-kernel_iosched_low_latency_interactive() {
	if ot-kernel_have_nvme && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "bfq-low-latency"
	elif ot-kernel_have_ssd && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "bfq-low-latency"
	elif ot-kernel_have_ssd ; then
		ot-kernel_set_iosched "none" ""
	elif ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "" "bfq-low-latency"
	else
		ot-kernel_set_iosched "none" "none" # Reduce overhead
	fi
}

# @FUNCTION: ot-kernel_iosched_custom_interactive
# @DESCRIPTION:
# Configures the I/O scheduler for manual interactivity adjustments via
# ionice.
ot-kernel_iosched_custom_interactive() {
	if ot-kernel_have_nvme && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "bfq-custom-interactive"
	elif ot-kernel_have_ssd && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "bfq-custom-interactive"
	elif ot-kernel_have_ssd ; then
		ot-kernel_set_iosched "none" ""
	elif ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "" "bfq-custom-interactive"
	else
		ot-kernel_set_iosched "none" "none" # Reduce overhead
	fi
}

# @FUNCTION: ot-kernel_iosched_streaming
# @DESCRIPTION:
# Configures the I/O scheduler for dropped frames avoidance
ot-kernel_iosched_streaming() {
	if ot-kernel_have_nvme && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "bfq-streaming"
	elif ot-kernel_have_ssd && ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "none" "bfq-streaming"
	elif ot-kernel_have_ssd ; then
		ot-kernel_set_iosched "none" ""
	elif ot-kernel_have_hdd ; then
		ot-kernel_set_iosched "" "bfq-streaming"
	else
		ot-kernel_set_iosched "none" "none" # Reduce overhead
	fi
}

# @FUNCTION: ot-kernel_iosched_max_tps
# @DESCRIPTION:
# Configures the I/O scheduler for maximium transactions per second
ot-kernel_iosched_max_tps() {
	ot-kernel_set_iosched "none" "none"
}

# @FUNCTION: ot-kernel_iosched_default
# @DESCRIPTION:
# Configures the I/O scheduler with the upstream default
ot-kernel_iosched_default() {
	if ver_test "${KV_MAJOR_MINOR}" "-lt" "5" ; then
		ot-kernel_set_iosched "cfq" "cfq"
	else
		ot-kernel_set_iosched "mq-deadline" "mq-deadline"
	fi
}

# @FUNCTION: ot-kernel_iosched_lowest_power
# @DESCRIPTION:
# Configures the I/O scheduler for the lowest power consumption
ot-kernel_iosched_lowest_power() {
	# NCQ does reordering
	# This assumes that the device has NCQ.

	# The hard drive setting is debatable since academic papers don't exist
	# on the subject.

	# BFQ is chosen because of idle waits.

	# The low latency is disabled to minimize head movement.
	ot-kernel_set_iosched "none" "bfq-throughput"
}

FALLBACK_PREEMPT=""
FALLBACK_PREEMPT_IS_RT_WORK_PROFILE=0
# @FUNCTION: ot-kernel_set_kconfig_fallback_preempt
# @DESCRIPTION:
# Demote/reset to the fallback setting if no realtime packages detected.
ot-kernel_set_kconfig_fallback_preempt() {
	[[ -z "${FALLBACK_PREEMPT}" ]] && return
	if ! grep -q -E -e "^CONFIG_RT_PACKAGE_FOUND=y" "${path_config}" ; then
		if [[ "${FALLBACK_PREEMPT}" == "CONFIG_PREEMPT" && "${FALLBACK_PREEMPT_IS_RT_WORK_PROFILE}" == "1" ]] ; then
			ot-kernel_set_preempt "${FALLBACK_PREEMPT}"
			if ot-kernel_use "rt" ; then
ewarn
ewarn "No realtime packages detected.  Consider removing rt from OT_KERNEL_USE"
ewarn "from OT_KERNEL_EXTRAVERSION=\"${extraversion}\"."
ewarn
			fi
		else
eerror "ot-kernel_set_kconfig_fallback_preempt():  Add new case"
			die
		fi
	fi
}

# @FUNCTION: ot-kernel_set_rt_rcu
# @DESCRIPTION:
# Optimize RCU for realtime.
# RCU manages the destruction and pre read access to data marked to be destroyed.
ot-kernel_set_rt_rcu() {
	ot-kernel_y_configopt "CONFIG_RCU_EXPERT"

	ot-kernel_y_configopt "CONFIG_PREEMPT_RCU"
	ot-kernel_y_configopt "CONFIG_RCU_BOOST"

	ot-kernel_y_configopt "CONFIG_TREE_RCU"
	ot-kernel_y_configopt "CONFIG_RCU_FAST_NO_HZ"
}

# @FUNCTION: ot-kernel_unset_thermal_govenor_defaults
# @DESCRIPTION:
# Disables all thermal govenors as default
ot-kernel_unset_thermal_govenor_defaults() {
	ot-kernel_n_configopt "CONFIG_THERMAL_DEFAULT_GOV_BANG_BANG"
	ot-kernel_n_configopt "CONFIG_THERMAL_DEFAULT_GOV_FAIR_SHARE"
	ot-kernel_n_configopt "CONFIG_THERMAL_DEFAULT_GOV_POWER_ALLOCATOR"
	ot-kernel_n_configopt "CONFIG_THERMAL_DEFAULT_GOV_STEP_WISE"
	ot-kernel_n_configopt "CONFIG_THERMAL_DEFAULT_GOV_USER_SPACE"
}

# @FUNCTION: ot-kernel_canonicalize_power_level
# @DESCRIPTION:
# Change the common name power level to standard levels
#
# Heat level perspective
# 2 = Very tolerant (always on)
# 1 = Weak tolerant (on demand)
# 0 = Weakest tolerant (power save)
#
# Power savings perspective
# 2 = Max power savings
# 1 = Some power savings
# 0 = No power savings
#
# Energy blend perspective
# 2 = Summer blend
# 1 = Spring/fall blend
# 0 = Winter blend
#
# Battery perspective
# 2 = <= 10% battery
# 1 = > 10 battery
# 0 = Charging AC power
#
# Mobile perspective
# 1 = Battery
# 0 = Charging
#
# Lifespan perspective
# 2 = short-life
# 1 = avg-life
# 0 = long-life
#
# LED perspective
# 2 = No-blink or off to reduce jitter or command latency
# 1 = Blink or illuminate
# 0 = No-blink or off
#
# Backlight perspective
# 2 = Backlight full or manually adjusted directly on display panel
# 1 = Backlight adjustable assuming with battery with special/programmable key functions
# 0 = Backlight adjustable assuming with low battery, but the userspace battery event handler should set backlight levels to lowest or disabled
#
ot-kernel_canonicalize_power_level() {
	local symbol="${1}"
	if [[ "${symbol}" =~ ("0"|"green"|"long-life"|"low-battery"|"lowest-power"|"no-blink"|"stable"|"summer-blend") ]] ; then
		echo "0"
	elif [[ "${symbol}" =~ ("1"|"avg-life"|"battery"|"balance"|"blink"|"fall-blend"|"on-demand"|"short-boosts"|"spring-blend"|"yellow") ]] ; then
		echo "1"
	elif [[ "${symbol}" =~ ("2"|"ac"|"always-on"|"charging"|"red"|"performance"|"short-life"|"winter-blend") ]] ; then
		echo "2"
	else
eerror "QA:  symbol=${symbol} is not supported for power level."
		die
	fi
}

# @FUNCTION: ot-kernel_has_dvfs
# @DESCRIPTION:
# Check if dvfs used.
ot-kernel_has_dvfs() {
	local DVFS=(
		"DEVFREQ_THERMAL"
		"DRM_LIMA"
		"DRM_PANFROST"
		"DRM_PANTHOR"
		"EXYNOS5422_DMC"
		"SCSI_UFSHCD"
		"TEGRA20_EMC"
	)
	local found_dvfs=0
	local x
	for x in ${DVFS[@]} ; do
		if grep -q -E -e "^CONFIG_${x}=y" "${path_config}" ; then
			found_dvfs=1
			break
		fi
	done
	if (( ${found_dvfs} == 1 )) ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION: ot-kernel_has_cpu_freq
# @DESCRIPTION:
# Check if cpu_freq used.
ot-kernel_has_cpu_freq() {
	local CPU_FREQ=(
		"ARCH_SA1100"
		"CPU_FREQ_GOV_SCHEDUTIL"
		"CPU_FREQ_THERMAL"
		"PPC_POWERNV"
		"SCHED_MC_PRIO"
		"SCSI_LPFC"
		"XEN_ACPI_PROCESSOR"
	)
	local found_cpu_freq=0
	local x
	for x in ${CPU_FREQ[@]} ; do
		if grep -q -E -e "^CONFIG_${x}=y" "${path_config}" ; then
			found_cpu_freq=1
			break
		fi
	done
	if (( ${found_cpu_freq} == 1 )) ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION: ot-kernel_has_open_firmware_thermal_support
# @DESCRIPTION:
# Check if enabled by user
ot-kernel_has_open_firmware_thermal_support() {
	local OF_THERMAL=(
		"AB8500_BM"
		"ARCH_EXYNOS"
		"BCM2711_THERMAL"
		"BCM2835_THERMAL"
		"EXYNOS_THERMAL"
		"MTK_THERMAL"
		"QORIQ_THERMAL"
		"REGULATOR_MAX8973"
		"THERMAL_OF"
		"UNIPHIER_THERMAL"
	)
	local found_thermal_of=0
	local x
	for x in ${OF_THERMAL[@]} ; do
		if grep -q -E -e "^CONFIG_${x}=y" "${path_config}" ; then
			found_thermal_of=1
			break
		fi
	done
	if (( ${found_thermal_of} == 1 )) ; then
		return 0
	else
		return 1
	fi
}

# @FUNCTION: ot-kernel_has_buggy_pci_powersave
# @DESCRIPTION:
# Helper to check if it has buggy PCIE powersave.
ot-kernel_has_buggy_pci_powersave() {
	#
	# These are alleged buggy.  Some models or generations may be buggy.
	#
	# We increase the coverage for under-reported broken cases to prioritize
	# operational stability over an optimistic working implementation of
	# powersave.
	#
	if grep -q -E -e "^CONFIG_ATH9K=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_ATH9K=1
		return 0
	elif grep -q -E -e "^CONFIG_ATH10K=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_ATH11K=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_ATH12K=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_E1000E=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_IGC=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_IWLMVM=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_IWLMVM=1
		export _OT_KERNEL_IWLWIFI=1
		return 0
	elif grep -q -E -e "^CONFIG_IWLWIFI=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_IWLWIFI=1
		return 0
	elif grep -q -E -e "^CONFIG_MT76_CORE=(y|m)" "${path_config}" \
		&& \
	( \
		   grep -q -E -e "^CONFIG_MT7921_COMMON=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_MT7921E=(y|m)" "${path_config}" \
	) \
	; then
		export _OT_KERNEL_MT7921E=1
		return 0
	elif grep -q -E -e "^CONFIG_MT76_CORE=(y|m)" "${path_config}" \
		&& \
	( \
		   grep -q -E -e "^CONFIG_MT7925_COMMON=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_MT7925E=(y|m)" "${path_config}" \
	) \
	; then
		export _OT_KERNEL_MT7925E=1
		return 0
	elif grep -q -E -e "^CONFIG_R8169=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_RTW88_CORE=(y|m)" "${path_config}" \
		&& \
	( \
		   grep -q -E -e "^CONFIG_RTW88_8822BE=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW88_8822CE=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW88_8723DE=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW88_8821CE=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW88_PCI=(y|m)" "${path_config}" \
	) \
	; then
		export _OT_KERNEL_RTW88_PCI=1
		return 0
	elif grep -q -E -e "^CONFIG_RTW89=(y|m)" "${path_config}" \
		&& \
	( \
		   grep -q -E -e "^CONFIG_RTW89_8851BE=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW89_8852AE=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW89_8852BE=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW89_8852BTE=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW89_8852CE=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW89_8922AE=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW89_PCI=(y|m)" "${path_config}" \
	) \
	; then
		export _OT_KERNEL_RTW89_PCI=1
		return 0
	fi
	return 1
}

# @FUNCTION: ot-kernel_has_buggy_usb_autosuspend
# @DESCRIPTION:
# Helper to check if it has buggy USB autosuspend.
ot-kernel_has_buggy_usb_autosuspend() {
	#
	# These are alleged buggy.  Some models or generations may be buggy.
	#
	# We increase the coverage for under-reported broken cases to prioritize
	# operational stability over an optimistic working implementation of USB
	# autosuspend.
	#
	if grep -q -E -e "^CONFIG_BT_HCIBTUSB=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_MT76_CORE=(y|m)" "${path_config}" \
		&& \
	( \
		   grep -q -E -e "^CONFIG_MT76_USB=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_MT7921U=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_MT7925U=(y|m)" "${path_config}" \
	) \
	; then
		return 0
	elif grep -q -E -e "^CONFIG_RT2800USB=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_RTW88_CORE=(y|m)" "${path_config}" \
		&& \
	( \
		   grep -q -E -e "^CONFIG_RTW88_8822BU=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW88_8822CU=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW88_8723DU=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW88_8821CU=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW88_USB=(y|m)" "${path_config}" \
	) \
	; then
		return 0
	elif grep -q -E -e "^CONFIG_RTW89=(y|m)" "${path_config}" \
		&& \
	( \
		   grep -q -E -e "^CONFIG_RTW89_8851BU=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW89_8852AU=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW89_8852BU=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW89_8852CU=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW89_8922AU=(y|m)" "${path_config}" \
		|| grep -q -E -e "^CONFIG_RTW89_USB=(y|m)" "${path_config}" \
	) \
	; then
		return 0
	elif grep -q -E -e "^CONFIG_RTL8192CU=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_RTL8XXXU=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_USB_NET_AX8817X=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_USB_NET_CDCETHER=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_USB_RTL8152=(y|m)" "${path_config}" ; then
		return 0
	elif grep -q -E -e "^CONFIG_USB_SERIAL_CH341=(y|m)" "${path_config}" ; then
		return 0
	fi
	return 1
}

# @FUNCTION: ot-kernel_cfg80211_ps_impacted_by_issues
# @DESCRIPTION:
# Checks if the driver is allegedly impacted by CONFIG_CFG80211_DEFAULT_PS
ot-kernel_cfg80211_ps_impacted_by_issues() {
	local L=(
		"CONFIG_ATH9K"
		"CONFIG_ATH9K_HTC"
		"CONFIG_B43"
		"CONFIG_BRCMFMAC"
		"CONFIG_BRCMSMAC"
		"CONFIG_IWLMVM"
		"CONFIG_IWLWIFI"
		"CONFIG_IPW2200"
		"CONFIG_MT76_CORE"
		"CONFIG_MT76_USB"
		"CONFIG_MT76_SDIO"
		"CONFIG_MT7603E"
		"CONFIG_MT7615E"
		"CONFIG_MT7663U"
		"CONFIG_MT7663S"
		"CONFIG_MT76x0E"
		"CONFIG_MT76x0U"
		"CONFIG_MT76x2E"
		"CONFIG_MT76x2U"
		"CONFIG_MT7915E"
		"CONFIG_MT7921E"
		"CONFIG_MT7921S"
		"CONFIG_MT7921U"
		"CONFIG_MT7925E"
		"CONFIG_MT7925U"
		"CONFIG_MT7921_COMMON"
		"CONFIG_MT7921E"
		"CONFIG_MT7921S"
		"CONFIG_MT7921U"
		"CONFIG_MT7996E"
		"CONFIG_RTL8188EE"
		"CONFIG_RTL8192CE"
		"CONFIG_RTL8192CU"
		"CONFIG_RTL8192DE"
		"CONFIG_RTL8192DU"
		"CONFIG_RTL8192EE"
		"CONFIG_RTL8192SE"
		"CONFIG_RTL8723AE"
		"CONFIG_RTL8723BE"
		"CONFIG_RTL8821AE"
		"CONFIG_RTL8XXXU"
		"CONFIG_RTW88"
		"CONFIG_RTW88_CORE"
		"CONFIG_RTW88_8723CS"
		"CONFIG_RTW88_8723DE"
		"CONFIG_RTW88_8723DS"
		"CONFIG_RTW88_8723DU"
		"CONFIG_RTW88_8812AU"
		"CONFIG_RTW88_8814AE"
		"CONFIG_RTW88_8814AU"
		"CONFIG_RTW88_8821CE"
		"CONFIG_RTW88_8821CS"
		"CONFIG_RTW88_8821CU"
		"CONFIG_RTW88_8821AU"
		"CONFIG_RTW88_8822BE"
		"CONFIG_RTW88_8822BS"
		"CONFIG_RTW88_8822BU"
		"CONFIG_RTW88_8822CE"
		"CONFIG_RTW88_8822CS"
		"CONFIG_RTW88_8822CU"
		"CONFIG_RTW89"
		"CONFIG_RTW89_8851BE"
		"CONFIG_RTW89_8851BU"
		"CONFIG_RTW89_8852AE"
		"CONFIG_RTW89_8852AU"
		"CONFIG_RTW89_8852BE"
		"CONFIG_RTW89_8852BU"
		"CONFIG_RTW89_8852BTE"
		"CONFIG_RTW89_8852CE"
		"CONFIG_RTW89_8852CU"
		"CONFIG_RTW89_8922AE"
		"CONFIG_RTW89_8922AU"
		"CONFIG_RTLWIFI"
		"CONFIG_WILC1000"
	)
	local x
	for x in "${L[@]}" ; do
		if grep -q -E -e "^${x}=(y|m)" "${path_config}" ; then
			return 0
		fi
	done
	return 1
}

# @FUNCTION: ot-kernel_set_power_level
# @DESCRIPTION:
# Adjust the power level of the devices
ot-kernel_set_power_level() {
	local power_profile="${1}"
	local form_factor="${2}" # mobile or stationary
	local timer_handling="${3}" # periodic, tickless, tickless-full
	local interactive_critical="${4}"

	local power_level_audio
	local power_level_bt_usb
	local power_level_cpu
	local power_level_display # Sleep state (always-on, suspend, sleep/off)
	local power_level_display_backlight # Mobile or laptop backlight while active phase
	local power_level_io # i2c sensors, hd-audio
	local power_level_led
	local power_level_pci
	local power_level_sata
	local power_level_usb
	local power_level_wifi

	# Allow fine-grain control to limit power for low heat tolerant devices such as CPU, GPU, Wi-Fi
	if [[ "${power_profile}" == "ac" ]] ; then
		power_level_audio=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_AUDIO:-2})
		power_level_bt_usb=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_BT_USB:-2})
		power_level_cpu=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_CPU:-2})
		power_level_display=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_DISPLAY:-2})
		power_level_display_backlight=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_DISPLAY_BACKLIGHT:-2})
		power_level_io=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_IO:-2})
		power_level_led=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_LED:-2})
		power_level_pci=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_PCI:-2})
		power_level_sata=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_SATA:-2})
		power_level_usb=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_USB:-2})
		power_level_wifi=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_WIFI:-2})
	elif [[ "${power_profile}" =~ ("short-boosts"|"conserve"|"scalable") ]] ; then
		power_level_audio=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_AUDIO:-1})
		power_level_bt_usb=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_BT_USB:-1})
		power_level_cpu=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_CPU:-1})
		power_level_display=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_DISPLAY:-1})
		power_level_display_backlight=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_DISPLAY_BACKLIGHT:-1})
		power_level_io=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_IO:-1})
		power_level_led=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_LED:-1})
		power_level_pci=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_PCI:-1})
		power_level_sata=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_SATA:-1})
		power_level_usb=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_USB:-1})
		power_level_wifi=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_WIFI:-1})
	elif [[ "${power_profile}" == "green" ]] ; then
		power_level_audio=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_AUDIO:-0})
		power_level_bt_usb=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_BT_USB:-0})
		power_level_cpu=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_CPU:-0})
		power_level_display=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_DISPLAY:-0})
		power_level_display_backlight=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_DISPLAY_BACKLIGHT:-0})
		power_level_io=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_IO:-0})
		power_level_led=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_LED:-0})
		power_level_pci=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_PCI:-0})
		power_level_sata=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_SATA:-0})
		power_level_usb=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_USB:-0})
		power_level_wifi=$(ot-kernel_canonicalize_power_level ${OT_KERNEL_POWER_LEVEL_WIFI:-0})
	fi

	if (( ${power_level_io} == 2 )) ; then
		: #ot-kernel_n_configopt "CONFIG_PM" # Some drivers need this
	else
		ot-kernel_y_configopt "CONFIG_PM"
	fi

	if ot-kernel_has_acpi_support ; then
		ot-kernel_y_configopt "CONFIG_ACPI"
		ot-kernel_y_configopt "CONFIG_ACPI_PROCESSOR_IDLE"
		ot-kernel_y_configopt "CONFIG_CPU_IDLE"
	elif ot-kernel_has_apm_support ; then
		ot-kernel_y_configopt "CONFIG_APM"
		if [[ "${APM_BOOT:-0}" == "1" ]] ; then
			ot-kernel_y_configopt "CONFIG_APM_DO_ENABLE"
		else
			ot-kernel_n_configopt "CONFIG_APM_DO_ENABLE"
		fi
		if [[ "${APM_CPU_IDLE:-0}" == "1" ]] ; then
			ot-kernel_y_configopt "CONFIG_APM_CPU_IDLE"
		else
			ot-kernel_n_configopt "CONFIG_APM_CPU_IDLE"
		fi
		if [[ "${APM_SCREEN_BLANKING:-0}" == "1" ]] ; then
			ot-kernel_y_configopt "CONFIG_APM_DISPLAY_BLANK"
		else
			ot-kernel_n_configopt "CONFIG_APM_DISPLAY_BLANK"
		fi
	fi

	if (( ${power_level_audio} == 2 )) ; then
		if grep -q -E -e "^CONFIG_SND_DRIVERS=y" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_SND_AC97_POWER_SAVE"
		fi
		if grep -q -E -e "^CONFIG_SND_HDA=y" "${path_config}" && grep -q -E -e "^CONFIG_PM=y" "${path_config}" ; then
			ot-kernel_set_configopt "CONFIG_SND_HDA_POWER_SAVE_DEFAULT" "0"
		fi
	else
		local audio_autosuspend_seconds=${OT_KERNEL_AUTOSUSPEND_SECONDS_AUDIO:-10} # 0 is off (upstream default), 10 is suggested upstream
		if grep -q -E -e "^CONFIG_SND_DRIVERS=y" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_SND_AC97_POWER_SAVE"
			ot-kernel_set_configopt "CONFIG_SND_AC97_POWER_SAVE_DEFAULT" "${audio_autosuspend_seconds}"

		fi
		if grep -q -E -e "^CONFIG_SND_HDA=y" "${path_config}" && grep -q -E -e "^CONFIG_PM=y" "${path_config}" ; then
			ot-kernel_set_configopt "CONFIG_SND_HDA_POWER_SAVE_DEFAULT" "${audio_autosuspend_seconds}"
		fi
	fi

	if ot-kernel_has_buggy_pci_powersave ; then
ewarn "Detected possibly buggy wireless driver.  Forcing performance mode to avoid PCIE powersave for mitigation against unstable disconnects."
		power_level_pci=2
	fi

	if (( ${power_level_pci} == 2 )) ; then
		if grep -q -E -e "^CONFIG_PCI=y" "${path_config}" ; then
			if grep -q -E -e "^CONFIG_PCIEASPM=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_PCIEASPM_PERFORMANCE"
			fi
			ot-kernel_n_configopt "CONFIG_PCIE_THERMAL"
		fi
	elif (( ${power_level_pci} == 1 )) ; then
		if grep -q -E -e "^CONFIG_PCI=y" "${path_config}" ; then
			if grep -q -E -e "^CONFIG_PCIEASPM=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_PCIEASPM_POWERSAVE"
			fi
			ot-kernel_y_configopt "CONFIG_THERMAL"
			ot-kernel_y_configopt "CONFIG_PCIE_THERMAL"
		fi
	else
		if grep -q -E -e "^CONFIG_PCI=y" "${path_config}" ; then
			if grep -q -E -e "^CONFIG_PCIEASPM=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_PCIEASPM_POWER_SUPERSAVE"
			fi
			ot-kernel_y_configopt "CONFIG_THERMAL"
			ot-kernel_y_configopt "CONFIG_PCIE_THERMAL"
		fi
	fi

	# CONFIG_CPU_FREQ vs CONFIG_CPU_FREQ_THERMAL
	# CONFIG_CPU_FREQ - for system load or user preferences
	# CONFIG_CPU_FREQ_THERMAL - for overheating

	# CONFIG_CPU_IDLE_THERMAL vs CONFIG_ACPI_PROCESSOR_IDLE
	# CONFIG_ACPI_PROCESSOR_IDLE - mwait/halt/hlt during idle period
	# CONFIG_CPU_IDLE_THERMAL - mwait/halt/hlt during active period

	# CONFIG_ACPI is not not mutually exclusive with CONFIG_CPU_THERMAL
	# CONFIG_CPU_FREQ_THERMAL and CONFIG_CPU_IDLE_THERMAL has precedence over ACPI frequency/idle control
	if ot-kernel_has_acpi_support || ot-kernel_has_open_firmware_thermal_support ; then
		ot-kernel_y_configopt "CONFIG_THERMAL"
		ot-kernel_y_configopt "CONFIG_OF"
		ot-kernel_y_configopt "CONFIG_THERMAL_OF"
		ot-kernel_y_configopt "CONFIG_CPU_THERMAL" # CPU frequency change
		if (( ${interactive_critical} == 0 )) ; then
			ot-kernel_y_configopt "CONFIG_IDLE_INJECT"
			ot-kernel_y_configopt "CONFIG_CPU_IDLE_THERMAL"
		fi
	fi

	if ot-kernel_has_cpu_freq ; then
		if (( ${power_level_cpu} == 2 )) ; then
			ot-kernel_unset_all_cpu_freq_default_gov
			ot-kernel_y_configopt "CONFIG_CPU_FREQ"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_PERFORMANCE"
			ot-kernel_n_configopt "CONFIG_NO_HZ"
			ot-kernel_n_configopt "CONFIG_WQ_POWER_EFFICIENT_DEFAULT"

			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				:
			fi
		elif (( ${power_level_cpu} == 1 )) ; then
			ot-kernel_unset_all_cpu_freq_default_gov

			if grep -q -E -e "^CONFIG_X86_INTEL_PSTATE=y" "${path_config}" ; then
				ot-kernel_y_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_SCHEDUTIL"
			else
				if [[ "${power_profile}" == "scalable" ]] ; then
					ot-kernel_y_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_SCHEDUTIL"
				elif [[ "${power_profile}" == "conserve" ]] ; then
					ot-kernel_y_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_CONSERVATIVE"
				elif [[ "${power_profile}" == "short-boosts" ]] ; then
					ot-kernel_y_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_ONDEMAND"
				else
					ot-kernel_y_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_SCHEDUTIL"
				fi
			fi

			if [[ "${power_profile}" == "scalable" ]] ; then
				ot-kernel_n_configopt "CONFIG_WQ_POWER_EFFICIENT_DEFAULT"
			else
				ot-kernel_y_configopt "CONFIG_WQ_POWER_EFFICIENT_DEFAULT"
			fi

			ot-kernel_y_configopt "CONFIG_CPU_FREQ"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_CONSERVATIVE"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_ONDEMAND"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_PERFORMANCE"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_POWERSAVE"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_SCHEDUTIL"
			ot-kernel_y_configopt "CONFIG_NO_HZ"
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				:
			fi
		else
			ot-kernel_unset_all_cpu_freq_default_gov
			ot-kernel_y_configopt "CONFIG_CPU_FREQ"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_DEFAULT_GOV_POWERSAVE"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_CONSERVATIVE"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_ONDEMAND"
			ot-kernel_y_configopt "CONFIG_CPU_FREQ_GOV_POWERSAVE"
			ot-kernel_y_configopt "CONFIG_NO_HZ"
			ot-kernel_y_configopt "CONFIG_WQ_POWER_EFFICIENT_DEFAULT"
			if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
				:
			fi
		fi
	fi

	# For SoC MCs, mobile GPUs
	if ot-kernel_has_dvfs ; then
		if (( ${power_level_cpu} == 2 )) ; then
			ot-kernel_y_configopt "CONFIG_PM_DEVFREQ"
			ot-kernel_y_configopt "CONFIG_PM_OPP"
			ot-kernel_y_configopt "CONFIG_DEVFREQ_GOV_PERFORMANCE"
		elif (( ${power_level_cpu} == 1 )) ; then
			ot-kernel_y_configopt "CONFIG_PM_DEVFREQ"
			ot-kernel_y_configopt "CONFIG_PM_OPP"
			ot-kernel_y_configopt "CONFIG_DEVFREQ_GOV_SIMPLE_ONDEMAND"
			ot-kernel_y_configopt "CONFIG_DEVFREQ_GOV_USERSPACE"
			ot-kernel_y_configopt "CONFIG_DEVFREQ_THERMAL"
		else
			ot-kernel_y_configopt "CONFIG_PM_DEVFREQ"
			ot-kernel_y_configopt "CONFIG_PM_OPP"
			ot-kernel_y_configopt "CONFIG_DEVFREQ_GOV_POWERSAVE"
			ot-kernel_y_configopt "CONFIG_DEVFREQ_THERMAL"
		fi
		local DVFS_EVENTS=(
			"ARM_EXYNOS_BUS_DEVFREQ"
			"ARM_RK3399_DMC_DEVFREQ"
			"DEVFREQ_EVENT_EXYNOS_NOCP"
			"DEVFREQ_EVENT_EXYNOS_PPMU"
			"DEVFREQ_EVENT_ROCKCHIP_DFI"
			"EXYNOS5422_DMC"
		)
		local found_dvfs_events=0
		local x
		for x in ${DVFS_EVENTS[@]} ; do
			if grep -q -E -e "^CONFIG_${x}=y" "${path_config}" ; then
				found_dvfs_events=1
				break
			fi
		done
		if (( ${found_dvfs_events} == 1 )) ; then
			ot-kernel_y_configopt "CONFIG_PM_DEVFREQ_EVENT"
		fi
	fi

	# Outputs jitter and power which is why you cannot just simply classify in the above block
	if [[ "${timer_handling}" == "periodic" ]] ; then
		ot-kernel_y_configopt "CONFIG_HZ_PERIODIC"
	elif [[ "${timer_handling}" == "tickless" ]] ; then
		ot-kernel_y_configopt "CONFIG_NO_HZ_IDLE"
	elif [[ "${timer_handling}" == "tickless-full" ]] ; then
		if \
			   grep -q -E -e "^CONFIG_SMP=y" "${path_config}" \
			&& grep -q -E -e "^CONFIG_HAVE_CONTEXT_TRACKING_USER=y" "${path_config}" \
			&& grep -q -E -e "^CONFIG_HAVE_VIRT_CPU_ACCOUNTING_GEN=y" "${path_config}" \
		; then
			ot-kernel_set_kconfig_no_hz_full
		else
			ot-kernel_y_configopt "CONFIG_NO_HZ_IDLE"
		fi
	fi

	ot-kernel_unset_thermal_govenor_defaults

	local thermal_governors=${OT_KERNEL_THERMAL_GOVERNORS:-step_wise}
	if [[ "${thermal_governors}" =~ ^"bang_bang" ]] ; then
		ot-kernel_y_configopt "CONFIG_THERMAL_DEFAULT_GOV_BANG_BANG"
	elif [[ "${thermal_governors}" =~ ^"fair_share" ]] ; then
		ot-kernel_y_configopt "CONFIG_THERMAL_DEFAULT_GOV_FAIR_SHARE"
	elif [[ "${thermal_governors}" =~ ^"step_wise" ]] ; then
		ot-kernel_y_configopt "CONFIG_THERMAL_DEFAULT_GOV_STEP_WISE"
	elif [[ "${thermal_governors}" =~ ^"power_allocator" ]] ; then
		ot-kernel_y_configopt "CONFIG_THERMAL_DEFAULT_GOV_POWER_ALLOCATOR"
	elif [[ "${thermal_governors}" =~ ^"user_space" ]] ; then
		ot-kernel_y_configopt "CONFIG_THERMAL_DEFAULT_GOV_USER_SPACE"
	fi

	ot-kernel_unset_configopt "CONFIG_THERMAL_GOV_STEP_WISE"
	ot-kernel_unset_configopt "CONFIG_THERMAL_GOV_FAIR_SHARE"
	ot-kernel_unset_configopt "CONFIG_THERMAL_GOV_USER_SPACE"
	ot-kernel_unset_configopt "CONFIG_THERMAL_GOV_POWER_ALLOCATOR"
	ot-kernel_unset_configopt "CONFIG_THERMAL_GOV_BANG_BANG"

	if [[ "${thermal_governors}" =~ "bang_bang" ]] ; then
		ot-kernel_y_configopt "CONFIG_THERMAL_GOV_BANG_BANG"
	fi
	if [[ "${thermal_governors}" =~ "fair_share" ]] ; then
		ot-kernel_y_configopt "CONFIG_THERMAL_GOV_FAIR_SHARE"
	fi
	if [[ "${thermal_governors}" =~ "power_allocator" ]] ; then
		if ot-kernel_has_cpu_freq ; then
			ot-kernel_y_configopt "CONFIG_CPU_FREQ"
		fi
		if ot-kernel_has_dvfs ; then
			ot-kernel_y_configopt "CONFIG_PM_DEVFREQ"
		fi

		ot-kernel_y_configopt "CONFIG_ENERGY_MODEL"
		ot-kernel_y_configopt "CONFIG_THERMAL_GOV_POWER_ALLOCATOR"
	fi
	if [[ "${thermal_governors}" =~ "step_wise" ]] ; then
		ot-kernel_y_configopt "CONFIG_THERMAL_GOV_STEP_WISE"
	fi
	if [[ "${thermal_governors}" =~ "user_space" ]] ; then
		ot-kernel_y_configopt "CONFIG_THERMAL_GOV_USER_SPACE"
	fi

	if (( ${power_level_usb} == 2 )) ; then
		ot-kernel_set_configopt "CONFIG_USB_AUTOSUSPEND_DELAY" "-1" # disable
	else
		local usb_autosuspend_seconds
		if ot-kernel_has_buggy_usb_autosuspend ; then
ewarn "Detected possibly buggy wireless driver.  Force disabling USB power autosuspend for mitigation against unstable disconnects."
			usb_autosuspend_seconds=-1
		else
			usb_autosuspend_seconds=${OT_KERNEL_AUTOSUSPEND_SECONDS_USB:-2}
		fi
ewarn "If using an out-of-tree USB driver package, setting OT_KERNEL_AUTOSUSPEND_SECONDS_USB=-1 may help mitigate unstable disconnects."
		ot-kernel_set_configopt "CONFIG_USB_AUTOSUSPEND_DELAY" "${usb_autosuspend_seconds}"
	fi

	local allow_mobile_lpm_policy_changes=0
	if \
		   grep -q -E -e "^CONFIG_ATA=(y|m)" "${path_config}" \
		&& grep -q -E -e "^CONFIG_HAS_DMA=(y|m)" "${path_config}" \
		&& grep -q -E -e "^CONFIG_SATA_AHCI=(y|m)" "${path_config}" \
	; then
		allow_mobile_lpm_policy_changes=1
	fi

	local sata_lpm="${OT_KERNEL_SATA_LPM}"
	if [[ -n "${sata_lpm}" ]] ; then
		case "${sata_lpm}" in
			[0-5])
				;;
			*)
eerror
eerror "OT_KERNEL_SATA_LPM is invalid.  Acceptable values"
eerror
eerror "0 - Use firmware settings"
eerror "1 - Max performance"
eerror "2 - Medium power savings"
eerror "3 - Medium power savings with HDD/SSD power management enabled [upstream default]"
eerror "4 - High power savings with HDD/SSD power management enabled"
eerror "5 - Highest power savings with HDD/SSD power management enabled"
eerror
eerror "OT_KERNEL_SATA_LPM >= 3 may cause freezes that result in data loss."
eerror "OT_KERNEL_SATA_LPM >= 4 may cause disk corruption with some disks."
eerror "Use a secure safer option [0-2] to avoid Data Tampering (DT) or Denial of Service (DoS) vulnerabilities."
eerror "Using HDD power management may lower lifespan."
eerror
				die
				;;
		esac
		if (( ${sata_lpm} >= 3 )) ; then
ewarn "OT_KERNEL_SATA_LPM >= 3 may cause freezes that result in data loss."
ewarn "OT_KERNEL_SATA_LPM >= 3 enables HDD/SSD power management which may lower HDD lifespan."
			if (( ${sata_lpm} == 3 )) ; then
einfo "OT_KERNEL_SATA_LPM=3 uses the kernel default value.  For most users, this is not an issue."
			fi
		fi
		if (( ${sata_lpm} >= 4 )) ; then
ewarn "OT_KERNEL_SATA_LPM >= 4 may cause disk corruption with some disks."
ewarn "Use a secure safer option [0-2] to avoid Data Tampering (DT) or Denial of Service (DoS) vulnerabilities."
		fi
		if (( ${allow_mobile_lpm_policy_changes} == 1 )) ; then
			ot-kernel_set_configopt "CONFIG_SATA_MOBILE_LPM_POLICY" "${sata_lpm}"
		fi
	else
		if (( ${allow_mobile_lpm_policy_changes} == 0 )) ; then
			:
		elif (( ${power_level_sata} == 2 )) ; then
			ot-kernel_set_configopt "CONFIG_SATA_MOBILE_LPM_POLICY" "1"
		elif (( ${power_level_sata} == 1 )) ; then
			ot-kernel_set_configopt "CONFIG_SATA_MOBILE_LPM_POLICY" "2"
		else
			ot-kernel_set_configopt "CONFIG_SATA_MOBILE_LPM_POLICY" "3" # 3 is the upstream default
ewarn "OT_KERNEL_POWER_LEVEL_SATA is set to the lowest-power (0) which may cause freezes that result in data loss."
ewarn "OT_KERNEL_POWER_LEVEL_SATA is set to the lowest-power (0) enables HDD/SSD power management which may lower HDD lifespan."
ewarn "Use a secure safer option [0-2] to avoid Data Tampering (DT) or Denial of Service (DoS) vulnerabilities."
einfo "OT_KERNEL_POWER_LEVEL_SATA=0 uses the kernel default value.  For most users, this is not an issue."
		fi
	fi

	if ot-kernel_cfg80211_ps_impacted_by_issues ; then
ewarn "Detected impacted wireless device.  Disabling CFG80211 powersave."
		power_level_wifi=2
	fi

	if (( ${power_level_wifi} == 2 )) ; then
		if grep -q -E -e "^CONFIG_CFG80211=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_CFG80211_DEFAULT_PS"
		fi
	else
		if grep -q -E -e "^CONFIG_CFG80211=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_CFG80211_DEFAULT_PS"
		fi
	fi

	if (( ${power_level_bt_usb} == 2 )) ; then
		if grep -q -E -e "^CONFIG_BT_HCIBTUSB=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_BT_HCIBTUSB_AUTOSUSPEND"
		fi
	else
		if grep -q -E -e "^CONFIG_BT_HCIBTUSB=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_BT_HCIBTUSB_AUTOSUSPEND"
		fi
	fi

	if (( ${power_level_cpu} == 2 )) ; then
	# Avoid latency cost to operate at full speed Hz
		if grep -q -E -e "^CONFIG_USB_XHCI_HCD=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_USB_XHCI_SIDEBAND"
		fi
		ot-kernel_n_configopt "CONFIG_RCU_LAZY"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "rcutree.enable_rcu_lazy=[01]"

		if [[ \
			   "${work_profile}" == "digital-audio-workstation" \
			|| "${work_profile}" == "musical-live-performance" \
			|| "${work_profile}" == "pi-deep-learning" \
			|| "${work_profile}" == "pi-music-production" \
			|| "${work_profile}" == "radio-broadcaster" \
			|| "${work_profile}" == "hpc-realtime" \
			|| "${work_profile}" == "ros" \
			|| "${work_profile}" == "voip" \
		]] ; then
	# Reduce jitter for both hard-realtime or soft-realtime
	# RCU_NOCB_CPU is already enabled for work profiles.
			:
		else
			ot-kernel_n_configopt "CONFIG_RCU_NOCB_CPU"
			ot-kernel_n_configopt "CONFIG_RCU_NOCB_CPU_DEFAULT_ALL"
			ot-kernel_unset_pat_kconfig_kernel_cmdline "rcu_nocbs=all"
		fi
	else
		if grep -q -E -e "^CONFIG_USB_XHCI_HCD=(y|m)" "${path_config}" ; then
	# Put the CPU to sleep if possible.
			ot-kernel_y_configopt "CONFIG_USB_XHCI_SIDEBAND"
		fi

		if (( ${interactive_critical} == 1 )) ; then
			ot-kernel_n_configopt "CONFIG_RCU_LAZY"
		elif [[ \
			   "${work_profile}" == "digital-audio-workstation" \
			|| "${work_profile}" == "musical-live-performance" \
			|| "${work_profile}" == "pi-deep-learning" \
			|| "${work_profile}" == "pi-music-production" \
			|| "${work_profile}" == "radio-broadcaster" \
			|| "${work_profile}" == "hpc-realtime" \
			|| "${work_profile}" == "ros" \
			|| "${work_profile}" == "voip" \
		]] ; then
	# Hard-realtime or soft-realtime
			ot-kernel_n_configopt "CONFIG_RCU_LAZY"

	# Reduce jitter for both hard-realtime or soft-realtime
	# RCU_NOCB_CPU is already enabled for work profiles.
		else
	# Power efficient idle
			ot-kernel_y_configopt "CONFIG_RCU_EXPERT"
			ot-kernel_y_configopt "CONFIG_RCU_LAZY"
			ot-kernel_set_kconfig_kernel_cmdline "rcutree.enable_rcu_lazy=1"

			if ot-kernel_has_heterogeneous_power_cores ; then
	# Power efficient core offloading
				ot-kernel_y_configopt "CONFIG_RCU_NOCB_CPU"
				ot-kernel_y_configopt "CONFIG_RCU_NOCB_CPU_DEFAULT_ALL"
				ot-kernel_y_configopt "CONFIG_TREE_RCU"
			else
				ot-kernel_n_configopt "CONFIG_RCU_NOCB_CPU"
				ot-kernel_n_configopt "CONFIG_RCU_NOCB_CPU_DEFAULT_ALL"
				ot-kernel_unset_pat_kconfig_kernel_cmdline "rcu_nocbs=all"
			fi
		fi
	fi

	if (( ${power_level_led} == 1 )) && [[ "${timer_handling}" != "tickless-full" ]] ; then # Prevent realtime jitter
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "backlight" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_BACKLIGHT"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "camera" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_CAMERA"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "cpu" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_CPU"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "disk" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_DISK"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "events" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_ONESHOT"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "heartbeat" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_HEARTBEAT"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "input" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_INPUT_EVENTS"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "netdev" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_NETDEV"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "default-on" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_DEFAULT_ON"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "panic" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_PANIC"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "pattern" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_PATTERN"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "timer" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_TIMER"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "systemwide-activity" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_ACTIVITY"
		fi
		if [[ "${OT_KERNEL_LED_EVENTS}" =~ "tty" ]] ; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGER_TTY"
		fi

		if [[ "${arch}" == "parisc" || "${arch}" == "parisc64" ]] ; then
			ot-kernel_y_configopt "CONFIG_CHASSIS_LCD_LED"
		fi
		if \
			   grep -q -E -e "^CONFIG_BT=(y|m)" "${path_config}" \
			&& grep -q -E -e "^CONFIG_NET=(y|m)" "${path_config}" \
		; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_CLASS"
			ot-kernel_y_configopt "CONFIG_BT_LEDS"
		fi
		if \
			   grep -q -E -e "^CONFIG_INET=(y|m)" "${path_config}" \
			&& grep -q -E -e "^CONFIG_NET=(y|m)" "${path_config}" \
			&& grep -q -E -e "^CONFIG_NETFILTER=(y|m)" "${path_config}" \
			&& grep -q -E -e "^CONFIG_NETFILTER_XTABLES=(y|m)" "${path_config}" \
			&& grep -q -E -e "^CONFIG_NETFILTER_ADVANCED=(y|m)" "${path_config}" \
		; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_CLASS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_NETFILTER_XT_TARGET_LED"
		fi
		if \
			   grep -q -E -e "^CONFIG_NET=(y|m)" "${path_config}" \
			&& grep -q -E -e "^CONFIG_MAC80211=(y|m)" "${path_config}" \
			&& grep -q -E -e "^CONFIG_WIRELESS=(y|m)" "${path_config}" \
		; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_CLASS"
			ot-kernel_y_configopt "CONFIG_MAC80211_LEDS"
		fi
		if \
			   grep -q -E -e "^CONFIG_USB=(y|m)" "${path_config}" \
			&& grep -q -E -e "^CONFIG_USB_SUPPORT=(y|m)" "${path_config}" \
		; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_USB_LEDS_TRIGGER_USBPORT" # option
			ot-kernel_y_configopt "CONFIG_USB_LED_TRIG" # option
		fi
		if \
			   grep -q -E -e "^CONFIG_NETDEVICES=(y|m)" "${path_config}" \
			&& grep -q -E -e "^CONFIG_PHYLIB=(y|m)" "${path_config}" \
		; then
			ot-kernel_y_configopt "CONFIG_NEW_LEDS"
			ot-kernel_y_configopt "CONFIG_LEDS_TRIGGERS"
			ot-kernel_y_configopt "CONFIG_LED_TRIGGER_PHY"
		fi

	else
	# The LEDs are turned off on performance to reduce latency.
		ot-kernel_n_configopt "CONFIG_BT_LEDS"
		ot-kernel_n_configopt "CONFIG_CHASSIS_LCD_LED"
		ot-kernel_n_configopt "CONFIG_LED_TRIGGER_PHY"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_ACTIVITY"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_BACKLIGHT"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_CAMERA"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_CPU"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_DEFAULT_ON"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_DISK"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_HEARTBEAT"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_INPUT_EVENTS"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_NETDEV"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_ONESHOT"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_PANIC"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_PATTERN"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_TIMER"
		ot-kernel_n_configopt "CONFIG_LEDS_TRIGGER_TTY"
		ot-kernel_n_configopt "CONFIG_MAC80211_LEDS"
		ot-kernel_n_configopt "CONFIG_NETFILTER_XT_TARGET_LED"
		ot-kernel_n_configopt "CONFIG_NET_DSA_MV88E6XXX_LEDS"
		ot-kernel_n_configopt "CONFIG_NET_DSA_QCA8K_LEDS_SUPPORT"
		ot-kernel_n_configopt "CONFIG_USB_LED_TRIG"
		ot-kernel_n_configopt "CONFIG_USB_LEDS_TRIGGER_USBPORT"
	fi

	if (( ${power_level_display} == 2 )) ; then
	# Always on
		if ot-kernel_has_acpi_support ; then
			ot-kernel_n_configopt "CONFIG_ACPI_VIDEO"
		fi
	elif (( ${power_level_display} == 1 )) ; then
	# Light suspend
		if ot-kernel_has_acpi_support ; then
			ot-kernel_y_configopt "CONFIG_ACPI_VIDEO"
		fi
	elif (( ${power_level_display} == 0 )) ; then
	# Deep suspend
		if ot-kernel_has_acpi_support ; then
			ot-kernel_y_configopt "CONFIG_ACPI_VIDEO"
		fi
	fi

	if (( ${power_level_display_backlight} == 2 )) ; then
		if ot-kernel_has_acpi_support ; then
			ot-kernel_n_configopt "CONFIG_ACPI_VIDEO"
		fi
		if grep -q -E -e "^CONFIG_DRM_NOUVEAU=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_DRM_NOUVEAU_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_FB_ATY=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_FB_ATY_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_FB_ATY128=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_FB_ATY128_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_FB_NVIDIA=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_FB_NVIDIA_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_FB_RADEON=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_FB_RADEON_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_FB_RIVA=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_FB_RIVA_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_HID_PICOLCD=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_HID_PICOLCD_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_X86_PLATFORM_DEVICES=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_NVIDIA_WMI_EC_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_X86_PLATFORM_DRIVERS_DELL=(y|m)" "${path_config}" ; then
			ot-kernel_n_configopt "CONFIG_DELL_UART_BACKLIGHT"
		fi
	else
		if ot-kernel_has_acpi_support ; then
			ot-kernel_y_configopt "CONFIG_ACPI_VIDEO"
			ot-kernel_y_configopt "CONFIG_ACPI_WMI"
			ot-kernel_y_configopt "CONFIG_BACKLIGHT_CLASS_DEVICE"
		fi
		if grep -q -E -e "^CONFIG_DRM_NOUVEAU=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_DRM_NOUVEAU_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_FB_3DFX=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_FB_3DFX_I2C"
		fi
		if grep -q -E -e "^CONFIG_FB_ATY=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_FB_ATY_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_FB_ATY128=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_FB_ATY128_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_FB_CYBER2000=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_FB_CYBER2000_DDC"
		fi
		if grep -q -E -e "^CONFIG_FB_I810=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_FB_I810_GTF"
			ot-kernel_y_configopt "CONFIG_FB_I810_I2C"
		fi
		if grep -q -E -e "^CONFIG_FB_MATROX=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_FB_MATROX_I2C"
		fi
		if grep -q -E -e "^CONFIG_FB_NVIDIA=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_FB_NVIDIA_BACKLIGHT"
			ot-kernel_y_configopt "CONFIG_FB_NVIDIA_I2C"
		fi
		if grep -q -E -e "^CONFIG_FB_RADEON=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_FB_RADEON_BACKLIGHT"
			ot-kernel_y_configopt "CONFIG_FB_RADEON_I2C"
		fi
		if grep -q -E -e "^CONFIG_FB_RIVA=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_FB_RIVA_BACKLIGHT"
			ot-kernel_y_configopt "CONFIG_FB_RIVA_I2C"
		fi
		if grep -q -E -e "^CONFIG_FB_S3=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_FB_S3_DDC"
		fi
		if grep -q -E -e "^CONFIG_FB_SAVAGE=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_FB_SAVAGE_I2C"
		fi
		if grep -q -E -e "^CONFIG_HID_PICOLCD=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_HID_PICOLCD_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_X86_PLATFORM_DEVICES=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_NVIDIA_WMI_EC_BACKLIGHT"
		fi
		if grep -q -E -e "^CONFIG_X86_PLATFORM_DRIVERS_DELL=(y|m)" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_DELL_UART_BACKLIGHT"
			ot-kernel_y_configopt "CONFIG_SERIAL_DEV_BUS"
		fi
		if \
			   grep -q -E -e "^CONFIG_ADB_PMU=(y|m)" "${path_config}" \
			&& grep -q -E -e "^CONFIG_PPC_PMAC=(y|m)" "${path_config}" \
			&& grep -q -E -e "^CONFIG_FB=(y|m)" "${path_config}" \
		; then
			ot-kernel_y_configopt "CONFIG_PMAC_BACKLIGHT"
		fi
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_work_profile
# @DESCRIPTION:
# Configures the default power policies and latencies for the kernel.
ot-kernel_set_kconfig_work_profile() {
	local power_profile="ac"
	local form_factor="stationary"
	local timer_handling="periodic"
	local interactive_critical=0
	FALLBACK_PREEMPT=""
	FALLBACK_PREEMPT_IS_RT_WORK_PROFILE=0
einfo "Using the ${work_profile} work profile"
	if [[ \
		   "${work_profile}" == "custom" \
		|| "${work_profile}" == "manual" \
	]] ; then
		:
	else
einfo "Changed .config to use the ${work_profile} work profile"
		ot-kernel_set_kconfig_work_profile_init
	fi

	if [[ \
		   "${work_profile}" =~ "green" \
		|| "${work_profile}" =~ "solar" \
	]] \
		&& \
	use debug \
	; then
ewarn
ewarn "OT_KERNEL_WORK_PROFILE=${OT_KERNEL_WORK_PROFILE} should use"
ewarn "disable/remove USE=debug to improve energy reduction."
ewarn
	fi

	if ot-kernel_use "rt" ; then
		if [[ \
			-z "${work_profile}" \
			|| "${work_profile}" == "custom" \
			|| "${work_profile}" == "digital-audio-workstation" \
			|| "${work_profile}" == "manual" \
			|| "${work_profile}" == "musical-live-performance" \
			|| "${work_profile}" == "pi-deep-learning" \
			|| "${work_profile}" == "pi-music-production" \
			|| "${work_profile}" == "radio-broadcaster" \
			|| "${work_profile}" == "hpc-realtime" \
			|| "${work_profile}" == "ros" \
			|| "${work_profile}" == "voip" \
		]] ; then
			:
		else
ewarn "rt should be removed from OT_KERNEL_USE for OT_KERNEL_WORK_PROFILE=${work_profile} and for OT_KERNEL_EXTRAVERSION=\"${extraversion}\"."
		fi
	fi

	if [[ "${work_profile}" == "arcade" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"arcade\" is deprecated.  Use either pi-gaming or pro-gaming instead."
		die
	elif [[ "${work_profile}" == "lan-tournament" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"lan-tournament\" is deprecated.  Use gaming-tournament instead."
		die
	elif [[ "${work_profile}" == "sbc" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"sbc\" is deprecated.  Use pi-audio-player, pi-deep-learning, pi-gaming, pi-music-production, pi-video-player, pi-web-browser instead."
		die
	elif [[ "${work_profile}" == "streamer-desktop" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"streamer-desktop\" is deprecated.  Use live-video-reporter or streamer-gamer instead."
		die
	elif [[ "${work_profile}" == "live-video-reporting" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"live-video-reporting\" is deprecated.  Use live-video-reporter instead."
		die
	elif [[ "${work_profile}" == "streamer-gamer" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"streamer-gamer\" is deprecated.  Use live-gamer-streamer instead."
		die
	elif [[ "${work_profile}" == "streamer-reporter" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"streamer-reporter\" is deprecated.  Use live-video-reporter instead."
		die
	elif [[ "${work_profile}" == "tournament" ]] ; then
# Prevent ambiguous connection to robotics tournament.
ewarn "OT_KERNEL_WORK_PROFILE=\"tournament\" is deprecated.  Use gaming-tournament instead."
		die
	elif [[ "${work_profile}" == "video-smartphone" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"video-smartphone\" is deprecated.  Use smartphone or smartphone-voice instead."
		die
	elif [[ "${work_profile}" == "video-tablet" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"video-tablet\" is deprecated.  Use tablet instead."
		die
	elif [[ "${work_profile}" == "http-server-relaxed" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"web-server\" is deprecated.  Use either distributed-computing-server, file-server, media-server, website-enterprise, website-interactive, website-small instead."
		die
	elif [[ "${work_profile}" == "http-server-busy" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"web-server\" is deprecated.  Use either distributed-computing-server, file-server, media-server, website-enterprise, website-interactive, website-small instead."
		die
	elif [[ "${work_profile}" == "web-server" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"web-server\" is deprecated.  Use either distributed-computing-server, file-server, media-server, website-enterprise, website-interactive, website-small instead."
		die
	elif [[ "${work_profile}" == "http-server" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"http-server\" is deprecated.  Use either website-enterprise, website-interactive, website-small instead."
		die
	elif [[ "${work_profile}" == "green-hpc" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"green-hpc\" has been renamed to hpc-green."
		die
	elif [[ "${work_profile}" == "greenest-hpc" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"greenest-hpc\" has been renamed to hpc-green."
		die
	elif [[ "${work_profile}" == "realtime-hpc" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"realtime-hpc\" has been renamed to hpc-realtime."
		die
	elif [[ "${work_profile}" == "throughput-hpc" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"throughput-hpc\" has been renamed to hpc-throughput."
		die
	elif [[ "${work_profile}" == "desktop-guest-vm" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"desktop-guest-vm\" has been renamed to vm-guest-desktop."
		die
	elif [[ "${work_profile}" == "gaming-guest-vm" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"desktop-guest-vm\" has been renamed to vm-guest-gaming."
		die
	elif [[ "${work_profile}" == "greenest-pc" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"greenest-pc\" has been renamed to green-pc."
		die
	elif [[ "${work_profile}" == "hpc-greenest" ]] ; then
ewarn "OT_KERNEL_WORK_PROFILE=\"hpc-greenest\" has been renamed to hpc-green."
		die
	fi

	if [[ "${work_profile}" == "dss" ]] ; then
ewarn "The dss work profile is experimental and in development."
	fi

	if [[ \
		-z "${work_profile}" \
		|| "${work_profile}" == "custom" \
		|| "${work_profile}" == "manual" \
	]] ; then
		ot-kernel_iosched_custom
	elif [[ \
		   "${work_profile}" == "smartphone" \
		|| "${work_profile}" == "smartphone-voice" \
		|| "${work_profile}" == "tablet" \
	]] ; then
		power_profile="short-boosts"
		form_factor="mobile"
		timer_handling="tickless"
		_OT_KERNEL_FORCE_SWAP_OFF="1"
		ot-kernel_set_kconfig_set_video_timer_hz # For webcams or streaming video
		ot-kernel_y_configopt "CONFIG_SUSPEND"
		if [[ "${work_profile}" == "smartphone-voice" ]] ; then
			ot-kernel_set_preempt "CONFIG_PREEMPT"
		else
			ot-kernel_set_preempt "CONFIG_PREEMPT_NONE"
		fi
		ot-kernel_set_rcu_powersave
		ot-kernel_iosched_lowest_power
	elif [[ \
		   "${work_profile}" == "laptop" \
		|| "${work_profile}" == "green-pc" \
		|| "${work_profile}" == "solar-desktop" \
		|| "${work_profile}" == "touchscreen-laptop" \
	]] ; then
		if [[ "${work_profile}" =~ ("green-pc"|"solar-desktop") ]] ; then
			power_profile="green"
		elif [[ "${work_profile}" =~ ("touchscreen-laptop") ]] ; then
			power_profile="short-boosts"
		else
			power_profile="conserve"
		fi
		if [[ "${work_profile}" =~ ("laptop") ]] ; then
			form_factor="mobile"
		fi
		timer_handling="tickless"
		ot-kernel_set_kconfig_set_video_timer_hz # For power savings
		ot-kernel_y_configopt "CONFIG_SUSPEND"
		ot-kernel_y_configopt "CONFIG_HIBERNATION"
		if ot-kernel_has_acpi_support ; then
			ot-kernel_y_configopt "CONFIG_ACPI"
			ot-kernel_y_configopt "CONFIG_INPUT"
			ot-kernel_y_configopt "CONFIG_ACPI_BUTTON"
			ot-kernel_y_configopt "CONFIG_ACPI_BATTERY"
			ot-kernel_y_configopt "CONFIG_ACPI_AC"
		fi
		ot-kernel_set_preempt "CONFIG_PREEMPT_NONE"
		if [[ "${work_profile}" == "laptop" ]] ; then
			ot-kernel_y_configopt "CONFIG_VGA_SWITCHEROO"
		fi
		ot-kernel_set_rcu_powersave
		ot-kernel_iosched_lowest_power
		if [[ "${work_profile}" == "laptop" ]] ; then
			OT_KERNEL_SWAP=${OT_KERNEL_SWAP:-"1"}
		fi
	elif [[ \
		   "${work_profile}" == "casual-gaming-laptop" \
		|| "${work_profile}" == "gpu-gaming-laptop" \
		|| "${work_profile}" == "pi-gaming" \
		|| "${work_profile}" == "solar-gaming" \
	]] ; then
		# It is assumed that the other laptop/solar-desktop profile is built also.
		if [[ "${work_profile}" =~ "pi" ]] ; then
			power_profile="ac"
		else
			power_profile="scalable"
		fi
		if [[ "${work_profile}" == "solar-gaming" ]] ; then
			form_factor="stationary"
		else
			form_factor="mobile"
		fi
		timer_handling="tickless"
		if [[ \
			   "${work_profile}" == "gpu-gaming-laptop" \
			|| "${work_profile}" == "solar-gaming" \
		]] ; then
	# 3D allowed, intense worse case
			ot-kernel_set_kconfig_set_highest_timer_hz # For input and reduced audio studdering
		else
	# 2D mostly, less intense
	# Avoid leg burn on long use
			ot-kernel_set_kconfig_set_video_timer_hz # For power savings
		fi
		interactive_critical=1
		_OT_KERNEL_FORCE_SWAP_OFF="1"
		if ot-kernel_has_acpi_support ; then
			ot-kernel_y_configopt "CONFIG_ACPI"
			ot-kernel_y_configopt "CONFIG_INPUT"
			ot-kernel_y_configopt "CONFIG_ACPI_BUTTON"
			ot-kernel_y_configopt "CONFIG_ACPI_BATTERY"
			ot-kernel_y_configopt "CONFIG_ACPI_AC"
		fi
		ot-kernel_set_preempt "CONFIG_PREEMPT"
		if [[ "${work_profile}" == "gpu-gaming-laptop" ]] ; then
			ot-kernel_y_configopt "CONFIG_VGA_SWITCHEROO"
		fi
		ot-kernel_y_configopt "CONFIG_SCHED_OMIT_FRAME_POINTER"
		ot-kernel_iosched_low_latency_interactive
	elif [[ \
		"${work_profile}" == "casual-gaming" \
	]] ; then
	# Assumes on desktop
	# 2D mostly, less intense
		power_profile="scalable"
		timer_handling="tickless"
		_OT_KERNEL_FORCE_SWAP_OFF="1"
		ot-kernel_set_kconfig_set_highest_timer_hz # For input and reduced audio studdering
		interactive_critical=1
		ot-kernel_set_preempt "CONFIG_PREEMPT"
		ot-kernel_y_configopt "CONFIG_SCHED_OMIT_FRAME_POINTER"
		ot-kernel_iosched_low_latency_interactive
	elif [[ \
		   "${work_profile}" == "vm-host-desktop" \
		|| "${work_profile}" == "vm-host-desktop-gpu-passthrough" \
		|| "${work_profile}" == "vm-host-gaming" \
		|| "${work_profile}" == "vm-host-gaming-gpu-passthrough" \
		|| "${work_profile}" == "vm-host-headless" \
	]] ; then
		if [[ "${work_profile}" == "vm-host-headless" ]] ; then
			ot-kernel_set_kconfig_set_lowest_timer_hz # Reduce cpu overhead
			ot-kernel_set_preempt "CONFIG_PREEMPT_NONE"
			timer_handling="tickless-full"
		else
			ot-kernel_set_kconfig_set_highest_timer_hz
			ot-kernel_set_preempt "CONFIG_PREEMPT"
			ot-kernel_y_configopt "CONFIG_HIGH_RES_TIMERS"
			timer_handling="tickless"
		fi
	elif [[ \
		   "${work_profile}" == "vm-guest-desktop" \
		|| "${work_profile}" == "vm-guest-gaming" \
		|| "${work_profile}" == "vm-guest-headless" \
	]] ; then
		ot-kernel_set_kconfig_set_lowest_timer_hz # Reduce cpu overhead
		ot-kernel_set_iosched "none" "none"
		if [[ "${work_profile}" == "vm-guest-headless" ]] ; then
			ot-kernel_set_preempt "CONFIG_PREEMPT_NONE"
			timer_handling="tickless-full"
		else
			ot-kernel_set_preempt "CONFIG_PREEMPT"
			timer_handling="tickless"
		fi
	elif [[ \
		   "${work_profile}" == "game-server" \
		|| "${work_profile}" == "gaming-tournament" \
		|| "${work_profile}" == "pro-gaming" \
		|| "${work_profile}" == "presentation" \
	]] ; then
		if [[ "${work_profile}" == "game-server" ]] ; then
			power_profile="scalable"
		fi
		if [[ "${work_profile}" != "game-server" ]] ; then
			_OT_KERNEL_FORCE_SWAP_OFF="1"
		fi
		ot-kernel_set_kconfig_set_highest_timer_hz # For input and reduced audio studdering
		interactive_critical=1
	# The presentation could just be slides with few clicks or a gaming demo
	# with a lot of clicks.
		ot-kernel_set_preempt "CONFIG_PREEMPT"
		ot-kernel_y_configopt "CONFIG_SCHED_OMIT_FRAME_POINTER"
		ot-kernel_iosched_low_latency_interactive
		if [[ "${work_profile}" == "pro-gaming" ]] ; then
			ot-kernel_optimize_gaming
		elif [[ "${work_profile}" == "gaming-tournament" ]] ; then
			ot-kernel_optimize_gaming
		fi
		_OT_KERNEL_FORCE_STABILITY=1
	elif [[ \
		   "${work_profile}" == "digital-audio-workstation" \
		|| "${work_profile}" == "gamedev" \
		|| "${work_profile}" == "musical-live-performance" \
		|| "${work_profile}" == "workstation" \
	]] ; then
		if [[ \
			   "${work_profile}" == "digital-audio-workstation" \
			|| "${work_profile}" == "musical-live-performance" \
		]] ; then
			power_profile="ac"
		elif [[ "${work_profile}" == "gamedev" ]] ; then
	# Assumed at home
			power_profile="ac"
			timer_handling="periodic"
		elif [[ "${work_profile}" == "workstation" ]] ; then
	# Assumed not at home
			power_profile="scalable"
			timer_handling="tickless"
		fi
		if [[ \
			   "${work_profile}" == "digital-audio-workstation" \
			|| "${work_profile}" == "musical-live-performance" \
		]] ; then
			_OT_KERNEL_FORCE_SWAP_OFF="1"
			ot-kernel_set_rt_rcu
			ot-kernel_set_kconfig_set_highest_timer_hz # For reduced audio studdering
			if   [[ "${OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS}" != "1" ]] && ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
	# Set blanket policy
				ot-kernel_set_preempt "CONFIG_PREEMPT_RT"
			elif [[ "${OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS}" != "1" ]] && ver_test "${KV_MAJOR_MINOR}" "-lt" "5.4" ; then
	# Set blanket policy
				ot-kernel_set_preempt "CONFIG_PREEMPT_RT_FULL"
			else
	# Fallback to disable Hard RT if nothing uses it during auto configure.
				FALLBACK_PREEMPT="CONFIG_PREEMPT"
				FALLBACK_PREEMPT_IS_RT_WORK_PROFILE=1
			fi
			interactive_critical=1
		elif [[ "${work_profile}" == "gamedev" ]] ; then
			ot-kernel_set_kconfig_set_highest_timer_hz # For reduced audio studdering, reduce skippy input
			ot-kernel_set_preempt "CONFIG_PREEMPT_VOLUNTARY"
			OT_KERNEL_SWAP=${OT_KERNEL_SWAP:-"1"}
		elif [[ "${work_profile}" == "workstation" ]] ; then
			ot-kernel_set_kconfig_set_video_timer_hz # For video production
			ot-kernel_set_preempt "CONFIG_PREEMPT_VOLUNTARY"
			OT_KERNEL_SWAP=${OT_KERNEL_SWAP:-"1"}
		fi
		ot-kernel_y_configopt "CONFIG_SCHED_OMIT_FRAME_POINTER"
		if [[ \
			   "${work_profile}" == "digital-audio-workstation" \
			|| "${work_profile}" == "musical-live-performance" \
		]] ; then
			ot-kernel_iosched_streaming
		else
			ot-kernel_iosched_low_latency_interactive
		fi
		_OT_KERNEL_FORCE_STABILITY=1
	elif [[ \
		   "${work_profile}" == "builder-dedicated" \
		|| "${work_profile}" == "builder-interactive" \
	]] ; then
		if [[ "${work_profile}" == "builder-dedicated" ]] ; then
			ot-kernel_set_kconfig_set_lowest_timer_hz # For decreased build times
			ot-kernel_y_configopt "CONFIG_NONE"
		else
			ot-kernel_set_kconfig_set_default_timer_hz
			ot-kernel_set_preempt "CONFIG_PREEMPT_VOLUNTARY"
		fi
		OT_KERNEL_SWAP=${OT_KERNEL_SWAP:-"1"}
		ot-kernel_y_configopt "CONFIG_SCHED_OMIT_FRAME_POINTER"
		if [[ "${work_profile}" == "builder-dedicated" ]] ; then
			ot-kernel_iosched_max_throughput_non_interactive
		else
			ot-kernel_iosched_custom_interactive
		fi
	elif [[ \
		   "${work_profile}" == "renderfarm-dedicated" \
		|| "${work_profile}" == "renderfarm-workstation" \
	]] ; then
		if [[ "${work_profile}" == "renderfarm-workstation" ]] ; then
			power_profile="scalable"
			timer_handling="tickless"
			ot-kernel_set_kconfig_set_default_timer_hz
			ot-kernel_set_preempt "CONFIG_PREEMPT_VOLUNTARY"
		else
			power_profile="conserve"
			timer_handling="tickless"
			ot-kernel_set_kconfig_set_lowest_timer_hz
			ot-kernel_set_preempt "CONFIG_PREEMPT_NONE"
		fi
		if [[ "${work_profile}" == "builder-dedicated" ]] ; then
			ot-kernel_iosched_max_throughput_non_interactive
		else
			ot-kernel_iosched_low_latency_interactive
		fi
	elif [[ \
		   "${work_profile}" == "database-server" \
		|| "${work_profile}" == "datacenter-backend" \
		|| "${work_profile}" == "distributed-computing-server" \
		|| "${work_profile}" == "dss" \
		|| "${work_profile}" == "file-server" \
		|| "${work_profile}" == "media-server" \
		|| "${work_profile}" == "streaming-server" \
		|| "${work_profile}" == "website-enterprise" \
		|| "${work_profile}" == "website-interactive" \
		|| "${work_profile}" == "website-small" \
	]] ; then
		power_profile="conserve"
		timer_handling="tickless"
		if [[ \
			   "${work_profile}" == "database-server" \
			|| "${work_profile}" == "datacenter-backend" \
		]] ; then
	# Optimize low latency
			ot-kernel_set_kconfig_set_highest_timer_hz
			_OT_KERNEL_FORCE_STABILITY=1
		elif [[ "${work_profile}" == "dss" ]] ; then
			local dss_role="${DSS_ROLE:-client}"
			if [[ "${dss_role}" == "client" || "${dss_role}" == "interactive" ]] ; then
	# Mitigate against Race Condition attack which has more attack vectors.
	# Race condition:  CE, PE, DoS, DT, ID
				ot-kernel_set_kconfig_set_highest_timer_hz
			elif [[ "${dss_role}" == "auth" ]] ; then
	# Timing attack:  PE, ID
				ot-kernel_set_kconfig_set_lowest_timer_hz
			elif [[ "${dss_role}" == "kiosk" ]] ; then
	# Similar to lowest Hz, single user
				ot-kernel_set_kconfig_set_keypress_hz
			else
				ot-kernel_set_kconfig_set_user_capacity_hz "100" # Percent
			fi
	# We want integrity-critical instead when anti-DoS-critical and
	# integrity-critical are mutually exclusive.
			_OT_KERNEL_FORCE_STABILITY=0
		elif [[ "${work_profile}" == "media-server" ]] ; then
			ot-kernel_set_kconfig_set_video_timer_hz
		elif [[ \
			"${work_profile}" == "website-enterprise" \
		]] ; then
			ot-kernel_set_kconfig_set_user_capacity_hz "100" # Percent
			_OT_KERNEL_FORCE_STABILITY=1
		elif [[ \
			   "${work_profile}" == "streaming-server" \
			|| "${work_profile}" == "website-interactive" \
		]] ; then
			ot-kernel_set_kconfig_set_highest_timer_hz
			_OT_KERNEL_FORCE_STABILITY=1
		elif [[ "${work_profile}" == "website-small" ]] ; then
			ot-kernel_set_kconfig_set_user_capacity_hz "50" # Percent
			_OT_KERNEL_FORCE_STABILITY=1
		else
			ot-kernel_set_kconfig_set_lowest_timer_hz
		fi
		ot-kernel_set_preempt "CONFIG_PREEMPT_NONE"
		if [[ \
			   "${work_profile}" == "file-server" \
			|| "${work_profile}" == "streaming-server" \
		]] ; then
			ot-kernel_iosched_max_throughput_non_interactive
		elif [[ \
			   "${work_profile}" == "database-server" \
			|| "${work_profile}" == "datacenter-backend" \
			|| "${work_profile}" == "website-enterprise" \
			|| "${work_profile}" == "website-interactive" \
		]] ; then
			ot-kernel_iosched_max_tps
		else
			ot-kernel_iosched_low_latency_interactive
		fi
		if [[ \
			   "${work_profile}" == "website-interactive" \
			|| "${work_profile}" == "website-small" \
		]] ; then
			_OT_KERNEL_FORCE_SWAP_OFF=1
		fi
	elif [[ \
		   "${work_profile}" == "live-streaming-gamer" \
		|| "${work_profile}" == "live-video-reporter" \
		|| "${work_profile}" == "radio-broadcaster" \
		|| "${work_profile}" == "streamer-reporter" \
		|| "${work_profile}" == "video-conferencing" \
		|| "${work_profile}" == "voip" \
	]] ; then
		_OT_KERNEL_FORCE_SWAP_OFF="1"
		ot-kernel_set_kconfig_set_video_timer_hz
		ot-kernel_unset_all_cpu_freq_default_gov
		if [[ \
			   "${work_profile}" == "radio-broadcaster" \
			|| "${work_profile}" == "voip" \
		]] ; then
			if   [[ "${OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS}" != "1" ]] && ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
	# Set blanket policy
				ot-kernel_set_preempt "CONFIG_PREEMPT_RT"
			elif [[ "${OT_KERNEL_AUTO_CONFIGURE_KERNEL_FOR_PKGS}" != "1" ]] && ver_test "${KV_MAJOR_MINOR}" "-lt" "5.4" ; then
	# Set blanket policy
				ot-kernel_set_preempt "CONFIG_PREEMPT_RT_FULL"
			else
	# Fallback to disable Hard RT if nothing uses it during auto configure.
				FALLBACK_PREEMPT="CONFIG_PREEMPT"
				FALLBACK_PREEMPT_IS_RT_WORK_PROFILE=1
			fi
		else
			ot-kernel_set_preempt "CONFIG_PREEMPT"
		fi
		ot-kernel_iosched_low_latency_interactive
	elif [[ \
		   "${work_profile}" == "dvr" \
		|| "${work_profile}" == "jukebox" \
		|| "${work_profile}" == "mainstream-desktop" \
		|| "${work_profile}" == "pi-audio-player" \
		|| "${work_profile}" == "pi-video-player" \
		|| "${work_profile}" == "pi-web-browser" \
		|| "${work_profile}" == "sdr" \
	]] ; then
		if [[ "${work_profile}" == "mainstream-desktop" ]] ; then
			power_profile="scalable"
		else
			power_profile="conserve"
		fi
		timer_handling="tickless"
	# sdr = radio
		if [[ \
			   "${work_profile}" == "dvr" \
			|| "${work_profile}" == "mainstream-desktop" \
			|| "${work_profile}" == "pi-video-player" \
			|| "${work_profile}" == "pi-web-browser" \
		]] ; then
			ot-kernel_set_kconfig_set_video_timer_hz # Minimize dropped frames
		fi
		if [[ \
			   "${work_profile}" == "jukebox" \
			|| "${work_profile}" == "pi-audio-player" \
			|| "${work_profile}" == "sdr" \
		]] ; then
			ot-kernel_set_kconfig_set_highest_timer_hz # Reduce studder
		fi
		if [[ \
			   "${work_profile}" == "dvr" \
			|| "${work_profile}" == "jukebox" \
			|| "${work_profile}" == "pi-audio-player" \
			|| "${work_profile}" == "pi-video-player" \
			|| "${work_profile}" == "sdr" \
		]] ; then
			_OT_KERNEL_FORCE_SWAP_OFF="1"
		#else
		#	Allow to use more browswer tabs with swap.
		fi
		if [[ \
			   "${work_profile}" == "pi-web-browser" \
			|| "${work_profile}" == "mainstream-desktop"
		]] ; then
	# Allow to open more browser tabs
			OT_KERNEL_SWAP=${OT_KERNEL_SWAP:-"1"}
		fi
		ot-kernel_set_preempt "CONFIG_PREEMPT"
		ot-kernel_iosched_streaming
	elif [[ \
		"${work_profile}" == "cryptocurrency-miner-dedicated" \
	]] ; then
		power_profile="conserve"
		timer_handling="tickless"
		_OT_KERNEL_FORCE_SWAP_OFF="1"
		ot-kernel_set_kconfig_set_lowest_timer_hz # For energy and throughput
		ot-kernel_set_preempt "CONFIG_PREEMPT_NONE"
		ot-kernel_set_rcu_powersave
		ot-kernel_iosched_lowest_power
	elif [[ \
		"${work_profile}" == "cryptocurrency-miner-workstation" \
	]] ; then
		power_profile="scalable"
		timer_handling="tickless"
		ot-kernel_set_kconfig_set_default_timer_hz # For balance
		ot-kernel_set_preempt "CONFIG_PREEMPT_VOLUNTARY"
		ot-kernel_set_rcu_powersave
		ot-kernel_iosched_lowest_power
	elif [[ \
		   "${work_profile}" == "hpc" \
		|| "${work_profile}" == "hpc-green" \
		|| "${work_profile}" == "hpc-realtime" \
		|| "${work_profile}" == "hpc-throughput" \
	]] ; then
		if [[ "${work_profile}" == "hpc-green" ]] ; then
			power_profile="green"
			timer_handling="tickless"
			ot-kernel_set_kconfig_set_lowest_timer_hz # Power savings
			ot-kernel_set_preempt "CONFIG_PREEMPT_NONE"
			ot-kernel_set_rcu_powersave
			ot-kernel_iosched_lowest_power
			OT_KERNEL_SWAP=${OT_KERNEL_SWAP:-"1"}
		elif [[ \
			   "${work_profile}" == "hpc" \
			|| "${work_profile}" == "hpc-throughput" \
		]] ; then
			power_profile="scalable"
			ot-kernel_set_kconfig_set_lowest_timer_hz # Shorter runtimes
			ot-kernel_set_kconfig_slab_allocator "slub"
			ot-kernel_set_preempt "CONFIG_PREEMPT_NONE"
			ot-kernel_iosched_max_throughput_non_interactive
			OT_KERNEL_SWAP=${OT_KERNEL_SWAP:-"1"}
		elif [[ "${work_profile}" == "hpc-realtime" ]] ; then
			timer_handling="tickless-full"
			ot-kernel_set_kconfig_set_highest_timer_hz # Minimize jitter
			ot-kernel_set_rt_rcu
			if   ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
				ot-kernel_set_preempt "CONFIG_PREEMPT_RT"
			elif ver_test "${KV_MAJOR_MINOR}" "-lt" "5.4" ; then
				ot-kernel_set_preempt "CONFIG_PREEMPT_RT_FULL"
			fi
			ot-kernel_iosched_max_throughput_interactive
			_OT_KERNEL_FORCE_SWAP_OFF="1"
			OT_KERNEL_SWAP=${OT_KERNEL_SWAP:-0}
		fi
	elif [[ \
		"${work_profile}" == "distributed-computing-client" \
	]] ; then
		# Example: BOINC
		power_profile="conserve"
		ot-kernel_set_kconfig_set_default_timer_hz # For balance
		ot-kernel_set_preempt "CONFIG_PREEMPT_VOLUNTARY"
		ot-kernel_iosched_low_latency_interactive
	elif [[ \
		   "${work_profile}" == "pi-deep-learning" \
		|| "${work_profile}" == "pi-music-production" \
		|| "${work_profile}" == "ros" \
	]] ; then
	# ros ~ robotics
		timer_handling="tickless-full"
		if [[ "${work_profile}" == "ros" ]] ; then
			ot-kernel_y_configopt "CONFIG_HIGH_RES_TIMERS"
		fi
		_OT_KERNEL_FORCE_SWAP_OFF="1"
		ot-kernel_set_kconfig_set_highest_timer_hz
		ot-kernel_set_rt_rcu
		# ML/DL case for self-driving car/drone
		if   ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
			ot-kernel_set_preempt "CONFIG_PREEMPT_RT"
		elif ver_test "${KV_MAJOR_MINOR}" "-lt" "5.4" ; then
			ot-kernel_set_preempt "CONFIG_PREEMPT_RT_FULL"
		fi
		ot-kernel_y_configopt "CONFIG_SCHED_OMIT_FRAME_POINTER"
		ot-kernel_iosched_streaming
		_OT_KERNEL_FORCE_STABILITY=1
	elif [[ \
		   "${work_profile}" == "red-team-devlab-baremetal-mem" \
		|| "${work_profile}" == "red-team-devlab-baremetal-cpu" \
	]] ; then
		# devel = coding | hypervisor ; optimize for high memory use (anti DoS)
		# attack = fuzzing | cracking | flooding ; optimize for max CPU usage
		ot-kernel_set_kconfig_set_lowest_timer_hz
		ot-kernel_set_preempt "CONFIG_PREEMPT_VOLUNTARY"
		if [[ "${work_profile}" == "red-team-devlab-baremetal-mem" ]] ; then
			OT_KERNEL_SWAP=${OT_KERNEL_SWAP:-"1"}
		else
			_OT_KERNEL_FORCE_SWAP_OFF="1"
		fi
		ot-kernel_unset_configopt "CONFIG_SCHED_OMIT_FRAME_POINTER" # For debugging
		ot-kernel_iosched_max_throughput_non_interactive
		# CPU scheduler:  throughput
	elif [[ \
		"${work_profile}" == "red-team-devlab-vm" \
	]] ; then
		ot-kernel_set_kconfig_set_default_timer_hz
		ot-kernel_set_preempt "CONFIG_PREEMPT_VOLUNTARY"
		_OT_KERNEL_FORCE_SWAP_OFF="1"
		ot-kernel_unset_configopt "CONFIG_SCHED_OMIT_FRAME_POINTER" # For debugging
		ot-kernel_iosched_vm_virtual_disks
		# CPU scheduler:  throughput
	fi

	export OT_KERNEL_SWAP=${OT_KERNEL_SWAP:-"0"}

	if [[ \
		-z "${work_profile}" \
		|| "${work_profile}" == "custom" \
		|| "${work_profile}" == "manual" \
	]] ; then
		:
	else
		ot-kernel_set_power_level "${power_profile}" "${form_factor}" "${timer_handling}" "${interactive_critical}"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_zswap
# @DESCRIPTION:
# Sets the kernel config for ZSWAP (aka compressed swap)
ot-kernel_set_kconfig_zswap() {
	[[ "${_OT_KERNEL_FORCE_SWAP_OFF}" == "1" ]] && OT_KERNEL_SWAP="0"
	if [[ "${OT_KERNEL_SWAP}" == "0" || "${OT_KERNEL_SWAP^^}" == "N" ]] ; then
einfo "Disabling swap compressors"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_DEFLATE"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZO"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_842"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZ4"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZ4HC"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_ZSTD"

		ot-kernel_unset_configopt "CONFIG_ZPOOL"
		ot-kernel_unset_configopt "CONFIG_ZSWAP"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_ZPOOL_DEFAULT_Z3FOLD"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_ZPOOL_DEFAULT_ZBUD"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_ZPOOL_DEFAULT_ZSMALLOC"
		ot-kernel_unset_configopt "CONFIG_ZBUD"
		ot-kernel_unset_configopt "CONFIG_Z3FOLD"

		ot-kernel_unset_configopt "CONFIG_FRONTSWAP"
		return
	fi
	if [[ "${OT_KERNEL_ZSWAP_COMPRESSOR^^}" == "MANUAL" ]] ; then
einfo "Using manual zswap compressor"
	elif [[ -n "${OT_KERNEL_ZSWAP_COMPRESSOR}" ]] ; then
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_DEFLATE"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZO"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_842"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZ4"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZ4HC"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_ZSTD"
		if [[ "${OT_KERNEL_ZSWAP_COMPRESSOR^^}" == "DEFLATE" ]] ; then
einfo "Using deflate for zswap"
			ot-kernel_y_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_DEFLATE"
			ot-kernel_y_configopt "CONFIG_CRYPTO_DEFLATE"
		elif [[ "${OT_KERNEL_ZSWAP_COMPRESSOR^^}" == "LZO" \
			|| "${OT_KERNEL_ZSWAP_ALLOCATOR^^}" == "auto" ]] ; then
einfo "Using lzo for zswap"
			ot-kernel_y_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZO"
			ot-kernel_y_configopt "CONFIG_CRYPTO_LZO"
		elif [[ "${OT_KERNEL_ZSWAP_COMPRESSOR^^}" == "842" ]] ; then
einfo "Using 842 for zswap"
			ot-kernel_y_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_842"
			ot-kernel_y_configopt "CONFIG_CRYPTO_842"
		elif [[ "${OT_KERNEL_ZSWAP_COMPRESSOR^^}" == "LZ4" ]] ; then
einfo "Using lz4 for zswap"
			ot-kernel_y_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZ4"
			ot-kernel_y_configopt "CONFIG_CRYPTO_LZ4"
		elif [[ "${OT_KERNEL_ZSWAP_COMPRESSOR^^}" == "LZ4HC" ]] ; then
einfo "Using lz4hc for zswap"
			ot-kernel_y_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZ4HC"
			ot-kernel_y_configopt "CONFIG_CRYPTO_LZ4HC"
		elif [[ "${OT_KERNEL_ZSWAP_COMPRESSOR^^}" == "ZSTD" ]] ; then
einfo "Using zstd for zswap"
			ot-kernel_y_configopt "CONFIG_ZSWAP_COMPRESSOR_DEFAULT_ZSTD"
			ot-kernel_y_configopt "CONFIG_CRYPTO_ZSTD"
		fi

		ot-kernel_y_configopt "CONFIG_SWAP"
		ot-kernel_y_configopt "CONFIG_FRONTSWAP"
		ot-kernel_y_configopt "CONFIG_CRYPTO"
		ot-kernel_y_configopt "CONFIG_ZSWAP"
		ot-kernel_y_configopt "CONFIG_ZSWAP_DEFAULT_ON"
	else
einfo "Using manual zswap compressor"
	fi

	if [[ "${OT_KERNEL_ZSWAP_ALLOCATOR^^}" == "MANUAL" ]] ; then
einfo "Using manual zswap allocator"
	elif [[ -n "${OT_KERNEL_ZSWAP_ALLOCATOR}" ]] ; then
		ot-kernel_unset_configopt "CONFIG_ZPOOL"
		ot-kernel_unset_configopt "CONFIG_ZSWAP"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_ZPOOL_DEFAULT_Z3FOLD"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_ZPOOL_DEFAULT_ZBUD"
		ot-kernel_unset_configopt "CONFIG_ZSWAP_ZPOOL_DEFAULT_ZSMALLOC"
		ot-kernel_unset_configopt "CONFIG_ZBUD"
		ot-kernel_unset_configopt "CONFIG_Z3FOLD"
		if [[ "${OT_KERNEL_ZSWAP_ALLOCATOR^^}" == "ZSMALLOC" \
			|| "${OT_KERNEL_ZSWAP_ALLOCATOR^^}" == "XN" \
			|| "${OT_KERNEL_ZSWAP_ALLOCATOR^^}" == "auto" \
			]] ; then
einfo "Using zsmalloc for zswap"
			ot-kernel_y_configopt "CONFIG_MMU"
			ot-kernel_y_configopt "CONFIG_ZSWAP_ZPOOL_DEFAULT_ZSMALLOC"
			ot-kernel_y_configopt "CONFIG_ZSMALLOC"
		elif [[ "${OT_KERNEL_ZSWAP_ALLOCATOR^^}" == "ZBUD" \
			|| "${OT_KERNEL_ZSWAP_ALLOCATOR^^}" == "X2" \
			]] ; then
einfo "Using zbud for zswap"
			ot-kernel_y_configopt "CONFIG_ZPOOL"
			ot-kernel_y_configopt "CONFIG_ZSWAP_ZPOOL_DEFAULT_ZBUD"
			ot-kernel_y_configopt "CONFIG_ZBUD"
		elif [[ "${OT_KERNEL_ZSWAP_ALLOCATOR^^}" == "Z3FOLD" \
			|| "${OT_KERNEL_ZSWAP_ALLOCATOR^^}" == "X3" ]] ; then
einfo "Using z3fold for zswap"
			ot-kernel_y_configopt "CONFIG_ZPOOL"
			ot-kernel_y_configopt "CONFIG_ZSWAP_ZPOOL_DEFAULT_Z3FOLD"
			ot-kernel_y_configopt "CONFIG_Z3FOLD"
		fi

		ot-kernel_y_configopt "CONFIG_SWAP"
		ot-kernel_y_configopt "CONFIG_FRONTSWAP"
		ot-kernel_y_configopt "CONFIG_CRYPTO"
		ot-kernel_y_configopt "CONFIG_ZSWAP"
		ot-kernel_y_configopt "CONFIG_ZSWAP_DEFAULT_ON"
	else
einfo "Using manual zswap allocator"
	fi
}

# @FUNCTION: ot-kernel_convert_tristate_m
# @DESCRIPTION:
# Converts CONFIG_[0-9A-Z_]=y to CONFIG_[0-9A-Z_]=m
ot-kernel_convert_tristate_m() {
	cp -a "${orig}" "${bak}" || die
	make allmodconfig "${args[@]}" || die
	cp -a "${orig}" "${conv}" || die
	cp -a "${bak}" "${orig}" || die
	local symbols=(
		$(grep -E -e "^CONFIG_[0-9A-Z_]+=(y|m|n)" "${orig}" | sed -E -e "s/=(y|n|m)//g")
	)
einfo "Changing .config from CONFIG...=y to CONFIG...=m"
	for s in ${symbols[@]} ; do
		if grep -q -e "^${s}=m" "${conv}" && grep -q -e "^${s}=y" "${bak}" ; then
einfo "${s}=m"
			sed -r -i -e "s/${s}=[ymn]/${s}=m/g" "${orig}" || die
		fi
	done
}

# @FUNCTION: ot-kernel_convert_tristate_y
# @DESCRIPTION:
# Sets all CONFIG...=m to CONFIG...=y
ot-kernel_convert_tristate_y() {
	local symbols=(
		$(grep -E -e "^CONFIG_[0-9A-Z_]+=(y|m|n)" "${orig}" | sed -E -e "s/=(y|n|m)//g")
	)
	symbols=(
		$(echo "${symbols[@]}" | tr " " "\n" | sort)
	)
einfo "Changing .config from CONFIG...=m to CONFIG...=y"
	for s in ${symbols[@]} ; do
		sed -r -i -e "s/${s}=[ymn]/${s}=y/g" "${orig}" || die
	done
}

# @FUNCTION: ot-kernel_fix_config_for_boot
# @DESCRIPTION:
# Sets some to CONFIG...=y required for initramfs or logins boot process to work properly
# You may supply a space separated OT_KERNEL_BOOT_OPTIONS containing all modules CONFIG_... to
# be converted.  Setting this will override the auto additions for more control.
ot-kernel_fix_config_for_boot() {
	local symbols
	local subsystem
	if [[ -n "${OT_KERNEL_BOOT_SUBSYSTEMS}" ]] ; then
		subsystems=(
			${OT_KERNEL_BOOT_SUBSYSTEMS}
		)
	else
	# This also applies to dm-crypt.
		subsystems=(
	# All related to boot initialization and logins
			"crypto"
			"drivers/ata"
			"drivers/block"
			"drivers/hid"
			"drivers/md"			# dm-crypt
			"drivers/scsi"
			"drivers/usb"
			"drivers/input/keyboard"
			"fs"
			${OT_KERNEL_BOOT_SUBSYSTEMS_APPEND}
		)
		if [[ "${OT_KERNEL_EARLY_KMS:-1}" == "1" ]] ; then
			subsystems+=(
				"drivers/char/agp"
				"drivers/gpu"
				"drivers/video"
			)
		fi
	fi
	subsystems=($(echo "${subsystems[@]}" | tr " " "\n" | sort))

	if [[ "${subsystems[@]}" =~ "drivers/char/agp" \
		&& "${subsystems[@]}" =~ "drivers/gpu" ]] ; then
einfo "Early KMS is enabled"
	else
ewarn
ewarn "Detected Early KMS is disabled.  For early KMS, add"
ewarn "drivers/char/agp, drivers/gpu, drivers/video, to OT_KERNEL_BOOT_SUBSYSTEMS_APPEND"
ewarn "or similar."
ewarn
	fi

	if [[ -n "${OT_KERNEL_BOOT_KOPTIONS}" ]] ; then
		symbols=( "${OT_KERNEL_BOOT_KOPTIONS}" )
	else
		symbols=(
			$(grep -E -e "^(config|menuconfig) [0-9A-Za-z_]+" $(find "${subsystems[@]}" -name "Kconfig*") \
				| cut -f 2 -d ":" \
				| sed -r -e "s/^(config|menuconfig) //g" \
				| sed -e "s|^|CONFIG_|g")
		)
	fi

	symbols=(
		$(echo "${symbols[@]}" \
			| tr " " "\n" \
			| sort)
	)
	[[ -z "${orig}" ]] && die "QA:  Set orig variable before calling ot-kernel_fix_config_for_boot."
einfo "Fixing config for boot"
	for s in "${symbols[@]}" ; do
		if grep -q -e "^${s}=m" "${orig}" ; then
einfo "${s}=y"
			sed -r -i -e "s/${s}=[ymn]/${s}=y/g" "${orig}" || die
		fi
	done

	if grep -q -e "^CONFIG_DM_CRYPT=m" "${orig}" ; then
einfo "Forcing CONFIG_DM_CRYPT=y"
		ot-kernel_y_configopt "CONFIG_DM_CRYPT"
	fi

	# Prevent dm-crypt as module
	if grep -q -e "^CONFIG_ENCRYPTED_KEYS=m" "${orig}" ; then
einfo "Forcing CONFIG_ENCRYPTED_KEYS=y"
		ot-kernel_y_configopt "CONFIG_ENCRYPTED_KEYS"
	fi

	# Fix default TCP congestion
	if grep -q -e "^CONFIG_DEFAULT_TCP_CONG=" "${orig}" ; then
		local alg=$(grep "CONFIG_DEFAULT_TCP_CONG" "${orig}" \
			| cut -f 2 -d '"')
		ot-kernel_y_configopt "CONFIG_TCP_CONG_${alg^^}"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_eudev
# @DESCRIPTION:
# Fixes kernel config when OT_KERNEL_BUILD_ALL_MODULES_AS=m or fixes
# undocumented genkernel dependency requirements for the kernel.
ot-kernel_set_kconfig_eudev() {
einfo "Fixing config for genkernel"
	# Genkernel does not add the unix module
	# This is required for initramfs's eudev (udevadm)
	ot-kernel_y_configopt "CONFIG_NET"
	ot-kernel_y_configopt "CONFIG_UNIX"
}

# @FUNCTION: ot-kernel_convert_tristate_fix
# @DESCRIPTION:
# Fix =y conflicts when a user wants both drivers install.
ot-kernel_convert_tristate_fix() {
	if \
		( in_iuse "video_cards_nvidia" && ot-kernel_use "video_cards_nvidia" ) \
			&& \
		grep -q -e "^CONFIG_DRM_NOUVEAU=y" "${BUILD_DIR}/.config" \
	; then
ewarn "Enabling modules support for nouveau."
ewarn "Early KMS is disabled for the nouveau driver."
		ot-kernel_y_configopt "CONFIG_MODULES"
		ot-kernel_set_configopt "CONFIG_DRM_NOUVEAU" "m"
	fi

	if \
		   in_iuse "c2tcp" && ot-kernel_use "c2tcp" \
		|| in_iuse "orca" && ot-kernel_use "orca" \
		|| in_iuse "deepcc" && ot-kernel_use "deepcc" \
	; then
#
# Problem:
# ...ld.bfd: vmlinux.o:(.data+[REDACTED]): undefined reference to `sysctl_tcp_c2tcp_enable'
#
# Solution:
# Convert =m to =y
#
		ot-kernel_y_configopt "CONFIG_TCP_CONG_CUBIC"
	fi
}

# @FUNCTION: _framebuffer_validate_width_height
# @DESCRIPTION:
# Verify the resolution to avoid boot time rejection.
_framebuffer_validate_width_height() {
	local wh="${1}"
	local resolutions=(
		"640x480"
		"800x600"
		"1024x768"
		"1280x1024"
	)
	local found=0
	local x
	for x in "${resolutions[@]}" ; do
		if [[ "${x}" == "${wh}" ]] ; then
			found=1
			break
		fi
	done
	if (( ${found} == 0 )) ; then
eerror "The selected resolution is not considered safe or is non-standard and may cause boot failure."
eerror "Rejected value:  ${wh}"
eerror "Acceptable values:  ${resolutions[@]}"
		die
	fi
}

# @FUNCTION: _framebuffer_validate_vga_mode
# @DESCRIPTION:
# Verify the vga= mode to avoid boot time rejection.
_framebuffer_validate_vga_mode() {
	local mode="${1}"
	local vga_modes=(
		# 8  15  16  24 -bpp (bits per pixel)
		769 784 785 786 # 640x480
		771 787 788 789 # 800x600
		773 790 791 792 # 1024x768
		775 793 794 795 # 1280x1024
	)
	local found=0
	local x
	for x in ${vga_modes[@]} ; do
		if (( ${x} == ${mode} )) ; then
			found=1
			break
		fi
	done
	if (( ${found} == 0 )) ; then
eerror "The selected vga= is not considered safe or is non-standard and may cause boot failure."
eerror "Rejected value:  ${mode}"
eerror "Acceptable values:  ${vga_modes[@]}"
		die
	fi
}

# @FUNCTION: _framebuffer_validate_bpp
# @DESCRIPTION:
# Verify the bpp to avoid boot time rejection
_framebuffer_validate_bpp() {
	local bpp="${1}"
	local bpp_list=(
		8 15 16 24
	)
	local found=0
	local x
	for x in ${bpp[@]} ; do
		if (( ${x} == ${bpp} )) ; then
			found=1
		fi
	done
	if (( ${found} == 0 )) ; then
eerror "The select bpp is not considered safe or is non-standard and may cause boot failure."
eerror "Rejected value:  ${bpp}"
eerror "Acceptable values:  ${bpp_list[@]}"
		die
	fi
}

# @FUNCTION: _framebuffer_validate_hz
# @DESCRIPTION:
# Verify hz to avoid boot time rejection.
_framebuffer_validate_hz() {
	local hz="${1}"
	local hz_list=(
		60		# Standard
		50 60 70 85	# VESA CVT
		120 144 240	# Modern high-refresh, conditionally EDID supported
	)
	local found=0
	local x
	for x in ${hz_list[@]} ; do
		if (( ${x} == ${hz} )) ; then
			found=1
			break
		fi
	done
	if (( ${found} == 0 )) ; then
eerror "The select hz is not considered safe or is non-standard and may cause boot failure."
eerror "Rejected value:  ${hz}"
eerror "Acceptable values:  ${hz_list[@]}"
		die
	fi

}

# @FUNCTION: ot-kernel_gpu_driver_fallback
# @DESCRIPTION:
# Add fallback drivers for out-of-tree drivers.
ot-kernel_gpu_driver_fallback() {
	# This to allow to modprobe out-of-tree drivers.
	ot-kernel_unset_pat_kconfig_kernel_cmdline "nomodeset"

	if [[ "${fb_early_boot_driver}" =~ ("efifb-nokms"|"simpledrm-nokms"|"simplefb-nokms"|"vesafb-nokms"|"vga16-nokms") ]] ; then
		ot-kernel_set_kconfig_kernel_cmdline "nomodeset"
	fi

	# When we first boot, we just want to use the VGA driver during the boot process.
	# We manually load the amdgpu-dkms after login.
	local fb_early_boot_driver

	fb_early_boot_driver=${FB_EARLY_BOOT_DRIVER:-"ignore"}

	if [[ "${fb_early_boot_driver}" =~ ("efifb"|"simpledrm"|"simplefb"|"vesafb"|"vga16") ]] ; then
		:
	elif in_iuse "amdgpu-dkms" && ot-kernel_use "amdgpu-dkms" ; then
# The AI eagerly disagrees, but it is verified:
# vesafb -> amdgpu + kms
# vga16 -> amdgpu + kms
eerror
eerror "FB_EARLY_BOOT_DRIVER=ignore (default) is disallowed for amdgpu-dkms."
eerror "This workaround is required as a temporary early boot/login driver"
eerror "before modprobing the out-of-tree amdgpu-dkms module."
eerror
eerror "Set FB_EARLY_BOOT_DRIVER to either one of the following:"
eerror "    efifb - for EFI/UEFI systems (ca. 2012-present mobos)"
eerror "simpledrm - for UEFI/OpenFirmware systems (ca. 2011-present mobos)"
eerror " simplefb - for UEFI/OpenFirmware systems (ca. 2013-present mobos)"
eerror "   vesafb - for BIOS systems (ca. 1996-2011 mobos)"
eerror "    vga16 - for BIOS systems (ca. 1987-2011 mobos, 2012-2020), for UEFI set to Compatibility Support Module (CSM) or Legacy mode)"
eerror
eerror "Tip:  A firmware update may be needed for proper UEFI GOP support,"
eerror "      but vesafb may be used before firmware update, but upgrading the"
eerror "      firmware carries a risk of bricking the mobo."
eerror
eerror "It must be added to the per-profile env file."
eerror
		die
	elif in_iuse "video_cards_nvidia" && ot-kernel_use "video_cards_nvidia" ; then
eerror
eerror "FB_EARLY_BOOT_DRIVER=ignore (default) is disallowed for video_cards_nvidia."
eerror "This workaround is required as a temporary early boot/login driver"
eerror "before modprobing into the out-of-tree nvidia module."
eerror
eerror "Set FB_EARLY_BOOT_DRIVER to either one of the following:"
eerror "    efifb - for EFI/UEFI systems (ca. 2012-present mobos)"
eerror "simpledrm - for UEFI/OpenFirmware systems (ca. 2011-present mobos)"
eerror " simplefb - for UEFI/OpenFirmware systems (ca. 2013-present mobos)"
eerror "   vesafb - for BIOS systems (ca. 1996-2011 mobos)"
eerror "    vga16 - for BIOS systems (ca. 1987-2011 mobos, 2012-2020), for UEFI set to Compatibility Support Module (CSM) or Legacy mode)"
eerror
eerror "Tip:  A firmware update may be needed for proper UEFI GOP support,"
eerror "      but vesafb may be used before firmware update, but upgrading the"
eerror "      firmware carries a risk of bricking the mobo."
eerror
eerror "It must be added to the per-profile env file."
eerror
	fi

	# Reset and sanitize to prevent eager grab
	if [[ "${fb_early_boot_driver}" =~ ("efifb"|"simpledrm"|"simplefb"|"vesafb"|"vga16") ]] ; then
		ot-kernel_n_configopt "CONFIG_DRM_FBDEV_EMULATION"
		ot-kernel_n_configopt "CONFIG_DRM_SIMPLEDRM"
		ot-kernel_n_configopt "CONFIG_FB"
		ot-kernel_n_configopt "CONFIG_FB_CORE"
		ot-kernel_n_configopt "CONFIG_FB_3DFX"
		ot-kernel_n_configopt "CONFIG_FB_ARC"
		ot-kernel_n_configopt "CONFIG_FB_ASILIANT"
		ot-kernel_n_configopt "CONFIG_FB_ATY"
		ot-kernel_n_configopt "CONFIG_FB_ATY128"
		ot-kernel_n_configopt "CONFIG_FB_CARMINE"
		ot-kernel_n_configopt "CONFIG_FB_CIRRUS"
		ot-kernel_n_configopt "CONFIG_FB_CYBER2000"
		ot-kernel_n_configopt "CONFIG_FB_EFI"
		ot-kernel_n_configopt "CONFIG_FB_HGA"
		ot-kernel_n_configopt "CONFIG_FB_I740"
		ot-kernel_n_configopt "CONFIG_FB_IBM_GXT4500"
		ot-kernel_n_configopt "CONFIG_FB_IMSTT"
		ot-kernel_n_configopt "CONFIG_FB_KYRO"
		ot-kernel_n_configopt "CONFIG_FB_MATROX"
		ot-kernel_n_configopt "CONFIG_FB_MB862XX"
		ot-kernel_n_configopt "CONFIG_FB_N411"
		ot-kernel_n_configopt "CONFIG_FB_NEOMAGIC"
		ot-kernel_n_configopt "CONFIG_FB_METRONOME"
		ot-kernel_n_configopt "CONFIG_FB_NVIDIA"
		ot-kernel_n_configopt "CONFIG_FB_OPENCORES"
		ot-kernel_n_configopt "CONFIG_FB_PM2"
		ot-kernel_n_configopt "CONFIG_FB_PM3"
		ot-kernel_n_configopt "CONFIG_FB_RADEON"
		ot-kernel_n_configopt "CONFIG_FB_RIVA"
		ot-kernel_n_configopt "CONFIG_FB_S1D13XXX"
		ot-kernel_n_configopt "CONFIG_FB_S3"
		ot-kernel_n_configopt "CONFIG_FB_SAVAGE"
		ot-kernel_n_configopt "CONFIG_FB_SIMPLE"
		ot-kernel_n_configopt "CONFIG_FB_SIS"
		ot-kernel_n_configopt "CONFIG_FB_SM712"
		ot-kernel_n_configopt "CONFIG_FB_SMSCUFX"
		ot-kernel_n_configopt "CONFIG_FB_TRIDENT"
		ot-kernel_n_configopt "CONFIG_FB_UDL"
		ot-kernel_n_configopt "CONFIG_FB_UVESA"
		ot-kernel_n_configopt "CONFIG_FB_VESA"
		ot-kernel_n_configopt "CONFIG_FB_VIRTUAL"
		ot-kernel_n_configopt "CONFIG_FB_VOODOO1"
		ot-kernel_n_configopt "CONFIG_FB_VT8623"
		ot-kernel_n_configopt "CONFIG_FB_VGA16"
		ot-kernel_n_configopt "CONFIG_FRAMEBUFFER_CONSOLE"
		ot-kernel_n_configopt "CONFIG_SYSFB_SIMPLEFB"
		ot-kernel_n_configopt "CONFIG_VGA_CONSOLE"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "=[0-9]+,xres=[0-9]+,bpp=[0-9]+" # Removed malformed arg
		ot-kernel_unset_pat_kconfig_kernel_cmdline "amdgpu.modeset=[01]"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "initcall_blacklist=sysfb_init" # FIXME:  fix ot-kernel_unset_pat_kconfig_kernel_cmdline
		if  grep -q -e "^CONFIG_CMDLINE=.*initcall_blacklist=sysfb_init" "${BUILD_DIR}/.config" ; then
eerror "initcall_blacklist=sysfb_init must be manually removed from CONFIG_CMDLINE"
			die
		fi
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nvidia-drm.fbdev=[01]"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nvidia-drm.modeset=[01]"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "vga=[0-9]*"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "video=[a-zA-Z0-9=:@,-]*"

		if in_iuse "video_cards_nvidia" && ot-kernel_use "video_cards_nvidia" ; then
			ot-kernel_unset_configopt "CONFIG_DRM_NOUVEAU"
		fi
	fi

	# For console frontend
	if [[ "${fb_early_boot_driver}" =~ ("efifb"|"simpledrm"|"simplefb"|"vesafb"|"vga16") ]] ; then
		ot-kernel_y_configopt "CONFIG_EXPERT"
		ot-kernel_y_configopt "CONFIG_TTY"
		ot-kernel_y_configopt "CONFIG_VT"
		ot-kernel_y_configopt "CONFIG_FB"

	# Only allow accelerated KMS on non VM use cases.
		if in_iuse "amdgpu-dkms" && ot-kernel_use "amdgpu-dkms" ; then
			ot-kernel_set_amdgpu_drm_command_line
		elif in_iuse "video_cards_nvidia" && ot-kernel_use "video_cards_nvidia" ; then
			ot-kernel_set_nvidia_drm_command_line
		fi
einfo
einfo "It can be confusing but a quick reminder:"
einfo
einfo "      efifb - for EFI/UEFI systems (ca. 2012-present mobos)"
einfo "  simpledrm - for UEFI/OpenFirmware systems (ca. 2011-present mobos)"
einfo "   simplefb - for UEFI/OpenFirmware systems (ca. 2013-present mobos)"
einfo "     vesafb - for BIOS systems with VBE (ca. 1996-2011 mobos)"
einfo "      vga16 - for BIOS systems (ca. 1987-2011 mobos, 2012-2020), for UEFI set to Compatibility Support Module (CSM) or Legacy mode)"
einfo
einfo "TIP:  A firmware update to UEFI GOP can be used for transition period firmware (VBE->UEFI GOP)."
einfo "TIP:  For transition period firmware that choose not to update to UEFI GOP, use vesafb instead."
einfo
	fi

	if [[ "${fb_early_boot_driver}" =~ "vga16" ]] ; then
		ot-kernel_y_configopt "CONFIG_VGA_CONSOLE"
	fi

	# Handoff
	if [[ "${fb_early_boot_driver}" =~ ("efifb"|"simpledrm"|"simplefb"|"vesafb"|"vga16") && ! "${fb_early_boot_driver}" =~ "-nokms" ]] ; then
	# For vesafb -> modprobe nvidia.ko KMS handoff

	# Modern console framework support for vesafb
		ot-kernel_y_configopt "CONFIG_FB_CORE"
		ot-kernel_n_configopt "CONFIG_UML"
		ot-kernel_y_configopt "CONFIG_FRAMEBUFFER_CONSOLE"
		ot-kernel_y_configopt "CONFIG_CONSOLE_TRANSLATIONS"
		ot-kernel_y_configopt "CONFIG_VT_CONSOLE"
	# Console bind/unbind support
		ot-kernel_y_configopt "CONFIG_VT_HW_CONSOLE_BINDING"

	# Generic DRM support
		ot-kernel_n_configopt "EMULATED_CMPXCHG"
		ot-kernel_y_configopt "CONFIG_AGP"
		ot-kernel_y_configopt "CONFIG_DRM"
		ot-kernel_y_configopt "CONFIG_DRM_KMS_HELPER"
		ot-kernel_y_configopt "CONFIG_DRM_FBDEV_EMULATION"
		ot-kernel_set_configopt "CONFIG_DRM_FBDEV_OVERALLOC" "100"
	fi

	# Backends for console frontend
	if [[ "${fb_early_boot_driver}" == "efifb" ]] ; then
einfo "FB early boot driver:  efifb"

		if [[ \
			   "${arch}" == "arm" \
			|| "${arch}" == "arm64" \
			|| "${arch}" == "riscv" \
			|| "${arch}" == "x86" \
			|| "${arch}" == "x86_64"
		]] ; then
			ot-kernel_y_configopt "CONFIG_ACPI"
			ot-kernel_y_configopt "CONFIG_EFI"
			ot-kernel_y_configopt "CONFIG_FB_EFI"
		else
eerror "ARCH=${arch} is not supported for efifb."
eerror "Support only for:  arm, arm64, riscv, x86, x86_64"
			die
		fi
		local fb_early_boot_mode=${FB_EARLY_BOOT_MODE:-"efifb:1280x1024-8@60"}
		local wh=$(echo "${fb_early_boot_mode}" | grep -o -E -e "[0-9]+x[0-9]+")
		local bpp=$(echo "${fb_early_boot_mode}" | grep -o -E -e "-[0-9]+" | sed -e "s|-||g")
		local hz=$(echo "${fb_early_boot_mode}" | grep -o -E -e "@[0-9]+" | sed -e "s|@||g")
		_framebuffer_validate_width_height "${wh}"
		_framebuffer_validate_bpp "${bpp}"
		_framebuffer_validate_hz "${hz}"
einfo "FB early boot driver mode:  ${fb_early_boot_mode}"
		#ot-kernel_set_kconfig_kernel_cmdline "video=${fb_early_boot_mode}"
		_OT_KERNEL_EFIFB="video=${fb_early_boot_mode}"
	elif [[ "${fb_early_boot_driver}" == "simpledrm" ]] ; then
einfo "FB early boot driver:  simpledrm"
		if [[ \
			   "${arch}" == "arm" \
			|| "${arch}" == "arm64" \
			|| "${arch}" == "riscv" \
			|| "${arch}" == "x86" \
			|| "${arch}" == "x86_64"
		]] ; then
	# For BIOS/UEFI FB
			ot-kernel_y_configopt "CONFIG_ACPI"
			ot-kernel_y_configopt "CONFIG_EFI"
			ot-kernel_y_configopt "CONFIG_SYSFB_SIMPLEFB" # Selects CONFIG_FB
		fi

		ot-kernel_n_configopt "CONFIG_EMULATED_CMPXCHG"
		ot-kernel_y_configopt "CONFIG_AGP"
		ot-kernel_y_configopt "CONFIG_DRM"
		ot-kernel_set_drm_fbdev_emulation
		ot-kernel_y_configopt "CONFIG_MMU"
		ot-kernel_y_configopt "CONFIG_DRM_SIMPLEDRM"

	elif [[ "${fb_early_boot_driver}" == "simplefb" ]] ; then
einfo "FB early boot driver:  simplefb"
		if [[ \
			   "${arch}" == "arm" \
			|| "${arch}" == "arm64" \
			|| "${arch}" == "riscv" \
			|| "${arch}" == "x86" \
			|| "${arch}" == "x86_64"
		]] ; then
			ot-kernel_y_configopt "CONFIG_ACPI"
			ot-kernel_y_configopt "CONFIG_EFI"
			ot-kernel_y_configopt "CONFIG_SYSFB_SIMPLEFB"
		fi
		if [[ \
			   "${arch}" == "arm" \
			|| "${arch}" == "arm64" \
			|| "${arch}" == "microblaze" \
			|| "${arch}" == "mips" \
			|| "${arch}" == "openrisc" \
			|| "${arch}" == "powerpc" \
			|| "${arch}" == "riscv" \
		]] ; then
	# For device tree support
			ot-kernel_y_configopt "CONFIG_OF"
		fi
		ot-kernel_y_configopt "CONFIG_FB_SIMPLE"

	elif [[ "${fb_early_boot_driver}" == "vesafb" ]] ; then
einfo "FB early boot driver:  vesafb"

		ot-kernel_y_configopt "CONFIG_FRAMEBUFFER_CONSOLE"
		ot-kernel_y_configopt "CONFIG_FB_VESA"

	# Legacy
		local fb_early_boot_mode=${FB_EARLY_BOOT_MODE:-775} # 1280x1024x8
		if [[ -n "${fb_early_boot_mode}" && "${fb_early_boot_mode}" =~ [0-9]+ && ! "${fb_early_boot_mode}" =~ [a-zA-Z=:@,-]+ ]] ; then
			fb_early_boot_mode=${fb_early_boot_mode:-775} # 1280x1024x8
			_framebuffer_validate_vga_mode "${fb_early_boot_mode}"
einfo "FB early boot driver mode:  ${fb_early_boot_mode}"
			#ot-kernel_set_kconfig_kernel_cmdline "vga=${fb_early_boot_mode}" # Doesn't work
		else
eerror
eerror "Your FB_EARLY_BOOT_MODE is invalid."
eerror
eerror "Actual value:  ${FB_EARLY_BOOT_MODE}"
eerror
eerror "Expected valid values:"
eerror "# 8  15  16  24 -bpp (bits per pixel)"
eerror "769 784 785 786 # 640x480"
eerror "771 787 788 789 # 800x600"
eerror "773 790 791 792 # 1024x768"
eerror "775 793 794 795 # 1280x1024"
eerror
eerror "The ebuild default is FB_EARLY_BOOT_MODE=775 for 1280x1024x8."
eerror
			die
		fi
		_OT_KERNEL_VESAFB="vga=${fb_early_boot_mode}"
	elif [[ "${fb_early_boot_driver}" == "vga16" ]] ; then
einfo "FB early boot driver:  vga16"
		if [[ \
			   "${arch}" == "x86" \
			|| "${arch}" == "x86_64"
		]] ; then
			ot-kernel_y_configopt "CONFIG_X86"
			ot-kernel_y_configopt "CONFIG_FB_VGA16"
		fi
	else
einfo "FB early boot driver:  ignore"
ewarn
ewarn "No changes were made for vga=<...> or video=<...> in CONFIG_CMDLINE, but"
ewarn "you may need to manually edit or remove the vga/video argument in"
ewarn "CONFIG_CMDLINE to fix early boot framebuffer changes in /etc/kernels."
ewarn
	fi
ewarn
ewarn "It is required to have a rescue usb stick or disk to fix early boot"
ewarn "framebuffer driver issues."
ewarn
}

# @FUNCTION: ot-kernel_gpu_fixes
# @DESCRIPTION:
# Force the amdgpu driver as a module and other fixes.
ot-kernel_gpu_fixes() {
	if in_iuse "amdgpu-dkms" && ot-kernel_use "amdgpu-dkms" ; then
	#
	# This is for when sys-kernel/amdgpu-dkms is not installed yet scenario
	# as a PDEPEND requirement.
	#
	# To use the amdgpu-dkms driver, we want to build the amdgpu as module
	# with required config.  Then, we replace the in tree amdgpu driver
	# with the out-of-tree amdgpu-dkms driver.
	#
		ot-kernel_y_configopt "CONFIG_MODULES"
		ot-kernel_set_configopt "CONFIG_DRM_AMDGPU" "m"
		ot-kernel_n_configopt "CONFIG_DRM_RADEON"
		ot-kernel_n_configopt "CONFIG_FB_ATY128"
		ot-kernel_n_configopt "CONFIG_FB_ATY"
		ot-kernel_n_configopt "CONFIG_FB_RADEON"
	fi

	if in_iuse "video_cards_nvidia" && ot-kernel_use "video_cards_nvidia" ; then
		ot-kernel_y_configopt "CONFIG_MODULES"
		ot-kernel_n_configopt "CONFIG_DRM_NOUVEAU"
		ot-kernel_n_configopt "CONFIG_FB_NVIDIA"
		ot-kernel_n_configopt "CONFIG_FB_RIVA"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_build_all_modules_as
# @DESCRIPTION:
# Converts all options as modules (m) or builtins (y).
ot-kernel_set_kconfig_build_all_modules_as() {
	local orig="${BUILD_DIR}/.config"
	local bak="${BUILD_DIR}/.config.orig"
	local conv="${BUILD_DIR}/.config.conv"
	if ! grep -q -e "^CONFIG_MODULES=y" "${BUILD_DIR}/.config" ; then
einfo "Detected modules support disabled"
		ot-kernel_convert_tristate_y
		ot-kernel_convert_tristate_fix
		return
	fi
	if [[ "${OT_KERNEL_BUILD_ALL_MODULES_AS}" == "m" ]] ; then
		ot-kernel_convert_tristate_m
		ot-kernel_fix_config_for_boot
		ot-kernel_convert_tristate_fix
	elif [[ "${OT_KERNEL_BUILD_ALL_MODULES_AS}" == "y" ]] ; then
		ot-kernel_convert_tristate_y
		ot-kernel_convert_tristate_fix
	else
einfo "Building all kernel options as manual"
	fi
	rm "${bak}" "${conv}" 2>/dev/null
}

# @FUNCTION: ot-kernel_menuconfig
# @DESCRIPTION:
# Sets up wrappers for menuconfig and halts for kernel config edits if requested.
ot-kernel_menuconfig() {
	local run_at="${1}"
	local user_run_at="${OT_KERNEL_MENUCONFIG_RUN_AT:-post}"
	if [[ "${run_at}" == "${user_run_at}" ]] ; then
		local menuconfig_ui="${OT_KERNEL_MENUCONFIG_UI:-disabled}"
		menuconfig_ui="${menuconfig_ui,,}"
		if [[ "${menuconfig_ui}" =~ ("none"|"disable") ]] ; then
			:
		elif [[ -n "${menuconfig_ui}" ]] ; then
			if [[ "${menuconfig_ui}" =~ ("menuconfig"|"nconfig") ]] ; then
				use ncurses || die "Enable the ncurses USE flag for nconfig or menuconfig support"
			elif [[ "${menuconfig_ui}" == "gconfig" ]] ; then
				use gtk || die "Enable the gtk USE flag for gconfig support"
			elif [[ "${menuconfig_ui}" == "xconfig" ]] ; then
				use qt5 || die "Enable the qt5 USE flag for xconfig support"
			fi
#			https://github.com/torvalds/linux/blob/master/scripts/kconfig/Makefile#L118
#			All menuconfig/xconfig/gconfig works outside of emerge but not when sandbox is completely disabled.
#			The interactive support doesn't work as advertised but limited to just alphanumeric and no arrow keys in text only mode.
#
#			# Does not work because the arrow keys are broken in interactive mode
			local menuconfig_colors
			if [[ -n "${menuconfig_ui}" ]] ; then
				menuconfig_colors="MENUCONFIG_COLOR=${OT_KERNEL_MENUCONFIG_COLORS}"
			fi
			if [[ \
				   "${menuconfig_ui,,}" == "menuconfig"  \
				|| "${menuconfig_ui,,}" == "gconfig"  \
				|| "${menuconfig_ui,,}" == "nconfig"  \
				|| "${menuconfig_ui,,}" == "xconfig"  \
			]] ; then
				:
			else
eerror
eerror "Detected OT_KERNEL_MENUCONFIG_UI as invalid value."
eerror
eerror "Actual value:  ${OT_KERNEL_MENUCONFIG_UI}"
eerror "Valid values:  menuconfig, nconfig, xconfig, none, disable, unset"
eerror
				die
			fi
einfo "Running:  ARCH=${arch} make ${menuconfig_ui} ${menuconfig_colors} ${args[@]}"
			cat <<EOF > "${BUILD_DIR}/menuconfig.sh" || die
#!/bin/bash
export PATH="/usr/lib/llvm/${llvm_slot}/bin:\${PATH}"
cd "${BUILD_DIR}"
ARCH=${arch} make ${menuconfig_ui} ${menuconfig_colors} ${args[@]}
echo "Update settings to ${config}? (Y/N)"
read answer
if [[ "\${answer^^}" =~ ("Y"|"yes") ]] ; then
	echo "Copying ${BUILD_DIR}/.config -> ${config}"
	mkdir -p $(dirname "${config}")
	cp "${BUILD_DIR}/.config" "${config}"
fi
EOF
eerror
eerror "A wrapper script is provided to edit the config.  This menuconfig"
eerror "wrapper is to ensure to access compiler specific features."
eerror
eerror "Set OT_KERNEL_MENUCONFIG_UI=\"disabled\" when done."
eerror
eerror "To use the menu run:  ${BUILD_DIR}/menuconfig.sh"
eerror
eerror "For more info, see metadata.xml"
eerror "(or \`epkginfo -x ${PN}::oiledmachine-overlay\`)."
eerror
			chmod +x "${BUILD_DIR}/menuconfig.sh"
			die
		fi
	fi
}

# @FUNCTION: ot-kernel_check_kernel_signing_prereqs
# @DESCRIPTION:
# Check kernel signing prereqs
ot-kernel_check_kernel_signing_prereqs() {
	if [[ "${OT_KERNEL_SIGN_MODULES}" != "0" && -n "${OT_KERNEL_SIGN_MODULES}" ]] ; then
		use openssl || die "Enable the openssl USE flag for module signing"
	fi
	if [[ "${OT_KERNEL_SIGN_KERNEL}" =~ ("uefi"|"efi"|"kexec") ]] ; then
		use openssl || die "Enable the openssl USE flag for kernel signing"
	fi
}

# @FUNCTION: _ot-kernel_is_upstream_logo
# @DESCRIPTION:
# Is the file mentioned a logo found in the kernel source?
_ot-kernel_is_upstream_logo() {
	IFS=$'\n'
	local L=(
		$(find "${BUILD_DIR}/drivers/video/logo" -name "*.ppm")
	)
	local path
	for path in ${L[@]} ; do
		if [[ "${path}" =~ "${OT_KERNEL_LOGO_URI}" ]] ; then
			return 0
		fi
	done
	IFS=$' \t\n'
	return 1
}

# @FUNCTION: ot-kernel_set_kconfig_logo
# @DESCRIPTION:
# Fetch and use a kernel boot logo
ot-kernel_set_kconfig_logo() {
	if [[ -n "${OT_KERNEL_LOGO_URI}" ]] ; then
einfo "Using boot logo from ${OT_KERNEL_LOGO_URI}"
		if _ot-kernel_is_upstream_logo ; then
			:
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ ("http://"|"https://"|"ftp://") ]] ; then
			sandbox-changes_no_network_sandbox "To download logos"
			wget -O "${T}/boot.logo" "${OT_KERNEL_LOGO_URI}" || die
		else
			local path="${OT_KERNEL_LOGO_URI}"
			path=$(echo "${path}" | sed -e "s|^file://||g")
			[[ -e "${path}" ]] || die "File not found"
			cat "${path}" > "${T}/boot.logo" || die

		fi
		local image_type=$(file "${T}/boot.logo")

		local gfx_pkg
		if ot-kernel_has_version "media-gfx/imagemagick" ; then
			gfx_pkg="media-gfx/imagemagick"
		elif ot-kernel_has_version "media-gfx/graphicsmagick" ; then
			gfx_pkg="media-gfx/graphicsmagick[imagemagick]"
		else
eerror
eerror "media-gfx/imagemagick or media-gfx/graphicsmagick[imagemagick] required"
eerror "for OT_KERNEL_LOGO_URI."
eerror
			die
		fi

		security-scan_avscan "${T}/boot.logo"

		local image_in_path=""
		if [[ "${image_type}" =~ "AVIF Image" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as avif."
			image_in_path="${T}/boot.avif"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "PC bitmap" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as bmp."
			image_in_path="${T}/boot.bmp"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "GIF image data" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as gif."
			ot-kernel_has_version "${gfx_pkg}" \
				|| die "Missing ${gfx_pkg} package"
			image_in_path="${T}/boot.gif"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "JPEG image data" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as jpeg."
			ot-kernel_has_version "${gfx_pkg}[jpeg]" \
				|| die "Missing image codec in ${gfx_pkg}[jpeg] package"
			image_in_path="${T}/boot.jpg"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "JPEG 2000 Part 1 (JP2)" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as jpeg2k."
			ot-kernel_has_version "${gfx_pkg}[jpeg2k]" \
				|| die "Missing image codec in ${gfx_pkg}[jpeg2k] package"
			image_in_path="${T}/boot.jp2"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "Netpbm image data".*"pixmap" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as ppm (colored pixmap)."
			image_in_path="${T}/boot.ppm"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "Netpbm image data".*"pixmap" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as pbm (b&w bitmap)."
			image_in_path="${T}/boot.pbm"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "OpenEXR image data" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as openexr."
			ot-kernel_has_version "${gfx_pkg}[openexr]" \
				|| die "Missing image codec in ${gfx_pkg}[openexr] package"
			image_in_path="${T}/boot.exr"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "PNG image data" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as png."
			ot-kernel_has_version "${gfx_pkg}[png]" \
				|| die "Missing image codec in ${gfx_pkg}[pkg] package"
			image_in_path="${T}/boot.png"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "SVG Scalable Vector Graphics image" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as svg."
			ot-kernel_has_version "${gfx_pkg}[svg]" \
				|| die "Missing image codec in ${gfx_pkg}[svg] package"
			image_in_path="${T}/boot.svg"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "Targa image data" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as tga."
			ot-kernel_has_version "${gfx_pkg}" \
				|| die "Missing ${gfx_pkg} package"
			image_in_path="${T}/boot.tga"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "TIFF image data" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as tiff."
			ot-kernel_has_version "${gfx_pkg}[tiff]" \
				|| die "Missing image codec in ${gfx_pkg}[tiff] package"
			image_in_path="${T}/boot.tiff"
			mv "${T}/boot.logo" "${image_in_path}" || die
		elif [[ "${image_type}" =~ "Web/P image" ]] ; then
einfo "${OT_KERNEL_LOGO_URI} accepted as webp."
			ot-kernel_has_version "${gfx_pkg}[webp]" \
				|| die "Missing image codec in ${gfx_pkg}[webp] package"
			image_in_path="${T}/boot.webp"
			mv "${T}/boot.logo" "${image_in_path}" || die
		else
eerror
eerror "Image not supported for ${OT_KERNEL_LOGO_URI}."
eerror
			die
		fi

		ot-kernel_y_configopt "CONFIG_FB"
		ot-kernel_y_configopt "CONFIG_LOGO"
		ot-kernel_n_configopt "CONFIG_LOGO_LINUX_MONO"
		ot-kernel_n_configopt "CONFIG_LOGO_LINUX_VGA16"
		ot-kernel_n_configopt "CONFIG_LOGO_LINUX_CLUT224"
		ot-kernel_n_configopt "CONFIG_LOGO_DEC_CLUT224"
		ot-kernel_n_configopt "CONFIG_LOGO_MAC_CLUT224"
		ot-kernel_n_configopt "CONFIG_LOGO_PARISC_CLUT224"
		ot-kernel_n_configopt "CONFIG_LOGO_SGI_CLUT224"
		ot-kernel_n_configopt "CONFIG_LOGO_SUN_CLUT224"
		ot-kernel_n_configopt "CONFIG_LOGO_SUPERH_MONO"
		ot-kernel_n_configopt "CONFIG_LOGO_SUPERH_VGA16"
		ot-kernel_n_configopt "CONFIG_LOGO_SUPERH_CLUT224"
		ot-kernel_n_configopt "CONFIG_LOGO_CUSTOM_MONO"
		ot-kernel_n_configopt "CONFIG_LOGO_CUSTOM_VGA16"
		ot-kernel_n_configopt "CONFIG_LOGO_CUSTOM_CLUT224"
		if [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_dec_clut224.ppm" ]] ; then
			ot-kernel_y_configopt "CONFIG_LOGO_DEC_CLUT224"
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_linux_clut224.ppm" ]] ; then
			ot-kernel_y_configopt "CONFIG_LOGO_LINUX_CLUT224"
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_linux_mono.pbm" ]] ; then
			ot-kernel_y_configopt "CONFIG_LOGO_LINUX_MONO"
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_linux_vga16.ppm" ]] ; then
			ot-kernel_y_configopt "CONFIG_LOGO_LINUX_VGA16"
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_mac_clut224.ppm" ]] ; then
			ot-kernel_y_configopt "CONFIG_LOGO_MAC_CLUT224"
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_parisc_clut224.ppm" ]] ; then
			ot-kernel_y_configopt "CONFIG_LOGO_PARISC_CLUT224"
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_sgi_clut224.ppm" ]] ; then
			ot-kernel_y_configopt "CONFIG_LOGO_SGI_CLUT224"
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_spe_clut224.ppm" ]] ; then
			ot-kernel_y_configopt "CONFIG_SPU_BASE"
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_sun_clut224.ppm" ]] ; then
			ot-kernel_y_configopt "CONFIG_LOGO_SUN_CLUT224"
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_superh_clut224.ppm" ]] ; then
			ot-kernel_y_configopt "CONFIG_LOGO_SUPERH_CLUT224"
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_superh_mono.pbm" ]] ; then
			ot-kernel_y_configopt "CONFIG_LOGO_SUPERH_MONO"
		elif [[ "${OT_KERNEL_LOGO_URI}" =~ "logo_superh_vga16.ppm" ]] ; then
			ot-kernel_y_configopt "CONFIG_LOGO_SUPERH_VGA16"
		elif [[ -n "${OT_KERNEL_LOGO_URI}" ]] ; then
			if [[ -n "${OT_KERNEL_LOGO_MAGICK_ARGS}" ]] ; then
				if [[ -z "${OT_KERNEL_LOGO_MAGICK_ARGS}" ]] ; then
eerror
eerror "OT_KERNEL_LOGO_MAGICK_ARGS must be defined."
eerror "See metadata.xml (or \`epkginfo -x ${PN}::oiledmachine-overlay\`) for"
eerror "details."
eerror
					die
				fi
				ot-kernel_has_version "${gfx_pkg}" || die
				if [[ -n "${OT_KERNEL_LOGO_PREPROCESS_PATH}" ]] ; then
einfo "Running preprocessing script"
					local access_permissions=$(stat -c "%a" "${OT_KERNEL_LOGO_PREPROCESS_PATH}")
					if [[ "${access_permissions}" != "700" ]] ; then
eerror
eerror "Chmod permissions:\t${access_permissions}"
eerror
eerror "${OT_KERNEL_LOGO_PREPROCESS_PATH} must be 700"
eerror "Check if the contents of the script if it has been compromised."
eerror
						die
					fi
					local group_name=$(stat -c "%G" "${OT_KERNEL_LOGO_PREPROCESS_PATH}")
					if [[ "${group_name}" != "root" ]] ; then
eerror
eerror "Group name:\t${group_name}"
eerror
eerror "${OT_KERNEL_LOGO_PREPROCESS_PATH} must be root"
eerror "Check if the contents of the script if it has been compromised."
eerror
						die
					fi
					local owner_name=$(stat -c "%G" "${OT_KERNEL_LOGO_PREPROCESS_PATH}")
					if [[ "${owner_name}" != "root" ]] ; then
eerror
eerror "Owner name:\t${owner_name}"
eerror
eerror "${OT_KERNEL_LOGO_PREPROCESS_PATH} must be root"
eerror "Check if the contents of the script if it has been compromised."
eerror
						die
					fi
					local preprocess_script_sha512=$(sha512sum "${OT_KERNEL_LOGO_PREPROCESS_PATH}" \
						| cut -f 1 -d " ")
					local preprocess_script_blake2b=$(rhash --blake2b "${OT_KERNEL_LOGO_PREPROCESS_PATH}" \
						| cut -f 1 -d " ")
					if [[ "${OT_KERNEL_LOGO_PREPROCESS_SHA512}" != "${preprocess_script_sha512}" \
						|| "${OT_KERNEL_LOGO_PREPROCESS_BLAKE2B}" != "${preprocess_script_blake2b}" ]] ; then
eerror
eerror "Detected failed integrity with logo preprocess script"
eerror
eerror "Actual sha512:\t${preprocess_script_sha512}"
eerror "Expected sha512:\t${OT_KERNEL_LOGO_PREPROCESS_SHA512}"
eerror
eerror "Actual blake2b:\t${preprocess_script_blake2b}"
eerror "Expected blake2b:\t${OT_KERNEL_LOGO_PREPROCESS_BLAKE2B}"
eerror
						die
					fi
					export image_in_path
					"${OT_KERNEL_LOGO_PREPROCESS_PATH}"
				fi
				local colors_suffix=""
				local colors_ext=""
				if [[ "${OT_KERNEL_LOGO_MAGICK_ARGS}" =~ "-colors 1" ]] ; then
einfo "Enabling custom logo (mono)"
					ot-kernel_y_configopt "CONFIG_LOGO_CUSTOM_MONO"
					colors_suffix="mono"
					colors_ext="pbm"
				elif [[ "${OT_KERNEL_LOGO_MAGICK_ARGS}" =~ "-colors 16" ]] ; then
einfo "Enabling custom logo (16 colors)"
					ot-kernel_y_configopt "CONFIG_LOGO_CUSTOM_VGA16"
					colors_suffix="vga16"
					colors_ext="ppm"
				elif [[ "${OT_KERNEL_LOGO_MAGICK_ARGS}" =~ "-colors 224" ]] ; then
einfo "Enabling custom logo (224 colors)"
					ot-kernel_y_configopt "CONFIG_LOGO_CUSTOM_CLUT224"
					colors_suffix="clut224"
					colors_ext="ppm"
				else
eerror
eerror "You need to add one of the following rows to"
eerror "OT_KERNEL_LOGO_MAGICK_ARGS:"
eerror
eerror "  -colors 1"
eerror "  -colors 16"
eerror "  -colors 224"
eerror
					die
				fi
				magick \
					"${image_in_path}" \
					-compress None \
					${OT_KERNEL_LOGO_MAGICK_ARGS} \
					"${BUILD_DIR}/drivers/video/logo/logo_custom_${colors_suffix}.${colors_ext}" \
					|| die

				security-scan_avscan "${BUILD_DIR}/drivers/video/logo/logo_custom_${colors_suffix}.${colors_ext}"

				if [[ "${OT_KERNEL_LOGO_URI}" =~ ("http://"|"https://"|"ftp://") ]] ; then
					if [[ "${OT_KERNEL_LOGO_LICENSE_URI}" =~ ("http://"|"https://"|"ftp://") ]] ; then
						wget -O "${BUILD_DIR}/drivers/video/logo/logo_custom_${colors_suffix}.ppm.license" \
						"${OT_KERNEL_LOGO_LICENSE_URI}" || die
					fi
				else
					local path
					path="${OT_KERNEL_LOGO_LICENSE_URI}"
					path=$(echo "${path}" | sed -e "s|^file://||g")
					if [[ -e "${path}" ]] ; then
						cat "${path}" "${BUILD_DIR}/drivers/video/logo/logo_custom_${colors_suffix}.ppm.license" \
							|| die
					fi
				fi
			fi
		fi

		# If loglevel_default <= loglevel_quiet, then disable logo.
		# (Kernel commit: 1099350)
ewarn
ewarn "The OT_KERNEL_LOGO_URI will restore the console log levels to defaults."
ewarn "This may decrease security."
ewarn
		if in_iuse "tresor" && ot-kernel_use "tresor" ; then
			ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_DEFAULT" "2"
			ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_QUIET" "1"
		else
			ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_DEFAULT" "4"
			ot-kernel_set_configopt "CONFIG_CONSOLE_LOGLEVEL_QUIET" "3"
		fi

		ot-kernel_unset_pat_kconfig_kernel_cmdline "fbcon=logo-count:[-]?[0-9]*"
		if [[ "${OT_KERNEL_LOGO_COUNT:-auto}" == "auto" ]] ; then
			:
		elif [[ "${OT_KERNEL_LOGO_COUNT}" =~ [0-9][0-9]* ]] ; then
			if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.6" ; then
				ot-kernel_set_kconfig_kernel_cmdline "fbcon=logo-count:${OT_KERNEL_LOGO_COUNT}"
			else
				sed -i -e "s|num_online_cpus()|${OT_KERNEL_LOGO_COUNT}|g" \
					"${BUILD_DIR}/drivers/video/fbdev/core/fbmem.c" || die
			fi
		elif [[ "${OT_KERNEL_LOGO_COUNT}" =~ "-" ]] ; then
			:
		else
eerror
eerror "OT_KERNEL_LOGO_COUNT must be auto or an integer."
eerror
			die

		fi

		if [[ -n "${OT_KERNEL_LOGO_FOOTNOTES_ON_INIT}" ]] ; then
einfo "Adding logo footnote on init:  ${OT_KERNEL_LOGO_FOOTNOTES}"
			local file_path="init/main.c"
			grep -F -q -n "argv_init[0] = init_filename;" \
				"${BUILD_DIR}/${file_path}" || die "Missing fragment"
			local offset
			offset=$(grep -F -n "argv_init[0] = init_filename;" \
				"${BUILD_DIR}/${file_path}" \
				| cut -f 1 -d ":")
			sed -i -e "${offset}a\\\tpr_alert(\"${OT_KERNEL_LOGO_FOOTNOTES}\\\\n\");" \
				"${BUILD_DIR}/${file_path}"
			ot-kernel_y_configopt "CONFIG_EXPERT"
			ot-kernel_y_configopt "CONFIG_PRINTK"
#			if [[ "${arch}" == "x86" ]] ; then
#				ot-kernel_y_configopt "CONFIG_EARLY_PRINTK"
#			fi
ewarn
ewarn "OT_KERNEL_LOGO_FOOTNOTES_ON_INIT will enable early printk which may"
ewarn "lower security."
ewarn
		fi
	fi
}

# @FUNCTION: ot-kernel_set_at_system
# @DESCRIPTION:
# Required unconditionally for `emerge @system`
ot-kernel_set_at_system() {
# Maybe someday we can start with a complete empty .config which the user just
# enables the drivers they need.  This function can enable the rest of the
# required.  This isn't possible at the moment and the reason why we start
# with the default .config setting.
	ot-kernel_y_configopt "CONFIG_BINFMT_ELF"
	ot-kernel_y_configopt "CONFIG_BINFMT_SCRIPT"
}

# @FUNCTION: ot-kernel_set_tcca
# @DESCRIPTION:
# Required for the tcca script
ot-kernel_set_tcca() {
	[[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT:-1}" == "1" ]] || return
	ot-kernel_y_configopt "CONFIG_PROC_FS"
	ot-kernel_y_configopt "CONFIG_EXPERT"
	ot-kernel_y_configopt "CONFIG_PROC_SYSCTL" # For /proc/sys support
}

# @FUNCTION: ot-kernel_set_iosched_kconfig
# @DESCRIPTION:
# Required for the iosched openrc script
ot-kernel_set_iosched_kconfig() {
	[[ \
		   "${OT_KERNEL_IOSCHED_OPENRC:-1}" == "1" \
		|| "${OT_KERNEL_IOSCHED_SYSTEMD:-1}" == "1" \
	]] \
	|| return
	ot-kernel_y_configopt "CONFIG_SYSFS"
}

# @FUNCTION: ot-kernel_set_message
# @DESCRIPTION:
# Prints a message at the end of the kernel init.
ot-kernel_set_message() {
	if [[ -n "${OT_KERNEL_MESSAGE}" ]] ; then
einfo "Adding message on init:  ${OT_KERNEL_MESSAGE}"
		local file_path="init/main.c"
		grep -F -q -n "argv_init[0] = init_filename;" \
			"${BUILD_DIR}/${file_path}" || die "Missing fragment"
		local offset
		offset=$(grep -F -n "argv_init[0] = init_filename;" \
			"${BUILD_DIR}/${file_path}" \
			| cut -f 1 -d ":")
		sed -i -e "${offset}a\\\tpr_alert(\"${OT_KERNEL_MESSAGE}\\\\n\");" \
			"${BUILD_DIR}/${file_path}"
		ot-kernel_y_configopt "CONFIG_EXPERT"
		ot-kernel_y_configopt "CONFIG_PRINTK"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_from_envvar_array
# @DESCRIPTION:
# Set flag(s) or a string in the the kernel config from an environment variable.
ot-kernel_set_kconfig_from_envvar_array() {
	local sym
	for sym in ${!OT_KERNEL_KCONFIG[@]} ; do
		if [[ "${OT_KERNEL_KCONFIG[${sym}]}" == "n" \
			|| "${OT_KERNEL_KCONFIG[${sym}]}" == " " ]] ; then
einfo "Unsetted ${sym} in .config"
			ot-kernel_unset_configopt "${sym}"
		else
einfo "Changed to ${sym}=${OT_KERNEL_KCONFIG[${sym}]} in .config"
			ot-kernel_set_configopt "${sym}" "${OT_KERNEL_KCONFIG[${sym}]}"
		fi
	done
}

# @FUNCTION: ot-kernel_set_rust
# @DESCRIPTION:
# Sets config for support for drivers programmed in Rust and Rust related kernel
# options.
ot-kernel_set_rust() {
	in_iuse "rust" || return
	ot-kernel_use "rust" || return

	unset BINDGEN
	unset RUSTC

	if (( ${#RUST_PV_TO_LLVM_SLOT[@]} == 0 )) ; then
eerror "RUST_PV_TO_LLVM_SLOT is undefined."
		die
	fi

	local found=0
	local rust_pv=""
	local s
	for s in ${RUST_SLOTS[@]} ; do
		local key="str_${s//./_}"
		local rust_llvm_slot=${RUST_PV_TO_LLVM_SLOT["${key}"]}
		# llvm_slot is associated with CC
		if [[ -z "${rust_llvm_slot}" ]] || ver_test "${rust_llvm_slot}" "-ne" "${llvm_slot}" ; then
			continue
		fi

		if has_version "dev-lang/rust-bin:${s}" ; then
			export RUSTC="/opt/rust-bin-${s}/bin/rustc"
			export PATH="/opt/rust-bin-${s}/bin:${PATH}"
			rust_pv="${s}"
			found=1
			break
		elif has_version "dev-lang/rust:${s}" ; then
			export RUSTC="/usr/lib/rust/${s}/bin/rustc"
			export PATH="/usr/lib/rust/${s}/bin:${PATH}"
			rust_pv="${s}"
			found=1
			break
		fi
	done

	if (( ${found} == 1 )) ; then
einfo "Adding Rust support and lowering security"
		ot-kernel_y_configopt "CONFIG_RUST"
		ot-kernel_y_configopt "CONFIG_MODULES"
		ot-kernel_y_configopt "CONFIG_MODVERSIONS"
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO"
		ot-kernel_unset_configopt "CONFIG_GENKSYMS"
		ot-kernel_y_configopt "CONFIG_GENDWARFKSYMS"

		ot-kernel_y_configopt "CONFIG_EXPERT"
		ot-kernel_y_configopt "CONFIG_NET"
		ot-kernel_y_configopt "CONFIG_BPF"
ewarn "Enabling CONFIG_DEBUG_KERNEL for Rust support and lowering security"
		ot-kernel_y_configopt "CONFIG_DEBUG_KERNEL"
	# dwarf4/dwarf5/dwarf-auto handled in ot-kernel_set_debugger()
		ot-kernel_y_configopt "CONFIG_BPF_SYSCALL"
		ot-kernel_unset_configopt "CONFIG_COMPILE_TEST"
		ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_REDUCED"
		ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_SPLIT"
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO"
		if in_iuse "scx" && ot-kernel_use "scx" ; then
ewarn "Disabling CONFIG_LTO for scx support and lowering security"
ewarn "Disabling CONFIG_LTO disables kCFI"
			ot-kernel_unset_configopt "CONFIG_LTO"		# Required for scx, disabling this disables Clang CFI
	# pahole 1.27 is needed to avoid disabling CONFIG_DEBUG_INFO_BTF needed by scx.
			ot-kernel_y_configopt "CONFIG_PAHOLE_HAS_LANG_EXCLUDE"
		else
			ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_BTF"
		fi

		ot-kernel_unset_configopt "CONFIG_GCC_PLUGINS"
ewarn "Disabling CONFIG_RANDSTRUCT for Rust support and lowering security"
		ot-kernel_unset_configopt "CONFIG_RANDSTRUCT"
		local is_clang_21=0
		if tc-is-clang ; then
			local clang_slot=$(clang-major-version)
			if ver_test "${clang_slot}" "-ge" "21" ; then
				is_clang_21=1
			fi
		fi
		if (( ${is_clang_21} == 0 )) ; then
ewarn "Disabling CONFIG_CFI for Rust support and lowering security"
			ot-kernel_unset_configopt "CONFIG_CFI" # kCFI
		else
			ot-kernel_y_configopt "CONFIG_HAVE_CFI_ICALL_NORMALIZE_INTEGERS_RUSTC"
		fi
ewarn "Disabling CONFIG_KASAN_SW_TAGS for Rust support and lowering security"
		ot-kernel_unset_configopt "CONFIG_KASAN_SW_TAGS"
		found=1
	else
eerror "Cannot find Rust slot."
		die
	fi

	"${RUSTC}" --version || die
	export BINDGEN="/usr/bin/bindgen"
	"${BINDGEN}" --version || die

	if _ot-kernel_is_hardening_level_least_secure ; then
		:
	else
eerror "OT_KERNEL_HARDENING_LEVEL=fast-af are only supported for OT_KERNEL_USE=rust with USE=rust."
		die
	fi
}

# @FUNCTION: ot-kernel_set_scx
# @DESCRIPTION:
# Sets config for support for scx CPU schedulers.
ot-kernel_set_scx() {
	# For Rust based CPU schedulers (e.g. scx_lavd)
	if in_iuse "scx" && ot-kernel_use "scx" ; then
		if ! use debug ; then
eerror "The scx USE flag requires the debug USE flag."
			die
		fi
		if ! [[ "${OT_KERNEL_USE}" =~ (^|" ")"debug"($|" ") ]] ; then
eerror "The scx USE flag requires debug be added to OT_KERNEL_USE."
			die
		fi

		if use dwarf4 || use dwarf5 || use dwarf-auto ; then
			:
		else
eerror "The scx USE flag requires either the dwarf4, dwarf5, or the dwarf-auto USE flag."
			die
		fi
		if use dwarf4 && ! [[ "${OT_KERNEL_USE}" =~ (^|" ")"dwarf4"($|" ") ]] ; then
eerror "The scx USE flag requires dwarf4 be added to OT_KERNEL_USE."
			die
		fi
		if use dwarf5 && ! [[ "${OT_KERNEL_USE}" =~ (^|" ")"dwarf5"($|" ") ]] ; then
eerror "The scx USE flag requires dwarf5 be added to OT_KERNEL_USE."
			die
		fi
		if use dwarf5 && ! [[ "${OT_KERNEL_USE}" =~ (^|" ")"dwarf-auto"($|" ") ]] ; then
eerror "The scx USE flag requires dwarf-auto be added to OT_KERNEL_USE."
			die
		fi

einfo "Adding support for scx (Rust CPU schedulers)"
# See
# https://github.com/sched-ext/scx/tree/v1.0.20?tab=readme-ov-file#build--install
# https://github.com/sched-ext/scx/blob/v1.0.20/kernel.config
ewarn "Enabling CONFIG_BPF_JIT for scx support and lowering security"
		ot-kernel_y_configopt "CONFIG_NET"
		ot-kernel_y_configopt "CONFIG_BPF"			# Required
		ot-kernel_y_configopt "CONFIG_BPF_JIT"			# Required
		ot-kernel_y_configopt "CONFIG_BPF_JIT_ALWAYS_ON"	# Required
		ot-kernel_y_configopt "CONFIG_BPF_JIT_DEFAULT_ON"	# Required
		ot-kernel_y_configopt "CONFIG_BPF_SYSCALL"

ewarn "Enabling CONFIG_DEBUG_INFO for scx support and lowering security"
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO"
		ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_SPLIT"
		ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_REDUCED"
		ot-kernel_unset_configopt "CONFIG_COMPILE_TEST"
	# dwarf4/dwarf5/dwarf-auto handled in ot-kernel_set_debugger()
	# CONFIG_DEBUG_INFO_DWARF* is needed to add CONFIG_DEBUG_INFO indirectly and access the menuconfig option
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO_BTF"		# Required

ewarn "Enabling CONFIG_TRACING for scx support and lowering security"
ewarn "Enabling CONFIG_FTRACE for scx support and lowering security"
		ot-kernel_y_configopt "CONFIG_TRACE_IRQFLAGS_SUPPORT"
		ot-kernel_y_configopt "CONFIG_STACKTRACE_SUPPORT"
		ot-kernel_y_configopt "CONFIG_TRACING_SUPPORT"
		ot-kernel_y_configopt "CONFIG_FTRACE"

ewarn "Enabling CONFIG_KPROBES for scx support and lowering security"
		ot-kernel_y_configopt "CONFIG_KPROBES"
		ot-kernel_y_configopt "CONFIG_KPROBE_EVENTS"
		ot-kernel_y_configopt "CONFIG_PERF_EVENTS"
		ot-kernel_y_configopt "CONFIG_MMU"
		ot-kernel_y_configopt "CONFIG_UPROBE_EVENTS"
		ot-kernel_y_configopt "CONFIG_BPF_EVENTS"
		ot-kernel_y_configopt "CONFIG_TRACING"			# tracepoints dependency
		ot-kernel_y_configopt "CONFIG_TRACEPOINTS"		# For scx_lavd's interactivity detection

		ot-kernel_y_configopt "CONFIG_SCHED_CLASS_EXT"		# Required

ewarn "Enabling CONFIG_DEBUG_KERNEL for scx_p2dq support and lowering security"
		ot-kernel_y_configopt "CONFIG_DEBUG_KERNEL"
		ot-kernel_y_configopt "CONFIG_KALLSYMS_ALL"		# Required by scx_p2dq (load balancing)

ewarn "Enabling ot-kernel_y_configopt for scx_lavd support and lowering security"
		ot-kernel_y_configopt "CONFIG_FUNCTION_TRACER"
		ot-kernel_y_configopt "CONFIG_FUTEX"

	# For utils
		ot-kernel_y_configopt "CONFIG_EXPERT"
		ot-kernel_y_configopt "CONFIG_PROC_FS"			# For /proc
		ot-kernel_y_configopt "CONFIG_PROC_SYSCTL"		# For /proc/sys
		ot-kernel_y_configopt "CONFIG_SYSFS"			# For /sys

	# To avoid warnings with direct call to `scx_lavd --performance`
		ot-kernel_y_configopt "CONFIG_PROC_FS"
		ot-kernel_y_configopt "CONFIG_IKCONFIG"
		ot-kernel_y_configopt "CONFIG_IKCONFIG_PROC"
	fi
}


# @FUNCTION: ot-kernel_set_kconfig_amdgpu_override_mask
# @DESCRIPTION:
#
# !!! DANGEROUS:  EXPERTS ONLY !!!
#
# Enable or disable the flag to allow for overclocking or voltage changes.
#
ot-kernel_set_kconfig_amdgpu_override_mask() {
	ver_test "${KV_MAJOR_MINOR}" "-lt" "4.18" && return
	if [[ "${AMDGPU_OVERDRIVE}" == "1" ]] ; then
		if [[ -e "/sys/module/amdgpu/parameters/ppfeaturemask" ]] ; then
ewarn "Enabling overdrive on the amdgpu driver."
			local current_value=$(cat "/sys/module/amdgpu/parameters/ppfeaturemask")
			local pp_override_mask="0x00004000"
			local result=$((${current_value} | ${pp_override_mask}))
# https://github.com/torvalds/linux/blob/master/drivers/gpu/drm/amd/include/amd_shared.h#L222
			result=$((${result} & 0xffffffff)) # Truncate to 32 bits
			result=$(printf 'amdgpu.ppfeaturemask=0x%x\n' ${result})
			ot-kernel_unset_pat_kconfig_kernel_cmdline "amdgpu.ppfeaturemask=[x0-9]+"
			ot-kernel_set_kconfig_kernel_cmdline "${result}"
		fi
	elif [[ "${AMDGPU_OVERDRIVE}" == "0" ]] ; then
		if [[ -e "/sys/module/amdgpu/parameters/ppfeaturemask" ]] ; then
einfo "Disabling overdrive on the amdgpu driver."
			local current_value=$(cat "/sys/module/amdgpu/parameters/ppfeaturemask")
			local pp_override_mask="0x00004000"
			local result=$((${current_value} & ~${pp_override_mask}))
			result=$((${result} & 0xffffffff)) # Truncate to 32 bits
			result=$(printf 'amdgpu.ppfeaturemask=0x%x\n' ${result})
			ot-kernel_unset_pat_kconfig_kernel_cmdline "amdgpu.ppfeaturemask=[x0-9]+"
			ot-kernel_set_kconfig_kernel_cmdline "${result}"
		fi
	fi
}

# @FUNCTION: ot-kernel_optimize_gaming_hardcore
# @DESCRIPTION:
# Optimize the kernel for hardcore mode (irreversable death).
ot-kernel_optimize_gaming_hardcore() {
	if ot-kernel_use "uksm" ; then
# Remove the unintended consequences of applying the patch.
# UKSM also thrashes a lot so lets get rid of that.
eerror
eerror "Please remove uksm from OT_KERNEL_USE in"
eerror "OT_KERNEL_EXTRAVERSION=\"${extraversion}\""
eerror
		die
	fi
	if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
		if ! tc-is-cross-compiler ; then
			local tpc=$(lscpu \
				| sed -r -e "s|^[ ]+||g" \
				| grep -e "^Thread(s) per core:.*" \
				| head -n 1 \
				| grep -E -o "[0-9]+")
			if (( ${tpc} > 1 )) && ver_test "${KV_MAJOR_MINOR}" "-ge" "4.10" ; then
				# Already set in ot-kernel_set_kconfig_cpu_system
				# ot-kernel_y_configopt "CONFIG_SMP"
				# ot-kernel_y_configopt "CONFIG_SCHED_MC"
				if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
					ot-kernel_y_configopt "CONFIG_SCHED_MC_PRIO"
				else
					ot-kernel_unset_configopt "CONFIG_SCHED_MC_PRIO"
				fi
			fi
		fi
	fi

# Avoid huge latency spike or trashing.
	if has_version "sys-apps/systemd-utils" ; then
		if has_version "sys-apps/systemd-utils[tmpfiles]" ; then
			if tc-is-cross-compiler ; then
ewarn
ewarn "You need to disable the tmpfiles USE flag in sys-apps/systemd-utils to"
ewarn "avoid middle of the game lag spike or match/game loss."
ewarn
			else
eerror
eerror "You need to disable the tmpfiles USE flag in sys-apps/systemd-utils to"
eerror "avoid middle of the game lag spike or match/game loss."
eerror
				die
			fi
		fi
	fi
	ot-kernel_unset_configopt "CONFIG_SLUB_CPU_PARTIAL"
}


# @FUNCTION: ot-kernel_optimize_gaming_fps
# @DESCRIPTION:
# Optimize the kernel for gaming performance for max fps
ot-kernel_optimize_gaming_fps() {
	if \
		   _ot-kernel_is_hardening_level_secure \
		|| _ot-kernel_is_hardening_level_most_secure \
	; then
eerror
eerror "Please change to OT_KERNEL_HARDENING_LEVEL=\"fast-af\" and remove"
eerror "all hardening flags from OT_KERNEL_EXTRAVERSION=\"${extraversion}\""
eerror
		die
	fi
	if [[ "${work_profile}" == "gaming-tournament" \
		&& "${OT_KERNEL_CPU_MICROCODE}" == "1" ]] ; then
ewarn
ewarn "Disabling microcode for OT_KERNEL_WORK_PROFILE=\"${work_profile}\".  If"
ewarn "you do not like this, use the pro-gaming profile instead."
ewarn
# Drops FPS.
		ot-kernel_unset_configopt "CONFIG_MICROCODE"
		ot-kernel_unset_configopt "CONFIG_MICROCODE_LATE_LOADING"
	fi
	if ot-kernel_use "uksm" ; then
# Remove the unintended consequences of applying the patch.
# UKSM also thrashes a lot so lets get rid of that.
eerror
eerror "Please remove uksm from OT_KERNEL_USE in"
eerror "OT_KERNEL_EXTRAVERSION=\"${extraversion}\""
eerror
		die
	fi
	if [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
		if ! tc-is-cross-compiler ; then
			local tpc=$(lscpu \
				| sed -r -e "s|^[ ]+||g" \
				| grep -e "^Thread(s) per core:.*" \
				| head -n 1 \
				| grep -E -o "[0-9]+")
			if (( ${tpc} > 1 )) && ver_test "${KV_MAJOR_MINOR}" "-ge" "4.10" ; then
				# Already set in ot-kernel_set_kconfig_cpu_system
				# ot-kernel_y_configopt "CONFIG_SMP"
				# ot-kernel_y_configopt "CONFIG_SCHED_MC"
				if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
					ot-kernel_y_configopt "CONFIG_SCHED_MC_PRIO"
				else
					ot-kernel_unset_configopt "CONFIG_SCHED_MC_PRIO"
				fi
			fi
		fi
	fi

# Avoid huge latency spike or trashing.
	if has_version "sys-apps/systemd-utils" ; then
		if has_version "sys-apps/systemd-utils[tmpfiles]" ; then
			if tc-is-cross-compiler ; then
ewarn
ewarn "You need to disable the tmpfiles USE flag in sys-apps/systemd-utils to"
ewarn "avoid middle of the game lag spike or match/game loss."
ewarn
			else
eerror
eerror "You need to disable the tmpfiles USE flag in sys-apps/systemd-utils to"
eerror "avoid middle of the game lag spike or match/game loss."
eerror
				die
			fi
		fi
	fi
	ot-kernel_unset_configopt "CONFIG_SLUB_CPU_PARTIAL"
}

# @FUNCTION: ot-kernel_optimize_gaming
# @DESCRIPTION:
# Optimize the kernel for gaming performance for the top 1%.
ot-kernel_optimize_gaming() {
	if [[ \
		   "${_OT_KERNEL_FORCE_STABILITY}" == "1"
		|| "${OT_KERNEL_MAX_UPTIME}"       == "1"
	]] ; then
		ot-kernel_optimize_gaming_hardcore
	else
		ot-kernel_optimize_gaming_fps
	fi
}

# @FUNCTION: ot-kernel_optimize_realtime
# @DESCRIPTION:
# Remove sources of latency and jitter
ot-kernel_optimize_realtime() {
	if \
		   grep -q -e "^CONFIG_PREEMPT_RT=y"      "${path_config}" \
		|| grep -q -e "^CONFIG_PREEMPT_RT_BASE=y" "${path_config}" \
		|| grep -q -e "^CONFIG_PREEMPT_RT_FULL=y" "${path_config}" \
	; then
		_OT_KERNEL_FORCE_SWAP_OFF=1

		ot-kernel_unset_pat_kconfig_kernel_cmdline "nosmt=force"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nosmt"

# Avoid lock contention penalty
ewarn "Disabling smt for PREEMPT_RT=y.  If you do not like this, disable rt from OT_KERNEL_USE."
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" && [[ "${arch}" == "mips" || "${arch}" == "powerpc" || "${arch}" == "s390" ]] ; then
			ot-kernel_set_kconfig_kernel_cmdline "nosmt"
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" && [[ "${arch}" == "x86" || "${arch}" == "x86_64" || "${arch}" == "powerpc" ]] ; then
			ot-kernel_set_kconfig_kernel_cmdline "nosmt=force"

		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.5" && [[ "${arch}" == "mips" || "${arch}" == "s390" ]] ; then
			ot-kernel_set_kconfig_kernel_cmdline "nosmt"
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "6.5" && [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
			ot-kernel_set_kconfig_kernel_cmdline "nosmt=force"

		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.19" && [[ "${arch}" == "s390" ]] ; then
			ot-kernel_set_kconfig_kernel_cmdline "nosmt"
		elif ver_test "${KV_MAJOR_MINOR}" "-ge" "4.19" && [[ "${arch}" == "x86" || "${arch}" == "x86_64" ]] ; then
			ot-kernel_set_kconfig_kernel_cmdline "nosmt=force"

		elif ver_test "${KV_MAJOR_MINOR}" "-eq" "4.10" && [[ "${arch}" == "s390" ]] ; then
			ot-kernel_set_kconfig_kernel_cmdline "nosmt"
		fi

		if grep -q -e "^CONFIG_TRANSPARENT_HUGEPAGE=y" "${path_config}" ; then
ewarn "Disabling Transparent HugePage (THP) for PREEMPT_RT=y.  If you do not like this, disable rt from OT_KERNEL_USE."
			ot-kernel_unset_configopt "CONFIG_TRANSPARENT_HUGEPAGE"
		fi

		if ! _ot-kernel_is_hardening_level_least_secure ; then
eerror
eerror "Please change to OT_KERNEL_HARDENING_LEVEL=\"fast-af\" and remove"
eerror "all hardening flags from OT_KERNEL_EXTRAVERSION=\"${extraversion}\""
eerror
			die
		fi

# It does mutex locking.
ewarn "Disabling 16-bit support.  If you do not like this, disable rt from OT_KERNEL_USE."
		ot-kernel_unset_configopt "CONFIG_MODIFY_LDT_SYSCALL"

# This may drain the battery faster.
		ot-kernel_set_kconfig_kernel_cmdline "skew_tick=1"

# Avoid huge latency spike or trashing.
		if has_version "sys-apps/systemd-utils" ; then
			if has_version "sys-apps/systemd-utils[tmpfiles]" ; then
				if tc-is-cross-compiler ; then
ewarn
ewarn "You need to disable the tmpfiles USE flag in sys-apps/systemd-utils to"
ewarn "avoid production quality failure/degration."
ewarn
				else
eerror
eerror "You need to disable the tmpfiles USE flag in sys-apps/systemd-utils to"
eerror "avoid production quality failure/degration."
eerror
					die
				fi
			fi
		fi
	else
# nosmt is resetted in ot-kernel_set_kconfig_hardening_level()
		ot-kernel_unset_pat_kconfig_kernel_cmdline "skew_tick=(0|1)"
	fi
	ot-kernel_unset_configopt "CONFIG_SLUB_CPU_PARTIAL"
}

# @FUNCTION: ot-kernel_print_thp_status
# @DESCRIPTION:
# Prints the transparent huge page status for this config.
ot-kernel_print_thp_status() {
	if grep -q -e "^CONFIG_TRANSPARENT_HUGEPAGE=y" "${path_config}" ; then
einfo "Transparent Huge Pages (THP):  ON"
	else
einfo "Transparent Huge Pages (THP):  OFF"
	fi
}

# @FUNCTION: _ot-kernel_toggle_fips_mode
# @DESCRIPTION:
# Add a kernel command line switch to start the kernel in FIPS mode for FIPS 200
# certification.
_ot-kernel_toggle_fips_mode() {
	local region=""
	local dss_region="${DSS_REGION:-west}"
	if [[ "${work_profile}" == "dss" ]] ; then
		region="${dss_region}"
	fi
	if [[ "${region}" =~ ("usa") ]] ; then
		if grep -q -e "^CONFIG_MODULES=y" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_MODULE_SIG"
		fi
		ot-kernel_unset_configopt "CONFIG_CRYPTO_MANAGER_DISABLE_TESTS"
		ot-kernel_y_configopt "CONFIG_CRYPTO_DRBG"
		ot-kernel_y_configopt "CONFIG_CRYPTO_FIPS"
	else
		ot-kernel_unset_configopt "CONFIG_CRYPTO_FIPS"
	fi
}

# @FUNCTION: ot-kernel_set_debugger
# @DESCRIPTION:
# Add debugger support
ot-kernel_set_debugger() {
	local picked=0
	ot-kernel_unset_configopt "CONFIG_DEBUG_KERNEL"
	ot-kernel_unset_configopt "CONFIG_DEBUG_INFO"
	ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT"
	ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_DWARF4"
	ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_DWARF5"
	if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.18" ; then
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO_NONE"
	fi
	if in_iuse "dwarf4" && ot-kernel_use "dwarf4" ; then
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.18" ; then
			ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_NONE"
		fi
		ot-kernel_y_configopt "CONFIG_DEBUG_KERNEL"
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO"
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO_DWARF4"
		picked=1
ewarn "LTO is mutually exclusive with debug.  Disable the dwarf4 USE flag to use LTO."
	fi
	if in_iuse "dwarf5" && ot-kernel_use "dwarf5" ; then
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.18" ; then
			ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_NONE"
		fi
		ot-kernel_y_configopt "CONFIG_DEBUG_KERNEL"
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO"
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO_DWARF5"
		picked=1
ewarn "LTO is mutually exclusive with debug.  Disable the dwarf5 USE flag to use LTO."
	fi
	if in_iuse "dwarf-auto" && ot-kernel_use "dwarf-auto" ; then
		if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.18" ; then
			ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_NONE"
		fi
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO"
		ot-kernel_y_configopt "CONFIG_DEBUG_KERNEL"
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT"
		picked=1
ewarn "LTO is mutually exclusive with debug.  Disable the dwarf-auto USE flag to use LTO."
	fi
}

# @FUNCTION: _ot-kernel_enable_ppc_476fpe_workaround
# @DESCRIPTION:
# Apply workaround for errata 46 after auto enabling external modules
# support in ot-kernel-pkgflags or when user requests external modules.
# See https://github.com/torvalds/linux/blob/v6.10/arch/powerpc/platforms/44x/Kconfig#L302
# Binutils 2.25 or later required.
_ot-kernel_enable_ppc_476fpe_workaround() {
	if grep -q -E -e "^CONFIG_MODULES=y" "${path_config}" ; then
		if [[ "${arch}" == "powerpc" ]] && grep -q -E -e "^CONFIG_476FPE=y" "${path_config}" ; then
			ot-kernel_y_configopt "CONFIG_476FPE_ERR46"
		fi
	fi
}

# @FUNCTION: _ot-kernel_set_bpf_jit
# @DESCRIPTION:
# Enable BPF JIT
_ot-kernel_set_bpf_jit() { # DONE
	# Mutually exclusive
	# The flavor should be automagic.
	# CBPF used for 32-bit, EBPF used for 64-bit
	ot-kernel_unset_configopt "CONFIG_HAVE_EBPF_JIT"
	ot-kernel_unset_configopt "CONFIG_HAVE_CBPF_JIT"
	ot-kernel_unset_configopt "CONFIG_HAVE_BPF_JIT"
	# The automagic happens when `make olddefconfig` is called in ot-kernel_src_configure_assisted

	ot-kernel_y_configopt "CONFIG_BPF_JIT"
	if ver_test "${KV_MAJOR_MINOR}" "-lt" "6.10" ; then
		ot-kernel_y_configopt "CONFIG_MODULES"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_bpf_spectre_mitigation
# @DESCRIPTION:
# Apply mitigations against Spectre-NG (Variant 4).
ot-kernel_set_kconfig_bpf_spectre_mitigation() {
	if _ot-kernel_is_hardening_level_least_secure ; then
einfo "Enabling BPF JIT"
	# fast-af:  bpf_jit only allowed in this case
		bpf_jit=1
	else
einfo "Disabling BPF JIT"
	# default:  bpf_jit is off
	# secure-af:  Mitigate against attacker gaining control.
		bpf_jit=0
	fi

	# For context, see
	# https://lwn.net/Articles/946389/
	# See the metadata.xml for sys-kernel/mitigate-id for details.
	if grep -q -E -e "^CONFIG_BPF=y" "${path_config}" ; then
	# For most people, this is impractical. \
	# You could compute without the net in the 1990s but not 2020s. \
	ewarn "BPF may lower security.  Disable CONFIG_NET to disable BPF."

		if [[ "${bpf_jit}" == "1" ]] ; then
	ewarn "BPF_JIT may lower security or increase the capabilities of the attacker."
	# Spectre (Variant 2) mitigation trade off with possible ASLR circumvention
			_ot-kernel_set_bpf_jit
			ot-kernel_y_configopt "CONFIG_BPF_JIT_ALWAYS_ON"
		else
			ot-kernel_unset_configopt "CONFIG_BPF_JIT"
			ot-kernel_unset_configopt "CONFIG_BPF_JIT_ALWAYS_ON"
		fi

	# Spectre-NG (Variant 4) mitigation
		ot-kernel_y_configopt "CONFIG_BPF_UNPRIV_DEFAULT_OFF"		# Upstream puts it default ON ; For hardening it is ON
	fi
}

# @FUNCTION: _ot-kernel_set_devmem
# @DESCRIPTION:
# Set and control access to /dev/mem and friends.
#
# Access to /dev/mem, /dev/kmem, /proc/kcore is a security topic.
#
# One could capture the RAM contents through these virtual files and extract
# senstive info or keys.
ot-kernel_set_dev_mem() {
	if \
		[[ "${work_profile}" == "dss" ]] \
			||
		_ot-kernel_is_hardening_level_most_secure \
	; then
	# All off
		ot-kernel_unset_configopt "CONFIG_PROC_KCORE"
		ot-kernel_unset_configopt "CONFIG_DEVKMEM"
		ot-kernel_unset_configopt "CONFIG_DEVMEM"
		ot-kernel_unset_configopt "CONFIG_STRICT_DEVMEM"
		ot-kernel_unset_configopt "CONFIG_IO_STRICT_DEVMEM"
	elif _ot-kernel_is_hardening_level_secure ; then
	# Reset to upstream defaults
		ot-kernel_y_configopt "CONFIG_DEVMEM"
		ot-kernel_y_configopt "CONFIG_STRICT_DEVMEM"
		ot-kernel_unset_configopt "CONFIG_IO_STRICT_DEVMEM" # It says disasterous.
		ot-kernel_unset_configopt "CONFIG_DEVKMEM"
		ot-kernel_unset_configopt "CONFIG_PROC_KCORE"
	elif _ot-kernel_is_hardening_level_least_secure ; then
	# Enable as needed for performance profiles
	# It should be disabled to save more CPU cycles.
		if (( ${_OT_KERNEL_DEV_MEM} == 1 )) ; then
			ot-kernel_y_configopt "CONFIG_DEVMEM"
			ot-kernel_y_configopt "CONFIG_STRICT_DEVMEM"
			ot-kernel_unset_configopt "CONFIG_IO_STRICT_DEVMEM"
		else
			ot-kernel_unset_configopt "CONFIG_DEVMEM"
			ot-kernel_unset_configopt "CONFIG_STRICT_DEVMEM"
			ot-kernel_unset_configopt "CONFIG_IO_STRICT_DEVMEM"
		fi
		if (( ${_OT_KERNEL_DEV_KMEM} == 1 )) && [[  "${arch}" != "arm64" ]] && ver_test "${KV_MAJOR_MINOR}" "-lt" "4.13" ; then
			ot-kernel_y_configopt "CONFIG_DEVKMEM"
		else
			ot-kernel_unset_configopt "CONFIG_DEVKMEM"
		fi
		if (( ${_OT_KERNEL_PROC_KCORE} == 1 )) ; then
			# The default is unset.
			ot-kernel_y_configopt "CONFIG_MMU"
			ot-kernel_y_configopt "CONFIG_PROC_FS"
			ot-kernel_y_configopt "CONFIG_PROC_KCORE"
		else
			ot-kernel_unset_configopt "CONFIG_PROC_KCORE"
		fi
	fi
}

# @FUNCTION: ot-kernel_set_tbm
# @DESCRIPTION:
# Disables TBM settings to maximize uptime or availability.
ot-kernel_set_tbm() {
	local is_intel_cpu=0
	if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
		is_intel_cpu=1
	fi

	[[ "${arch}" =~ ("x86"|"x86_64") ]] || is_intel_cpu=0

	[[ -z "${TBM}" ]] && TBM="0"

	if (( ${is_intel_cpu} == 1 )) ; then
		ot-kernel_y_configopt "CONFIG_CPU_SUP_INTEL"
	fi

	if [[ "${TBM}" == "3" ]] && (( ${is_intel_cpu} == 1 )) ; then
		ot-kernel_y_configopt "CONFIG_CPU_FREQ"
		ot-kernel_y_configopt "CONFIG_X86_INTEL_PSTATE"

		ot-kernel_y_configopt "CONFIG_X86_PLATFORM_DEVICES"
		ot-kernel_y_configopt "CONFIG_SCHED_MC"
		ot-kernel_y_configopt "CONFIG_SCHED_MC_PRIO"
		ot-kernel_y_configopt "CONFIG_INTEL_TURBO_MAX_3"
	elif [[ "${TBM}" == "2" ]] && (( ${is_intel_cpu} == 1 )) ; then
		ot-kernel_y_configopt "CONFIG_CPU_FREQ"
		ot-kernel_y_configopt "CONFIG_X86_INTEL_PSTATE"
		ot-kernel_unset_configopt "CONFIG_INTEL_TURBO_MAX_3"
	else
		ot-kernel_unset_configopt "CONFIG_X86_INTEL_PSTATE"
		ot-kernel_unset_configopt "CONFIG_INTEL_TURBO_MAX_3"
	fi

	if [[ \
		   "${OT_KERNEL_MAX_UPTIME}" == "1" \
		|| "${_OT_KERNEL_FORCE_STABILITY}" == "1" \
		|| "${TBM}" == "0" \
	]] ; then
		if grep -q -e "^X86_INTEL_PSTATE=y" "${BUILD_DIR}/.config" ; then
			ot-kernel_unset_pat_kconfig_kernel_cmdline "intel_pstate=no_turbo"
			ot-kernel_set_kconfig_kernel_cmdline "intel_pstate=no_turbo"
		else
			ot-kernel_unset_pat_kconfig_kernel_cmdline "intel_pstate=no_turbo"
		fi
	else
		ot-kernel_unset_pat_kconfig_kernel_cmdline "intel_pstate=no_turbo"
	fi
}

# @FUNCTION: ot-kernel_set_security_critical
# @DESCRIPTION:
# Use the kernel for secure critical mode
ot-kernel_set_security_critical() {
	local mte=0

	if ot-kernel_use "cpu_flags_arm_mte" ; then
		mte=1
	fi

	# TODO: patch kernel for custom panic for <sanitizer>.fault=panic for KCSAN, UBSAN, KMSAN, KFENCE.

	if [[ -z "${OT_KERNEL_SECURITY_CRITICAL_TYPES}" ]] ; then
ewarn
ewarn "The OT_KERNEL_SECURITY_CRITICAL_TYPES default behavior has changed."
ewarn "It should be explicitly set for security-critical configs."
ewarn "See metadata.xml for details."
ewarn
	fi
einfo "OT_KERNEL_SECURITY_CRITICAL:  ${OT_KERNEL_SECURITY_CRITICAL}"
einfo "OT_KERNEL_SECURITY_CRITICAL_TYPES:  ${OT_KERNEL_SECURITY_CRITICAL_TYPES}"

	local security_critical=${OT_KERNEL_SECURITY_CRITICAL:-0}
	local types=${OT_KERNEL_SECURITY_CRITICAL_TYPES:-" "} # Equivalent as upstream default, all sanitiziers are off
	local kfence_sample_interval=${KFENCE_SAMPLE_INTERVAL-10}
	local kasan_sample_interval=${KASAN_SAMPLE_INTERVAL-1}
	if \
		[[ \
			"${work_profile}" == "custom" \
				|| \
			"${work_profile}" == "manual" \
		]] \
	; then
		:
	elif \
		[[ "${security_critical}" == "1" ]] \
			|| \
		[[ "${work_profile}" == "dss" ]] \
	; then
		local asan=0
		local enabled=0

		ot-kernel_unset_configopt "CONFIG_KASAN_HW_TAGS"
		ot-kernel_unset_configopt "CONFIG_KASAN_SW_TAGS"
		ot-kernel_unset_configopt "CONFIG_KASAN_GENERIC"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "cfi.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kasan.fault=(panic|panic_on_write|report)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kcfi.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kcsan.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kfence.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kmsan.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "panic_on_warn=[01]"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "scs.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "ubsan.fault=panic"
		if \
			[[ "${types}" =~ "kasan" ]] \
						&& \
			( \
				[[ \
					"${arch}" == "arm" \
						|| \
					"${arch}" == "arm64" \
						|| \
					"${arch}" == "loongarch" \
						|| \
					"${arch}" == "powerpc" \
						|| \
					"${arch}" == "s390" \
						|| \
					"${arch}" == "x86_64" \
				]] \
						|| \
				( [[ "${arch}" == "riscv" ]] && grep -q -e "^CONFIG_64BIT=y" "${BUILD_DIR}/.config" ) \
						|| \
				( [[ "${arch}" == "x86" ]] && grep -q -e "^CONFIG_X86_64=y" "${BUILD_DIR}/.config" ) \
			) \
						&& \
			ver_test "${KV_MAJOR_MINOR}" "-eq" "4.0" \
		; then
			asan=1
			ot-kernel_y_configopt "CONFIG_KASAN"

			if \
				[[ \
					"${arch}" == "arm64" \
						&& \
					"${mte}" == "1" \
				]] \
						&& \
				ver_test "${KV_MAJOR_MINOR}" "-ge" "5.11" \
			; then
	# 1.05x - 1.25 performance impact, best for production
				ot-kernel_y_configopt "CONFIG_KASAN_HW_TAGS"
				ot-kernel_unset_pat_kconfig_kernel_cmdline "kasan.page_alloc.sample=[0-9]+"
				if [[ "${work_profile}" == "dss" ]] ; then
					ot-kernel_set_kconfig_kernel_cmdline "kasan.page_alloc.sample=1"
				else
					ot-kernel_set_kconfig_kernel_cmdline "kasan.page_alloc.sample=${kasan_sample_interval}"
				fi
			elif \
				[[ \
					"${arch}" == "arm64" \
						&& \
					"${mte}" == "1" \
				]] \
						&& \
				ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" \
			; then
	# 1.2x - 2.0 performance impact, borderline production
				ot-kernel_y_configopt "CONFIG_KASAN_SW_TAGS"
				if [[ "${work_profile}" == "dss" ]] ; then
					ot-kernel_set_kconfig_kernel_cmdline "kasan.page_alloc.sample=1"
				else
					ot-kernel_set_kconfig_kernel_cmdline "kasan.page_alloc.sample=${kasan_sample_interval}"
				fi
			elif ver_test "${KV_MAJOR_MINOR}" "-ge" "5.0" ; then
	# 1.4x - 4.0x performance impact, slow for production
				ot-kernel_y_configopt "CONFIG_KASAN_GENERIC"
			fi
			ot-kernel_unset_pat_kconfig_kernel_cmdline "kasan=(on|off)"
			ot-kernel_set_kconfig_kernel_cmdline "kasan=on"
			if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.15" ; then
				ot-kernel_unset_pat_kconfig_kernel_cmdline "kasan.fault=(panic|panic_on_write|report)"
			else
				ot-kernel_set_kconfig_kernel_cmdline "kasan.fault=panic"
			fi
			enabled=1
		else
			ot-kernel_unset_configopt "CONFIG_KASAN"
			ot-kernel_unset_pat_kconfig_kernel_cmdline "kasan=(on|off)"
			ot-kernel_unset_pat_kconfig_kernel_cmdline "kasan.fault=(panic|panic_on_write|report)"
		fi

		if \
			[[ "${types}" =~ "kcsan" ]] \
					&& \
			[[ \
				"${arch}" == "arm64" \
					|| \
				"${arch}" == "loongarch" \
					|| \
				"${arch}" == "mips" \
					|| \
				"${arch}" == "riscv" \
					|| \
				"${arch}" == "powerpc" \
					|| \
				"${arch}" == "s390" \
					|| \
				"${arch}" == "x86" \
					|| \
				"${arch}" == "x86_64" \
			]] \
					&& \
			ver_test "${KV_MAJOR_MINOR}" "-ge" "5.8" \
		; then
			ot-kernel_y_configopt "CONFIG_KCSAN"
			ot-kernel_set_kconfig_kernel_cmdline "kcsan.fault=panic"
			enabled=1
		else
			ot-kernel_unset_configopt "CONFIG_KCSAN"
		fi

		if [[ "${types}" =~ (^|" ")"cfi"($|" ") ]] && tc-is-gcc ; then
ewarn "OT_KERNEL_SECURITY_CRITICAL_TYPES=cfi is not supported with GCC."
ewarn "Switch to Clang to use CFI."
ewarn "Disabling CFI will increase changes of trusted code hijack or code execution attacks with an estimated critical severity."
		fi

		if \
			_has_security_critical_type "cfi" \
					&& \
			[[ \
				"${arch}" == "x86_64" \
			]] \
					&& \
			ver_test "${KV_MAJOR_MINOR}" "-eq" "5.15" \
					&& \
			tc-is-clang \
		; then
			if in_iuse "cfi" && use cfi ; then
				:
			else
eerror "Enable USE=cfi to enable Clang CFI support or remove cfi from OT_KERNEL_SECURITY_CRITICAL_TYPES."
				die
			fi
			ot-kernel_set_kconfig_cfi 1					# Uses llvm_slot
			ot-kernel_set_kconfig_kernel_cmdline "cfi.fault=panic"
			enabled=1
		else
			ot-kernel_set_kconfig_cfi 0
		fi

		if [[ "${types}" =~ (^|" ")"kcfi"($|" ") ]] && tc-is-gcc ; then
ewarn "OT_KERNEL_SECURITY_CRITICAL_TYPES=kcfi is not supported with GCC."
ewarn "Switch to Clang to use CFI."
ewarn "Disabling KCFI will increase changes of trusted code hijack or code execution attacks with an estimated critical severity."
		fi

		if \
			[[ "${types}" =~ "kcfi" ]] \
					&& \
			[[ \
				"${arch}" == "arm" \
					|| \
				"${arch}" == "arm64" \
					|| \
				"${arch}" == "riscv" \
					|| \
				"${arch}" == "x86" \
					|| \
				"${arch}" == "x86_64" \
			]] \
					&& \
			ver_test "${KV_MAJOR_MINOR}" "-ge" "6.1" \
					&& \
			tc-is-clang \
		; then
			if in_iuse "kcfi" && use kcfi ; then
				:
			else
eerror "Enable USE=kcfi to enable KCFI support or remove kcfi from OT_KERNEL_SECURITY_CRITICAL_TYPES."
				die
			fi
			ot-kernel_set_kconfig_kcfi 1					# Uses llvm_slot
			ot-kernel_set_kconfig_kernel_cmdline "kcfi.fault=panic"
			enabled=1
		else
			ot-kernel_set_kconfig_kcfi 0
		fi

		if \
			[[ "${types}" =~ "scs" ]] \
					&& \
			[[ \
				"${arch}" == "arm64" \
					|| \
				"${arch}" == "riscv" \
			]] \
					&& \
			ver_test "${KV_MAJOR_MINOR}" "-ge" "5.8" \
		; then
			if in_iuse "shadowcallstack" && use shadowcallstack ; then
				:
			else
eerror "Enable USE=shadowcallstack to enable ShadowCallStack support or remove scs from OT_KERNEL_SECURITY_CRITICAL_TYPES."
				die
			fi
			ot-kernel_set_kconfig_scs 1					# Uses llvm_slot
			ot-kernel_set_kconfig_kernel_cmdline "scs.fault=panic"
			enabled=1
		else
			ot-kernel_set_kconfig_scs 0					# Uses llvm_slot
		fi

		if \
			[[ "${types}" =~ "kfence" ]] \
					&& \
			[[ \
				"${arch}" == "arm" \
					|| \
				"${arch}" == "arm64" \
					|| \
				"${arch}" == "loongarch" \
					|| \
				"${arch}" == "riscv" \
					|| \
				"${arch}" == "parisc" \
					|| \
				"${arch}" == "parisc64" \
					|| \
				"${arch}" == "s390" \
					|| \
				"${arch}" == "x86" \
					|| \
				"${arch}" == "x86_64" \
			]] \
					&& \
			ver_test "${KV_MAJOR_MINOR}" "-ge" "5.12" \
		; then
			asan=1
			ot-kernel_y_configopt "CONFIG_KFENCE"
			if [[ "${work_profile}" == "dss" ]] ; then
				if (( ${kfence_sample_interval} > 10 )) ; then
					ot-kernel_set_configopt "CONFIG_KFENCE_SAMPLE_INTERVAL" "10"
				elif (( ${kfence_sample_interval} == 0 )) ; then
					ot-kernel_set_configopt "CONFIG_KFENCE_SAMPLE_INTERVAL" "1"
				else
					ot-kernel_set_configopt "CONFIG_KFENCE_SAMPLE_INTERVAL" "${kfence_sample_interval}"
				fi
			else
				ot-kernel_set_configopt "CONFIG_KFENCE_SAMPLE_INTERVAL" "${kfence_sample_interval}"
			fi
			ot-kernel_set_kconfig_kernel_cmdline "kfence.fault=panic"
			enabled=1
		else
			ot-kernel_unset_configopt "CONFIG_KFENCE"
		fi

		if \
			[[ "${types}" =~ "kmsan" ]] \
					&& \
			[[ \
				"${arch}" == "s390" \
					|| \
				"${arch}" == "x86" \
					|| \
				"${arch}" == "x86_64" \
			]] \
					&& \
			ver_test "${KV_MAJOR_MINOR}" "-ge" "6.1" \
		; then
			ot-kernel_y_configopt "CONFIG_KMSAN"
			ot-kernel_set_kconfig_kernel_cmdline "kmsan.fault=panic"
			enabled=1
		else
			ot-kernel_unset_configopt "CONFIG_KMSAN"
		fi

		if \
			[[ "${types}" =~ "ubsan" ]] \
					&& \
			[[ \
				"${arch}" == "arm" \
					|| \
				"${arch}" == "arm64" \
					|| \
				"${arch}" == "mips" \
					|| \
				"${arch}" == "riscv" \
					|| \
				"${arch}" == "parisc" \
					|| \
				"${arch}" == "parisc64" \
					|| \
				"${arch}" == "powerpc" \
					|| \
				"${arch}" == "s390" \
					|| \
				"${arch}" == "x86" \
					|| \
				"${arch}" == "x86_64" \
			]] \
					&& \
			ver_test "${KV_MAJOR_MINOR}" "-ge" "4.5" \
		; then
			ot-kernel_y_configopt "CONFIG_UBSAN"
			ot-kernel_y_configopt "CONFIG_UBSAN_ALIGNMENT"
			if ver_test "${KV_MAJOR_MINOR}" "-ge" "4.5" && ver_test "${KV_MAJOR_MINOR}" "-le" "5.4" ; then
				ot-kernel_y_configopt "CONFIG_UBSAN_SANITIZE_ALL"
			fi
			if ver_test "${KV_MAJOR_MINOR}" "-ge" "4.9" && ver_test "${KV_MAJOR_MINOR}" "-le" "4.17" ; then
				ot-kernel_y_configopt "CONFIG_UBSAN_NULL"
			fi
			if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.7" ; then
				ot-kernel_y_configopt "CONFIG_UBSAN_TRAP"
			fi
			if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.10" ; then
				ot-kernel_y_configopt "CONFIG_UBSAN_BOUNDS"
			fi
			if ver_test "${KV_MAJOR_MINOR}" "-ge" "5.11" ; then
				ot-kernel_y_configopt "CONFIG_UBSAN_DIV_ZERO"
				ot-kernel_y_configopt "CONFIG_UBSAN_SHIFT"
			fi
			ot-kernel_set_kconfig_kernel_cmdline "ubsan=on"
			ot-kernel_set_kconfig_kernel_cmdline "ubsan.fault=panic"
			enabled=1
		else
			ot-kernel_unset_configopt "CONFIG_UBSAN"
			ot-kernel_unset_configopt "CONFIG_UBSAN_ALIGNMENT"
			ot-kernel_unset_configopt "CONFIG_UBSAN_BOUNDS"
			ot-kernel_unset_configopt "CONFIG_UBSAN_DIV_ZERO"
			ot-kernel_unset_configopt "CONFIG_UBSAN_SANITIZE_ALL"
			ot-kernel_unset_configopt "CONFIG_UBSAN_SHIFT"
			ot-kernel_unset_configopt "CONFIG_UBSAN_TRAP"
			ot-kernel_unset_pat_kconfig_kernel_cmdline "ubsan=(on|off)"
		fi

	# It is still possible to have compilation units where
	# SSP-basic/SSP-strong is applied but ASan disabled when both are
	# enabled.  This is why deduping the ASan's SSP overlap should be
	# avoided.
		if (( ${enabled} == 1 )) ; then
einfo "Enabled security critical settings"
einfo "Sanitizers:  ${types}"
		else
einfo "Disabled security critical settings"
		fi
	else
einfo "Disabled security critical settings"
		ot-kernel_unset_configopt "CONFIG_KASAN"
		ot-kernel_unset_configopt "CONFIG_KASAN_HW_TAGS"
		ot-kernel_unset_configopt "CONFIG_KASAN_SW_TAGS"
		ot-kernel_unset_configopt "CONFIG_KASAN_GENERIC"

		ot-kernel_unset_configopt "CONFIG_KCSAN"

		ot-kernel_unset_configopt "CONFIG_KFENCE"

		ot-kernel_unset_configopt "CONFIG_KMSAN"

		ot-kernel_unset_configopt "CONFIG_UBSAN"
		ot-kernel_unset_configopt "CONFIG_UBSAN_ALIGNMENT"
		ot-kernel_unset_configopt "CONFIG_UBSAN_BOUNDS"
		ot-kernel_unset_configopt "CONFIG_UBSAN_DIV_ZERO"
		ot-kernel_unset_configopt "CONFIG_UBSAN_SANITIZE_ALL"
		ot-kernel_unset_configopt "CONFIG_UBSAN_SHIFT"
		ot-kernel_unset_configopt "CONFIG_UBSAN_TRAP"

		ot-kernel_set_kconfig_cfi 0
		ot-kernel_set_kconfig_kcfi 0
		ot-kernel_set_kconfig_scs 0

		ot-kernel_unset_pat_kconfig_kernel_cmdline "cfi.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kasan.fault=(panic|panic_on_write|report)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kasan.page_alloc.sample=[0-9]+"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kasan=(on|off)"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kcfi.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kcsan.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kfence.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "kmsan.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "panic_on_warn=[01]"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "scs.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "ubsan.fault=panic"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "ubsan=(on|off)"
	fi
}

# @FUNCTION: ot-kernel_fix_external_modules
# @DESCRIPTION:
# Remove symbol trimming for closed source drivers
ot-kernel_fix_external_modules() {
	if [[ "${_OT_KERNEL_FORCE_EXTERNAL_MODULES}" == "1" ]] ; then
		ot-kernel_y_configopt "CONFIG_MODULES"
		ot-kernel_unset_configopt "CONFIG_TRIM_UNUSED_KSYMS"
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_vm_host_gpu_passthrough
# @DESCRIPTION:
ot-kernel_set_kconfig_vm_host_gpu_passthrough() {
	# For GPU passthrough, the host DRM and framebuffer drivers are removed, and
	# the guest virtual machine can use the amdgpu or nvidia-drm (closed source) driver.
	if [[ \
		   "${work_profile}" == "vm-host-gaming-gpu-passthrough" \
		|| "${work_profile}" == "vm-host-desktop-gpu-passthrough" \
	]] ; then
	# GPU passthrough needs IOMMU which was released circa 2013 in consumer grade GPUs

	# Disable all DRM and graphical framebuffer for GPU passthrough
		ot-kernel_unset_configopt "CONFIG_DRM_AMDGPU" # Yes for GPU passthrough
		ot-kernel_unset_configopt "CONFIG_DRM_I915" # Intel HD Graphics (>= Haswell Gen7.5) - Yes for GPU passthrough
		ot-kernel_unset_configopt "CONFIG_DRM_MGAG200"
		ot-kernel_unset_configopt "CONFIG_DRM_NOUVEAU"
		ot-kernel_unset_configopt "CONFIG_DRM_RADEON" # Yes >= GCN 2 for GPU passthrough
		ot-kernel_unset_configopt "CONFIG_DRM_SIMPLEDRM"
		ot-kernel_unset_configopt "CONFIG_DRM_XE"
		ot-kernel_unset_configopt "CONFIG_FB_ATY"
		ot-kernel_unset_configopt "CONFIG_FB_ATY128"
		ot-kernel_unset_configopt "CONFIG_FB_EFI"
		ot-kernel_unset_configopt "CONFIG_FB_I740"
		ot-kernel_unset_configopt "CONFIG_FB_MATROX"
		ot-kernel_unset_configopt "CONFIG_FB_NVIDIA" # Yes for Maxwell >= Sep 2014 for GPU passthrough
		ot-kernel_unset_configopt "CONFIG_FB_RADEON"
		ot-kernel_unset_configopt "CONFIG_FB_RIVA"
		ot-kernel_unset_configopt "CONFIG_FB_SIMPLE"
		ot-kernel_unset_configopt "CONFIG_FB_UVESA"
		ot-kernel_unset_configopt "CONFIG_FB_VESA"
		ot-kernel_unset_configopt "CONFIG_FB_VGA16"

	# Removed to prevent nvidia-drm being used
	# It cannot be used in both host hypervisor and guest virtual machine.
	# The options are only allowed in non-vm setups.
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nvidia-drm.fbdev=[01]"
		ot-kernel_unset_pat_kconfig_kernel_cmdline "nvidia-drm.modeset=[01]"

	# Needs to be disabled on both guest virtual machine and host hypervisor.
		ot-kernel_unset_configopt "CONFIG_DRM_FBDEV_EMULATION"

	# Removed to prevent fallback to legacy driver
		ot-kernel_unset_configopt "CONFIG_VGA_CONSOLE"

	# Allow only text based TTY driver for host
		ot-kernel_y_configopt "CONFIG_EXPERT"
		ot-kernel_y_configopt "CONFIG_FB_CORE"
		ot-kernel_y_configopt "CONFIG_FRAMEBUFFER_CONSOLE" # Graphics support >  Console display driver support > Framebuffer Console support
		ot-kernel_y_configopt "CONFIG_TTY" # Character devices > Enable TTY
		ot-kernel_y_configopt "CONFIG_VT"

		if [[ $(ot-kernel_get_cpu_vendor) =~ "intel" ]] ; then
			ot-kernel_unset_configopt "CONFIG_INTEL_IOMMU"
			ot-kernel_set_kconfig_kernel_cmdline "intel_iommu=on"
		fi
		if [[ $(ot-kernel_get_cpu_vendor) =~ "amd" ]] ; then
			ot-kernel_unset_configopt "CONFIG_AMD_IOMMU"
			ot-kernel_set_kconfig_kernel_cmdline "amd_iommu=on"
		fi
		ot-kernel_set_kconfig_kernel_cmdline "iommu=pt"
		if [[ "${VM_HOST_PCIE_ACS_OVERRRIDE}" == "1" ]] ; then
	# Fix GPU passthrough for problematic chipsets
			ot-kernel_set_kconfig_kernel_cmdline "pcie_acs_override=downstream,multifunction"
		fi

		if has_version "app-emulation/qemu" || has_version "app-emulation/xen" ; then
			ot-kernel_y_configopt "CONFIG_VFIO_PCI"
		fi
ewarn "KMS and framebuffers will be disabled for GPU passthrough on host.  Assuming X drivers used instead."
	fi
	if [[ "${work_profile}" =~ "vm-guest" ]] ; then
		ot-kernel_unset_pat_kconfig_kernel_cmdline "iommu=pt"
	fi
}

# @FUNCTION: ot-kernel_add_disable_debug_excludes
# @DESCRIPTION:
# Add exclusions for proper functioning of integrity critical or logging.
# It is to prevent disablement of hard requirements for particular USE cases.
#
# Exclusion list:
#
# Logging for DSS	- hard requirement
# PGO			- hard requirement before final phase
# Sanitizers		- hard requirement when security is integrity-critical or in enforce mode
# SCX support		- maximized benefit
#
ot-kernel_add_disable_debug_excludes() {
	local L=()

	#
	# Hard required debug symbols enabled after clean slate:
	#
	# _ot-kernel_disable_clang_pgi
	# ot-kernel_set_security_critical
	# ot-kernel_set_scx
	# ot-kernel_set_rust
	#

	if [[ "${work_profile}" == "dss" ]] ; then
	# All logging should be excluded from disablement.
	# Logging is enabled in pkgflags on a per-package basis.
		L+=(
			"LOG"
			"PRINT"
			"VERBOSE"
		)
	fi

	export DISABLE_DEBUG_EXCLUDES+=" ${L[@]}"
	einfo "DISABLE_DEBUG_EXCLUDES:  ${DISABLE_DEBUG_EXCLUDES}"
}

# @FUNCTION: ot-kernel_disable_affected_modules
# @DESCRIPTION:
# Mitigates 0-day by disabling affected modules, but only if the vulnerability is non-essential.
# The proposed mitigation for both Copy Fail and Dirty Frag was to disable affected modules.
ot-kernel_disable_affected_modules() {
	:
}

# @FUNCTION: ot-kernel_verify_mitigation_early
# @DESCRIPTION:
# Verify applied mitigation early
ot-kernel_verify_mitigation_early() {
	:
}

# @FUNCTION: ot-kernel_verify_mitigation_late
# @DESCRIPTION:
# Verify applied mitigation late
ot-kernel_verify_mitigation_late() {
	:
}

# @FUNCTION: ot-kernel_set_globals_pre
# @DESCRIPTION:
# Set/unset additional post global per profile.
# The event before make olddefconfig before resolving driver/option dependencies.
ot-kernel_set_globals_pre() {
	:
}

# @FUNCTION: ot-kernel_set_globals_post
# @DESCRIPTION:
# Set/unset additional post global per profile.
# The event after make olddefconfig after resolving driver/option dependencies.
ot-kernel_set_globals_post() {
	if grep -q -E -e "^CONFIG_MT76_CORE=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_MT76_CORE=1
	fi
	if grep -q -E -e "^CONFIG_RTW88_CORE=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_RTW88_CORE=1
	fi
	if grep -q -E -e "^CONFIG_RTW89_CORE=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_RTW89_CORE=1
	fi

	if grep -q -E -e "^CONFIG_RTL8188EE=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_RTL8188EE=1
	fi
	if grep -q -E -e "^CONFIG_RTL8192CE=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_RTL8192CE=1
	fi
	if grep -q -E -e "^CONFIG_RTL8192DE=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_RTL8192DE=1
	fi
	if grep -q -E -e "^CONFIG_RTL8192EE=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_RTL8192EE=1
	fi
	if grep -q -E -e "^CONFIG_RTL8192SE=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_RTL8192SE=1
	fi
	if grep -q -E -e "^CONFIG_RTL8723AE=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_RTL8723AE=1
	fi
	if grep -q -E -e "^CONFIG_RTL8723BE=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_RTL8723BE=1
	fi
	if grep -q -E -e "^CONFIG_RTL8821AE=(y|m)" "${path_config}" ; then
		export _OT_KERNEL_RTL8821AE=1
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_localversion
# @DESCRIPTION:
# Sets the LOCALVERSION reproducible builds and to fix `uname -r` and module
# search path for `modprobe <module-name>`.  For uname -r,
# 7.2.9999-builder-x86_64 is abstractly
# `<CANONICAL_KERNEL_VERSION><EXTRAVERSION><LOCALVERSION>`, where
# `CANONICAL_KERNEL_VERSION=<VERSION>.<PATCHLEVEL>.<SUBLEVEL>`,
# `EXTRAVERSION="-${OT_KERNEL_EXTRAVERSION}"`, and
# `LOCALVERSION="-${OT_KERNEL_ARCH}"`.
ot-kernel_set_kconfig_localversion() {
	ot-kernel_set_configopt "CONFIG_LOCALVERSION" "\"-${arch}\""
	ot-kernel_unset_configopt "CONFIG_LOCALVERSION_AUTO"
}

# @FUNCTION: ot-kernel_src_copy_savedconfig
# @DESCRIPTION:
# Copies ${OT_KERNEL_CONFIG} to ${BUILD_DIR}/.config
ot-kernel_src_copy_savedconfig() {
	[[ -z "${BUILD_DIR}" ]] && die "QA:  BUILD_DIR needs to be set before calling ot-kernel_src_copy_savedconfig"
	local path_config="${BUILD_DIR}/.config"
	local config="${OT_KERNEL_CONFIG}"

	cd "${BUILD_DIR}" || die

	if [[ -e "${config}" ]] ; then
einfo "Copying the savedconfig:  ${config} -> ${path_config}"
		cat "${config}" > "${path_config}" || die
einfo "Updating kernel config option dependencies"
		edo make olddefconfig "${args[@]}"
	fi

	# Do not combine the above and below ifs into one if-elif chain.
	# If the above ${BUILD_DIR}/.config didn't happen...
	if [[ ! -e "${path_config}" ]] ; then
ewarn "The kernel .config is missing"
ewarn "Generating a new default config:  ${path_config}"
		edo make defconfig "${args[@]}"
	fi
}

# @FUNCTION: ot-kernel_set_red_team
# @DESCRIPTION:
# Tunes the kernel for red team typical use cases.
ot-kernel_set_red_team() {
	if [[ "${hardening_level}" =~ "red-team" ]] ; then
		_OT_KERNEL_RED_TEAM_WARN_DANGER=1
	fi
	if [[ "${hardening_level}" =~ "red-team-devlab" ]] ; then
		if [[ "${work_profile}" == "red-team-devlab-baremetal-hypervisor" ]] ; then
	# Support disposable virtual target machines
			ot-kernel_y_configopt "CONFIG_KVM"
		fi

	# Support wireless/radio analysis
		ot-kernel_y_configopt "CONFIG_NET_3G"
		ot-kernel_y_configopt "CONFIG_HAMRADIO"

	# Enable debug
		ot-kernel_y_configopt "CONFIG_DEBUG_INFO"

	# Full debug
		ot-kernel_unset_configopt "CONFIG_DEBUG_INFO_REDUCED"

	# Stack tracing
		ot-kernel_y_configopt "CONFIG_FRAME_POINTER"

	# Support GDB
		ot-kernel_y_configopt "CONFIG_GDB_SCRIPTS"
	fi
	if [[ "${hardening_level}" == "red-team-prey" ]] ; then
	# Disable debug
		ot-kernel_unset_configopt "CONFIG_DEBUG_INFO"
		ot-kernel_unset_configopt "CONFIG_FRAME_POINTER"
		ot-kernel_unset_configopt "CONFIG_GDB_SCRIPTS"
	fi
	if [[ "${hardening_level}" =~ ("red-team-devlab"|"red-team-prey") ]] ; then
	# Disable auditing
		ot-kernel_y_configopt "CONFIG_AUDITSYSCALL"

	# Support packet injection
		ot-kernel_y_configopt "CONFIG_MAC80211"
		ot-kernel_y_configopt "CONFIG_CFG80211"

	# Support packet manipulation
		ot-kernel_y_configopt "CONFIG_NET_DIVERT"
		ot-kernel_y_configopt "CONFIG_NET_CLS_ACT"

	# Support raw networking
		ot-kernel_y_configopt "CONFIG_NET_PACKET" # Create raw sockets
		ot-kernel_y_configopt "CONFIG_NET_CLS_ACT" # Support advanced routing

	# Support custom packets
		ot-kernel_y_configopt "CONFIG_NETFILTER_XT_TARGET_NOTRACK"
		ot-kernel_y_configopt "CONFIG_IP_NF_RAW"

	# Support custom out-of-tree drivers
		ot-kernel_y_configopt "CONFIG_MODULES"

	# Support payload evasion or evasion from unconditional blue team tools
		ot-kernel_y_configopt "CONFIG_NAMESPACES"

	# Performance tuning for cracking
		ot-kernel_set_kconfig_kernel_cmdline "audit=0"
		ot-kernel_set_kconfig_kernel_cmdline "mitigations=off"

	# Increase stealth to avoid exposing payloads
		ot-kernel_unset_configopt "CONFIG_KALLSYMS"
	fi
	if [[ "${hardening_level}" =~ ("red-team-devlab-vm") ]] ; then
	# See ot-kernel_postinst_red_team_optimizations()
		_OT_KERNEL_GENERATE_RED_TEAM_SYSCTL_CONFIG=1
	fi
	if [[ "${hardening_level}" =~ ("red-team-devlab-baremetal"|"red-team-prey") ]] ; then
	# See ot-kernel_postinst_red_team_optimizations()
		_OT_KERNEL_GENERATE_RED_TEAM_SYSCTL_CONFIG=1
	fi
}

# @FUNCTION: ot-kernel_check_dm_crypt
# @DESCRIPTION:
# Prevent boot failure check
ot-kernel_check_dm_crypt() {
	local orig="${BUILD_DIR}/.config"
	[[ -z "${orig}" ]] && die "QA:  Assign orig before CONFIG_DM_CRYPT=m check."
	if grep -q -e "^CONFIG_DM_CRYPT=m" "${orig}" ; then
einfo "DEBUG:  Still detected CONFIG_DM_CRYPT=m"
		die
	fi
	if grep -q -e "^CONFIG_ENCRYPTED_KEYS=m" "${orig}" ; then
einfo "DEBUG:  Still detected CONFIG_ENCRYPTED_KEYS=m"
		die
	fi
}

# @FUNCTION: ot-kernel_set_kconfig_recon_mitigation
# @DESCRIPTION:
# Reconnaissance mitigation
ot-kernel_set_kconfig_recon_mitigation() {
	if [[ \
		   "${work_profile}" == "red-team-devlab-baremetal-mem" \
		|| "${work_profile}" == "red-team-devlab-baremetal-cpu" \
		|| "${work_profile}" == "red-team-devlab-baremetal-vm" \
		|| "${work_profile}" == "red-team-prey" \
	]] ; then
einfo "Allowing dmesg reconaissance with non-root user, for ${work_profile} work profile."
		ot-kernel_n_configopt "CONFIG_SECURITY_DMESG_RESTRICT"
	elif in_iuse "debug" && ot-kernel_use "debug" ; then
ewarn "Allowing dmesg reconaissance with non-root user, when OT_KERNEL_USE contains debug."
		ot-kernel_n_configopt "CONFIG_SECURITY_DMESG_RESTRICT"
	else
	# Force dmesg from non-root because the default settings don't disable it.
einfo "Disallowing dmesg reconaissance with non-root user."
		ot-kernel_y_configopt "CONFIG_SECURITY_DMESG_RESTRICT"
	fi
}

# @FUNCTION: ot-kernel_src_configure_assisted
# @DESCRIPTION:
# More assisted configuration
ot-kernel_src_configure_assisted() {
einfo "Using assisted config mode"
	local path_config="${BUILD_DIR}/.config"

	local is_default_config=0
	if [[ ! -e "${path_config}" ]] ; then
		is_default_config=1
		[[ -z "${boot_decomp}" ]] && boot_decomp="default"	# Reason why is for compatibility issues.
	else
		[[ -z "${boot_decomp}" ]] && boot_decomp="manual"	# Assumes it was tested and working.
	fi

einfo "Changing config options for -${extraversion}"
	[[ -e "${path_config}" ]] || die ".config is missing"

	local vendor=$(ot-kernel_get_cpu_vendor)
	local cpu_model=$(ot-kernel_get_cpu_model_from_flags)
# It could be wrong when CBUILD != CHOST/CTARGET.
einfo
einfo "CPU vendor:  ${vendor}"
einfo "CPU model:  ${cpu_model}"
einfo
einfo "If CPU vendor is wrong, please manually change CPU_VENDOR environment variable."
einfo "If CPU model is wrong, please change -march=, -mtune=, -mcpu= values in CFLAGS or add them to the CPU_MODEL environment variable."
einfo
einfo "These should be exact for proper autodetection."
einfo "For more info, see metadata.xml or \`epkginfo -x ${PN}::oiledmachine-overlay\`."
einfo


	local hardening_level="${OT_KERNEL_HARDENING_LEVEL:-manual}"

	# Place before ot-kernel_set_kconfig_work_profile \
	# Place before ot-kernel_set_kconfig_oflag \
	# Place before ot-kernel_set_tbm \
	_OT_KERNEL_FORCE_STABILITY=0

	# Place before ot-kernel_set_kconfig_work_profile, \
	#	ot-kernel_set_kconfig_swap, \
	#	ot-kernel_set_kconfig_uksm, \
	#	ot-kernel_set_kconfig_zswap, \
	#	ot-kernel_optimize_realtime \
	_OT_KERNEL_FORCE_SWAP_OFF=0

	# Place before ot-kernel_set_kconfig_work_profile
	local work_profile="${OT_KERNEL_WORK_PROFILE:-manual}"

	ot-kernel_verify_mitigation_early

	local gcc_slot=$(get_gcc_slot)
	gcc_slot="${gcc_slot%_*}"
	local llvm_slot=$(get_llvm_slot)
	ot-kernel_set_kconfig_compiler_toolchain # Inits llvm_slot, gcc_slot
	ot-kernel_menuconfig "pre"					# Uses llvm_slot

	ot-kernel_set_kconfig_localversion
	ot-kernel_set_kconfig_march
	ot-kernel_set_kconfig_lto					# Uses llvm_slot
	ot-kernel_set_kconfig_abis
	#ot-kernel_set_kconfig_mem

	ot-kernel_set_kconfig_init_systems
	ot-kernel_set_kconfig_boot_args
	ot-kernel_set_kconfig_cpu_system
	ot-kernel_set_kconfig_page_size
	ot-kernel_set_kconfig_auto_set_slab_allocator
	ot-kernel_set_kconfig_cpu_scheduler
	ot-kernel_set_kconfig_multigen_lru
	ot-kernel_set_kconfig_compressors

	# Place before ot-kernel_set_kconfig_work_profile and ot-kernel_set_kconfig_set_net_qos_schedulers \
	ot-kernel_set_kconfig_set_tcp_congestion_controls

	ot-kernel_set_kconfig_set_net_qos_schedulers
	ot-kernel_set_kconfig_set_net_qos_classifiers
	ot-kernel_set_kconfig_set_net_qos_actions
	# See also ot-kernel-pkgflags.eclass: _ot-kernel_set_netfilter()

	# Place before ot-kernel_set_kconfig_work_profile or before ot-kernel_set_power_level \
	ot-kernel-driver-bundle_add_drivers

	# Place as early as possible
	ot-kernel_set_kconfig_work_profile				# Sets PREEMPT*

	# Place if-else chain before ot-kernel_set_kconfig_hardening_level
	# Place if-else chain after ot-kernel_set_kconfig_work_profile
	# The dss is integrity-critical but the default hardening is
	# anti-DoS-critical.  They are both mutually exclusive.
	if [[ "${work_profile}" == "dss" ]] ; then
		hardening_level="secure-af" # Place before ot-kernel_set_kconfig_hardening_level
	elif \
	[[ \
		   "${OT_KERNEL_MAX_UPTIME}"       == "1" \
		|| "${_OT_KERNEL_FORCE_STABILITY}" == "1" \
	]] \
	; then
einfo "Forcing the default hardening level for maximum uptime"
		hardening_level="default" # Place before ot-kernel_set_kconfig_hardening_level
	fi

	# Place after ot-kernel_set_kconfig_work_profile \
	ot-kernel_set_kconfig_oflag

	ot-kernel_set_kconfig_pcie_mps
	ot-kernel_set_kconfig_usb_flash_disk

	ot-kernel_set_kconfig_usb_mass_storage
	ot-kernel_set_kconfig_mmc_sd_sdio
	ot-kernel_set_kconfig_memstick
	ot-kernel_set_kconfig_exfat
	ot-kernel_set_kconfig_amdgpu_override_mask

	ot-kernel_set_kconfig_firmware
	ot-kernel_check_firmware

	# Place before ot-kernel_fix_external_modules \
	local _OT_KERNEL_FORCE_EXTERNAL_MODULES=0

	ot-kernel_set_kconfig_vm_host_gpu_passthrough

	# The ot-kernel-pkgflags_apply has higher weight than
	# ot-kernel_set_kconfig_work_profile for PREEMPT*
	local _OT_KERNEL_DEV_MEM=0
	local _OT_KERNEL_DEV_KMEM=0
	local _OT_KERNEL_LSM_ADD_APPARMOR=0
	local _OT_KERNEL_LSM_ADD_BPF=0
	local _OT_KERNEL_LSM_ADD_SELINUX=0
	local _OT_KERNEL_LSM_ADD_LANDLOCK=0
	local _OT_KERNEL_LSM_ADD_LOCKDOWN=0
	local _OT_KERNEL_LSM_ADD_SAFESETID=0
	local _OT_KERNEL_LSM_ADD_SMACK=0
	local _OT_KERNEL_LSM_ADD_YAMA=0
	local _OT_KERNEL_PROC_KCORE=0
	ot-kernel-pkgflags_apply					# Sets PREEMPT*, uses hardening_level
	ot-kernel_set_dev_mem
	ot-kernel_set_kconfig_fallback_preempt
	ot-kernel_optimize_realtime
	ot-kernel_set_kconfig_swap
	ot-kernel_set_kconfig_zswap
	ot-kernel_set_kconfig_uksm
	ot-kernel_set_at_system
	ot-kernel_set_tcca
	ot-kernel_set_iosched_kconfig

	is_firmware_ready

	if ! use debug && ! ot-kernel_use "debug" ; then
einfo "Disabling all debug and shortening logging buffers"
		ot-kernel_add_disable_debug_excludes
		./disable_debug || die
		rm "${BUILD_DIR}/.config.dd_backup" 2>/dev/null
	fi
	ot-kernel_set_kconfig_dmesg ""
	ot-kernel_set_kconfig_kexec
	ot-kernel_set_kconfig_reisub

	ot-kernel_set_kconfig_logo

	# Continue hardening_level context:
		ot-kernel_set_kconfig_hardening_level
		ot-kernel_set_kconfig_bpf_spectre_mitigation		# This call goes after the call to ot-kernel-pkgflags_apply.
	ot-kernel_set_kconfig_iommu_domain_type
	ot-kernel-pkgflags_cipher_optional
	ot-kernel_set_kconfig_recon_mitigation
	ot-kernel_set_kconfig_cold_boot_mitigation
	ot-kernel_set_kconfig_dma_attack_mitigation
	ot-kernel_set_kconfig_memory_protection
	ot-kernel_set_kconfig_tresor
	ot-kernel_set_kconfig_ima
	ot-kernel_set_kconfig_lsms

	ot-kernel_set_kconfig_pgo					# Uses llvm_slot, must go after disable_debug for proper sanitization

	ot-kernel_set_kconfig_module_support
	ot-kernel_set_kconfig_build_all_modules_as
	ot-kernel_set_kconfig_eudev
	ot-kernel_check_kernel_signing_prereqs
	ot-kernel_set_kconfig_module_signing
	ot-kernel_set_message
	ot-kernel_fix_external_modules

	ot-kernel_set_rust
	ot-kernel_set_debugger						# Must go after disable_debug to avoid scx disablement
	ot-kernel_set_scx						# Must go after disable_debug to avoid disablement
	ot-kernel_set_kconfig_cpu_scheduler_post

	_ot-kernel-pkgflags_dss_enable_hmacs				# 3
	_ot-kernel-pkgflags_dss_disable_remaining_block_ciphers		# 3
	_ot-kernel-pkgflags_dss_disable_remaining_hash_algs		# 3
	_ot-kernel-pkgflags_dss_disable_remaining_ecc_algs		# 3
	_ot-kernel-pkgflags_dss_disable_remaining_mac_algs		# 3
	_ot-kernel-pkgflags_dss_disable_hw_crypto

	_ot-kernel-pkgflags_csprng
	_ot-kernel_toggle_fips_mode

	_ot-kernel_enable_ppc_476fpe_workaround
	ot-kernel_set_tbm

	# Must go after disable_debug to avoid disablement
	# Must go after ot-kernel_set_kconfig_work_profile and work_profile
	# Must go after hardening_level
	ot-kernel_set_security_critical
	ot-kernel_set_red_team

	ot-kernel_disable_affected_modules
	ot-kernel_verify_mitigation_late
	ot-kernel_gpu_fixes
	ot-kernel_gpu_driver_fallback

	ot-kernel_set_globals_pre
	ot-kernel_set_kconfig_from_envvar_array				# Final user override
	ot-kernel_print_thp_status

	if [[ -e "${BUILD_DIR}/.config" ]] ; then
		if in_iuse "exfat" && ! use exfat ; then
			sed -i -e "/CONFIG_EXFAT_FS/d" "${BUILD_DIR}/.config"
		fi

		if ! use reiserfs ; then
			sed -i -e "/CONFIG_REISERFS_FS/d" "${BUILD_DIR}/.config"
		fi
	fi

einfo "Updating the .config for defaults for the newly enabled options."
einfo "Running:  make olddefconfig ${args[@]}"
	edo make olddefconfig "${args[@]}"

	ot-kernel_set_globals_post

	ot-kernel_check_dm_crypt

	ot-kernel_menuconfig "post"					# Uses llvm_slot
}

# @FUNCTION: ot-kernel_src_configure_custom
# @DESCRIPTION:
# More customized
ot-kernel_src_configure_custom() {
einfo "Using custom config mode"
	local path_config="${BUILD_DIR}/.config"

	local gcc_slot=$(get_gcc_slot)
	gcc_slot="${gcc_slot%_*}"
	local llvm_slot=$(get_llvm_slot)
	ot-kernel_set_kconfig_compiler_toolchain # Inits llvm_slot, gcc_slot
	ot-kernel_menuconfig "pre" # Uses llvm_slot
	ot-kernel_menuconfig "post" # Uses llvm_slot
}

# @FUNCTION: _ot-kernel_check_versions
# @DESCRIPTION:
# A wrapper for version checks.
_ot-kernel_check_versions() {
	local _catpn="${1}"
	local _pv="${2}"
	local _kconfig_symbol="${3}"
	local _p="${_catpn}-${_pv}"
	local path_config="${BUILD_DIR}/.config"
	if has_version ">=${_p}" ; then
		:
	elif has_version "<${_p}" && [[ -n "${_kconfig_symbol}" ]] ; then
ewarn ">=${_p} is required for ${_kconfig_symbol} support."
	elif has_version "<${_p}" && [[ -z "${_kconfig_symbol}" ]] ; then
ewarn ">=${_p} is required by the kernel."
	elif ! has_version "${_catpn}" \
		&& [[ -n "${_kconfig_symbol}" ]] \
		&& grep -q -E -e "^${_kconfig_symbol}=(y|m)" "${path_config}" ; then
ewarn ">=${_p} is maybe required for ${_kconfig_symbol} support."
	elif ! has_version "${_catpn}" \
		&& [[ -z "${_kconfig_symbol}" ]] ; then
ewarn ">=${_p} is maybe required by the kernel."
	fi
}

# @FUNCTION: ot-kernel_check_qt_versions
# @DESCRIPTION:
# Check qtversion is the same
ot-kernel_check_qt_versions() {
	if in_iuse "qt5" && ot-kernel_use "qt5" ; then
		local QTCORE_PV=$(pkg-config --modversion "Qt5Core")
		local QTGUI_PV=$(pkg-config --modversion "Qt5Gui")
		local QTWIDGETS_PV=$(pkg-config --modversion "Qt5Widgets")
		if ver_test "${QTCORE_PV}" "-ne" "${QTGUI_PV}" ; then
eerror "QTCORE_PV is not the same version as Qt5Gui"
			die
		fi
		if ver_test "${QTCORE_PV}" "-ne" "${QTWIDGETS_PV}" ; then
eerror "QTCORE_PV is not the same version as Qt5Widgets"
			die
		fi
	fi
	if in_iuse "qt6" && ot-kernel_use "qt6" ; then
		local QTCORE_PV=$(pkg-config --modversion "Qt6Core")
		local QTGUI_PV=$(pkg-config --modversion "Qt6Gui")
		local QTWIDGETS_PV=$(pkg-config --modversion "Qt6Widgets")
		if ver_test "${QTCORE_PV}" "-ne" "${QTGUI_PV}" ; then
eerror "QTCORE_PV is not the same version as Qt5Gui"
			die
		fi
		if ver_test "${QTCORE_PV}" "-ne" "${QTWIDGETS_PV}" ; then
eerror "QTCORE_PV is not the same version as Qt5Widgets"
			die
		fi
	fi
}

# @FUNCTION: ot-kernel_src_configure
# @DESCRIPTION:
# Run menuconfig
ot-kernel_src_configure() {
	chkl_check_many_timestamps
	ot-kernel_is_build || return
	local env_path
	for env_path in $(ot-kernel_get_envs) ; do
		[[ -e "${env_path}" ]] || continue
		ot-kernel_clear_env
		declare -A OT_KERNEL_KCONFIG
		declare -A OT_KERNEL_PKGFLAGS_ACCEPT
		declare -A OT_KERNEL_PKGFLAGS_REJECT
		ot-kernel_load_config
		[[ "${OT_KERNEL_DISABLE}" == "1" ]] && continue

		local extraversion="${OT_KERNEL_EXTRAVERSION}"
		local config="${OT_KERNEL_CONFIG}"
		local arch="${OT_KERNEL_ARCH}" # ARCH in raw form.
		local default_config="/etc/kernels/kernel-config-${KV_MAJOR_MINOR}-${extraversion}-${arch}"
		[[ -z "${config}" ]] && config="${default_config}"
		local target_triple="${OT_KERNEL_TARGET_TRIPLE}"
		local cpu_sched="${OT_KERNEL_CPU_SCHED}"
		local boot_decomp="${OT_KERNEL_BOOT_DECOMPRESSOR}"
		local kernel_dir="${OT_KERNEL_KERNEL_DIR:-/boot}"
		local check_mounted="${OT_KERNEL_BUILD_CHECK_MOUNTED:-1}"
		[[ "${target_triple}" == "CHOST" ]] && target_triple="${CHOST}"
		[[ "${target_triple}" == "CBUILD" ]] && target_triple="${CBUILD}"
		local cpu_sched_name="cfs"
		ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" && cpu_sched_name="eevdf"
		[[ -z "${cpu_sched}" ]] && cpu_sched="${cpu_sched_name}"
		ot-kernel_use "rt" && cpu_sched="${cpu_sched_name}"
		[[ -z "${target_triple}" ]] && target_triple="${CHOST}"
		#[[ -z "${boot_decomp}" ]] && boot_decomp="manual"
		[[ -z "${extraversion}" ]] && die "extraversion cannot be empty"
		[[ -z "${config}" ]] && die "config cannot be empty"
		[[ -z "${arch}" ]] && die "arch cannot be empty"
		[[ -z "${target_triple}" ]] && die "target_triple cannot be empty"
		[[ -z "${cpu_sched}" ]] && die "cpu_sched cannot be empty"
		#[[ -z "${boot_decomp}" ]] && die "boot_decomp cannot be empty"
		[[ -z "${kernel_dir}" ]] && die "OT_KERNEL_KERNEL_DIR cannot be empty"
		if [[ "${OT_KERNEL_BUILD_CHECK_MOUNTED}" == "1" && "${OT_KERNEL_BUILD}" == "1" ]] ; then
			if mount | grep "${kernel_dir}" ; then
				:
			else
eerror
eerror "OT_KERNEL_KERNEL_DIR=${OT_KERNEL_KERNEL_DIR}"
eerror "Directory is not mounted."
eerror
eerror "To disable this check, set OT_KERNEL_BUILD_CHECK_MOUNTED=0"
eerror
				die
			fi
		fi

		BUILD_DIR="${WORKDIR}/linux-${UPSTREAM_PV}-${extraversion}"
		local path_config="${BUILD_DIR}/.config"
		cd "${BUILD_DIR}" || die

		local gcc_slot=$(get_gcc_slot)
		gcc_slot="${gcc_slot%_*}"
		local llvm_slot=$(get_llvm_slot)
		local args=()
		MAKEOPTS_ORIG="${MAKEOPTS}"
		MAKEOPTS=""

	# An explanation of why the grep issue exist for min/max compiler slot.
	# ot-kernel_setup_tc -> args -> make defconfig ${args} or copy savedconfig -> saved ${BUILD_DIR}/.configure
	#   -> skip grep -e "PAT" "${BUILD_DIR}/.configure" when src_configure because it doesn't exist
	#   -> do grep -e "PAT" "${BUILD_DIR}/.configure" when src_compile
	# Before the changes it will grep on a file not existing when *setup_tc is called from src_configure.
	# ot-kernel_setup_tc must be placed before ot-kernel_src_copy_savedconfig.
		ot-kernel_setup_tc "src_configure"

	# This command must come after ot-kernel_setup_tc to populate args variable.
		ot-kernel_src_copy_savedconfig

		MAKEOPTS="${MAKEOPTS_ORIG}"

		if [[ "${OT_KERNEL_CONFIG_MODE:-assisted}" =~ "assist" ]] ; then
			ot-kernel_src_configure_assisted
		else
			ot-kernel_src_configure_custom
		fi

		ot-kernel_check_qt_versions

		if declare -f ot-kernel_check_versions >/dev/null ; then
			ot-kernel_check_versions
		fi
		if declare -f ot-kernel_check_usedeps >/dev/null ; then
			ot-kernel_check_usedeps
		fi
	done
}

# @FUNCTION: get_llvm_slot
# @DESCRIPTION:
# Gets a Clang compiler that meets requirements for both cpu_flags and kernel config options.
get_llvm_slot() {
	local llvm_slot=""
	local x

	for x in "${LLVM_COMPAT[@]}" ; do
		if ot-kernel_use "llvm_slot_${x}" ; then
			llvm_slot="${x/llvm_slot_}"
			break
		fi
	done

	echo "${llvm_slot}"
}

# @FUNCTION: get_gcc_slot
# @DESCRIPTION:
# Gets a GCC compiler that meets requirements for both cpu_flags and kernel config options.
get_gcc_slot() {
	local gcc_slot=""
	local x

	for x in "${GCC_COMPAT[@]/gcc_slot_}" ; do
		if ot-kernel_use "gcc_slot_${x}" ; then
			gcc_slot="${x/gcc_slot_}"
			break
		fi
	done

	echo "${gcc_slot}"
}

# @FUNCTION: _ot-kernel_setup_tc_verify_requirements
# @DESCRIPTION:
# Verify compiler slot requirements are met.
_ot-kernel_setup_tc_verify_requirements() {
	# Verify requirements
	# Only LTS compiler slots allowed to avoid issues with closed source or
	# out-of-source drivers
	if ot-kernel_use "clang" ; then
		local _llvm_min_slot=$(ot-kernel_get_llvm_min_slot)
		local _llvm_max_slot=$(ot-kernel_get_llvm_max_slot)
		local s=$(clang-major-version)
		if ver_test "${s}" "-gt" "19" ; then
ewarn "Using Clang > 19 may make it impossible to merge out-of-source drivers with max compiler slot limit."
ewarn "One way to avoid this is to disable the kernel_compiler_patch mod."
		fi
		if ver_test "${s}" "-lt" "${_llvm_min_slot}" ; then
eerror "You must switch Clang to >= ${_llvm_min_slot}"
			die
		fi
		if ver_test "${s}" "-gt" "${_llvm_max_slot}" ; then
eerror "You must switch Clang to <= ${_llvm_max_slot}"
			die
		fi
	else
# Prevent gcc-major-version to return 4 when CC is empty.
		local _gcc_min_slot=$(ot-kernel_get_gcc_min_slot)
		local _gcc_max_slot=$(ot-kernel_get_gcc_max_slot)
		local s=$(gcc-major-version)
		if ver_test "${s}" "-gt" "14" ; then
ewarn "Using GCC > 14 may make it impossible to merge out-of-source drivers with max compiler slot limit."
ewarn "One way to avoid this is to disable the kernel_compiler_patch mod."
		fi
		if ver_test "${s}" "-lt" "${_gcc_min_slot}" ; then
eerror "You must switch GCC to >= ${_gcc_min_slot}"
			die
		fi
		if ver_test "${s}" "-gt" "${_gcc_max_slot}" ; then
eerror "You must switch GCC to <= ${_gcc_max_slot}"
			die
		fi
	fi
}

# @FUNCTION: ot-kernel_setup_tc
# @DESCRIPTION:
# Setup toolchain args to pass to make
# Precondition:  after path_config init
# Precondition:  ${BUILD_DIR}/.config must exist
# Called in ot-kernel_src_configure().
# Called in ot-kernel_src_compile().
ot-kernel_setup_tc() {
	local phase="${1}"
	# The make command likes to complain before the build when trying to make menuconfig.
einfo "Setting up the build toolchain"
	args+=(
		"${MAKEOPTS}"
		"ARCH=${arch}"
		"INSTALL_MOD_PATH=${ED}"
		"INSTALL_PATH=${ED}${kernel_dir}"
	)

	local original_cc="${CC}"

	if [[ -n "${cross_compile_target}" ]] ; then
		args+=(
			"CROSS_COMPILE=${target_triple}-"
		)
	fi

	if tc-is-cross-compiler && ot-kernel_use "clang" ; then
eerror "OT_KERNEL_USE must not contain clang when cross compiling."
		die
	fi

	if tc-is-cross-compiler && tc-is-clang ; then
eerror "CC/CC must not contain references to clang when cross compiling."
		die
	fi

	if ot-kernel_use "clang" && ! use clang ; then
eerror "OT_KERNEL_USE must not contain clang when USE clang is disabled."
		die
	fi

	# tresor is broken with clang?  puts missing.
	# ld.lld: error: undefined symbol: puts

	if ot-kernel_use "clang" ; then
		if in_iuse "tresor" && ot-kernel_use "tresor" ; then
# Ask to disable to remove clang patches or force GCC PGO.
eerror
eerror "TRESOR is not compatable with clang."
eerror
eerror "To resolve, do of the following below"
eerror
eerror "1.Change OT_KERNEL_USE=\"... -clang\" in /etc/portage/ot-sources/${KV_MAJOR_MINOR}/<extraversion>/<arch>/env"
eerror "2.Change OT_KERNEL_USE=\"... -tresor\" in /etc/portage/ot-sources/${KV_MAJOR_MINOR}/<extraversion>/<arch>/env"
eerror
			die
		fi

		if [[ -z "${llvm_slot}" ]] ; then
eerror
eerror "You must choose a llvm_slot_<number> USE flag."
eerror
eerror "Both the USE flag variable and the OT_KERNEL_USE variable must be the"
eerror "same llvm_slot_<number> and set in both variables."
eerror
eerror "Allowed values:  ${LLVM_COMPAT[@]}"
eerror "Actual value:  ${llvm_slot}"
eerror
		else
einfo "Using Clang ${llvm_slot}"
		fi

		ot-kernel_has_version "llvm-core/llvm:${llvm_slot}" || die "llvm-core/llvm:${llvm_slot} is missing"
		# Assumes we are not cross-compiling or we are only building on CBUILD=CHOST.
		args+=(
			"CC=${CHOST}-clang-${llvm_slot}"
			"CXX=${CHOST}-clang++-${llvm_slot}"
			"LD=ld.lld"
			"AR=llvm-ar"
			"NM=llvm-nm"
			"STRIP=llvm-strip"
			"OBJCOPY=llvm-objcopy"
			"OBJDUMP=llvm-objdump"
			"READELF=llvm-readelf"
			"HOSTCC=${CBUILD}-clang-${llvm_slot}"
			"HOSTCXX=${CBUILD}-clang++-${llvm_slot}"
			"HOSTAR=llvm-ar"
			"HOSTLD=ld.lld"
		)
		# For flag-o-matic
		CC="${CHOST}-clang-${llvm_slot}"
		CXX="${CHOST}-clang++-${llvm_slot}"
		LD="ld.lld"
einfo "PATH=${PATH} (before)"
			export PATH=$(echo "${PATH}" \
				| tr ":" "\n" \
				| sed -e "/llvm/d" \
				| tr "\n" ":" \
				| sed -e "s|/opt/bin|/opt/bin:/usr/lib/llvm/${llvm_slot}/bin:${PWD}/install/bin|g")
einfo "PATH=${PATH} (after)"
		is_clang_ready || ot-kernel_compiler_not_found "Failed compiler sanity check for Clang"
	else
		if [[ -z "${gcc_slot}" ]] ; then
eerror
eerror "You must choose a gcc_slot_<number> USE flag."
eerror
eerror "Both the USE flag variable and the OT_KERNEL_USE variable must be the"
eerror "same gcc_slot_<number> and set in both variables."
eerror
eerror "Allowed values:  ${GCC_COMPAT[@]}"
eerror "Actual value:  ${gcc_slot}"
eerror
		else
einfo "Using GCC ${gcc_slot}"
		fi

		args+=(
			"CC=${CHOST}-gcc-${gcc_slot}"
			"CXX=${CHOST}-g++-${gcc_slot}"
			"LD=${CHOST}-ld.bfd"
			"AR=${CHOST}-ar"
			"NM=${CHOST}-nm"
			"STRIP=${CHOST}-strip"
			"OBJCOPY=${CHOST}-objcopy"
			"OBJDUMP=${CHOST}-objdump"
			"READELF=${CHOST}-readelf"
			"HOSTCC=${CBUILD}-gcc-${gcc_slot}"
			"HOSTCXX=${CBUILD}-g++-${gcc_slot}"
			"HOSTAR=${CBUILD}-ar"
			"HOSTLD=${CBUILD}-ld.bfd"
		)
		# For flag-o-matic
		CC="${CHOST}-gcc-${gcc_slot}"
		CXX="${CHOST}-g++-${gcc_slot}"
		LD="ld.bfd"
		is_gcc_ready || ot-kernel_compiler_not_found "Failed compiler sanity check for GCC"
	fi

einfo
einfo "Requested CC:  ${original_cc}"
einfo "Adjusted CC:  ${CC}"
einfo
einfo "Possible problem:"
einfo
einfo "The requested CC is associated with /etc/portage/package.env."
einfo "The adjusted CC is associated with USE or OT_KERNEL_USE flags."
einfo
ewarn "Both the requested/adjusted CC should not disagree."
einfo
einfo "Solution:"
einfo
einfo "Change the adjusted SLOT version by removing it from package.env and let"
einfo "the eclass handle compiler selection or match the LLVM slot for this"
einfo "package in /etc/portage/package.env with the same adjusted CC slot."
einfo

	#filter-flags '-march=*' '-mtune=*' '-flto*' '-fuse-ld=*' '-f*inline*'
	strip-unsupported-flags

	if [[ "${phase}" != "src_configure" ]] ; then
	# We cannot verify because the ${BUILD_DIR}/.config doesn't exist yet.
		_ot-kernel_setup_tc_verify_requirements
	fi


#
# Fix for the following below when building with Clang 18 with libstdc++:
#
# In file included from scripts/kconfig/conf.c:9:
# In file included from /usr/include/stdlib.h:1159:
# /usr/include/bits/stdlib.h:98:3: error: "Assumed value of MB_LEN_MAX wrong"
#    98 | # error "Assumed value of MB_LEN_MAX wrong"
#       |   ^
# scripts/kconfig/conf.c:47:18: error: use of undeclared identifier 'PATH_MAX'
#    47 | static char line[PATH_MAX];
#       |                  ^
# 2 errors generated.
#
# MB_LEN_MAX is 16 with glibc.
# MB_LEN_MAX is 1 with clang.
#
	local extra_args=()
	if eselect profile show | grep -q -e "llvm" ; then
		:
	else
		if use elibc_glibc ; then
			extra_args+=(
				"-DMB_LEN_MAX=16"	# From /usr/include/bits/stdlib.h from glibc
			)
		fi
		if use kernel_linux ; then
			extra_args+=(
				"-DPATH_MAX=4096"	# From /usr/include/linux/limits.h from linux-headers
				"-DNAME_MAX=255"	# From /usr/include/linux/limits.h from linux-headers
			)
		fi
		if (( ${#extra_args[@]} > 0 )) ; then
			args+=(
				#"KBUILD_CFLAGS=${extra_args[*]}"
				#"V=1"
			)
			export CFLAGS="${CFLAGS} ${extra_args[*]}"
			export CXXFLAGS="${CXXFLAGS} ${extra_args[*]}"
		fi
	fi

einfo "PATH=${PATH}"
einfo "CC:  ${CC}"
${CC} --version || die
einfo "LD:  ${LD}"
${LD} --version || die
einfo
einfo "Kernel CFLAGS:"
einfo
einfo "CFLAGS=${CFLAGS}"
einfo "CXXFLAGS=${CXXFLAGS}"
einfo "LDFLAGS=${LDFLAGS}"
einfo

	if [[ -z "${KBUILD_USERHOSTCFLAGS}" ]] ; then
		KBUILD_USERHOSTCFLAGS="${CFLAGS}"
		KBUILD_USERHOSTLDFLAGS="${LDFLAGS}"
	fi

einfo
einfo "Host programs CFLAGS:"
einfo
einfo "KBUILD_USERHOSTCFLAGS=${KBUILD_USERHOSTCFLAGS}"
einfo "KBUILD_USERHOSTLDFLAGS=${KBUILD_USERHOSTLDFLAGS}"
einfo
	if tc-is-cross-compiler ; then
		args+=(
			"KBUILD_USERHOSTCFLAGS=-O1 -pipe"
			"KBUILD_USERHOSTLDFLAGS=-O1 -pipe"
		)
	else
		args+=(
			"KBUILD_USERHOSTCFLAGS=${KBUILD_USERHOSTCFLAGS}"
			"KBUILD_USERHOSTLDFLAGS=${KBUILD_USERHOSTLDFLAGS}"
		)
	fi

	if in_iuse "tresor" && ot-kernel_use "tresor" && tc-is-clang ; then
		args+=(
			"LLVM_IAS=0"
		)
	fi

	local march_flags=( \
		$(echo "${CFLAGS}" | grep -E -e "(-march=[^[:space:]]+|-mcpu=[^[:space:]]+)") \
	)
	for x in "${march_flags[@]}" ; do
		if ! test-flags "${x}" >/dev/null 2>&1 ; then
			# This test is for kernel_compiler_patch.
eerror
eerror "Failed compiler flag test for ${x}."
eerror
eerror "You need to make sure the compiler for that any slot install does"
eerror "support the failed compiler flag."
eerror
			die
		else
einfo "Passed check for ${x}"
		fi
	done
}

# @FUNCTION: ot-kernel_build_tresor_sysfs
# @DESCRIPTION:
# Builds the tresor_sysfs program.
ot-kernel_build_tresor_sysfs() {
	if in_iuse "tresor_sysfs" ; then
		if ot-kernel_use "tresor_sysfs" ; then
einfo "Running:  $(tc-getCC) ${CFLAGS} -Wno-unused-result tresor_sysfs.c -o \
tresor_sysfs"
			$(tc-getCC) ${CFLAGS} -Wno-unused-result \
				tresor_sysfs.c -o tresor_sysfs || die
			chmod 0700 tresor_sysfs || die
		fi
	fi
}

# @FUNCTION: ot-kernel_has_efi_prereqs
# @DESCRIPTION:
# Checks if user wants EFI boot indirectly.
ot-kernel_has_efi_prereqs() {
	if ot-kernel_has_version "app-crypt/pesign" \
		&& ot-kernel_has_version "dev-libs/openssl" \
		&& ot-kernel_has_version "dev-libs/nss[utils]" \
		&& ot-kernel_has_version "sys-boot/mokutil" ; then
		return 0
	fi
	return 1
}

# @FUNCTION: ot-kernel_has_uefi_prereqs
# @DESCRIPTION:
# Checks if user wants UEFI secure boot indirectly.
ot-kernel_has_uefi_prereqs() {
	if ot-kernel_has_version "app-crypt/efitools" \
		&& ot-kernel_has_version "app-crypt/sbsigntools" \
		&& ot-kernel_has_version "dev-libs/openssl" \
		; then
		return 0
	fi
	return 1
}

# @FUNCTION: ot-kernel_has_uefi_sign_and_install
# @DESCRIPTION:
# Sign the kernel for UEFI systems
ot-kernel_uefi_sign_and_install() {
	# Both db.key and db.crt must be generated before emerging and kernel signing.
	local dbkey="${OT_KERNEL_UEFI_DBKEY}" # folder containing db.key
	local dbcrt="${OT_KERNEL_UEFI_DBCERT}" # folder containing db.crt
	local skpath="${1}"
	local dkpath="${2}"
einfo "Signing kernel"
	sbsign --cert "${dbcert}" \
		--key "${dbkey}" \
		-o "${dkpath}.t" \
		"${skpath}" || die
	mv "${dkpath}.t" "${dkpath}" || die
}

# @FUNCTION: ot-kernel_efi_sign_and_install
# @DESCRIPTION:
# Signs the kernel for EFI systems
ot-kernel_efi_sign_and_install() {
	local skpath="${1}"
	local dkpath="${1}.efi"
	local signed_attrs="${1}.sattrs"
	local signed_attrs_sig="${1}.sattrs.sig"
	local certdb_path="${BUILD_DIR}/certs/certdb" # just the root folder
	local certs_path="${BUILD_DIR}/certs" # just the root folder
	ot-kernel_has_version "app-crypt/pesign" || die "You must emerge app-crypt/pesign"
	ot-kernel_has_version "dev-libs/openssl" || die "You mst emerge dev-libs/openssl"
	ot-kernel_has_version "dev-libs/nss[utils]" || die "You must emerge dev-libs/nss[utils]"
	[[ -e "${OT_KERNEL_PUBLIC_KEY}" ]] || die "Missing public key"
	[[ -e "${OT_KERNEL_PRIVATE_KEY}" ]] || die "Missing private key"
einfo "Sign prepare:"
	mkdir -p "${certdb_path}" || die
	# Populate certdb using public key \
	certutil \
		-d "${certdb_path}" \
		-A \
			-i "${certs_path}/signing_key.x509" \
			-n cert \
			-t CT,CT,CT || die
	# Extract signed attribs from kernel \
	pesign -n "${certdb_path}" -i "${skpath}" -E "${signed_attr}" || die
	openssl dgst -sha256 \
		-sign "${OT_KERNEL_PRIVATE_KEY}" \
		"${signed_attrs}" \
		> "${signed_attrs_sig}" || die
einfo "Signing kernel:"
	pesign -n "${certdb_path}" \
		-c cert \
		-i "${skpath}" \
		-I "${signed_attrs}" \
		-R "${signed_attrs_sig}" \
		-o "${dkpath}" || die
einfo "Signatures:"
	pesign -S \
		-i "${dkpath}" || die
}

# @FUNCTION: ot-kernel_kexec_sign_and_install
# @DESCRIPTION:
# Signs the kernel for kexec
ot-kernel_kexec_sign_and_install() {
	local skpath="${1}"
	local dkpath="${1}.signed"
	"${BUILD_DIR}/sign-file" \
		\
		"${OT_KERNEL_PRIVATE_KEY}" \
		"${OT_KERNEL_PUBLIC_KEY}" \
		"${kimage_spath}.signed"
}

# @FUNCTION: ot-kernel_install_built_kernel
# @DESCRIPTION:
# Installs the built kernel, and a replacement of the upstream's
# arch/*/install.sh installer.  It works the same as make install.
# It doesn't do kernel sources install.
ot-kernel_install_built_kernel() {
	dodir "${kernel_dir}"
	[[ -z "${kernel_dir}" ]] && die "OT_KERNEL_KERNEL_DIR cannot be empty"

	local arch_=$(ot-kernel_get_my_arch "${arch}")
	local zimage_paths=(
		$(find "${BUILD_DIR}/arch/${arch_}${kernel_dir}" \
			"${BUILD_DIR}" \
			-maxdepth 1 \
			-name "Image.gz" \
			-o -name "bzImage" \
			-o -name "zImage" \
			-o -name "vmlinuz" \
			-o -name "vmlinux.gz" \
			-o -name "vmlinux.bz2" )
	)
	local image_paths=(
		$(find "${BUILD_DIR}/arch/${arch_}${kernel_dir}" \
			"${BUILD_DIR}" \
			-maxdepth 1 \
			-name "Image" \
			-o -name "vmImage" \
			-o -name "vmlinux" \
			-o -name "Image" \
			-o -name "uImage")
	)

	if [[ "${arch}" == "nios2" ]] ; then
		zimage_paths=(${image_paths[@]})
	fi

	insinto "${kernel_dir}"
	local system_map_spath="${BUILD_DIR}/System.map"
	local system_map_dpath="System.map-${UPSTREAM_PV}-${extraversion}-${arch}"
	newins "${system_map_spath}" "${system_map_dpath}"

	local kimage_spath
	local kimage_dpath
	local name
	for f in ${zimage_paths[@]} ; do
		if [[ -e "${f}" ]] ; then
			kimage_spath="${f}"
			name="vmlinuz"
			image_paths=()
			break
		fi
	done
	for f in ${image_paths[@]} ; do
		if [[ -e "${f}" ]] ; then
			kimage_spath="${f}"
			name="vmlinux"
			break
		fi
	done

	# FIXME:  Complete signing kernel
	local kimage_dpath="${name}-${UPSTREAM_PV}-${extraversion}-${arch}"
	if true ; then
einfo "Installing unsigned kernel"
		newins "${kimage_spath}" "${kimage_dpath}"
	elif [[ "${OT_KERNEL_SIGN_KERNEL}" =~ "uefi" && -n "${OT_KERNEL_PRIVATE_KEY}" && -n "${OT_KERNEL_PUBLIC_KEY}" && -n "${OT_KERNEL_EFI_PARTITION}" ]] \
		&& ot-kernel_has_uefi_prereqs \
		&& grep -q -e "^CONFIG_EFI_STUB=y" "${BUILD_DIR}/.config" ; then
		[[ -e "${OT_KERNEL_PRIVATE_KEY}" ]] || die "Missing private key"
		[[ -e "${OT_KERNEL_PUBLIC_KEY}" ]] || die "Missing public key"
einfo "Signing and installing kernel for UEFI"
		ot-kernel_uefi_sign_and_install
	elif [[ "${OT_KERNEL_SIGN_KERNEL}" =~ "efi" && -n "${OT_KERNEL_PRIVATE_KEY}" && -n "${OT_KERNEL_PUBLIC_KEY}" ]] \
		&& ot-kernel_has_efi_prereqs \
		&& grep -q -e "^CONFIG_EFI_STUB=y" "${BUILD_DIR}/.config" ; then
		[[ -e "${OT_KERNEL_PRIVATE_KEY}" ]] || die "Missing private key"
		[[ -e "${OT_KERNEL_PUBLIC_KEY}" ]] || die "Missing public key"
einfo "Signing and installing kernel for EFI"
		ot-kernel_efi_sign_and_install
	elif [[ "${OT_KERNEL_SIGN_KERNEL}" =~ "kexec" && -n "${OT_KERNEL_PRIVATE_KEY}" && -n "${OT_KERNEL_PUBLIC_KEY}" ]] ; then
		[[ -e "${OT_KERNEL_PRIVATE_KEY}" ]] || die "Missing private key"
		[[ -e "${OT_KERNEL_PUBLIC_KEY}" ]] || die "Missing public key"
einfo "Signing and installing kernel for kexec"
		ot-kernel_kexec_sign_and_install
	else
einfo "Installing unsigned kernel"
		newins "${kimage_spath}" "${kimage_dpath}"
	fi
	export IFS=$'\n'
	cd "${ED}" || die
	local job_list
	local n_jobs
	local n_procs=$(get_nproc)
	local f
	for f in $(find "boot" -type f) ; do
		(
			if file "${f}" | grep -q -E -e 'Linux kernel.*executable' ; then
				fperms -x "/${f}"
			fi
		) &
	# `wait -n` can only be used with unicore or MAKEOPTS="-j1".
	# busy-wait should be used with multicore or MAKEOPTS="-j2" or higher.
		job_list=( $(jobs -r -p) )
		while (( ${#job_list[@]} >= ${n_procs} )) ; do
			sleep 0.1
			job_list=( $(jobs -r -p) )
		done
	done
	job_list=( $(jobs -r -p) )
	while (( ${#job_list[@]} >= 1 )) ; do
		sleep 0.1
		job_list=( $(jobs -r -p) )
	done
	export IFS=$' \t\n'
}

# @FUNCTION: ot-kernel_install_source_code
# @DESCRIPTION:
# Installs the kernel source code.  Installing the source code implies
# installing the copyright notices.
ot-kernel_install_source_code() {
einfo "Installing the kernel sources"
	if [[ "${OT_KERNEL_FAST_SOURCE_CODE_INSTALL:-0}" == "1" ]] ; then
		cp -a "${ED}/usr/src/linux-${UPSTREAM_PV}-${extraversion}/.config" "${T}"
		rm -rf "${ED}/usr/src/linux-${UPSTREAM_PV}-${extraversion}"
		dodir "/usr/src"
		mv "${BUILD_DIR}" "${ED}/usr/src" || die
		cp -a "${T}/.config" "${ED}/usr/src/linux-${UPSTREAM_PV}-${extraversion}/.config"
	else
		insinto "/usr/src"
		doins -r "${BUILD_DIR}" # Sanitize file permissions

		local n_procs=$(get_nproc)
einfo
einfo "n_procs:  ${n_procs}"
einfo "Restoring +x bit"
einfo
		cd "${ED}/usr/src/linux-${UPSTREAM_PV}-${extraversion}" || die
		export IFS=$'\n'
		local job_list
		local n_jobs
		local f
		for f in $(find . -type f) ; do
			(
				if file "${f}" | grep -q -F -e 'executable' ; then
					fperms 0755 "/usr/src/linux-${UPSTREAM_PV}-${extraversion}/${f#./}"
				fi
			) &
	# `wait -n` can only be used with unicore or MAKEOPTS="-j1".
	# busy-wait should be used with multicore or MAKEOPTS="-j2" or higher.
			job_list=( $(jobs -r -p) )
			while (( ${#job_list[@]} >= ${n_procs} )) ; do
				sleep 0.1
				job_list=( $(jobs -r -p) )
			done
		done
		job_list=( $(jobs -r -p) )
		while (( ${#job_list[@]} >= 1 )) ; do
			sleep 0.1
			job_list=( $(jobs -r -p) )
		done
		export IFS=$' \t\n'
	fi
}

# @FUNCTION: ot-kernel_get_boot_decompressor
# @DESCRIPTION:
# Reports the boot decompressor used for kernel image
ot-kernel_get_boot_decompressor() {
	local decompressors=(
		BZIP2
		GZIP
		LZ4
		LZMA
		LZ4
		LZO
		XZ
		ZSTD
	)
	local BUILD_DIR="${WORKDIR}/linux-${UPSTREAM_PV}-${extraversion}"
	local d
	for d in ${decompressors[@]} ; do
		if grep -q -E -e "^CONFIG_KERNEL_${d}=y" "${BUILD_DIR}/.config" 2>/dev/null ; then
			echo -n "${d}"
			return
		fi
	done
	echo -n ""
}

# @FUNCTION: ot-kernel_build_kernel
# @DESCRIPTION:
# Compiles the kernel
ot-kernel_build_kernel() {
	if ot-kernel_is_build ; then
		[[ "${BUILD_DIR}/.config" ]] || die "Missing .config to build the kernel"
		local llvm_slot=$(get_llvm_slot)
		local pgo_phase # pgophase file
		local makefile_pgo_phase
		if \
			[[ "${CLANG_PGO_SUPPORTED}" == "1" ]] \
				&& \
			in_iuse "clang" \
				&& \
			ot-kernel_use "clang" \
				&& \
			ot-kernel_use "pgo" \
		; then
	# Clang PGO section
			local pgo_compiler_fingerprint_file="${WORKDIR}/pgodata/${extraversion}-${arch}/llvm/compiler_fingerprint"
			local pgo_phase_statefile="${WORKDIR}/pgodata/${extraversion}-${arch}/llvm/pgophase"
			local profraw_dpath="${WORKDIR}/pgodata/${extraversion}-${arch}/llvm/vmlinux.profraw"
			local profdata_dpath="${WORKDIR}/pgodata/${extraversion}-${arch}/llvm/vmlinux.profdata"
			local pgo_phase="${PGO_PHASE_UNK}"
			(( ${llvm_slot} < 13 )) && die "PGO requires LLVM >= 13"
			if [[ -n "${FORCE_PGO_PHASE}" ]] ; then
				pgo_phase="${FORCE_PGO_PHASE}"
			elif [[ ! -e "${pgo_phase_statefile}" ]] ; then
				pgo_phase="${PGO_PHASE_PGI}"
			else
				pgo_phase=$(cat "${pgo_phase_statefile}")
			fi
			# Convert deprecated
			[[ "${pgo_phase}" == "PDI" ]] && pgo_phase="PGI"
			[[ "${pgo_phase}" == "PDT" ]] && pgo_phase="PGT"
			[[ "${pgo_phase}" == "PDO" ]] && pgo_phase="PGO"
			[[ "${pgo_phase}" == "PD0" ]] && pgo_phase="PG0"

			if [[ "${pgo_phase}" == "${PGO_PHASE_PGI}" ]] ; then
einfo "Building PGI"
			elif [[ "${pgo_phase}" == "${PGO_PHASE_PGT}" && -e "${profraw_dpath}" ]] ; then
einfo "Merging PGT profiles"
				PATH="/usr/lib/llvm/$(clang-major-version)/bin:${PATH}" \
				which "llvm-profdata" >/dev/null 2>&1 || die "Cannot find llvm-profdata"
				local actual_profraw_ver=$(od -An -j 8 -N 1 -t d1 "${profraw_dpath}" | grep -E -o -e "[0-9]+")
				local expected_profraw_ver=$(grep -r -e "INSTR_PROF_RAW_VERSION" "/usr/lib/llvm/${llvm_slot}/include/llvm/ProfileData/InstrProfData.inc" \
					| head -n 1 | cut -f 3 -d " ")
				[[ -z "${expected_profraw_ver}" ]] && die "Missing INSTR_PROF_RAW_VERSION"
				if (( ${actual_profraw_ver} != ${expected_profraw_ver} )) ; then
eerror
eerror "Detected a profraw version inconsistency.  Please remove the"
eerror "${OT_KERNEL_PGO_DATA_DIR} folder and restart the PGO process again."
eerror "Make sure that the CHOST/CTARGETs are using the same LLVM version"
eerror "as the builder machine (CBUILD)."
eerror
eerror "Actual profraw version:  ${actual_profraw_ver}"
eerror "Expected profraw version:  ${expected_profraw_ver}"
eerror
					die
				fi
				PATH="/usr/lib/llvm/$(clang-major-version)/bin" \
				llvm-profdata merge --output="${profdata_dpath}" \
					"${profraw_dpath}" || die "PGO profile merging failed"
				pgo_phase="${PGO_PHASE_PGO}"
				echo "${pgo_phase}" > "${pgo_phase_statefile}" || die
				_ot-kernel_disable_clang_pgi
einfo "Building PGO"
				args+=(
					"KCFLAGS=-fprofile-use=${profdata_dpath}"
				)
			elif [[ "${pgo_phase}" =~ ("${PGO_PHASE_PGO}"|"${PGO_PHASE_DONE}") && -e "${profdata_dpath}" ]] ; then
				_ot-kernel_disable_clang_pgi
# For resuming or rebuilding as PGO phase
einfo "Building PGO"
				args+=(
					"KCFLAGS=-fprofile-use=${profdata_dpath}"
				)
			elif [[ "${pgo_phase}" == "${PGO_PHASE_PGT}" && ! -e "${profraw_dpath}" ]] ; then
einfo "Resuming as PGI since no profile generated"
				echo "${PGO_PHASE_PGI}" > "${pgo_phase_statefile}" || die
				ot-kernel_set_kconfig_pgo
			fi
		elif \
			( \
				( in_iuse "clang" && ! ot-kernel_use "clang" ) \
					|| \
				( ! in_iuse "clang" ) \
			) \
				&& \
			( \
				   ot-kernel_use "pgo" \
			) \
		; then
	# GCC PGO section
			local pgo_compiler_fingerprint_file="${WORKDIR}/pgodata/${extraversion}-${arch}/gcc/compiler_fingerprint"
			local pgo_phase_statefile="${WORKDIR}/pgodata/${extraversion}-${arch}/gcc/pgophase"
			local pgo_profile_dir="${WORKDIR}/pgodata/${extraversion}-${arch}/gcc"
			local pgo_phase="${PGO_PHASE_UNK}"
			if [[ -n "${FORCE_PGO_PHASE}" ]] ; then
				pgo_phase="${FORCE_PGO_PHASE}"
			elif [[ ! -e "${pgo_phase_statefile}" ]] && ot-kernel_use "pgo" ; then
				pgo_phase="${PGO_PHASE_PGI}"
			else
				pgo_phase=$(cat "${pgo_phase_statefile}")
			fi
			# Convert deprecated
			[[ "${pgo_phase}" == "PDI" ]] && pgo_phase="PGI"
			[[ "${pgo_phase}" == "PDT" ]] && pgo_phase="PGT"
			[[ "${pgo_phase}" == "PDO" ]] && pgo_phase="PGO"
			[[ "${pgo_phase}" == "PD0" ]] && pgo_phase="PG0"

			if [[ -z "${OT_KERNEL_PGO_FLAVOR}" ]] ; then
eerror
eerror "OT_KERNEL_PGO_FLAVOR needs to be defined as either GCC_PDO or"
eerror "GCC_PGO_CFG for GCC PGO support."
eerror
				die
			fi

			if tc-is-cross-compiler ; then
# libbfd.a is always native ${CHOST}.
eerror
eerror "GCC PGO builds does not support cross-compile."
eerror
				die
			fi

einfo "GCC PATH:  "$(which "${CHOST}-gcc-${gcc_slot}")

			local n_gcda=$(find "${pgo_profile_dir}" -name "*.gcda" 2>/dev/null | wc -l)
			[[ -z "${n_gcda}" ]] && n_gcda=0
			if [[ "${pgo_phase}" =~ ("${PGO_PHASE_PGI}") ]] ; then
				if [[ "${OT_KERNEL_PGO_FLAVOR}" == "GCC_PDO" ]] ; then
					makefile_pgo_phase="GCC_PDI"
				elif [[ "${OT_KERNEL_PGO_FLAVOR}" == "GCC_PGO_CFG" ]] ; then
					makefile_pgo_phase="GCC_PGI_CFG"
				fi
einfo "Building ${pgo_phase}"
				local gcc_slot=$(gcc-major-version)
				local current_abi="LIBDIR_${DEFAULT_ABI}"
				local binutils_pv=$(best_version "sys-devel/binutils" \
					| sed -e "s|sys-devel/binutils-||g")
				binutils_pv=$(ver_cut "1-2" "${binutils_pv}")
				if [[ -n "${GCC_GCOV_DIR}" ]] ; then
					args+=(
						"GCC_GCOV_DIR=${GCC_GCOV_DIR}"
						"GCC_PGO_PHASE=${makefile_pgo_phase}"
						"GCC_PLUGINS_INCLUDE=${GCC_PLUGINS_INCLUDE}"
						"KBUILD_MODPOST_WARN=1"
						"LIBBFD_DIR=${LIBBFD_DIR}"
						"LIBC_DIR=${LIBC_DIR}"
					)
				elif [[ "${arch}" == "x86_64" ]] ; then
					args+=(
						"GCC_GCOV_DIR=${ESYSROOT}/usr/lib/gcc/${CHOST_amd64}/${gcc_slot}"
						"GCC_PGO_PHASE=${makefile_pgo_phase}"
						"GCC_PLUGINS_INCLUDE=${ESYSROOT}/usr/lib/gcc/${CHOST_amd64}/${gcc_slot}/plugin/include"
						"KBUILD_MODPOST_WARN=1"
						"LIBBFD_DIR=${ESYSROOT}/usr/${!current_abi}/binutils/${CHOST_amd64}/${binutils_pv}"
						"LIBC_DIR=${ESYSROOT}/usr/${LIBDIR_amd64}"
					)
				else
eerror
eerror "Unknown arch:  ${arch}"
eerror
eerror "You must define GCC_GCOV_DIR to the absolute path containing libgcov.a."
eerror "You must define GCC_PLUGINS_INCLUDE to the absolute path containing coretypes.h, tsystem.h."
eerror "You must define LIBBFD_DIR to the absolute path containing libbfd.a."
eerror "You must define LIBC_DIR to the absolute path containing libc.a."
eerror
eerror "Only native GCC PGO builds are supported."
eerror
					die
				fi
			elif \
				[[ "${pgo_phase}" =~ ("${PGO_PHASE_PGT}") ]] \
					&& \
				(( ${n_gcda} > 0 )) \
			; then
				pgo_phase="PGO"
				if [[ "${OT_KERNEL_PGO_FLAVOR}" == "GCC_PDO" ]] ; then
					makefile_pgo_phase="GCC_PDO"
				elif [[ "${OT_KERNEL_PGO_FLAVOR}" == "GCC_PGO_CFG" ]] ; then
					makefile_pgo_phase="GCC_PGO_CFG"
				fi
				echo "${pgo_phase}" > "${pgo_phase_statefile}" || die
einfo "Building ${pgo_phase}"
ewarn "If you see \"profile count data file not found\" that is a bug in gcc with name mangling.  If you want to avoid these errors, PGO with clang instead."
				args+=(
					"GCC_PGO_PHASE=${makefile_pgo_phase}"
					"GCC_PGO_PROFILE_DIR=${pgo_profile_dir}"
				)
			elif \
				[[ "${pgo_phase}" =~ ("${PGO_PHASE_PGO}"|"${PGO_PHASE_DONE}") ]] \
					&& \
				[[ -e "${profdata_dpath}" ]] \
			; then
				if [[ "${OT_KERNEL_PGO_FLAVOR}" == "GCC_PDO" && "${PGO_PHASE_PGO}" == "PGO" ]] ; then
					makefile_pgo_phase="GCC_PDO"
				elif [[ "${OT_KERNEL_PGO_FLAVOR}" == "GCC_PGO_CFG" && "${PGO_PHASE_PGO}" == "PGO" ]] ; then
					makefile_pgo_phase="GCC_PGO_CFG"

				elif [[ "${OT_KERNEL_PGO_FLAVOR}" == "GCC_PDO" && "${PGO_PHASE_PGO}" == "DONE" ]] ; then
					makefile_pgo_phase="GCC_PDO"
				elif [[ "${OT_KERNEL_PGO_FLAVOR}" == "GCC_PGO_CFG" && "${PGO_PHASE_PGO}" == "DONE" ]] ; then
					makefile_pgo_phase="GCC_PGO_CFG"
				fi
# For resuming or rebuilding as PDO phase
einfo "Building ${pgo_phase}"
ewarn "If you see \"profile count data file not found\" that is a bug in gcc with name mangling.  If you want to avoid these errors, PGO with clang instead."
				args+=(
					"GCC_PGO_PHASE=${makefile_pgo_phase}"
					"GCC_PGO_PROFILE_DIR=${pgo_profile_dir}"
				)
			elif \
				[[ "${pgo_phase}" =~ ("${PGO_PHASE_PGT}") ]] \
					&& \
				(( ${n_gcda} == 0 )) \
			; then
				if [[ "${OT_KERNEL_PGO_FLAVOR}" == "GCC_PDO" ]] ; then
					makefile_pgo_phase="GCC_PDI"
				elif [[ "${OT_KERNEL_PGO_FLAVOR}" == "GCC_PGO_CFG" ]] ; then
					makefile_pgo_phase="GCC_PGI_CFG"
				fi
				echo "${PGO_PHASE_PGI}" > "${pgo_phase_statefile}" || die
				ot-kernel_set_kconfig_pgo

einfo "Resuming as ${makefile_pgo_phase} since no profile generated"
				local gcc_slot=$(gcc-major-version)
				local current_abi="LIBDIR_${DEFAULT_ABI}"
				local binutils_pv=$(best_version "sys-devel/binutils" \
					| sed -e "s|sys-devel/binutils-||g")
				binutils_pv=$(ver_cut "1-2" "${binutils_pv}")
				if [[ -n "${GCC_GCOV_DIR}" ]] ; then
					args+=(
						"GCC_GCOV_DIR=${GCC_GCOV_DIR}"
						"GCC_PGO_PHASE=${makefile_pgo_phase}"
						"GCC_PLUGINS_INCLUDE=${GCC_PLUGINS_INCLUDE}"
						"KBUILD_MODPOST_WARN=1"
						"LIBBFD_DIR=${LIBBFD_DIR}"
						"LIBC_DIR=${LIBC_DIR}"
					)
				elif [[ "${arch}" == "x86_64" ]] ; then
					args+=(
						"GCC_GCOV_DIR=${ESYSROOT}/usr/lib/gcc/${CHOST_amd64}/${gcc_slot}"
						"GCC_PGO_PHASE=${makefile_pgo_phase}"
						"GCC_PLUGINS_INCLUDE=${ESYSROOT}/usr/lib/gcc/${CHOST_amd64}/${gcc_slot}/plugin/include"
						"KBUILD_MODPOST_WARN=1"
						"LIBBFD_DIR=${ESYSROOT}/usr/${!current_abi}/binutils/${CHOST_amd64}/${binutils_pv}"
						"LIBC_DIR=${ESYSROOT}/usr/${LIBDIR_amd64}"
					)
				else
eerror
eerror "Unknown arch:  ${arch}"
eerror
eerror "You must define GCC_GCOV_DIR to the absolute path containing libgcov.a."
eerror "You must define GCC_PLUGINS_INCLUDE to the absolute path containing coretypes.h, tsystem.h."
eerror "You must define LIBBFD_DIR to the absolute path containing libbfd.a."
eerror "You must define LIBC_DIR to the absolute path containing libc.a."
eerror
eerror "Only native GCC PGO builds are supported."
eerror
					die
				fi
			fi

		fi

einfo "Running:  make all ${args[@]}"
		dodir "${kernel_dir}"
		make all "${args[@]}" || die
	fi
}

# @FUNCTION: ot-kernel_src_compile
# @DESCRIPTION:
# Compiles the userland programs and the kernel
ot-kernel_src_compile() {
	local env_path
	for env_path in $(ot-kernel_get_envs) ; do
		[[ -e "${env_path}" ]] || continue
		ot-kernel_clear_env
		declare -A OT_KERNEL_KCONFIG
		declare -A OT_KERNEL_PKGFLAGS_ACCEPT
		declare -A OT_KERNEL_PKGFLAGS_REJECT
		ot-kernel_load_config
		[[ "${OT_KERNEL_DISABLE}" == "1" ]] && continue
		local extraversion="${OT_KERNEL_EXTRAVERSION}"
		local build_flag="${OT_KERNEL_BUILD}" # Can be 0, 1, true, false, yes, no, nobuild, build, unset
		local config="${OT_KERNEL_CONFIG}"
		local arch="${OT_KERNEL_ARCH}" # ARCH in raw form.
		local default_config="/etc/kernels/kernel-config-${KV_MAJOR_MINOR}-${extraversion}-${arch}"
		[[ -z "${config}" ]] && config="${default_config}"
		local target_triple="${OT_KERNEL_TARGET_TRIPLE}"
		local cpu_sched="${OT_KERNEL_CPU_SCHED}"
		local boot_decomp=$(ot-kernel_get_boot_decompressor)
		local kernel_dir="${OT_KERNEL_KERNEL_DIR:-/boot}"
		[[ "${target_triple}" == "CHOST" ]] && target_triple="${CHOST}"
		[[ "${target_triple}" == "CBUILD" ]] && target_triple="${CBUILD}"
		local cpu_sched_name="cfs"
		ver_test "${KV_MAJOR_MINOR}" "-ge" "6.6" && cpu_sched_name="eevdf"
		[[ -z "${cpu_sched}" ]] && cpu_sched="${cpu_sched_name}"
		ot-kernel_use "rt" && cpu_sched="${cpu_sched_name}"
		[[ -z "${target_triple}" ]] && target_triple="${CHOST}"
		if [[ -z "${build_config}" ]] ; then
			if ot-kernel_is_build ; then
				build_config="1"
			else
				build_config="0"
			fi
		fi
		[[ -z "${extraversion}" ]] && die "extraversion cannot be empty"
		[[ -z "${build_flag}" ]] && die "build_flag cannot be empty"
		[[ -z "${config}" ]] && die "config cannot be empty"
		[[ -z "${arch}" ]] && die "arch cannot be empty"
		[[ -z "${target_triple}" ]] && die "target_triple cannot be empty"
		[[ -z "${cpu_sched}" ]] && die "cpu_sched cannot be empty"

		BUILD_DIR="${WORKDIR}/linux-${UPSTREAM_PV}-${extraversion}"
		local path_config="${BUILD_DIR}/.config"
		cd "${BUILD_DIR}" || die

		# Summary for this compile
einfo
einfo "Compiling with the following:"
einfo
einfo "ARCH:  ${arch}"
einfo "Boot decompressor:  ${boot_decomp}"
einfo "Build flag:  ${build_flag}"
einfo "Config:  ${path_config}"
einfo "EXTRAVERSION:  ${extraversion}"
einfo "Target triple:  ${target_triple}"
einfo

		local args=()
		if [[ -n "${OT_KERNEL_VERBOSITY}" ]] ; then
			# 0=minimal, 1=compiler flags, 2=rebuild reasons
			args+=(
				"V=${OT_KERNEL_VERBOSITY}"
			)
		fi
		local gcc_slot=$(get_gcc_slot)
		gcc_slot="${gcc_slot%_*}"
		local llvm_slot=$(get_llvm_slot)

	# Precondition:  after path_config init
	# Precondition:  ${BUILD_DIR}/.config must exist
		ot-kernel_setup_tc "src_compile"

		ot-kernel_build_tresor_sysfs
		ot-kernel_build_kernel
	done
}



# @FUNCTION: ot-kernel_keep_keys
# @DESCRIPTION:
# Saves keys for external modules
ot-kernel_keep_keys() {
	local d="${T}/keys/${extraversion}-${arch}/certs"
	mkdir -p "${d}" || die
	local files=(
		certs/signing_key.pem		# private key
		certs/signing_key.x509		# public key
		certs/x509.genkey		# key geneneration config file
	)
	cp -a ${files[@]} \
		"${d}" || die
einfo "Wiping keys securely"
	shred -f ${files[@]} || die
	sync
}

# @FUNCTION: ot-kernel_restore_keys
# @DESCRIPTION:
# Restores keys in the certs folder
ot-kernel_restore_keys() {
	local s="${T}/keys/${extraversion}-${arch}/certs"
	local files=(
		"${s}/signing_key.pem"		# private key
		"${s}/signing_key.x509"		# public key
		"${s}/x509.genkey"		# key geneneration config file
	)
	local d="${}"
	cp -a ${files[@]} \
		"${BUILD_DIR}/certs" || die
	chmod 0600 "${BUILD_DIR}/certs/signing_key.pem" || die
einfo "Wiping keys securely"
	shred -f ${files[@]} || die
	sync
}

# @FUNCTION: ot-kernel_gen_iosched_config
# @DESCRIPTION:
# Generates an init script config for iosched
ot-kernel_gen_iosched_config() {
	[[ \
		   "${OT_KERNEL_IOSCHED_OPENRC:-1}" == "1" \
		|| "${OT_KERNEL_IOSCHED_SYSTEMD:-1}" == "1" \
	]] \
	|| return
	_OT_KERNEL_IOSCHED_CONFIG_INSTALL=1
	if [[ "${OT_KERNEL_IOSCHED_OPENRC:-1}" == "1" ]] \
		&& ot-kernel_has_version "sys-apps/openrc" \
		&& ! ot-kernel_has_version "sys-apps/openrc[bash]" ; then
eerror
eerror "Re-emerge sys-apps/openrc[bash]"
eerror
eerror "You may set OT_KERNEL_IOSCHED_OPENRC=0 to disable this requirement/feature."
eerror
		die
	fi
	mkdir -p "${T}/etc/ot-sources/iosched/conf"

	local salt=$(dd if=/dev/random bs=40 count=1 2>/dev/null | sha256sum | cut -f 1 -d " ")

################################################################################
	cat <<EOF > "${T}/etc/ot-sources/iosched/conf/${UPSTREAM_PV}-${extraversion}-${arch}" || die
# See metadata.xml (or epkginfo -x ${PN}::oiledmachine-overlay) for details
IOSCHED_OVERRIDES="${OT_KERNEL_IOSCHED_OVERRIDE}"

# Produced from:
# SALT="..." ; t="ata-XXX_XXXXXXXX-XXXXXXX_XX-XXXXXXXXXXXX;\${SALT}" ; echo "\${t}" | sha256sum | cut -f 1 -d " "
# sha256sum, sha384sum, sha512sum supported
# "echo \${t}" and "echo -n \${t}" supported
IOSCHED_ANON_OVERRIDES=""

# Changing this means to redo all anon ids in IOSCHED_ANON_OVERRIDES so don't
# change it if already set.  This value prevents from brute force dictionary
# lookup.
SALT="${salt}"

IOSCHED_HDD="${hdd_iosched}" # Do not change
IOSCHED_SSD="${ssd_iosched}" # Do not change

HW_RAID="${OT_KERNEL_HWRAID:-0}"
EOF
################################################################################
}

# @FUNCTION: ot-kernel_get_my_arch
# @INTERNAL
# @DESCRIPTION:
# Gets the /usr/src/linux/arch folder name from OT_KERNEL_ARCH in raw form.
ot-kernel_get_my_arch() {
	local arch="${1}"
	case "${arch}" in
		parisc64)
			echo "parisc" ;;
		sparc32|sparc64)
			echo "sparc" ;;
		x86_64|i386)
			echo "x86" ;;
		sh64)
			echo "sh" ;;
		tilepro|tilegx)
			echo "tile" ;;
		*)
			echo "${arch}" ;;
	esac
}

# @FUNCTION: ot-kernel_prune_arches
# @DESCRIPTION:
# Deletes source code for other arches in the arch folder from ${BUILD_DIR}.
ot-kernel_prune_arches() {
	local is_final="${1}"
	local my_arch=$(ot-kernel_get_my_arch "${OT_KERNEL_ARCH}")
	local all_arches=($(ls arch \
		| sed -e "/Kconfig/d"))
	local arch
	for arch in ${all_arches[@]} ; do
		[[ "${arch}" =~ "${my_arch}" ]] && continue
einfo "Pruning ${arch} from ${extraversion}"
		rm -rf "arch/${arch}"
	done
	if ! [[ -e "arch/${my_arch}" ]] ; then
eerror "arch/${my_arch} is not supported"
		die
	fi
}

# @FUNCTION: ot-kernel_is_full_sources_required
# @DESCRIPTION:
# Check if sources required.  This is because of possible varations.
ot-kernel_is_full_sources_required() {
	if [[ "${OT_KERNEL_EXTERNAL_MODULES}" == "1" ]] ; then
		return 0
	elif [[ "${OT_KERNEL_INSTALL_SOURCE_CODE:-1}" =~ ("1"|"y") ]] ; then
		return 0
	elif ot-kernel-pkgflags_has_external_module ; then
		return 0
	fi
	return 1
}

# @FUNCTION: ot-kernel_add_amdgpu_wrapper
# @DESCRIPTION:
# Add a wrapper for install of vanilla amdgpu kernel driver as a fallback.
ot-kernel_add_amdgpu_wrapper() {
# For multiple slot support.
dodir "/usr/bin"
cat <<EOF > "${ED}/usr/bin/install-amdgpu-kernel-module-for-${PV}-${extraversion}.sh"
#!/bin/bash
echo "Switching to the vanilla amdgpu kernel module for \${kernel_release}"
kernel_release="${canonical_target}"
modules_path="/lib/modules/\${kernel_release}"

KERNEL_MODULES=(
	"amdgpu /kernel/drivers/gpu/drm/amd/amdgpu"
)

# Entries from all versions of the amdgpu-dkms driver and the vanilla amdgpu kernel driver.
_DKMS_MODULES=(
	"amdgpu /kernel/drivers/gpu/drm/amd/amdgpu"
	"amdttm /kernel/drivers/gpu/drm/ttm"
	"amdkcl /kernel/drivers/gpu/drm/amd/amdkcl"
	"amd-sched /kernel/drivers/gpu/drm/scheduler"
	"amddrm_ttm_helper /kernel/drivers/gpu/drm"
	"amddrm_buddy /kernel/drivers/gpu/drm"
	"amdxcp /kernel/drivers/gpu/drm/amd/amdxcp"
)

IFS=\$'\n'

for x in \${_DKMS_MODULES[@]} ; do
	built_name=\$(echo "\${x}" | cut -f 1 -d " ")
	dest_location=\$(echo "\${x}" | cut -f 2 -d " ")
	rm -fv "\${modules_path}\${dest_location}/\${built_name}.ko"*
done

for x in \${KERNEL_MODULES[@]} ; do
	built_name=\$(echo "\${x}" | cut -f 1 -d " ")
	dest_location=\$(echo "\${x}" | cut -f 2 -d " ")
	FN=(
		"\${built_name}.ko"
		"\${built_name}.ko.gz"
		"\${built_name}.ko.xz"
		"\${built_name}.ko.zst"
	)
	for fn in \${FN[@]} ; do
		if [[ -e "/lib/modules-amdgpu/\${kernel_release}/\${dest_location}/\${fn}" ]] ; then
			mkdir -p "\${modules_path}\${dest_location}"
			rm -f "\${modules_path}\${dest_location}/\${built_name}.ko"{,.gz,.xz,.zst}
			cp -a "/lib/modules-amdgpu/\${kernel_release}/\${dest_location}/\${fn}" "\${modules_path}\${dest_location}"
		fi
	done
done

IFS=\$' \t\n'

echo "Updating /lib/modules/\${kernel_release}/module.dep for \`modprobe amdgpu\`"
depmod -a \${kernel_release}
EOF
	fperms 0750 "/usr/bin/install-amdgpu-kernel-module-for-${PV}-${extraversion}.sh"
}

# @FUNCTION: ot-kernel_slotify_amdgpu
# @DESCRIPTION:
# Backup the amdgpu modules as a fallback for the amdgpu-dkms ebuild.
ot-kernel_slotify_amdgpu() {
	local KERNEL_MODULES=(
		"amdgpu /kernel/drivers/gpu/drm/amd/amdgpu"
	)
	local canonical_target="${UPSTREAM_PV}-${extraversion}-${arch}" # ex. 6.6.0-builder-${arch}
	local x
	IFS=$'\n'
	for x in "${KERNEL_MODULES[@]}" ; do
		local built_name=$(echo "${x}" | cut -f 1 -d " ")
		local dest_location=$(echo "${x}" | cut -f 2 -d " ")
		local FN=(
			"${built_name}.ko"
			"${built_name}.ko.gz"
			"${built_name}.ko.xz"
			"${built_name}.ko.zst"
		)
		local fn
		for fn in "${FN[@]}" ; do
			if [[ -e "${ED}/lib/modules/${canonical_target}${dest_location}/${fn}" ]] ; then
				dodir "/lib/modules-amdgpu/${canonical_target}${dest_location}"
				cp -a \
					"${ED}/lib/modules/${canonical_target}${dest_location}/${fn}" \
					"${ED}/lib/modules-amdgpu/${canonical_target}${dest_location}"
			fi
		done
	done
	IFS=$' \t\n'
}

# @FUNCTION: ot-kernel_install_tcca
# @DESCRIPTION:
# Configure and install tcca
ot-kernel_install_tcca() {
	OT_KERNEL_TCP_CONGESTION_CONTROLS=$(_ot-kernel_set_kconfig_get_init_tcp_congestion_controls)
	if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT:-1}" == "1" \
		&& -n "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" ]] ; then
		# Each kernel config may have different a combo.

		local default_tcca=$(ot-kernel_get_tcp_congestion_controls_default)

		_tcc_intra_dc() {
	# Max throughput sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "dctcp" ]] ; then
				tcc="dctcp"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}
		local tcca_intra_dc=$(_tcc_intra_dc)

		_tcc_inter_dc() {
	# Max throughput sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "pcc" ]] ; then
				tcc="pcc"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "illinois" ]] ; then
				tcc="illinois"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}
		local tcca_inter_dc=$(_tcc_inter_dc)

		_tcc_satellite() {
	# Max throughput sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "pcc" ]] ; then
				tcc="pcc"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "hybla" ]] ; then
				tcc="hybla"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}
		local tcca_satellite=$(_tcc_satellite)

		_tcc_wireless() {
	# Max throughput sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "pcc" ]] ; then
				tcc="pcc"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "westwood" ]] ; then
				tcc="westwood"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "veno" ]] ; then
				tcc="veno"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "vegas" ]] ; then
				tcc="vegas"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}
		local tcca_wireless=$(_tcc_wireless)

		_tcc_high_bdp() {
	# Max throughput sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "pcc" ]] ; then
				tcc="pcc"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "htcp" ]] ; then
				tcc="htcp"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "cubic" ]] ; then
				tcc="cubic"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bic" ]] ; then
				tcc="bic"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}
		local tcca_high_bdp=$(_tcc_high_bdp)


		_tcc_hs_fair() { # Home server
			local tcc
	# Max Jain sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "vegas" ]] ; then
				tcc="vegas"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "hstcp" ]] ; then
				tcc="highspeed"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "htcp" ]] ; then
				tcc="htcp"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "illinois" ]] ; then
				tcc="illinois"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "hybla" ]] ; then
				tcc="hybla"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bic" ]] ; then
				tcc="bic"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "westwood" ]] ; then
				tcc="westwood"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "reno" ]] ; then
				tcc="reno"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "yeah" ]] ; then
				tcc="yeah"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "veno" ]] ; then
				tcc="veno"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "cubic" ]] ; then
				tcc="cubic"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr2"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr"( |$) ]] ; then
				tcc="bbr"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}
		local tcca_hs_fair=$(_tcc_hs_fair)

		_tcc_mobile() { # Smartphone, road or subway
			local tcc
	# Throughput sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr2"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr"( |$) ]] ; then
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "ct2cp" ]] ; then
				tcc="c2tcp"
			fi
			echo "${tcc}"
		}
		local tcca_mobile=$(_tcc_mobile)

		_tcc_hs_realtime() { # Home server
			local tcc
	# Low latency sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr"( |$) ]] ; then
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "westwood" ]] ; then
				tcc="westwood"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "cubic" ]] ; then
				tcc="cubic"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}
		local tcca_hs_realtime=$(_tcc_hs_realtime)

		_tcc_hs_throughput() { # Home server
			local tcc
	# Max throughput sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "pcc" ]] ; then
				tcc="pcc"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "westwood" ]] ; then
				tcc="westwood"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "hstcp" ]] ; then
				tcc="highspeed"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "illinois" ]] ; then
				tcc="illinois"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "cubic" ]] ; then
				tcc="cubic"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "htcp" ]] ; then
				tcc="htcp"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "hybla" ]] ; then
				tcc="hybla"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bic" ]] ; then
				tcc="bic"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "reno" ]] ; then
				tcc="reno"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr"( |$) ]] ; then
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr2"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "yeah" ]] ; then
				tcc="yeah"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "veno" ]] ; then
				tcc="veno"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "vegas" ]] ; then
				tcc="vegas"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}
		local tcca_hs_throughput=$(_tcc_hs_throughput)


		# UCDC - ultra cap data center O(100,000) - top 500 supercomputers
		# HCDC - high cap data center O(10,000) - big tech
		# MCDC - mid cap data center O(1,000) - university super computer
		# LCDC - low cap data center O(100) - university HPC/ML/DL

		_tcc_lcdc_fair() {
			local tcc
	# Max Jain sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "dctcp" ]] ; then
				tcc="dctcp"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr2"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}

		_tcc_lcdc_realtime() {
			local tcc
	# Low latency sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "dctcp" ]] ; then
				tcc="dctcp"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}

		_tcc_lcdc_throughput() {
			local tcc
	# Max throughput sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "dctcp" ]] ; then
				tcc="dctcp"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr"( |$) ]] ; then
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr2"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}


		_tcc_mcdc_fair() {
			local tcc
	# Max Jain sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr2"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "dctcp" ]] ; then
				tcc="dctcp"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}

		_tcc_mcdc_realtime() {
			local tcc
	# Low latency sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "dctcp" ]] ; then
				tcc="dctcp"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}

		_tcc_mcdc_throughput() {
			local tcc
	# Max throughput sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "dctcp" ]] ; then
				tcc="dctcp"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr"( |$) ]] ; then
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr2"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}

		local tcca_lcdc_fair=$(_tcc_lcdc_fair)
		local tcca_lcdc_realtime=$(_tcc_lcdc_realtime)
		local tcca_lcdc_throughput=$(_tcc_lcdc_throughput)

		local tcca_mcdc_fair=$(_tcc_mcdc_fair)
		local tcca_mcdc_realtime=$(_tcc_mcdc_realtime)
		local tcca_mcdc_throughput=$(_tcc_mcdc_throughput)

		local tcca_hcdc_fair=$(_tcc_mcdc_fair)
		local tcca_hcdc_realtime=$(_tcc_mcdc_realtime)
		local tcca_hcdc_throughput=$(_tcc_mcdc_throughput)

		local tcca_ucdc_fair=$(_tcc_mcdc_fair)
		local tcca_ucdc_realtime=$(_tcc_mcdc_realtime)
		local tcca_ucdc_throughput=$(_tcc_mcdc_throughput)

		_tcc_streaming() {
			local tcc
	# Low latency sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr2"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr"( |$) ]] ; then
				tcc="bbr"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}
		local tcca_streaming=$(_tcc_streaming)

	# Minimized RTT variation
	# Jitter is about under the average RTT/2.  If the average RTT is > 60, it is not suitable.
	# We prune the edge cases that vacillate at average RTT 60 for a deterministic outcome.
	# Properties sought:
	# < 1% packet loss
	# > 70% throughput for higher video bitrate access
	# < 60ms avg RTTs
		_tcc_low_jitter() {
			local tcc
			local requirements="${1}"
	# Max throughput sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "c2tcp" && ! "${requirements}" =~ "m" ]] ; then # Only when target delay is <= 60 ms
				tcc="c2tcp"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr" && "${requirements}" =~ ("a"|"m"|"v") ]] ; then
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "cdg" && ! "${requirements}" =~ "m" ]] ; then
				tcc="cdg"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "pcc" && ! "${requirements}" =~ "m" ]] ; then
				tcc="pcc"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "nv" && ! "${requirements}" =~ "m" && "${requirements}" =~ "a" ]] ; then # For audio only
				tcc="nv"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}

		# It should not be loss based.
		_tcc_low_latency() {
			local tcc
	# Lowest latency sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "pcc" ]] ; then # 21.09
				tcc="pcc"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "nv" ]] ; then # 21.18
				tcc="nv"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "nv" ]] ; then # 21.18
				tcc="nv"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "cdg" ]] ; then # 25
				tcc="nv"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr2"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr"( |$) ]] ; then # 50
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "yeah" ]] ; then # 60
				tcc="yeah"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "vegas" ]] ; then # 84
				tcc="vegas"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}

		_tcc_resil() {
	# The idea is to maintain close to link capacity before ingest.
	# Sought properties:
	# Near link capacity at 5% loss or more
	# Sorted by incast avoidance relative to packet loss.
			local tcc
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr" ]] ; then
	# Avoids incast at ~15% loss
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "pcc" ]] ; then
	# Avoids incast at ~4% loss
				tcc="pcc"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}

		local tcca_music=$(_tcc_streaming)
		local tcca_podcast=$(_tcc_streaming)
		local tcca_streaming=$(_tcc_streaming)

		local tcca_broadcast_home=$(_tcc_low_jitter "av")
		local tcca_broadcast_mobile=$(_tcc_low_jitter "amv")
		local tcca_video_chat=$(_tcc_low_jitter "av")
		local tcca_voip=$(_tcc_low_jitter "a")

		local tcca_gaming=$(_tcc_low_latency)
		local tcca_social_games=$(_tcc_low_latency)

		local tcca_resil=$(_tcc_resil)

		# sendrate ~ avg throughput based on self clocking.
		# Sorted by completion time, then avg send rate
		_tcc_send_rate() {
			local tcc
	# Send max throughput sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "pcc" ]] ; then
				tcc="pcc"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "westwood" ]] ; then
				tcc="westwood"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "hstcp" ]] ; then
				tcc="highspeed"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "illinois" ]] ; then
				tcc="illinois"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "cubic" ]] ; then
				tcc="cubic"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "htcp" ]] ; then
				tcc="htcp"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "hybla" ]] ; then
				tcc="hybla"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bic" ]] ; then
				tcc="bic"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "reno" ]] ; then
				tcc="reno"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr3" ]] ; then
				tcc="bbr3"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr"( |$) ]] ; then
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr2" ]] ; then
				tcc="bbr2"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "yeah" ]] ; then
				tcc="yeah"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "veno" ]] ; then
				tcc="veno"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "vegas" ]] ; then
				tcc="vegas"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}
		local tcca_file=$(_tcc_send_rate)
		local tcca_p2p=$(_tcc_send_rate)
		local tcca_podcast_upload=$(_tcc_send_rate)
		local tcca_torrent=$(_tcc_send_rate)
		local tcca_video_upload=$(_tcc_send_rate)

		_tcc_green() {
			local tcc
	# Minimal joule sorted
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "bbr"( |$) ]] ; then
				tcc="bbr"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "westwood" ]] ; then
				tcc="westwood"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "hstcp" ]] ; then
				tcc="highspeed"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "scalable" ]] ; then
				tcc="scalable"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "reno" ]] ; then
				tcc="reno"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "vegas" ]] ; then
				tcc="vegas"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "dctcp" ]] ; then
				tcc="dctcp"
			elif [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "cubic" ]] ; then
				tcc="cubic"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}

		local tcca_green=$(_tcc_green)

		_tcc_bgdl() {
			local tcc
			if [[ "${OT_KERNEL_TCP_CONGESTION_CONTROLS}" =~ "lp" ]] ; then
				tcc="lp"
			else
				tcc="${default_tcca}" # Fallback to unbreak
			fi
			echo "${tcc}"
		}
		local tcca_bgdl=$(_tcc_bgdl)

		tcca_elevate_priv="none" # Same as already root
		if ot-kernel_has_version "sys-auth/polkit" ; then
			tcca_elevate_priv="polkit"
		elif ot-kernel_has_version "app-admin/sudo" ; then
			tcca_elevate_priv="sudo"
		fi

		cat <<EOF > "${T}/tcca.conf" || die
# Client
TCCA_BGDL="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BGDL:-${tcca_bgdl}}"
TCCA_BROADCAST_MOBILE="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BROADCAST_MOBILE:-${tcca_broadcast_mobile}}"
TCCA_BROADCAST_HOME="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_BROADCAST_HOME:-${tcca_broadcast_home}}"
TCCA_FILE="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_FILE:-${tcca_file}}"
TCCA_GAMING="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_GAMING:-${tcca_gaming}}"
TCCA_GREEN="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_GREEN:-${tcca_green}}"
TCCA_MUSIC="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MUSIC:-${tcca_music}}"
TCCA_P2P="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_P2P:-${tcca_p2p}}"
TCCA_PODCAST="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_PODCAST:-${tcca_podcast}}"
TCCA_PODCAST_UPLOAD="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_PODCAST_UPLOAD:-${tcca_podcast_upload}}"
TCCA_RESIL="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_RESIL:-${tcca_resil}}"
TCCA_SOCIAL_GAMES="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_SOCIAL_GAMES:-${tcca_social_games}}"
TCCA_STREAMING="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_STREAMING:-${tcca_streaming}}"
TCCA_TORRENT="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_TORRENT:-${tcca_torrent}}"
TCCA_VIDEO_CHAT="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_VIDEO_CHAT:-${tcca_video_chat}}"
TCCA_VIDEO_UPLOAD="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_VIDEO_UPLOAD:-${tcca_video_upload}}"
TCCA_VOIP="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_VOIP:-${tcca_voip}}"
TCCA_WWW="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_WWW:-${tcca_www}}"

# Home server
TCCA_HS_FAIR="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HS_FAIR:-${tcca_hs_fair}}"
TCCA_HS_REALTIME="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HS_REALTIME:-${tcca_hs_realtime}}"
TCCA_HS_THROUGHPUT="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HS_THROUGHPUT:-${tcca_hs_throughput}}"

# Intra datacenter refined
TCCA_LCDC_FAIR="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_LCDC_FAIR:-${tcca_lcdc_fair}}"
TCCA_LCDC_REALTIME="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_LCDC_REALTIME:-${tcca_lcdc_realtime}}"
TCCA_LCDC_THROUGHPUT="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_LCDC_THROUGHPUT:-${tcca_lcdc_throughput}}"
TCCA_MCDC_FAIR="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MCDC_FAIR:-${tcca_mcdc_fair}}"
TCCA_MCDC_REALTIME="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MCDC_REALTIME:-${tcca_mcdc_realtime}}"
TCCA_MCDC_THROUGHPUT="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MCDC_THROUGHPUT:-${tcca_mcdc_throughput}}"
TCCA_HCDC_FAIR="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HCDC_FAIR:-${tcca_hcdc_fair}}"
TCCA_HCDC_REALTIME="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HCDC_REALTIME:-${tcca_hcdc_realtime}}"
TCCA_HCDC_THROUGHPUT="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HCDC_THROUGHPUT:-${tcca_hcdc_throughput}}"
TCCA_UCDC_FAIR="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_UCDC_FAIR:-${tcca_ucdc_fair}}"
TCCA_UCDC_REALTIME="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_UCDC_REALTIME:-${tcca_ucdc_realtime}}"
TCCA_UCDC_THROUGHPUT="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_UCDC_THROUGHPUT:-${tcca_ucdc_throughput}}"

# General
TCCA_HIGH_BDP="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_HIGH_BDP:-${tcca_high_bdp}}"
TCCA_INTER_DC="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_INTER_DC:-${tcca_inter_dc}}"
TCCA_INTRA_DC="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_INTRA_DC:-${tcca_intra_dc}}"
TCCA_MOBILE="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_MOBILE:-${tcca_mobile}}"
TCCA_SATELLITE="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_SATELLITE:-${tcca_satellite}}"
TCCA_WIRELESS="${OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_WIRELESS:-${tcca_wireless}}"
TCCA_ELEVATE_PRIV="${tcca_elevate_priv}"
EOF
		cat "${FILESDIR}/tcca" > "${T}/tcca" || die
		sed -i -e "s|__EXTRAVERSION__|${extraversion}|" "${T}/tcca" || die
		sed -i -e "s|__PV__|${MY_PV}|" "${T}/tcca" || die
		sed -i -e "s|__ARCH__|${arch}|" "${T}/tcca" || die
		insinto "/etc"
		newins "${T}/tcca.conf" "tcca-${UPSTREAM_PV}-${extraversion}-${arch}.conf"
		_OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_INSTALL=1
	fi

	if         in_iuse "c2tcp" \
		|| in_iuse "deepcc" \
		|| in_iuse "orca" ; then
		if         ot-kernel_use "c2tcp" \
			|| ot-kernel_use "deepcc" \
			|| ot-kernel_use "orca" ; then
			if [[ "${C2TCP_MAJOR_VER}" == "2" ]] ; then
				docinto "licenses"
				dodoc "${EDISTDIR}/copyright.c2tcp.${C2TCP_COMMIT:0:7}"
			fi
		fi
	fi
}

# @FUNCTION: ot-kernel_install_iosched_scripts
# @DESCRIPTION:
# Install iosched scripts
ot-kernel_install_iosched_scripts() {
	if [[ \
		   "${OT_KERNEL_IOSCHED_OPENRC:-1}" == "1" \
		|| "${OT_KERNEL_IOSCHED_SYSTEMD:-1}" == "1" \
	]] ; then
einfo "Installing iosched script settings"
		insinto "/etc/ot-sources/iosched/conf"
		doins "${T}/etc/ot-sources/iosched/conf/${UPSTREAM_PV}-${extraversion}-${arch}"
	fi
}


# @FUNCTION: ot-kernel_fix_modules
# @DESCRIPTION:
# Fix modules folders
ot-kernel_fix_modules() {
	local NC_VERSION=""
	if [[ -n "${RC_PV}" ]] ; then
		NC_VERSION="${KV_MAJOR_MINOR}-${RC_PV}"
	else
		NC_VERSION="${KV_MAJOR_MINOR}"
	fi

	[[ -e "${ED}/usr/src/linux-${UPSTREAM_PV}-${extraversion}/include/config/kernel.release" ]] || die
	local non_canonical_target1="${NC_VERSION}-${extraversion}-${arch}" # ex. 6.6-builder-${arch}
	local non_canonical_target2="${NC_VERSION}-${extraversion}" # ex. 6.6-builder
	local non_canonical_target3="${UPSTREAM_PV}-${extraversion}" # ex. 6.6.0-builder
	local non_canonical_target4="${MY_PV}-${extraversion}" # ex. 6.6.8-builder
	local non_canonical_target5="${MY_PV}-${arch}" # ex. 6.6.8-${arch}
	local canonical_target="${UPSTREAM_PV}-${extraversion}-${arch}" # ex. 6.6.0-builder-${arch}

	mkdir -p "${ED}/lib/modules/${canonical_target}"
	if [[ -e "${ED}/lib/modules/${non_canonical_target1}" ]] ; then
		cp -a \
			"${ED}/lib/modules/${non_canonical_target1}/"* \
			"${ED}/lib/modules/${canonical_target}" \
			|| die
		rm -rf "${ED}/lib/modules/${non_canonical_target1}" \
			|| true
	fi
	if [[ -e "${ED}/lib/modules/${non_canonical_target2}" ]] ; then
		cp -a \
			"${ED}/lib/modules/${non_canonical_target2}/"* \
			"${ED}/lib/modules/${canonical_target}" \
			|| die
		rm -rf "${ED}/lib/modules/${non_canonical_target2}" \
			|| true
	fi
	if [[ -e "${ED}/lib/modules/${non_canonical_target3}" ]] ; then
		cp -a \
			"${ED}/lib/modules/${non_canonical_target3}/"* \
			"${ED}/lib/modules/${canonical_target}" \
			|| die
		rm -rf "${ED}/lib/modules/${non_canonical_target3}" \
			|| true
	fi
	if [[ -e "${ED}/lib/modules/${non_canonical_target4}" ]] ; then
		cp -a \
			"${ED}/lib/modules/${non_canonical_target4}/"* \
			"${ED}/lib/modules/${canonical_target}" \
			|| die
		rm -rf "${ED}/lib/modules/${non_canonical_target4}" \
			|| true
	fi
	if [[ -e "${ED}/lib/modules/${non_canonical_target5}" ]] ; then
		cp -a \
			"${ED}/lib/modules/${non_canonical_target5}/"* \
			"${ED}/lib/modules/${canonical_target}" \
			|| die
		rm -rf "${ED}/lib/modules/${non_canonical_target5}" \
			|| true
	fi

	rm -rf "${ED}/lib/modules/${canonical_target}/build" \
		|| true
	rm -rf "${ED}/lib/modules/${canonical_target}/source" \
		|| true

	dosym \
		"/usr/src/linux-${UPSTREAM_PV}-${extraversion}" \
		"/lib/modules/${canonical_target}/build"
	dosym \
		"/usr/src/linux-${UPSTREAM_PV}-${extraversion}" \
		"/lib/modules/${canonical_target}/source"
}

# @FUNCTION: ot_kernel_install_logos
# @DESCRIPTION:
# Install logos
ot_kernel_install_logos() {
	cd "${BUILD_DIR}" || die
	local logo_license_path=$(find "drivers/video/logo" \
		-name "logo_custom_*.*.license" \
		2>/dev/null)
	if [[ -n "${logo_license_path}" && -e "${logo_license_path}" ]] ; then
		insinto "/usr/share/${PN}/${MY_PV}-${extraversion}/licenses/logo"
		doins "${logo_license_path}"
		if [[ -n "${OT_KERNEL_LOGO_FOOTNOTES}" ]] ; then
			echo "${OT_KERNEL_LOGO_FOOTNOTES}" > "${T}/logo_footnotes" || die
			doins "${T}/logo_footnotes"
		fi
	fi
}

# @FUNCTION: ot_kernel_fix_kernel_release
# @DESCRIPTION:
# Fixes the kernel.release file
ot_kernel_fix_kernel_release() {
	# kernel.release is used by genkernel.
	# The file generated is missing the arch so replace it with ours.
	# Add for genkernel because mrproper erases it
	mkdir -p "include/config" || die
	echo \
		"${UPSTREAM_PV}-${extraversion}-${arch}" \
			> \
		"include/config/kernel.release" \
		|| die
}

# @FUNCTION: ot-kernel_fix_certs_permissions
# @DESCRIPTION:
# Fix the certs file permissions
ot-kernel_fix_certs_permissions() {
	local cert
	for cert in $(find "certs" -type f) ; do
		fperms 600 "/usr/src/linux-${UPSTREAM_PV}-${extraversion}/${cert}"
	done
}

# @FUNCTION: ot-kernel_install_genkernel_required
# @DESCRIPTION:
# Install genkernel required files
ot-kernel_install_genkernel_required() {
	if ! [[ "${OT_KERNEL_INSTALL_SOURCE_CODE:-1}" =~ ("1"|"y") ]] ; then
		# No longer building (binary only)
		rm -f "arch/um/scripts/Makefile.rules"
	fi

	cd "${BUILD_DIR}" || die

	# Required for genkernel
	insinto "/usr/src/linux-${UPSTREAM_PV}-${extraversion}"
	doins "Makefile" # Also required for linux-info.eclass: getfilevar() VARNAME ${KERNEL_MAKEFILE}
	insinto "/usr/src/linux-${UPSTREAM_PV}-${extraversion}/include/config"
	doins "include/config/kernel.release"

	# Required for building external modules
	insinto "/usr/src/linux-${UPSTREAM_PV}-${extraversion}/certs"
	ls "certs/"*".pem" >/dev/null 2>&1 \
		&& doins "certs/"*".pem"
	ls "certs/"*".x509" >/dev/null 2>&1 \
		&& doins "certs/"*".x509"
	ls "certs/"*".genkey" >/dev/null 2>&1 \
		&& doins "certs/"*".genkey"

	# Add files to pass version and kernel config checks for linux-info.eclass.
	# Required for linux-info.eclass: getfilevar() VARNAME ${KERNEL_MAKEFILE}
	local ed_kernel_path="${ED}/usr/src/linux-${UPSTREAM_PV}-${extraversion}"
	insinto "/usr/src/linux-${UPSTREAM_PV}-${extraversion}/scripts"
	doins "scripts/Kbuild.include"
	doins "scripts/Makefile.extrawarn"
	doins "scripts/subarch.include"
	local path
	for path in $(find "arch/"* -maxdepth 1 -name "Makefile") ; do
		insinto "/usr/src/linux-${UPSTREAM_PV}-${extraversion}/"$(dirname "${path}")
		doins "${path}"
	done
}

# @FUNCTION: ot_kernel_serialize_pgo_state
# @DESCRIPTION:
# Saves the pgo state
ot_kernel_serialize_pgo_state() {
	local pgo_phase # pgophase file
	if [[ -n "${FORCE_PGO_PHASE}" ]] ; then
		pgo_phase="${FORCE_PGO_PHASE}"
	elif [[ ! -e "${pgo_phase_statefile}" ]] ; then
		pgo_phase="${PGO_PHASE_PGI}"
	else
		pgo_phase=$(cat "${pgo_phase_statefile}")
	fi
	# Convert deprecated
	[[ "${pgo_phase}" == "PDI" ]] && pgo_phase="PGI"
	[[ "${pgo_phase}" == "PDT" ]] && pgo_phase="PGT"
	[[ "${pgo_phase}" == "PDO" ]] && pgo_phase="PGO"
	[[ "${pgo_phase}" == "PD0" ]] && pgo_phase="PG0"
	local pgo_phase_statefile=""
	if in_iuse "clang" && ot-kernel_use "clang" && use pgo && ot-kernel_use "pgo" ; then
		if [[ "${CLANG_PGO_SUPPORTED}" == "1" ]] ; then
			pgo_phase_statefile="${WORKDIR}/pgodata/${extraversion}-${arch}/llvm/pgophase"
		fi
	elif use pgo && ot-kernel_use "pgo" ; then
		pgo_phase_statefile="${WORKDIR}/pgodata/${extraversion}-${arch}/gcc/pgophase"
	fi
	if [[ -n "${pgo_phase_statefile}" ]] ; then
		mkdir -p $(dirname "${pgo_phase_statefile}")
		if [[ "${pgo_phase}" == "${PGO_PHASE_PGI}" ]] ; then
			echo "${PGO_PHASE_PGT}" > "${pgo_phase_statefile}" || die
		elif [[ "${pgo_phase}" == "${PGO_PHASE_PGO}" ]] ; then
			echo "${PGO_PHASE_DONE}" > "${pgo_phase_statefile}" || die
		fi
	fi
}

# @FUNCTION: ot-kernel_strink_install
# @DESCRIPTION:
# Shrink install by pruning
ot-kernel_strink_install() {
	if [[ "${OT_KERNEL_PRUNE_EXTRA_ARCHES}" == "1" ]] \
		&& ! [[ "${OT_KERNEL_INSTALL_SOURCE_CODE:-1}" =~ ("1"|"y") ]] ; then
		# This is allowed if no external modules.

		# Prune all config arches
		# Prune now for a faster source code install or header preservation

		# Preserve build files because they are mostly unconditional includes.
		# Save arch/um/scripts/Makefile.rules for make mrproper.
		cp --parents -a arch/um/scripts/Makefile.rules \
			"${T}/pruned" || die
		ot-kernel_prune_arches
		# Restore arch/um/scripts/Makefile.rules for make mrproper.
		cp -aT "${T}/pruned" \
			"${BUILD_DIR}" || die
		rm -rf $(find "arch" -name "Kconfig*") # Delete if not using any make *config.
	fi

	if [[ "${OT_KERNEL_PRESERVE_HEADER_NOTICES:-0}" == "1" ]] \
		&& ! [[ "${OT_KERNEL_INSTALL_SOURCE_CODE:-1}" =~ ("1"|"y") ]] ; then
		local last_version=$(best_version "=sys-kernel/${PN}-${KV_MAJOR_MINOR}*" \
			| sed -e "s|sys-kernel/${PN}-||g")
		local license_preserve_path_src="/usr/share/${PN}/${last_version}-${extraversion}/licenses"
		local license_preserve_path_dest="/usr/share/${PN}/${MY_PV}-${extraversion}/licenses"
		dodir "${license_preserve_path_dest}"
		if [[ "${OT_KERNEL_PRESERVE_HEADER_NOTICES_CACHED:-1}" == "1" \
			&& -e "${license_preserve_path_src}" ]] ; then
ewarn "Preserving copyright notices (cached)."
			cp -aT "${license_preserve_path_src}" \
				"${ED}/${license_preserve_path_dest}" || die
		else
ewarn "Preserving copyright notices.  This may take hours."
			cat "${FILESDIR}/header-preserve-kernel" \
				> "${BUILD_DIR}/header-preserve-kernel" || die
			pushd "${BUILD_DIR}" >/dev/null 2>&1 || die
				export MULTI_HEADER_DEST_PATH="${ED}/${license_preserve_path_dest}"
				chmod +x header-preserve-kernel || die
				./header-preserve-kernel || die
			popd >/dev/null 2>&1 || die
		fi
	fi
}

# @FUNCTION: ot-kernel_push_clean
# @DESCRIPTION:
# Save files before wiped by mrproper.
ot-kernel_push_clean() {
	save_paths=(
	# For module checks in linux-mod-r1.eclass.
		"Module.symvers"

	# Save generated headers
		"include/generated"
		"tools/virtio/generated"
		"tools/testing/radix-tree/generated"
		"tools/net/ynl/generated"

	# For app-emulation/virtualbox-modules
		"include/config"
		"include/generated"
		"scripts"
		"scripts/basic/fixdep"
		"scripts/genksyms/genksyms"
		"scripts/mod/modpost"
	)

	local arches=(
		$(ls "arch")
	)
	local _arch # arch already defined
	for _arch in "${arches[@]}" ; do
	# Save generated headers, required for app-emulation/virtualbox-modules
		save_paths+=(
			"arch/${_arch}/include/generated"
#			"arch/${_arch}/include/generated/asm/rwonce.h"
		)
	done

	local path
	for path in "${save_paths[@]}" ; do
		[[ -e "${path}" ]] || continue
		if [[ -d "${path}" ]] ; then
			mkdir -p "${cache}/${path}" || true
			cp -aT "${path}" "${cache}/${path}" || true
		elif [[ -f "${path}" || -x "${path}" ]] ; then
			local d=$(dirname "${path}")
			if [[ "${d}" == "." ]] ; then
				cp -a "${path}" "${cache}" || true
			else
				mkdir -p "${cache}/${d}" || true
				cp -a "${path}" "${cache}/${d}" || true
			fi
		fi
	done
}

# @FUNCTION: ot-kernel_pop_clean
# @DESCRIPTION:
# Restore the important files
ot-kernel_pop_clean() {
	cp -aT "${cache}" ./ || true
	rm -rf "${cache}" || true
}

# @FUNCTION: ot-kernel_install_kernel_config
# @DESCRIPTION:
# Install config
ot-kernel_install_kernel_config() {
	local default_config_bn="kernel-config-${KV_MAJOR_MINOR}-${extraversion}-${arch}"
	local default_config_dir="/etc/kernels"
	local default_config="${default_config_dir}/${default_config_bn}"
einfo "Saving the config for ${extraversion} to ${default_config}"
	insinto "/etc/kernels"
	newins "${BUILD_DIR}/.config" "${default_config_bn}"
	# dosym src_relpath_real dest_abspath_symlink

	# For genkernel
	dosym \
		"${default_config_bn}" \
		"${default_config_dir}/kernel-config-${UPSTREAM_PV}-${extraversion}-${arch}"

	# For linux-info.eclass config checks
	dosym \
		"${default_config_dir}/kernel-config-${UPSTREAM_PV}-${extraversion}-${arch}" \
		"/usr/src/linux-${UPSTREAM_PV}-${extraversion}/.config"
}

# @FUNCTION: ot-kernel_install_pgo_state
# @DESCRIPTION:
# Installs the pgo state data
ot-kernel_install_pgo_state() {
	if use pgo ; then
		insinto "${OT_KERNEL_PGO_DATA_DIR}"
		doins -r "${WORKDIR}/pgodata/"* # Sanitize file permissions
	fi
}

# @FUNCTION: ot-kernel_src_install
# @DESCRIPTION:
# Removes patch cruft.
ot-kernel_src_install() {
	local EDISTDIR="${PORTAGE_ACTUAL_DISTDIR:-${DISTDIR}}"
	export STRIP="/bin/true" # See https://github.com/torvalds/linux/blob/v5.16/init/Kconfig#L2169
	if in_iuse "tresor" ; then
		if use tresor ; then
			docinto "/usr/share/${PF}"
			dodoc "${EDISTDIR}/${TRESOR_README_FN}"
			dodoc "${EDISTDIR}/${TRESOR_PDF_FN}"
		fi
	fi

	local env_path
	for env_path in $(ot-kernel_get_envs) ; do
		[[ -e "${env_path}" ]] || continue
		ot-kernel_clear_env
		declare -A OT_KERNEL_KCONFIG
		declare -A OT_KERNEL_PKGFLAGS_ACCEPT
		declare -A OT_KERNEL_PKGFLAGS_REJECT
		ot-kernel_load_config
		[[ "${OT_KERNEL_DISABLE}" == "1" ]] && continue
		local extraversion="${OT_KERNEL_EXTRAVERSION}"
		local build_flag="${OT_KERNEL_BUILD}" # Can be 0, 1, true, false, yes, no, nobuild, build, unset
		local kernel_dir="${OT_KERNEL_KERNEL_DIR:-/boot}"
		if [[ -z "${build_config}" ]] ; then
			if ot-kernel_is_build ; then
				build_config="1"
			else
				build_config="0"
			fi
		fi
		local arch="${OT_KERNEL_ARCH}" # ARCH in raw form.
		local work_profile="${OT_KERNEL_WORK_PROFILE:-manual}"
		BUILD_DIR="${WORKDIR}/linux-${UPSTREAM_PV}-${extraversion}"
		cd "${BUILD_DIR}" || die

		if ot-kernel_is_full_sources_required ; then
	# Everything will be installed
			:
		else
			ot-kernel_strink_install
		fi

		if ot-kernel_is_build ; then
			local args=(
				INSTALL_MOD_PATH="${ED}"
				INSTALL_PATH="${ED}${kernel_dir}"
				${MAKEOPTS}
				ARCH="${arch}"
			)

			ot-kernel_install_built_kernel # It works the same as make install.
			cd "${BUILD_DIR}" || die
einfo "Running:  make modules_install ${args[@]}"
			make modules_install "${args[@]}" || die
			if [[ "${arch}" =~ "arm" ]] ; then
				make dtbs_install "${args[@]}" || die
			fi
			if [[ "${OT_KERNEL_SIGN_MODULES}" == "1" && -z "${OT_KERNEL_PRIVATE_KEY}" ]] ; then
				ot-kernel_keep_keys
			fi

			ot-kernel_install_kernel_config

	# The cache is used to save/restore important data required by ebuild system, external modules before cleaning.
			local cache="${T}/save_cache"
			mkdir -p "${cache}" || true

			local save_paths=()

			ot-kernel_push_clean

einfo "Running:  make mrproper ARCH=${arch}" # Reverts everything back to before make menuconfig
			#make mrproper ARCH=${arch} || die # more agressive wipe
			make clean ARCH="${arch}" || die # For external modules

			ot-kernel_pop_clean

			if [[ "${OT_KERNEL_SIGN_MODULES}" == "1" && -z "${OT_KERNEL_PRIVATE_KEY}" ]] ; then
				ot-kernel_restore_keys
			fi

			ot_kernel_serialize_pgo_state
		fi

		ot_kernel_fix_kernel_release

		cd "${BUILD_DIR}" || die
		ot_kernel_install_logos

		if ot-kernel_is_full_sources_required ; then
			ot-kernel_install_source_code
		else
			ot-kernel_install_genkernel_required
		fi

		ot-kernel_fix_certs_permissions
		ot-kernel_install_iosched_scripts
		ot-kernel_install_tcca
		ot-kernel_fix_modules

		if in_iuse "amdgpu-dkms" && ot-kernel_use "amdgpu-dkms" ; then
			ot-kernel_slotify_amdgpu
			ot-kernel_add_amdgpu_wrapper
		fi
	done

	ot-kernel_install_pgo_state
}

# @FUNCTION: ot-kernel_postinst_tresor
# @DESCRIPTION:
# Send user messages for tresor
ot-kernel_postinst_tresor() {
	if in_iuse "tresor_sysfs" ; then
		if use tresor_sysfs ; then
			local highest_tresor_pv=$(best_version "sys-kernel/ot-sources[tresor_sysfs]" \
				| sed -r -e "s|sys-kernel/ot-sources-||" -e "s|-r[0-9]+||")

			# Avoid symlink collisons between multiple installs.
			# dosym src_relpath_real dest_abspath_symlink
			dosym \
				"../../usr/src/linux-${highest_tresor_pv}-${main_extraversion_with_tresor}/tresor_sysfs" \
				"/usr/bin/tresor_sysfs"
			# It's the same hash for 5.1 and 5.0.13 for tresor_sysfs.
einfo
einfo "The /usr/bin/tresor_sysfs CLI command which uses /sys/kernel/tresor/key too"
einfo "is provided to set your TRESOR key directly.  Your key should be a"
einfo "case-insensitive hex string without spaces and without any prefixes at least"
einfo "{128,192,256}-bits corresponding to AES-128, AES-192, AES-256.  Because"
einfo "it is custom, you may supply your own key deriviation function (KDF) and/or"
einfo "hashing algorithm, the result from gpg, or hardware key."
einfo
einfo "If using /sys/kernel/tresor/password for plaintext passwords, they can only"
einfo "be 53 characters maxiumum without the null character.  They will be sent to"
einfo "a key derivation function that is 2000 iterations of SHA256."
einfo
einfo "It's recommend that new users use /sys/kernel/tresor/password or set the"
einfo "password at boot."
einfo
einfo "Advanced users may use /sys/kernel/tresor/key instead."
einfo
		else
			if in_iuse "tresor" ; then
				if use tresor ; then
ewarn
ewarn "You can only enter a password that is 53 characters long without the null"
ewarn "character though the boot time TRESOR prompt."
ewarn
				fi
			fi
		fi
	fi

	if in_iuse "tresor" ; then
		if use tresor ; then
einfo
einfo "To prevent the prompt on boot from scrolling off the screen, you can do"
einfo "one of the following:"
einfo
einfo "  Set CONSOLE_LOGLEVEL_QUIET <= 5 AND add \`quiet\` as a kernel"
einfo "  parameter to the bootloader config."
einfo
einfo "or"
einfo
einfo "  Set CONFIG_CONSOLE_LOGLEVEL_DEFAULT <= 5 (if you didn't set the"
einfo "  \`quiet\` kernel parameter.)"
einfo
einfo "Setting CONFIG_CONSOLE_LOGLEVEL_DEFAULT and CONSOLE_LOGLEVEL_QUIET to"
einfo "<= 2 will wipe out all the boot time verbosity leaking into the TRESOR"
einfo "prompt from drivers."
einfo
einfo
ewarn "TRESOR was not designed for parallel usage.  Only one TRESOR device at a"
ewarn "time can be used."
ewarn
ewarn "TRESOR AES-192 and AES-256 is only available for the tresor_aesni"
ewarn "USE flag."
ewarn
ewarn "For 4.14, TRESOR with ECB and CBC are only available."
ewarn "CBC is recommended for production in the 4.14 series."
ewarn
ewarn "Modes of operation status with TRESOR:"
ewarn
ewarn "ECB:  stable (DO NOT USE, for testing purposes only)"
ewarn "CBC:  stable (recommended for production, used upstream)"
ewarn "CTR:  stable (4.14, 4.19, 5.4, 5.10 only)"
ewarn "XTS:  deprecated (256 XTS only with 128-bit key; 64-bit ABI only)"
ewarn "      (reason:  xts glue helper [glue_helper.c] removed upstream.)"
ewarn
ewarn "Support for TRESOR may require modding in the kernel source code level."
ewarn
ewarn "The kernel may require modding the setkey portions to support different"
ewarn "crypto systems whenever crypto_cipher_setkey or crypto_skcipher_setkey"
ewarn "gets called.  The module tries to avoid copies the key to memory and"
ewarn "needs the key dump to registers at the time the user enters the key."
ewarn "See CONFIG_CRYPTO_TRESOR code blocks in crypto/testmgr.c for details."
ewarn
ewarn "Because it uses hardware breakpoint debug address registers, these"
ewarn "debugging features are mutually exclusive when TRESOR is being used."
ewarn
ewarn "Using TRESOR with fscrypt is currently not supported."
ewarn
		fi
ewarn
ewarn "TRESOR for AES-NI has not been tested.  It's left for users to test and"
ewarn "fix."
ewarn
	fi
	if in_iuse "tresor" ; then
		if use tresor ; then
ewarn
ewarn "TRESOR is currently not compatible with Integrated Assembler used by Clang/LLVM."
ewarn "Add LLVM_IAS=0 to make all to build it with Clang/LLVM."
ewarn
		fi
	fi
}

# @FUNCTION: ot-kernel_postinst_exfat
# @DESCRIPTION:
# Send user message about exfat
ot-kernel_postinst_exfat() {
	if in_iuse "exfat" && use exfat ; then
einfo
einfo "exFAT users:  You must be a member of OIN and agree to the OIN license"
einfo "for patent use legal protections and royalty free benefits."
einfo
einfo "An overview of the legal status of exFAT can be found at"
einfo "https://en.wikipedia.org/wiki/ExFAT#Legal_status"
einfo
einfo "An exFAT patent license can also be obtained from"
einfo "https://www.microsoft.com/en-us/legal/intellectualproperty/mtl/exfat-licensing.aspx"
einfo
	fi
}

# @FUNCTION: ot-kernel_postinst_network
# @DESCRIPTION:
# Send user messages about network modules
ot-kernel_postinst_network() {
	if (( ${_OT_KERNEL_TCP_CONGESTION_CONTROLS_SCRIPT_INSTALL} == 1 )) ; then
einfo "Installing tcca"
		cat \
			"${FILESDIR}/tcca" \
				> \
			"${EROOT}/usr/bin/tcca"
		chmod 0755 "${EROOT}/usr/bin/tcca"
		chown root:root "${EROOT}/usr/bin/tcca"
	fi

	if in_iuse "bbrv2" ; then
		if use bbrv2 ; then
einfo
einfo "To enable BBRv2 go to"
einfo
einfo "  Networking support > Networking options >  TCP: advanced congestion control > BBR2 TCP"
einfo
einfo "To make BBRv2 the default go to"
einfo
einfo "  Networking support > Networking options >  TCP: advanced congestion control > Default TCP congestion control > BBR2"
einfo
		fi
	fi

	if in_iuse "bbrv3" ; then
		if use bbrv3 ; then
einfo
einfo "To enable BBRv3 go to"
einfo
einfo "  Networking support > Networking options >  TCP: advanced congestion control > BBR TCP"
einfo
einfo "To make BBRv3 the default go to"
einfo
einfo "  Networking support > Networking options >  TCP: advanced congestion control > Default TCP congestion control > BBR"
einfo
einfo "[BBR is not a typo for choosing BBRv3.]"
einfo
		fi
	fi

	if in_iuse "c2tcp" && use c2tcp ; then
einfo
einfo "C2TCP is disabled by default."
einfo
einfo "See epkginfo -x sys-apps/c2tcp::oiledmachine-overlay for details about"
einfo "enabling and the tunable target delay knob."
einfo
	fi
	if in_iuse "deepcc" && use deepcc ; then
einfo
einfo "DeepCC is disabled by default and needs the DRL Agent or learned models"
einfo "loaded."
einfo
einfo "See epkginfo -x sys-apps/deepcc::oiledmachine-overlay for details about"
einfo "enabling and loading the DRL Agent and learned model(s) and tunable"
einfo "target delay knob."
einfo
	fi
	if in_iuse "orca" && use orca ; then
einfo
einfo "Orca needs the DRL Agent or learned models loaded."
einfo
einfo "See epkginfo -x sys-apps/orca::oiledmachine-overlay for details about"
einfo "loading the DRL Agent with learned model."
einfo
	fi
}

# @FUNCTION: ot-kernel_postinst_initramfs
# @DESCRIPTION:
# Send user message about initramfs
ot-kernel_postinst_initramfs() {
	if in_iuse "build" && use build ; then
einfo
einfo "The kernel(s) still needs to complete the following steps:"
einfo
einfo "    1.  Run etc-update"
einfo "    2.  Build and install the initramfs per each kernel."
einfo "    3.  Update the bootloader with the new entries"
einfo "    4.  Reboot with the new kernel"
einfo
einfo "For details, see metadata.xml"
einfo "(or \`epkginfo -x ${PN}::oiledmachine-overlay\`)"
einfo
	fi
}

# @FUNCTION: ot-kernel_postinst_pgo
# @DESCRIPTION:
# Send user message about pgo
ot-kernel_postinst_pgo() {
	if use pgo && in_iuse "build" && use build ; then
einfo
einfo "The kernel(s) still needs to complete the following steps:"
einfo
einfo "    1.  Run etc-update"
einfo "    2.  Build and install the initramfs per each kernel."
einfo "    3.  Update the bootloader with a new entries"
einfo "    4.  Reboot with the PGIed kernel"
einfo "    5.  mount -t debugfs none /sys/kernel/debug"
einfo "        (For GCC PGO if /sys/kernel/debug is not mounted yet by init"
einfo "        scripts.)"
einfo "    6.  Train the kernel with benchmarks or the typical uses"
einfo "    7.  Re-emerging the package"
einfo "    8.  Reboot with optimized kernel"
einfo
einfo "For details, see metadata.xml"
einfo "(or \`epkginfo -x ${PN}::oiledmachine-overlay\`)"
einfo
	fi
	if use pgo ; then
einfo
einfo "The pgo-trainer.sh has been provided in the root directory of the kernel"
einfo "sources for PGO training.  The script can be customized for automation."
einfo "if modded keep it in /home/\${USER} or /etc/portage folder.  This"
einfo "customization is used to capture typical use, but any non-typical use"
einfo "can result in performance degration.  It should only be run as a"
einfo "non-root user because it does PGO training on the network code as well."
einfo
einfo "You can add an additional pgo-custom.sh in the same directory as the"
einfo "script to extend PGO training."
einfo
einfo "Additional packages are required to run this particular"
einfo "automated trainer and can be found in"
einfo
einfo "  https://github.com/orsonteodoro/oiledmachine-overlay/blob/6de2332092a475bc2bc4f4aff350c36fce8f4c85/sys-kernel/genkernel/genkernel-4.2.6-r2.ebuild#L279"
einfo
einfo "You can use your own training scripts or test suites to perform PGO training."
einfo
	fi
}

# @FUNCTION: ot-kernel_postinst_iosched
# @DESCRIPTION:
# Send user message about iosched scripts
ot-kernel_postinst_iosched() {
	if [[ "${OT_KERNEL_IOSCHED_SYSTEMD:-1}" == "1" ]] ; then
einfo "Installing ot-kernel-iosched (systemd)"
		# Installed here to avoid merge conflict.
		mkdir -p "${EROOT}/lib/systemd/system"
		cat \
			"${FILESDIR}/ot-kernel-iosched.service" \
			> \
			"${EROOT}/lib/systemd/system/ot-kernel-iosched.service"
		chmod 0755 "${EROOT}/lib/systemd/system/ot-kernel-iosched.service"
		chown root:root "${EROOT}/lib/systemd/system/ot-kernel-iosched.service"

ewarn
ewarn "You need to do the following to make the work profile fully effective:"
ewarn
ewarn "  systemctl enable ot-kernel-iosched.service"
ewarn "  systemctl start ot-kernel-iosched.service"
ewarn
	fi

	if [[ "${OT_KERNEL_IOSCHED_OPENRC:-1}" == "1" ]] ; then
einfo "Installing ot-kernel-iosched (OpenRC)"
		# Installed here to avoid merge conflict.
		mkdir -p "${EROOT}/etc/init.d"
		cat \
			"${FILESDIR}/ot-kernel-iosched.openrc" \
				> \
			"${EROOT}/etc/init.d/ot-kernel-iosched"
		chmod 0755 "${EROOT}/etc/init.d/ot-kernel-iosched"
		chown "root:root" "${EROOT}/etc/init.d/ot-kernel-iosched"

ewarn
ewarn "The iosched has been changed to ${EPREFIX}/etc/init.d/ot-kernel-iosched"
ewarn "You need to do the following to make the work profile fully effective:"
ewarn
ewarn "  rc-update add ot-kernel-iosched"
ewarn "  /etc/init.d/ot-kernel-iosched start"
ewarn
	fi

	if [[ \
		   "${OT_KERNEL_IOSCHED_OPENRC:-1}" == "1" \
		|| "${OT_KERNEL_IOSCHED_SYSTEMD:-1}" == "1" \
	]] ; then
		# Installed here to avoid merge conflict.
		cat \
			"${FILESDIR}/ot-kernel-iosched.sh" \
				> \
			"${EROOT}/usr/bin/ot-kernel-iosched.sh"
		chmod 0755 "${EROOT}/usr/bin/ot-kernel-iosched.sh"
		chown root:root "${EROOT}/usr/bin/ot-kernel-iosched.sh"
	fi
}

# @FUNCTION: ot-kernel_postinst_disable_debug
# @DESCRIPTION:
# Send user mesage about disable_debug
ot-kernel_postinst_disable_debug() {
	if ! use debug ; then
einfo
einfo "The disable debug scripts have been placed in the root folder of the"
einfo "kernel folder."
einfo
	fi
}

# @FUNCTION: ot-kernel_postinst_initramfs_compression
# @DESCRIPTION:
# Send user mesage about initramfs compression
ot-kernel_postinst_initramfs_compression() {
einfo
einfo "For Genkernel users.  It's recommended to add either"
einfo
einfo "  --compress-initramfs-type=zstd"
einfo
einfo "or"
einfo
einfo "  --compress-initramfs-type=lz4"
einfo
einfo "to genkernel invocation if the compression type is present in the"
einfo "kernel series."
einfo
}

# @FUNCTION: ot-kernel_postinst_rt_patchset
# @DESCRIPTION:
# Send user message about rt patchset
ot-kernel_postinst_rt_patchset() {
	local rt_option
	if   ver_test "${KV_MAJOR_MINOR}" "-ge" "5.4" ; then
		rt_option="CONFIG_PREEMPT_RT"
	elif ver_test "${KV_MAJOR_MINOR}" "-lt" "5.4" ; then
		rt_option="CONFIG_PREEMPT_RT_FULL"
	fi
	if has "rt" ${FEATURES} ; then
		if use rt ; then
einfo
einfo "Don't forget to set ${rt_option} found at \"General setup\" in"
einfo "newer kernels or in \"Processor type and features\" in older kernels"
einfo "> Preemption Model >  Fully Preemptible Kernel (Real-Time)."
einfo
		fi
	fi
}

# @FUNCTION: ot-kernel_postinst_clang_built_linux
# @DESCRIPTION:
# Send messages for clang built linux
ot-kernel_postinst_clang_built_linux() {
	local has_llvm=0
	local llvm_ver_maj=12 # set to highest kcp arch requirement
	local wants_cfi=0
	local wants_kcfi=0
	local wants_lto=0
	local gcc_pv=$(best_version "${GCC_PKG}" \
		| sed -r -e "s|${GCC_PKG}-||g" \
		-e "s|-r[0-9]+||"| cut -f 1-3 -d ".")
	if ot-kernel_has_version "llvm-core/clang" ; then
		has_llvm=1
		llvm_ver_maj=$(best_version "llvm-core/clang" \
		| sed -r -e "s|llvm-core/clang-||g" \
		-e "s|-r[0-9]+||" | cut -f 1 -d ".")
	fi

	if in_iuse "cfi" ; then
		if use cfi ; then
			wants_cfi=1
		fi
	fi
	if in_iuse "kcfi" ; then
		if use kcfi ; then
			wants_kcfi=1
		fi
	fi
	if in_iuse "lto" ; then
		if use lto ; then
			wants_lto=1
		fi
	fi

	if (( ${wants_lto} == 1 || ${wants_cfi} == 1 || ${wants_kcfi} == 1 )) ; then
einfo
einfo "It's recommend to use sys-devel/genpatches[llvm]::oiledmachine-overlay"
einfo "when building with LTO and/or (K)CFI with the --llvm passed to genkernel."
einfo
einfo "To present the (K)CFI/LTO options, you must:"
einfo
einfo "  \`make menuconfig \
AR=/usr/lib/llvm/${llvm_ver_maj}/bin/llvm-ar \
AS=/usr/lib/llvm/${llvm_ver_maj}/bin/llvm-as \
CC=clang-${llvm_ver_maj} \
LD=/usr/bin/ld.lld \
NM=/usr/lib/llvm/${llvm_ver_maj}/bin/llvm-nm"
einfo
einfo "(K)CFI or LTO requires that the menuconfig settings are changed to:"
einfo
einfo "  General architecture-dependent options > Link Time Optimization (LTO) > Clang ThinLTO (EXPERIMENTAL)"
einfo
einfo "For (K)CFI, the menuconfig item is found at:"
einfo
einfo "  General architecture-dependent options > Use Clang's Control Flow Integrity (CFI)"
einfo
einfo "For ShadowCallStack, the menuconfig item is found at:"
einfo
einfo "  General architecture-dependent options > Clang Shadow Call Stack"
einfo
	fi

einfo
einfo "The kernel_compiler patch requires that you either add"
einfo
einfo "  --kernel-cc=/usr/bin/\${CHOST}-gcc-\${gcc_pv}"
einfo
einfo "    or"
einfo
einfo "  use the sys-devel/genpatches[llvm]::oiledmachine-overlay package"
einfo "  with the --llvm argument passed to genkernel"
einfo
einfo "to optimize for newer microarchitectures."
einfo
}

# @FUNCTION: ot-kernel_postinst_proton
# @DESCRIPTION:
# Send message about proton
ot-kernel_postinst_proton() {
	if has_version "app-emulation/wine-proton" \
		&& ver_test "${KV_MAJOR_MINOR}" "-ge" "5.16" ; then
einfo
einfo "You may need to set the environment variable WINEFSYNC=1 for futex2"
einfo "support for the app-emulation/wine-proton package."
einfo
einfo "futex2 yields benefits of less than 5% CPU usage."
einfo
	fi
}

# @FUNCTION: ot-kernel_postinst_security_notices
# @DESCRIPTION:
# Send user messages about security
ot-kernel_postinst_security_notices() {
ewarn
ewarn "Any crypto algorithm or password store that stores keys in memory or"
ewarn "registers are vulnerable.  This includes TRESOR as well."
ewarn
ewarn "To properly use full disk encryption, do not use suspend to RAM and"
ewarn "shutdown the computer immediately on idle."
ewarn
ewarn "Futher mitigation recommendations can be found at"
ewarn
ewarn "  https://en.wikipedia.org/wiki/Cold_boot_attack#Mitigation"
ewarn

ewarn
ewarn "Multiple built kernels require a corresponding initramfs especially if"
ewarn "modules are signed with their corresponding build's private key and"
ewarn "embedded in the initramfs."
ewarn

	if [[ "${OT_KERNEL_SIGN_MODULES}" == "1" ]] ; then
ewarn
ewarn "The private key in the /usr/src/linux/certs folder should be kept in a"
ewarn "safe space (e.g. by keychain encrypted storage or by steganography) or"
ewarn "be cryptographically securely destroyed in the certs folder after"
ewarn "being transfered into secure storage.  The key temporarily stored in"
ewarn "the certs folder should be securely destroyed in within 24 hours."
ewarn "Each build configuration with have a unique private-shared keys if"
ewarn "using autogenerated, so all keys need to be stored and properly"
ewarn "labeled to prevent mixup."
ewarn
ewarn "Keep the private key if you have external modules that still need to be"
ewarn "signed.  Any driver not signed will be rejected by the kernel."
ewarn
ewarn "If using genkernel, you must add --no-strip since the modules are"
ewarn "signed."
ewarn
	fi

	local private_keys=(
		$(find "/var/tmp/portage/sys-kernel/ot-sources"*"/work/"*"/certs/" -maxdepth 1 -name "*.pem")
		$(find "/var/tmp/portage/sys-kernel/ot-sources"*"/work/"*"/" -maxdepth 1 -name "*.pem")
	)
	if (( ${#private_keys[@]} > 0 )) ; then
elog "Detected the following previous install or partial build of the ${PN}"
elog "package with these private keys: ${private_keys[@]}"
elog "Please run shred -f on every file listed as a precaution."
	fi
	if [[ "${OT_KERNEL_SME}" == "1" && "${OT_KERNEL_SME_DEFAULT_ON}" != "1" ]] ; then
ewarn
ewarn "SME is allowed but requires testing before permanent setting on."
ewarn "See metadata.xml (or \`epkginfo -x ${PN}::oiledmachine-overlay\`) for"
ewarn "details."
ewarn
	fi
	if [[ "${_OT_KERNEL_IMA_USED}" == "1" ]] ; then
einfo
einfo "To optimize IMA hashing add iversion to fstab mount option for / (aka root)."
einfo
	fi
	if [[ "${_OT_KERNEL_DMA_ATTACK_MITIGATIONS_ENABLED}" == "1" ]] ; then
	# For possible impractical passthough (pt) DMA attack, see
	# https://link.springer.com/article/10.1186/s13173-017-0066-7#Fn1
ewarn
ewarn "Please upgrade both the motherboard and CPU with support with either"
ewarn "VT-d or Vi to mitigate against a DMA attack.  Ensure that that"
ewarn "IOMMU is being used.  Do not disable IOMMU or use passthrough (pt)."
ewarn "See"
ewarn
ewarn "  https://en.wikipedia.org/wiki/List_of_IOMMU-supporting_hardware"
ewarn
ewarn "for IOMMU supported hardware.  For details about the DMA side-channel"
ewarn "attack, see"
ewarn
ewarn "  https://en.wikipedia.org/wiki/DMA_attack"
ewarn
ewarn "If you cannot afford the hardware, you may consider removing DMA based"
ewarn "ports, soldering connections, hardware based encrypted RAM, and"
ewarn "disabling DMA to mitigate against a DMA attack."
ewarn
ewarn "You must enable the BIOS password to mitigate against DMA attacks"
ewarn "and prevent the disablement of IOMMU.  Also, VT-d/Vi must be enabled in"
ewarn "the BIOS."
ewarn
	else
ewarn
ewarn "You have disabled DMA attack mitigation.  It is not recommended if"
ewarn "you use full disk encryption."
ewarn
	fi
	if [[ "${_OT_KERNEL_PRINK_DISABLED}" == "1" ]] ; then
ewarn
ewarn "All the /var/log/dmesg* files need to be shred (or other cryptographic"
ewarn "erase tool) to prevent obtaining details for a possible DMA attack or"
ewarn "vulnerability scans.  This is to be done after booting into a kernel"
ewarn "with dmesg disabled."
ewarn
	fi

ewarn
ewarn "For mitigations of side-channels because of hardware flaws, see also"
ewarn "https://www.kernel.org/doc/html/latest/admin-guide/hw-vuln/index.html"
ewarn
ewarn
ewarn "Numerous CPU and RAM vulnerabilities have been identified recently."
ewarn
ewarn
ewarn "For Rowhammer mitigation:"
ewarn
ewarn "Prompt the AI:  how do i mitigate rowhammer in BIOS/UEFI?"
ewarn
ewarn
ewarn "For an overview about affected processors, see"
ewarn
ewarn "  https://en.wikipedia.org/wiki/Transient_execution_CPU_vulnerability"
ewarn
ewarn
ewarn "Mitigation techniques:"
ewarn
ewarn "         BIOS update:  Supported by the motherboard manufacturer, which"
ewarn "                       may require dual booting.  (It may be hinted by"
ewarn "                       the motherboard support download page under the"
ewarn "                       words AGESA™)"
ewarn "     Compiler output:  Supported by the compiler vendor"
ewarn "       CPU microcode:  Supported by the firmware packages"
ewarn "  Kernel source code:  Supported by the kernel development team"
ewarn
ewarn "Sometimes the mitigation may only be available for one of the rows above."
ewarn "There are 3-4 layers to the defense-in-depth security strategy."
ewarn "For complete and proper mitigation, all layers must be remediated."
ewarn
ewarn "Requirements to mitigate:"
ewarn
ewarn "  (1) Check for advisories every month"
ewarn
ewarn "         AMD CPUs:  https://www.amd.com/en/resources/product-security.html#security"
ewarn "      Intel® CPUs:  https://www.intel.com/content/www/us/en/security-center/default.html"
ewarn
ewarn "  (2) Configure the package manager"
ewarn
ewarn "         AMD CPUs:  For data center CPUs, USE=\"linux-firmware\""
ewarn "                    For non data center CPUs, a BIOS firmware update is required"
ewarn "      Intel® CPUs:  USE=\"intel-microcode\""
ewarn "                    A BIOS firmware update may still be required."
ewarn
ewarn "  (3) For config assist mode, set OT_KERNEL_CPU_MICROCODE=1"
ewarn "      For config custom mode, see"
ewarn "      https://wiki.gentoo.org/wiki/AMD_microcode"
ewarn "      https://wiki.gentoo.org/wiki/Intel_microcode"
ewarn "  (4) Re-emerge this package after the changes have been made."
ewarn "  (5) etc-update"
ewarn "  (6) Build/update initramfs"
ewarn "  (7) Reboot into new kernels"
}

# @FUNCTION: ot-kernel_postinst_experimental_kernel
# @DESCRIPTION:
# Sends a user message to always have a backup kernel
ot-kernel_postinst_experimental_kernel() {
ewarn
ewarn "The ot-kernel is always considered experimental grade.  Always have a"
ewarn "rescue/fallback kernel with possibly an older version or with another"
ewarn "kernel package."
ewarn
}

# @FUNCTION: ot-kernel_postinst_wireless_disable_power_management
# @DESCRIPTION:
# Disable buggy power management for more a stable and reliable Internet experience.
# Mitigate DoS, unstable disconnects, or hallucinations of being hacked.
ot-kernel_postinst_wireless_disable_power_management() {
	if (( ${_OT_KERNEL_ATH9K} == 1 )) ; then
einfo "Adding modprobe settings for athk9 to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options ath9k ps_enable=0" > "${EROOT}/etc/modprobe.d/ot-kernel-ath9k.conf"
	fi
	if (( ${_OT_KERNEL_IWLMVM} == 1 )) ; then
einfo "Adding modprobe settings for iwlmvm to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options iwlmvm power_scheme=1" > "${EROOT}/etc/modprobe.d/ot-kernel-iwlmvm.conf"
	fi
	if (( ${_OT_KERNEL_IWLWIFI} == 1 )) ; then
einfo "Adding modprobe settings for iwlwifi to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options iwlwifi power_save=0" > "${EROOT}/etc/modprobe.d/ot-kernel-iwlwifi.conf"
	fi
	if (( ${_OT_KERNEL_MT7921E_CORE} == 1 )) ; then
einfo "Adding modprobe settings for mt7921e to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options mt7921e disable_aspm=1" > "${EROOT}/etc/modprobe.d/ot-kernel-mt7921e.conf"
	fi
	if (( ${_OT_KERNEL_MT7925E_CORE} == 1 )) ; then
einfo "Adding modprobe settings for mt7925e to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options mt7925e disable_aspm=1" > "${EROOT}/etc/modprobe.d/ot-kernel-mt7925e.conf"
	fi

	if (( ${_OT_KERNEL_RTL8188EE} == 1 )) ; then
einfo "Adding modprobe settings for rtl8188ee to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtl8188ee fwlps=0" > "${EROOT}/etc/modprobe.d/ot-kernel-rtl8188ee.conf"
	fi
	if (( ${_OT_KERNEL_RTL8192CE} == 1 )) ; then
einfo "Adding modprobe settings for rtl8192ce to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtl8192ce fwlps=0" > "${EROOT}/etc/modprobe.d/ot-kernel-rtl8192ce.conf"
	fi
	if (( ${_OT_KERNEL_RTL8192DE} == 1 )) ; then
einfo "Adding modprobe settings for rtl8192de to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtl8192de fwlps=0" > "${EROOT}/etc/modprobe.d/ot-kernel-rtl8192de.conf"
	fi
	if (( ${_OT_KERNEL_RTL8192EE} == 1 )) ; then
einfo "Adding modprobe settings for rtl8192ee to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtl8192ee fwlps=0" > "${EROOT}/etc/modprobe.d/ot-kernel-rtl8192ee.conf"
	fi
	if (( ${_OT_KERNEL_RTL8192SE} == 1 )) ; then
einfo "Adding modprobe settings for rtl8192se to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtl8192se fwlps=0" > "${EROOT}/etc/modprobe.d/ot-kernel-rtl8192se.conf"
	fi
	if (( ${_OT_KERNEL_RTL8723AE} == 1 )) ; then
einfo "Adding modprobe settings for rtl8723ae to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtl8723ae fwlps=0" > "${EROOT}/etc/modprobe.d/ot-kernel-rtl8723ae.conf"
	fi
	if (( ${_OT_KERNEL_RTL8723BE} == 1 )) ; then
einfo "Adding modprobe settings for rtl8723be to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtl8723be fwlps=0" > "${EROOT}/etc/modprobe.d/ot-kernel-rtl8723be.conf"
	fi
	if (( ${_OT_KERNEL_RTL8821AE} == 1 )) ; then
einfo "Adding modprobe settings for rtl8821ae to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtl8821ae fwlps=0" > "${EROOT}/etc/modprobe.d/ot-kernel-rtl8821ae.conf"
	fi

	if (( ${_OT_KERNEL_RTW88_CORE} == 1 )) ; then
einfo "Adding modprobe settings for rtw88_core to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtw88_core disable_lps_deep=Y" > "${EROOT}/etc/modprobe.d/ot-kernel-rtw88_core.conf"
	fi
	if (( ${_OT_KERNEL_RTW88_PCI} == 1 )) ; then
einfo "Adding modprobe settings for rtw88_pci to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtw88_pci disable_aspm=Y" > "${EROOT}/etc/modprobe.d/ot-kernel-rtw88_pci.conf"
	fi
	if (( ${_OT_KERNEL_RTW89_CORE} == 1 )) ; then
einfo "Adding modprobe settings for rtw89_core to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtw89_core disable_ps_mode=Y" > "${EROOT}/etc/modprobe.d/ot-kernel-rtw89_core.conf"
	fi
	if (( ${_OT_KERNEL_RTW89_PCI} == 1 )) ; then
einfo "Adding modprobe settings for rtw89_pci to mitigate unstable disconnects"
		if [[ ! -d "${EROOT}/etc/modprobe.d" ]] ; then
			mkdir -p "${EROOT}/etc/modprobe.d"
		fi
		echo "options rtw89_pci disable_aspm_l1=Y disable_aspm_l1ss=Y" > "${EROOT}/etc/modprobe.d/ot-kernel-rtw89_pci.conf"
	fi
}

# @FUNCTION: ot-kernel_postinst_warn_external_module_signing_required
# @DESCRIPTION:
# Warn about required signing for external modules.
ot-kernel_postinst_warn_external_module_signing_required() {
	if (( ${#SIGNED_MODULE_EXTRAVERSIONS[@]} > 0 )) ; then
ewarn
ewarn "Module signature verification is turned ON."
ewarn
ewarn "You need to sign your external modules for the following kernel"
ewarn "extraversions:"
ewarn
echo "${SIGNED_MODULE_EXTRAVERSIONS[@]}" | tr " " $'\n'
ewarn
	fi
}

# @FUNCTION: ot-kernel_postinst_wipe_keys
# @DESCRIPTION:
# Wipe private signing keys from temporary build directory from forensics
# attack.
#
# The user is still responsible to move and sanitize the key after
# installation.
#
# TODO:  Verify or move to earlier phase.
ot-kernel_postinst_wipe_keys() {
	local env_path
	for env_path in $(ot-kernel_get_envs) ; do
		[[ -e "${env_path}" ]] || continue
		ot-kernel_clear_env
		declare -A OT_KERNEL_KCONFIG
		declare -A OT_KERNEL_PKGFLAGS_ACCEPT
		declare -A OT_KERNEL_PKGFLAGS_REJECT
		ot-kernel_load_config
		[[ "${OT_KERNEL_DISABLE}" == "1" ]] && continue
		local extraversion="${OT_KERNEL_EXTRAVERSION}"
		BUILD_DIR="${WORKDIR}/linux-${UPSTREAM_PV}-${extraversion}"
		if [[ -e "${BUILD_DIR}/certs/signing_key.pem" ]] ; then
			cd "${BUILD_DIR}" || die
einfo "Secure wiping the private key in build directory for ${extraversion}"
			# Secure wipe the private keys if custom config bypassing envvars as well
			shred -f "${BUILD_DIR}/certs/signing_key.pem" || die
		fi
	done
}

# @FUNCTION: ot-kernel_postinst_set_kernel_symlink
# @DESCRIPTION:
# Set the symlink to /usr/src/linux
ot-kernel_postinst_set_kernel_symlink() {
	local main_extraversion=${OT_KERNEL_PRIMARY_EXTRAVERSION:-ot}
	local main_extraversion_with_tresor=${OT_KERNEL_PRIMARY_EXTRAVERSION_WITH_TRESOR:-ot}

	local highest_pv=$(best_version "sys-kernel/ot-sources" \
			| sed -r -e "s|sys-kernel/ot-sources-||" -e "s|-r[0-9]+||")

	if use symlink ; then
		# dosym src_relpath_real dest_abspath_symlink
		dosym "linux-${highest_pv}-${main_extraversion}" "/usr/src/linux"
	fi
}

# @FUNCTION: ot-kernel_postinst_remove_eol_configs_for_tcca
# @DESCRIPTION:
# Remove tcca configs for EOL versions
ot-kernel_postinst_remove_eol_configs_for_tcca() {
	# Remove old slots

	local pvr
	for pvr in "${EOL_VERSIONS[@]}" ; do
		local pv=$(ver_cut "1-2" "${pvr}")
		local l=$(ls -1 "${EROOT}/etc/tcca-${pv}"*"-"*"-"*".conf" 2>/dev/null | wc -l)
		if (( ${l} > 0 )) ; then
einfo "Removing tcca configs for EOL version ${pv}"
			rm "${EROOT}/etc/tcca-${pv}"*"-"*"-"*".conf" 2>/dev/null
		fi
	done
}

# @FUNCTION: ot-kernel_postinst_early_boot_framebuffer_bootloader_config
# @DESCRIPTION:
# Warn user changes required
ot-kernel_postinst_early_boot_framebuffer_bootloader_config() {
	if [[ -n "${_OT_KERNEL_VESAFB}" ]] ; then
ewarn
ewarn "vesafb requires you add ${_OT_KERNEL_VESAFB} to the bootloader."
ewarn
ewarn "You have two options for grub2:"
ewarn
ewarn "1. Add ${_OT_KERNEL_VESAFB} to every kernel by appending it to"
ewarn "   GRUB_CMDLINE_LINUX in /etc/default/grub (NOT RECOMMENDED)"
ewarn "2. Create a custom /etc/grub.d/41_custom and copy from the existing"
ewarn "   section in /boot/grub/grub.cfg and paste into 41_custom with"
ewarn "   ${_OT_KERNEL_VESAFB} changes to the end of the linux /vmlinuz line."
ewarn "   changes."
ewarn
	fi
	if [[ -n "${_OT_KERNEL_EFIFB}" ]] ; then
ewarn
ewarn "efifb may require you add ${_OT_KERNEL_EFIFB} to the bootloader."
ewarn
ewarn "You have two options for grub2:"
ewarn
ewarn "1. Add ${_OT_KERNEL_EFIFB} to every kernel by appending it to"
ewarn "   GRUB_CMDLINE_LINUX in /etc/default/grub (NOT RECOMMENDED)"
ewarn "2. Create a custom /etc/grub.d/41_custom and copy from the existing"
ewarn "   section in /boot/grub/grub.cfg and paste into 41_custom with"
ewarn "   ${_OT_KERNEL_EFIFB} changes to the end of the linux /vmlinuz line."
ewarn
	fi
	if [[ -n "${_OT_KERNEL_VGA16}" ]] ; then
# They all use the same default resolution and vga=ask is removed.
ewarn
ewarn "for vga16, remove all vga=<...> references from the bootloader kernel"
ewarn "command line."
ewarn
	fi
}

# @FUNCTION: ot-kernel_postinst_out_of_tree_display_driver_message
# @DESCRIPTION:
# Add message for out-of-tree driver users.
ot-kernel_postinst_out_of_tree_display_driver_message() {
	if in_iuse "amdgpu-dkms" && use amdgpu-dkms ; then
ewarn
ewarn "It is recommended add \`blacklist amdgpu\` to"
ewarn "/etc/modprobe.d/amdgpu.conf to prevent black screen display manager loop"
ewarn "for a out-of-tree amdgpu-dkms build that is not updated to the latest"
ewarn "kernel point release or not signed for the same point release.  You will"
ewarn "need to manually \`modprobe amdgpu\` after login."
ewarn
	fi
	if in_iuse "video_cards_nvidia" && use video_cards_nvidia ; then
ewarn
ewarn "It is recommended add \`blacklist nvidia\` to"
ewarn "/etc/modprobe.d/nvidia.conf to prevent black screen display manager loop"
ewarn "for a out-of-tree amdgpu-dkms build that is not updated to the latest"
ewarn "kernel point release or not signed for the same point release.  You will"
ewarn "need to manually \`modprobe nvidia\` after login."
ewarn
	fi
}

# @FUNCTION: _ot-kernel_postinst_gen_sysctl_optimizations
# @DESCRIPTION:
# Install red team optimizations.
_ot-kernel_postinst_gen_sysctl_optimizations() {
ewarn
ewarn "A ${EROOT}/etc/sysctl.d/red-team-optimizations.conf is being installed"
ewarn "but may interfere if multiple kernels are installed."
ewarn
ewarn "If your active work profile not any of red-team-devlab, disable it by"
ewarn "moving the file when not in use or completely comment out the conf"
ewarn "file."
ewarn
ewarn "The red-team-optimizations.conf is for both red-team-devlab and"
ewarn "for the red-team-prey machine."
ewarn
cat <<EOF > "${EROOT}/etc/sysctl.d/red-team-optimizations.conf"
# Maximize port availability and speed up recycling
net.ipv4.tcp_tw_reuse = 1
net.ipv4.ip_local_port_range = 1024 65535
net.ipv4.tcp_fin_timeout = 15

# Prevent connection tracking exhaustion during scans
net.netfilter.nf_conntrack_max = 2000000
net.netfilter.nf_conntrack_tcp_timeout_established = 600

# Maximize file descriptor and memory ceilings
fs.file-max = 2097152
vm.max_map_count = 262144

# Expand network queue sizes
net.core.somaxconn = 65535
net.core.netdev_max_backlog = 100000
net.ipv4.tcp_max_syn_backlog = 65535

# Expand TCP window sizes to handle huge bursts of data without lagging or dropping packets
net.ipv4.tcp_rmem = 4096 87380 16777216
net.ipv4.tcp_wmem = 4096 65536 16777216

# For convenience of debugging payloads when non-root
# 0 = unrestricted (anyone can access)
# 1 = restricted (only root can access)
kernel.dmesg_restrict = 0

# Allow to attach to port 80 for red teamer sites, security bypass
# 0 = allow port 80 to be attached.
# 1024 = deny port 80 to be attached.
net.ipv4.ip_unprivileged_port_start = 0

# Remove fingerprinting to increase stealth
net.ipv4.tcp_timestamps = 0

# Set fq as the default queuing discipline (required for BBR pacing)
net.core.default_qdisc = fq

# Set BBR as the default TCP congestion control algorithm
net.ipv4.tcp_congestion_control = bbr

# Optional: Disable slow start after idle to maintain full speed on bursty traffic
net.ipv4.tcp_slow_start_after_idle = 0
EOF
}

# @FUNCTION: ot-kernel_postinst_red_team_optimizations
# @DESCRIPTION:
# Install red team sysctl optimizations and security warnings at the last minute.
ot-kernel_postinst_red_team_optimizations() {
	if [[ "${_OT_KERNEL_GENERATE_RED_TEAM_SYSCTL_CONFIG}" == "1" ]] ; then
		_ot-kernel_postinst_gen_sysctl_optimizations

		if ! has_version "sys-process/procps" ; then
ewarn "sys-process/procps is needed to use red-team optimizations."
		fi

einfo
einfo "To prevent freezing, you can bypass Netfilter's connection tracking by"
einfo "doing:"
einfo
einfo "iptables -t raw -A PREROUTING -p tcp --dport 1:65535 -j NOTRACK"
einfo "iptables -t raw -A OUTPUT -p tcp --sport 1:65535 -j NOTRACK"
einfo
	fi

	if [[ "${_OT_KERNEL_RED_TEAM_WARN_DANGER}" == "1" ]] ; then
ewarn
ewarn "The red team hardening levels except homebase are not safe for Internet"
ewarn "use."
ewarn
ewarn "The red team hardening levels except homebase are not safe for"
ewarn "security-critical activities."
ewarn
ewarn "The red team hardening levels except homebase are not safe for the dark"
ewarn "web which state sponsored threat actors are known to be found and use"
ewarn "documented browser exploits.  There is an AI slop infographic that says"
ewarn "you can use TOR network + a red-team distro, it was probably created by"
ewarn "a state sponsored threat actor."
ewarn
ewarn "HARDENING HAS BEEN DISABLED EITHER PARTIALLY OR COMPLETELY."
ewarn
ewarn "FAFO RED TEAMERS HAVE BEEN WARNED."
ewarn
	fi
}


# @FUNCTION: ot-kernel_pkg_postinst
# @DESCRIPTION:
# Present warnings and avoid collision checks.
#
# ot-kernel_pkg_postinst_cb - callback if any to handle after emerge phase
#
ot-kernel_pkg_postinst() {
	dhms_end

	ot-kernel_postinst_wipe_keys
	ot-kernel_postinst_set_kernel_symlink

	if declare -f ot-kernel_pkg_postinst_cb > /dev/null ; then
		ot-kernel_pkg_postinst_cb
	fi

	ot-kernel_postinst_security_notices
	ot-kernel_postinst_tresor
	ot-kernel_postinst_disable_debug
	ot-kernel_postinst_initramfs_compression
	ot-kernel_postinst_rt_patchset
	ot-kernel_postinst_clang_built_linux
	ot-kernel_postinst_pgo
	ot-kernel_postinst_initramfs
	ot-kernel_postinst_iosched
	ot-kernel_postinst_network
	ot-kernel_postinst_exfat
	ot-kernel_postinst_proton
	ot-kernel_postinst_experimental_kernel
	ot-kernel_postinst_wireless_disable_power_management
	ot-kernel_postinst_warn_external_module_signing_required
	ot-kernel_postinst_early_boot_framebuffer_bootloader_config
	ot-kernel_postinst_out_of_tree_display_driver_message

	ot-kernel_postinst_remove_eol_configs_for_tcca
	ot-kernel_postinst_red_team_optimizations
}

# @FUNCTION: pkg_postrm
# @DESCRIPTION:
# Remove wrappers and config on complete uninstall.
ot-kernel_pkg_postrm() {
	if [[ -z "${REPLACED_BY_VERSION}" ]] ; then
	# Complete uninstall
einfo "Removing tcca"
		rm "${EROOT}/usr/bin/tcca" 2>/dev/null
einfo "Removing ot-kernel-iosched"
		rm "${EROOT}/etc/init.d/ot-kernel-iosched" 2>/dev/null
einfo "Removing tcca configs"
		rm "${EROOT}/etc/tcca-"*"-"*"-"*".conf" 2>/dev/null
einfo "Removing modprobe configs"
		rm "${EROOT}/etc/modprobe.d/ot-kernel-ath9k.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-iwlmvm.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-iwlwifi.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-mt7921e.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-mt7925e.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtl8188ee.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtl8192ce.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtl8192de.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtl8192ee.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtl8192se.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtl8723ae.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtl8723be.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtl8821ae.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtw88_core.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtw88_pci.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtw89_core.conf" 2>/dev/null
		rm "${EROOT}/etc/modprobe.d/ot-kernel-rtw89_pci.conf" 2>/dev/null
		rm "${EROOT}/etc/sysctl.d/red-team-optimizations.conf" 2>/dev/null
	fi
}

EXPORT_FUNCTIONS \
	pkg_pretend \
	pkg_setup \
	src_unpack \
	src_prepare \
	src_configure \
	src_compile \
	src_install \
	pkg_postinst \
	pkg_postrm
