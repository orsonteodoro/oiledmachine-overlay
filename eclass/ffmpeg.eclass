# Copyright 2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS:  ffmpeg.eclass
# @MAINTAINER:  Orson Teodoro <orsonteodoro@hotmail.com>
# @SUPPORTED_EAPIS:  8
# @BLURB:  set multislot ffmpeg config for build systems
# @DESCRIPTION:
# Helpers to support multislot FFmpeg.

case ${EAPI:-0} in
	[8]) ;;
	*) die "${ECLASS}: EAPI ${EAPI:-0} not supported" ;;
esac

if [[ -z ${_FFMPEG_ECLASS} ]] ; then
_FFMPEG_ECLASS=1

# @ECLASS_VARIABLE:  FFMPEG_COMPAT_SLOTS_4
# @DESCRIPTION:
# Adds all FFmpeg 4.x slots
FFMPEG_COMPAT_SLOTS_4=(
	"56.58.58"
)

# @ECLASS_VARIABLE:  FFMPEG_COMPAT_SLOTS_5
# @DESCRIPTION:
# Adds all FFmpeg 5.x slots
FFMPEG_COMPAT_SLOTS_5=(
	"57.59.59"
)

# @ECLASS_VARIABLE:  FFMPEG_COMPAT_SLOTS_6
# @DESCRIPTION:
# Adds all FFmpeg 6.x slots
FFMPEG_COMPAT_SLOTS_6=(
	"58.60.60"
)

# @ECLASS_VARIABLE:  FFMPEG_COMPAT_SLOTS_7
# @DESCRIPTION:
# Adds all FFmpeg 7.x slots
FFMPEG_COMPAT_SLOTS_7=(
	"59.61.61"
)

# @ECLASS_VARIABLE:  FFMPEG_COMPAT_SLOTS_8
# @DESCRIPTION:
# Adds all FFmpeg 8.x slots
FFMPEG_COMPAT_SLOTS_8=(
	"60.62.62"
)

# @ECLASS_VARIABLE:  FFMPEG_COMPAT_SLOTS_9
# @DESCRIPTION:
# Adds all FFmpeg 9.x slots
FFMPEG_COMPAT_SLOTS_9=(
	"61.63.63"
)

# @ECLASS_VARIABLE:  FFMPEG_COMPAT_SLOTS_LTS
# @DESCRIPTION:
# Adds all FFmpeg LTS slots
FFMPEG_COMPAT_SLOTS_LTS=(
	"60.62.62" # 8, U26
	"59.61.61" # 7, D13
	"58.60.60" # 6, U24
	"57.59.59" # 5, D12
	"56.58.58" # 4, U22
)

# @ECLASS_VARIABLE:  FFMPEG_COMPAT_SLOTS_ROLLING
# @DESCRIPTION:
# Adds all FFmpeg rolling slots
FFMPEG_COMPAT_SLOTS_ROLLING=(
	"61.63.63" # 9, F45
	"60.62.62" # 8, F44, G23
	"59.61.61" # 7, F43
)

# @ECLASS_VARIABLE:  FFMPEG_COMPAT_SLOTS_ALL
# @DESCRIPTION:
# Adds all FFmpeg slots.
FFMPEG_COMPAT_SLOTS_ALL=(
	"61.63.63" # 9
	"60.62.62" # 8
	"59.61.61" # 7
	"58.60.60" # 6
	"57.59.59" # 5
	"56.58.58" # 4
)

inherit flag-o-matic

# @FUNCTION:  ffmpeg_src_configure
# @DESCRIPTION:
# Update all flags for C/C++ for autotools or meson based projects.
#
# Example:
#
# inherit ffmpeg
#
# FFMPEG_COMPAT_SLOTS=( "${FFMPEG_COMPAT_SLOTS_4[@]}" ) # After inherit ffmpeg to init array
# FFMPEG_LINK_MODE="direct"
#
# src_configure() {
#   ffmpeg_src_configure
#   econf
# }
#
ffmpeg_src_configure() {
	local _FFMPEG_SLOT=""

	if [[ -z "${FFMPEG_COMPAT_SLOTS[@]}" ]] ; then
eerror "QA:  FFMPEG_COMPAT_SLOTS must be defined and place after inherit ffmpeg"
		die
	fi

	local x
	for x in "${FFMPEG_COMPAT_SLOTS[@]}" ; do
		if [[ -n "${x}" ]] && has_version "media-video/ffmpeg:${x}" ; then
			_FFMPEG_SLOT="${x}"
			break
		fi
	done

	if [[ -z "${_FFMPEG_SLOT}" ]] ; then
eerror "No multislot FFmpeg found.  Using monoslot FFmpeg."
		return
	fi

	local libdir=$(get_libdir)

	# Sanitize/isolate multiabi pollution from logs
	filter-flags \
		"-I/usr/lib/ffmpeg/*/include" \
		"-Wl,-L/usr/lib/ffmpeg/*" \
		"-Wl,-rpath,/usr/lib/ffmpeg/*" \
		"-L/usr/lib/ffmpeg/*" \
		"--rpath=/usr/lib/ffmpeg/*"

	append-flags "-I/usr/lib/ffmpeg/${_FFMPEG_SLOT}/include"

	# For manual configuration or sed patch
	if [[ ${FFMPEG_LINK_MODE:-"indirect"} == "indirect" ]] ; then
		# For manual configuration or sed patch
		export FFMPEG_CFLAGS="-I/usr/lib/ffmpeg/${_FFMPEG_SLOT}/include"
		export FFMPEG_CXXFLAGS="${FFMPEG_CXXFLAGS}"
		export FFMPEG_LDFLAGS="-Wl,-L/usr/lib/ffmpeg/${_FFMPEG_SLOT}/${libdir} -Wl,-rpath,/usr/lib/ffmpeg/${_FFMPEG_SLOT}/${libdir}"

		append-ldflags \
			"-Wl,-L/usr/lib/ffmpeg/${_FFMPEG_SLOT}/${libdir}" \
			"-Wl,-rpath,/usr/lib/ffmpeg/${_FFMPEG_SLOT}/${libdir}"
	else
		export FFMPEG_CFLAGS="-I/usr/lib/ffmpeg/${_FFMPEG_SLOT}/include"
		export FFMPEG_CXXFLAGS="${FFMPEG_CXXFLAGS}"
		export FFMPEG_LDFLAGS="-L/usr/lib/ffmpeg/${_FFMPEG_SLOT}/${libdir} --rpath=/usr/lib/ffmpeg/${_FFMPEG_SLOT}/${libdir}"

		append-ldflags \
			"-L/usr/lib/ffmpeg/${_FFMPEG_SLOT}/${libdir}" \
			"--rpath=/usr/lib/ffmpeg/${_FFMPEG_SLOT}/${libdir}"
	fi

	# Sanitize/isolate
	LD_LIBRARY_PATH=$(echo "${LD_LIBRARY_PATH}" | tr ":" $'\n' | sed -e "\|/usr/lib/ffmpeg/|d" | tr $'\n' ":")
	PATH=$(echo "${PATH}" | tr ":" $'\n' | sed -e "\|/usr/lib/ffmpeg/|d" | tr $'\n' ":")
	PKG_CONFIG_PATH=$(echo "${PKG_CONFIG_PATH}" | tr ":" $'\n' | sed -e "\|/usr/lib/ffmpeg/|d" | tr $'\n' ":")

	export LD_LIBRARY_PATH="${ESYSROOT}/usr/lib/ffmpeg/${_FFMPEG_SLOT}/${libdir}/pkgconfig:${LD_LIBRARY_PATH}"
	export PATH="${ESYSROOT}/usr/lib/ffmpeg/${_FFMPEG_SLOT}/bin:${PATH}"
	export PKG_CONFIG_PATH="${ESYSROOT}/usr/lib/ffmpeg/${_FFMPEG_SLOT}/${libdir}/pkgconfig:${PKG_CONFIG_PATH}"
}

# @FUNCTION:  ffmpeg_python_configure
# @DESCRIPTION:
# Alias for ebuild style consistency
#
# Example:
#
# inherit ffmpeg
#
# FFMPEG_COMPAT_SLOTS=( "${FFMPEG_COMPAT_SLOTS_4[@]}" ) # After inherit ffmpeg to init array
# FFMPEG_LINK_MODE="direct"
#
# python_configure() {
#   # For auto adding:
#   # C/C++ include headers
#   # LD linker flags
#   # RPATH correction to find multislotted dynamic libraries
#   ffmpeg_src_configure
# }
#
ffmpeg_python_configure() {
	ffmpeg_src_configure
}

# @FUNCTION:  ffmpeg_get_slot
# @DESCRIPTION:
# Gets the slot used by ffmpeg_src_configure.
#
# Example:
#
# inherit ffmpeg
#
# FFMPEG_COMPAT_SLOTS=( "${FFMPEG_COMPAT_SLOTS_4[@]}" ) # After inherit ffmpeg to init array
#
# src_configure() {
#   local ffmpeg_pv=$(ffmpeg_get_slot)
#   einfo "ffmpeg_pv:  ${ffmpeg_pv}"
# }
ffmpeg_get_slot() {
	local _FFMPEG_SLOT=""
	local x
	for x in "${FFMPEG_COMPAT_SLOTS[@]}" ; do
		if has_version "media-video/ffmpeg:${x}" ; then
			_FFMPEG_SLOT="${x}"
			break
		fi
	done
	echo "${_FFMPEG_SLOT}"
}

# @FUNCTION:  ffmpeg_get_major_version
# @DESCRIPTION:
# Gets the major version ([3].4.6) based of the first compatible FCFS slot.
# The FCFS (First Come First Serve) is the earliest or top most FFMPEG_COMPAT_SLOTS installed.
ffmpeg_get_major_version() {
	declare -A M=(
		["56.58.58"]="4"
		["57.59.59"]="5"
		["58.60.60"]="6"
		["59.61.61"]="7"
		["60.62.62"]="8"
		["61.63.63"]="9"
	)
	local s="${1}"
	echo ${M["${s}"]}
}

# @FUNCTION:  ffmpeg_get_fullversion
# @DESCRIPTION:
# Gets the full version [3.4.6] of the first compatible FCFS slot.
# The FCFS (First Come First Serve) is the earliest or top most FFMPEG_COMPAT_SLOTS installed.
ffmpeg_get_fullversion() {
	local slot=$(ffmpeg_get_slot)
	if [[ -n "${slot}" ]] ; then
		local pv=$(best_version "media-video/ffmpeg:${slot}" | sed -e "s|media-video/ffmpeg-||g")
		echo $(ver_cut "1-3" "${pv}")
	fi
}

# @FUNCTION:  ffmpeg_get_version
# @DESCRIPTION:
# Gets the version [3.4].6 of the first compatible FCFS slot.
# The FCFS (First Come First Serve) is the earliest or top most FFMPEG_COMPAT_SLOTS installed.
ffmpeg_get_version() {
	local slot=$(ffmpeg_get_slot)
	if [[ -n "${slot}" ]] ; then
		local pv=$(best_version "media-video/ffmpeg:${slot}" | sed -e "s|media-video/ffmpeg-||g")
		echo $(ver_cut "1-2" "${pv}")
	fi
}

fi
