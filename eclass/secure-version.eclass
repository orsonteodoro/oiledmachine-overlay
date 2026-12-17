# Copyright 2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: secure-versions.eclass
# @MAINTAINER: Orson Teodoro <orsonteodoro@hotmail.com>
# @SUPPORTED_EAPIS: 7 8 9
# @BLURB: secure versions
# @DESCRIPTION:
# Install *only* secure versions in security-critical systems typically for C/C++ programs.

# This ebuild used AI inference to locate repos for review.

# The reason why this ebuild exist because the ebuild maintainers do not like to
# take out the trash or are unhygentic about security.

# For a list of possible vulnerabilities see:
# https://github.com/orsonteodoro/oiledmachine-overlay/blob/master/eclass/vf.eclass

# Most are low level vulnerabilities.  For a list of high level vulnerabilies
# see "High level vulnerabilities monitored" section in
# https://github.com/orsonteodoro/oiledmachine-overlay/blob/master/docs/EBUILD_PACKAGE_DEVEL_GUIDE.md

#
# Quality control notes:
#
# Scope
#
# Each repo is inspected at the head/tip.  We inspect from today to early 2010s
# decade for vulnerabilies in the commit logs.  This eclass applies to the *DEPENDs
# sections.  If you are interested in knowing which live commits are secure, see
# secure-timestamp instead.  Both secure-timestamp and
# secure-version work together and use the same logic when finding possible
# vulnerable code.  We are interested vulnerabilities that happen during
# runtime or after install.  Also, most of these are dependencies are
# high to security-critical C/C++ based packages or from memory unsafe
# languages.
#
#
# These are vulnerable or hint keywords that are scanned from the commit log section
# of the web interface:
#
# bounds
# buffer overflow
# corruption
# crash
# deadlock
# divide by zero
# double free
# fix wiping
# harden
# heap overflow
# leak
# infinite loop
# integer overflow
# underflow
# memory corruption
# memory leak
# mitigation
# null pointer dereference
# oob
# off by one
# out of bounds
# overflow
# race
# reject [Fail-Secure hints, improper/inadequate validation vulnerability, validation bypass hint]
# segfault
# stack overflow
# toctou
# uaf
# ub
# unaligned memory
# use after free
# undefined behavior (ub)
# uninitalized [ub]
# uninitalized memory
# uninitalized variable [ub]
#
#
# What is and is not a vulnerability
#
# Not all of these keywords are actually vulnerabilities.  If the bug does
# not have an associated attacker controlled input directly or indirectly, it is
# not considered vulnerability, but we still take precaution since we do not
# fully understand the code or how a threat actor may abuse it.  So, we presume
# by default that it is a security vulnerability.
#
#
# Skips or ignored vulnerable commits
#
# If the possible vulnerability is not Linux, it is ignored.
# If the vulnerability happens in the test code, it is ignored.
#
#
# Explanation of live ebuild and not latest stable
#
# Some may find it uncomfortable with live packages (9999), the fact is that
# *most* projects do not make a tagged security fixes within a week or two.
# Only a few actually release a proper acceptable time tagged security
# release for general availability.  Some of these vulnerabilies are
# considered high to critical severity.
#

case ${EAPI:-0} in
	[789]) ;;
	*) die "${ECLASS}: EAPI ${EAPI:-0} not supported" ;;
esac

if [[ -z "${_SECURE_VERSION_ECLASS}" ]] ; then
_SECURE_VERSION_ECLASS=1

# The ebuild name has precedence for naming rules for ease in conversion.

# 215 rows unconditional
# 126 rows marked 9999 (58.6% are unstabled)
# 89 rows marked tagged (41.3% are stable tagged)

# Ebuilds or users can override this

# Use CPE for ambiguous names.
# https://nvd.nist.gov/products/cpe/search/results?keyword=<CPE-ID>

_7ZIP_PV=${_7ZIP_PV:-"26.02"}
ACL_PV=${ACL_PV:-"2.4.0"}
ALSA_LIB_PV=${ALSA_LIB_PV:-"9999"}
ALSA_PLUGINS_PV=${ALSA_PLUGINS_PV:-"1.2.6"}
ALSA_UTILS_PV=${ALSA_UTILS_PV:-"1.2.16"}
AMDGPU_PV=${AMDGPU_PV:-"10.2.9999"}
APACHE_PV=${APACHE_PV:-"2.4.72"}
AQUAMARINE_PV=${AQUAMARINE_PV:-"0.16.0"} # Same as hyprwm/aquamarine
ASSIMP_PV=${ASSIMP_PV:-"9999"}
AT_SPI2_CORE_PV=${AT_SPI2_CORE_PV:-"9999"}
ARPING_PV=${ARPING_PV:-"2.29"}
ATTR_PV=${ATTR_PV:-"2.6.0"}
AUDIT_PV=${AUDIT_PV:-"9999"} # Same as sys-process/audit or audit-userspace
AVAHI_PV=${AVAHI_PV:-"9999"}
BASH_PV=${BASH_PV:-"9999"}
BAZEL_10_PV=${BAZEL_10_PV:-"10.0.0_rc4"} # EOL on Dec 2028
BAZEL_9_PV=${BAZEL_9_PV:-"9.3.3"} # EOL on Dec 2028
BAZEL_8_PV=${BAZEL_8_PV:-"8.9.0"} # EOL on Dec 2027
BAZEL_7_PV=${BAZEL_7_PV:-"7.7.3"} # EOL on Dec 2026
BINUTILS_PV=${BINUTILS_PV:-"9999"} # Same as BINUTILS_LIBS_PV
BLAKE3_PV=${BLAKE3_PV:-"1.8.8"}
BLUEZ_PV=${BLUEZ_PV:-"9999"}
BOEHM_GC_PV=${BOEHM_GC_PV:-"8.2.12"}
BROTLI_PV=${BROTLI_PV:-"9999"}
BTRFS_PROGS_PV=${BTRFS_PROGS_PV:-"7.1"}
BUBBLEWRAP_PV=${BUBBLEWRAP_PV:-"9999"}
BUSYBOX_PV=${BUSYBOX_PV:-"9999"}
BZIP2_PV=${BZIP2_PV:-"9999"}
C_ARES_PV=${C_ARES_PV:-"9999"}
CA_CERTIFICATES_PV=${CA_CERTIFICATES_PV:-"20261130"}
CAIRO_PV=${CAIRO_PV:-"9999"}
CDPARANOIA_PV=${CDPARANOIA_PV:-"9999"}

#
# Security note:
#
# CEF uses the frequent backport technique for Chromium updates and does whole
# syncs on every major release.  Do not rely solely on major version bumps.
#
CEF_PV=${CEF_PV:-"158.0.7"}
CEF_BIN_PV=${CEF_BIN_PV:-"158.0.7"}
CEF_BIN_PV_CHROMIUM=${CEF_BIN_PV_CHROMIUM:-"158.0.8127.108"} # Keep in sync with CEF version bump
CEF_BIN_PV_REV=${CEF_BIN_PV_REV:-"8900448"} # Keep in sync with CEF version bump; without g prefix

CHROMAPRINT_PV=${CHROMAPRINT_PV:-"9999"}
CHROMIUM_PV=${CHROMIUM_PV:-"157.0.8103.78"} # Stable
CIVETWEB_PV=${CIVETWEB_PV:-"9999"}
CJSON_PV=${CJSON_PV:-"9999"}
CLAMAV_PV=${CLAMAV_PV:-"9999"}
CONTAINERD_PV=${CONTAINERD_PV:-"2.4.2"}
COLORD_PV=${COLORD_PV:-"9999"}
COREUTILS_PV=${COREUTILS_PV:-"9999"}
CPIO_PV=${CPIO_PV:-"9999"}
CPP_HTTPLIB_PV=${CPP_HTTPLIB_PV:-"9999"}
CUPS_PV=${CUPS_PV:-"9999"}
CSOUND_PV=${CSOUND_PV:-"9999"}
CURL_PV=${CURL_PV:-"9999"}
# <date-offset> ago is based on Nov 2026
CYTHON_PV=${CYTHON_PV:-"3.3.2"} # 3w ago
CYTHON_SLOT=${CYTHON_SLOT:-"3.3"}
CYTHON_ROLLING_PV=${CYTHON_ROLLING_PV:-"3.3.2"} # 3w ago
CYTHON_ROLLING_SLOT=${CYTHON_ROLLING_SLOT:-"3.3"}
CYTHON_LTS_PV=${CYTHON_LTS_PV:-"3.2.9"} # 4m ago
CYTHON_LTS_SLOT=${CYTHON_LTS_SLOT:-"3.2"}
CYTHON_3_3_PV=${CYTHON_3_3_PV:-"3.3.2"} # 3w ago
CYTHON_3_2_PV=${CYTHON_3_2_PV:-"3.2.9"} # 4m ago
CYTHON_3_1_PV=${CYTHON_3_1_PV:-"3.1.8"} # 11m ago
CYTHON_3_0_PV=${CYTHON_3_0_PV:-"3.0.12"} # 1y ago
CYTHON_0_29_PV=${CYTHON_0_29_PV:-"0.29.37.1"} # 3y ago
DASH_PV=${DASH_PV:-"9999"}
DAV1D_PV=${DAV1D_PV:-"9999"}
DBUS_PV=${DBUS_PV:-"9999"}
DISCORD_PV=${DISCORD_PV:-"1.0.152"}			# https://discord.com/download at the top of the page, stable
DISCORD_CANARY_PV=${DISCORD_CANARY_PV:-"1.0.1601"}	# https://support.discord.com/hc/en-us/articles/360035675191-Discord-Testing-Clients at the "Where can i download these clients?" > Linux section
DISCORD_PTB_PV=${DISCORD_PTB_PV:-"1.0.206"}		# https://ptb.discord.com/ at the the bottom of the page
DHCPCD_PV=${DHCPCD_PV:-"9999"}
DMENU_PV=${DMENU_PV:-"5.4"}
DNSMASQ_PV=${DNSMASQ_PV:-"2.93"}
DOCKER_PV=${DOCKER_PV:-"29.10.2"} # Same as Docker Engine.  Same as DOCKER_CLI_PV
DOCKER_COMPOSE_PV=${DOCKER_COMPOSE_PV:-"5.7.0"}
DOTCONF_PV=${DOTCONF_PV:-"1.4"}
DOUBLE_CONVERSION_PV=${DOUBLE_CONVERSION_PV:-"9999"}
ELFUTILS_PV=${ELFUTILS_PV:-"9999"}
ELOGIND_PV=${ELOGIND_PV:-"257.9999"}
EMBREE_PV=${EMBREE_PV:-"9999"}
ENET_PV=${ENET_PV:-"9999"}
FAST_FLOAT_PV=${FAST_FLOAT_PV:-"9999"}
FIREFOX_RAPID_PV=${FIREFOX_RAPID_PV:-"162.0.1"}
FIREFOX_ESR_PV=${FIREFOX_ESR_PV:-"153.9"} # Same as latest ESR
FIREFOX_ESR_153_PV=${FIREFOX_ESR_PV:-"153.9"}
FIREFOX_ESR_115_PV=${FIREFOX_ESR_PV:-"115.47"}
GAVL_PV=${GAVL_PV:-"9999"}
GAME_MUSIC_EMU_PV=${GAME_MUSIC_EMU_PV:-"0.6.5"}
GD_PV=${GD_PV:-"9999"}
GDAL_PV=${GDAL_PV:-"9999"}
GDK_PIXBUF_PV=${GDK_PIXBUF_PV:-"2.44.6"}
GECKODRIVER_PV=${GECKODRIVER_PV:-"0.27.0"}
GLIB_PV=${GLIB_PV:-"2.91.9999"}
GLIBMM_PV=${GLIBMM_PV:-"2.89.1"}
GLIBC_PV=${GLIBC_PV:-"2.44-r7"}
GNUTLS_PV=${GNUTLS_PV:-"3.8.9999"}
GOBJECT_INTROSPECTION_PV=${GOBJECT_INTROSPECTION_PV:-"1.86.0"}
GOOGLE_CHROME_PV=${GOOGLE_CHROME_PV:-"159.0.8154.112"} # Stable
GOOGLE_PERFTOOLS_PV=${GOOGLE_PERFTOOLS_PV:-"2.18"}
GRAPHICSMAGICK_PV=${GRAPHICSMAGICK_PV:-"9999"}
GSASL_PV=${GSASL_PV:-"2.2.4"}
GTK3_PV=${GTK3_PV:-"3.24.9999"}
GTK4_PV=${GTK4_PV:-"4.24.9999"}
GSL_PV=${GSL_PV:-"2.8"}
EXPAT_PV=${EXPAT_PV:-"9999"}
ESPEAK_NG_PV=${ESPEAK_NG_PV:-"9999"}
FAAC_PV=${FAAC_PV:-"9999"}
FAAD2_PV=${FAAD2_PV:-"9999"}
FDK_AAC_PV=${FDK_AAC_PV:-"2.0.3"}
FFMPEG_PV=${FFMPEG_PV:-"8.1.2"}
FFMPEG_9999_PV=${FFMPEG_9999_PV:-"9999"}
FFMPEG_5_1_PV=${FFMPEG_5_1_PV:-"5.1.10"}
FFMPEG_6_1_PV=${FFMPEG_6_1_PV:-"6.1.6"}
FFMPEG_7_1_PV=${FFMPEG_7_1_PV:-"7.1.5"}
FFMPEG_8_0_PV=${FFMPEG_8_0_PV:-"8.0.3"}
FFMPEG_8_1_PV=${FFMPEG_8_1_PV:-"8.1.2"}
FFMPEG_9_0_PV=${FFMPEG_8_1_PV:-"9.0.2"}
FILE_PV=${FILE_PV:-"5.48"}
FINDUTILS_PV=${FINDUTILS_PV:-"4.8"}
FIREJAIL_PV=${FIREJAIL_PV:-"9999"}
FLITE_PV=${FLITE_PV:-"2.2"}
FRIBIDI_PV=${FRIBIDI_PV:-"9999"}
FLAC_PV=${FLAC_PV:-"9999"}
FLUIDSYNTH_PV=${FLUIDSYNTH_PV:-"9999"}
FONTCONFIG_PV=${FONTCONFIG_PV:-"9999"}
FREEGLUT_PV=${FREEGLUT_PV-"3.6.0"}
FREETYPE_PV=${FREETYPE_PV:-"9999"}
FREI0R_PLUGINS_PV=${FREI0R_PLUGINS_PV:-"3.2.1"}
FRIBIDI_PV=${FRIBIDI_PV:-"9999"}
GEOCLUE_PV=${GEOCLUE_PV:-"2.8.2"}
GIT_PV=${GIT_PV:-"2.50.1"} # Same as git not gh.  Use cpe:2.3:a:git-scm:git:-:*:*:*:*:*:*:* and https://github.com/git/git/security
GIFLIB_PV=${GIFLIB_PV:-"9999"}
GIMP_PV=${GIMP_PV:-"9999"}
GHOSTSCRIPT_GPL_PV=${GHOSTSCRIPT_GPL_PV:-"9999"}
GLFW_PV=${GLFW_PV:-"9999"}
GLSLANG_PV=${GLSLANG_PV:-"9999"}
GMP_PV=${GMP_PV:-"6.3.0-r100"}
GNUPG_PV=${GNUPG_PV:-"2.5.20"}
GO_PV=${GO_PV:-"1.27.5"} # Same as golang.  Use cpe:2.3:a:golang:go:-:*:*:*:*:*:*:* ; See also https://go.dev/doc/devel/release#policy
GOOGLE_CLOUD_CPP_PV=${GOOGLE_CLOUD_CPP_PV:-"3.6.0"}
GRAPHITE2_PV=${GRAPHITE2_PV:-"1.3.15"}
GREP_PV=${GREP_PV:-"3.8"}
GSTREAMER_PV=${GSTREAMER_PV:-"1.28.10"}
GSM_PV=${GSM_PV:-"1.0.24"}
GZIP_PV=${GZIP_PV:-"9999"}
HARFBUZZ_PV=${HARFBUZZ_PV:-"9999"}
HARDENED_MALLOC_PV=${HARDENED_MALLOC_PV:-"2026081300"}
HASHCAT_PV=${HASHCAT_PV:-"8.0.0"}
HDF5_PV=${HDF5_PV:-"9999"}
HIGHWAY_PV=${HIGHWAY_PV:-"9999"}
HIREDIS_PV=${HIREDIS_PV:-"1.5.0"}
HYPHEN_PV=${HYPHEN_PV:-"2.8.9"}
HYPRLAND_PV=${HYPRLAND_PV:-"0.57.2"}
HYPRLANG_PV=${HYPRLANG_PV:-"9999"}
HYPRTOOLKIT_PV=${HYPRTOOLKIT_PV:-"9999"}
HYPRUTILS_PV=${HYPRUTILS_PV:-"9999"}
ICEAUTH_PV=${ICEAUTH_PV:-"1.0.2"}
ICU_PV=${ICU_PV:-"80.0.9999"}
INKSCAPE_PV=${INKSCAPE_PV:-"1.4.4"}
IMAGEMAGICK_PV=${IMAGEMAGICK_PV:-"9999"}
IMATH_PV=${IMATH_PV:-"3.2.3"}
INIPARSER_PV=${INIPARSER_PV:-"4.2.5"}
INTEL_MICROCODE_PV=${INTEL_MICROCODE_PV:-"20260811"} # Do not change the format
IPUTILS_PV=${IPUTILS_PV:-"99999999"}
IPTABLES_PV=${IPTABLES_PV:-"9999"}
ISPC_PV=${ISPC_PV:-"9999"}
IWD_PV=${IWD_PV:-"3.12"}
JQ_PV=${JQ_PV:-"9999"}
JACK2_PV=${JACK2_PV:-"1.9.22"}
JANSSON_PV=${JANSSON_PV:-"9999"}
JBIG2DEC_PV=${JBIG2DEC_PV:-"9999"}
JEMALLOC_PV=${JEMALLOC_PV:-"5.4.0"} # Same as JEMALLOC_USD_PV
JSON_C_PV=${JSON_C_PV:-"9999"}
JSON_GLIB_PV=${JSON_GLIB_PV:-"1.10.0"}
JSONCPP_PV=${JSONCPP_PV:-"9999"}
KBD_PV=${KBD_PV:-"2.10.0"}
KDSINGLEAPPLICATION_PV=${KDSINGLEAPPLICATION_PV:-"1.2.1"}
KMOD_PV=${KMOD_PV:-"9999"}
KSH_PV=${KSH_PV:-"9999"}
KVAZAAR_PV=${KVAZAAR_PV:-"9999"}
LBZIP2_PV=${LBZIP2_PV:-"9999"}
LCMS_PV=${LCMS_PV:-"9999"}
LENSFUN_PV=${LENSFUN_PV:-"9999"}
LERC_PV=${LERC_PV:-"9999"}
LEVEL_ZERO_PV=${LEVEL_ZERO_PV:-"1.31.0"}
LEVELDB_PV=${LEVELDB_PV:-"9999"}
LIBAOM_PV=${LIBAOM_PV:-"9999"}

# Bump the libapparmor to the latest point releases, because the distro doesn't
# use slot when it should.
LIBAPPARMOR_5_0_PV=${LIBAPPARMOR_5_0_PV:-"5.0.2"} # Rolling
LIBAPPARMOR_4_1_PV=${LIBAPPARMOR_4_1_PV:-"4.1.7"} # LTS, 5 years

LIBARCHIVE_PV=${LIBARCHIVE_PV:-"9999"}
LIBASS_PV=${LIBASS_PV:-"0.17.4"}
LIBAVIF_PV=${LIBAVIF_PV:-"9999"}
LIBB2_PV=${LIBB2_PV:-"0.98.1"}
LIBBACKTRACE_PV=${LIBBACKTRACE_PV:-"9999"}
LIBBLURAY_PV=${LIBBLURAY_PV:-"1.4.1"}
LIBBPF_PV=${LIBBPF_PV:-"9999"}
LIBBSD_PV=${LIBBSD_PV:-"0.11.8"}
LIBCACA_PV=${LIBCACA_PV:-"9999"}
LIBCAMERA_PV=${LIBCAMERA_PV:-"0.6.0"}
LIBCAP_PV=${LIBCAP_PV:-"9999"}
LIBCDIO_PARANOIA_PV=${LIBCDIO_PARANOIA_PV:-"9999"}
LIBCDIO_PV=${LIBCDIO_PV:-"9999"}
LIBCGROUP_PV=${LIBCGROUP_PV:-"9999"}
LIBCLOUDPROVIDERS_PV=${LIBCLOUDPROVIDERS_PV:-"0.4.0"}
LIBDATACHANNEL_PV=${LIBDATACHANNEL_PV:-"0.24.4"}
LIBDCA_PV=${LIBDCA_PV:-"0.0.7"}
LIBDE265_PV=${LIBDE265_PV:-"1.1.1"}
LIBDEFLATE_PV=${LIBDEFLATE_PV:-"9999"}
LIBDICOM_PV=${LIBDICOM_PV:-"1.2.1"}
LIBDISPLAY_INFO_PV=${LIBDISPLAY_INFO_PV:-"9999"}
LIBDRM_PV=${LIBDRM_PV:-"9999"}
LIBDVDNAV_PV=${LIBDVDNAV_PV:-"7.0.0"}
LIBDVDREAD_PV=${LIBDVDREAD_PV:-"9999"}
LIBEDIT_PV=${LIBEDIT_PV:-"20260305"}
LIBEI_PV=${LIBEI_PV:-"9999"}
LIBEV_PV=${LIBEV_PV:-"4.28"}
LIBEVENT_PV=${LIBEVENT_PV:-"9999"}
LIBFFI_PV=${LIBFFI_PV:-"9999"}
LIBFONTENC_PV=${LIBFONTENC_PV:-"1.1.8"}
LIBGCRYPT_PV=${LIBGCRYPT_PV:-"9999"}
LIBGLVND_PV=${LIBGLVND_PV:-"1.7.0"}
LIBGPHOTO2_PV=${LIBGPHOTO2_PV:-"2.5.34"}
LIBHEIF_PV=${LIBHEIF_PV:-"9999"}
LIBICE_PV=${LIBICE_PV:-"1.1.2"}
LIBID3TAG_PV=${LIBID3TAG_PV:-"9999"}
LIBIDN_PV=${LIBIDN_PV:-"1.44"}
LIBIDN2_PV=${LIBIDN2_PV:-"2.1.1"}
LIBINPUT_PV=${LIBINPUT_PV:-"9999"}
LIBEXIF_PV=${LIBEXIF_PV:-"9999"}
LIBFMT_PV=${LIBFMT_PV:-"9999"}
LIBITE_PV=${LIBITE_PV:-"2.6.2"}
LIBJPEG_TURBO_PV=${LIBJPEG_TURBO_PV:-"9999"}
LIBJXL_PV=${LIBJXL_PV:-"9999"}
LIBLC3_PV=${LIBLC3_PV:-"1.1.2"}
LIBLIFTOFF_PV=${LIBLIFTOFF_PV:-"9999"}
LIBMD_PV=${LIBMD_PV:-"1.2.0"}
LIBMICRODNS_PV=${LIBMICRODNS_PV:-"9999"}
LIBMICROHTTPD_PV=${LIBMICROHTTPD_PV:-"1.0.10"}
LIBMODPLUG_PV=${LIBMODPLUG_PV:-"9999"}
LIBMNL_PV=${LIBMNL_PV:-"1.0.5"}
LIBMSPACK_PV=${LIBMSPACK_PV:-"9999"}
LIBNDP_PV=${LIBNDP_PV:-"1.8"}
LIBNFTNL_PV=${LIBNFTNL_PV:-"9999"}
LIBNFNETLINK_PV=${LIBNFNETLINK_PV:-"1.0.2"}
LIBNETFILTER_CONNTRACK_PV=${LIBNETFILTER_CONNTRACK_PV:-"1.0.9"}
LIBNL_PV=${LIBNL_PV:-"3.12.0"}
LIBNVME_PV=${LIBNVME_PV:-"1.16.2"}
LIBOGG_PV=${LIBOGG_PV:-"9999"}
LIBPCAP_PV=${LIBPCAP_PV:-"9999"}
LIBPCRE2_PV=${LIBPCRE2_PV:-"9999"}
LIBPCIACCESS_PV=${LIBPCIACCESS_PV:-"0.19"}
LIBPLACEBO_PV=${LIBPLACEBO_PV:-"9999"}
LIBPNG_PV=${LIBPNG_PV:-"9999"}
LIBPROJECTM_PV=${LIBPROJECTM_PV:-"9999"} # Missing UAF mitigation commit in tagged
LIBPROXY_PV=${LIBPROXY_PV:-"9999"}
LIBPULSE_PV=${LIBPULSE_PV:-"9999"}
LIBPSL_PV=${LIBPSL_PV:-"0.23.0"}
LIBQALCULATE_PV=${LIBQALCULATE_PV:-"5.12.0"}
LIBRAW_PV=${LIBRAW_PV:-"9999"}
LIBRESSL_PV=${LIBRESSL_PV:-"4.3.3"}
LIBRIST_PV=${LIBRIST_PV:-"9999"}
LIBRSVG_PV=${LIBRSVG_PV:-"9999"}
LIBSAMPLERATE_PV=${LIBSAMPLERATE_PV:-"0.2.2"}
LIBSELINUX_PV=${LIBSELINUX_PV:-"9999"}
LIBSECCOMP_PV=${LIBSECCOMP_PV:-"2.6.1"}
LIBSECRET_PV=${LIBSECRET_PV:-"0.21.3"}
LIBSEPOL_PV=${LIBSEPOL_PV:-"9999"}
LIBSIXEL_PV=${LIBSIXEL_PV:-"1.8.7_p2"}
LIBSM_PV=${LIBSM_PV:-"1.2.4"}
LIBSODIUM_PV=${LIBSODIUM_PV:-"1.0.22-r100"}
LIBSOUP_PV=${LIBSOUP_PV:-"3.9999"}
LIBSOUP3_PV=${LIBSOUP3_PV:-"3.9999"}
LIBSOUP2_PV=${LIBSOUP2_PV:-"2.74.9999"}
LIBSPNG_PV=${LIBSPNG_PV:-"0.7.3"}
LIBSNDFILE_PV=${LIBSNDFILE_PV:-"9999"}
LIBSRTP_3_PV=${LIBSRTP_3_PV:-"9999"}
LIBSRTP_2_PV=${LIBSRTP_2_PV:-"2.8.0"}
LIBSSH_PV=${LIBSSH_PV:-"9999"}
LIBSSH2_PV=${LIBSSH2_PV:-"9999"}
LIBSDL_PV=${LIBSDL_PV:-"9999"}
LIBSDL2_PV=${LIBSDL2_PV:-"9999"}
LIBSDL3_PV=${LIBSDL3_PV:-"9999"}
LIBSPECTRE_PV=${LIBSPECTRE_PV:-"0.2.11"}
LIBTEAM_PV=${LIBTEAM_PV:-"1.32"}
LIBTHEORA_PV=${LIBTHEORA_PV:-"9999"}
LIBUEV_PV=${LIBUEV_PV:-"2.4.1"}
LIBULTRAHDR_PV=${LIBULTRAHDR_PV:-"9999"}
LIBUNWIND_PV=${LIBUNWIND_PV:-"9999"}
LIBUSB_PV=${LIBUSB_PV:-"9999"}
LIBUV_PV=${LIBUV_PV:-"9999"}
LIBVA_PV=${LIBVA_PV:-"9999"}
LIBVISUAL_0_4_PV=${LIBVISUAL_0_4_PV:-"0.4.2"}
LIBVISUAL_0_5_PV=${LIBVISUAL_0_5_PV:-"9999"}
LIBVORBIS_PV=${LIBVORBIS_PV:-"9999"}
LIBVPX_PV=${LIBVPX_PV:-"9999"}
LIBV4L_PV=${LIBV4L_PV:-"1.30.0"}
LIBVMAF_PV=${LIBVMAF_PV:-"3.2.0"}
LIBWEBP_PV=${LIBWEBP_PV:-"9999"}
LIBYUV_PV=${LIBYUV_PV:-"1985"}
LIBWMF_PV=${LIBWMF_PV:-"9999"}
LIBX11_PV=${LIBX11_PV:-"1.8.14"}
LIBXCB_PV=${LIBXCB_PV:-"9999"}
LIBXCURSOR_PV=${LIBXCURSOR_PV:-"9999"}
LIBXCVT_PV=${LIBXCVT_PV:-"9999"}
LIBXDMCP_PV=${LIBXDMCP_PV:-"1.1.5"}
LIBXEXT_PV=${LIBXEXT_PV:-"1.3.6"}
LIBXFIXES_PV=${LIBXFIXES_PV:-"5.0.3"}
LIBXFONT2_PV=${LIBXFONT2_PV:-"9999"}
LIBXFT_PV=${LIBXFT_PV:-"2.3.9"}
LIBXI_PV=${LIBXI_PV:-"1.8.4"}
LIBXINERAMA_PV=${LIBXINERAMA_PV:-"1.1.3"}
LIBXKBCOMMON_PV=${LIBXKBCOMMON_PV:-"9999"}
LIBXKBFILE_PV=${LIBXKBFILE_PV:-"1.2.0"}
LIBXML2_PV=${LIBXML2_PV:-"9999"}
LIBXPM_PV=${LIBXPM_PV:-"3.5.20"}
LIBXPRESENT_PV=${LIBXPRESENT_PV:-"1.0.2"}
LIBXRANDR_PV=${LIBXRANDR_PV:-"1.5.4"}
LIBXRENDER_PV=${LIBXRENDER_PV:-"0.9.13"}
LIBXSHMFENCE_PV=${LIBXSHMFENCE_PV:-"1.3.1"}
LIBXSLT_PV=${LIBXSLT_PV:-"1.1.44"}
LIBXT_PV=${LIBXT_PV:-"1.3.0"}
LIBXTST_PV=${LIBXTST_PV:-"1.2.6"}
LIBXV_PV=${LIBXV_PV:-"1.0.13"}
LIBXXF86VM_PV=${LIBXXF86VM_PV:-"1.1.3"}
LIBZEN_PV=${LIBZEN_PV:-"9999"}
LIBZIP_PV=${LIBZIP_PV:-"9999"}
LIEF_PV=${LIEF_PV:-"9999"}
LINUX_KERNEL_7_4_PV=${LINUX_KERNEL_7_4_PV:-"7.4.9999"}
LINUX_KERNEL_7_4_RC_PV=${LINUX_KERNEL_7_4_RC_PV:-"7.4_rc7"}
LINUX_KERNEL_7_3_PV=${LINUX_KERNEL_7_3_PV:-"7.3.9"}
LINUX_KERNEL_6_18_PV=${LINUX_KERNEL_6_18_PV:-"6.18.68"}
LINUX_KERNEL_6_12_PV=${LINUX_KERNEL_6_12_PV:-"6.12.122"}
LINUX_KERNEL_6_6_PV=${LINUX_KERNEL_6_6_PV:-"6.6.165"}
LINUX_KERNEL_6_1_PV=${LINUX_KERNEL_6_1_PV:-"6.1.195"}
LINUX_KERNEL_5_15_PV=${LINUX_KERNEL_5_15_PV:-"5.15.227"}
LINUX_KERNEL_5_10_PV=${LINUX_KERNEL_5_10_PV:-"5.10.276"}
LINUX_FIRMWARE_PV=${LINUX_FIRMWARE_PV:-"20260815"} # Do not change the YYYYMMDD format
LINUX_FIRMWARE_AMD_SEV_PV=${LINUX_FIRMWARE_AMD_SEV_PV:-"20250729"} # Do not change the YYYYMMDD format
LINUX_FIRMWARE_AMD_UCODE_PV=${LINUX_FIRMWARE_AMD_UCODE_PV:-"20250724"} # Do not change the YYYYMMDD format
LILV_PV=${LILV_PV:-"0.28.0"}
LUA_PV=${LUA_PV:-"5.5.1"} # Latest tagged
LUA_5_5_PV=${LUA_5_5_PV:-"5.5.1"}
LUA_5_4_PV=${LUA_5_4_PV:-"5.4.9"}
LV2_PV=${LV2_PV:-"9999"}
LZ4_PV=${LZ4_PV:-"9999"}
LZIP_PV=${LZIP_PV:-"1.22"}
LZO_PV=${LZIP_PV:-"2.10"}
MBEDTLS_4_PV=${MBEDTLS_PV:-"4.2.0"}
MBEDTLS_3_PV=${MBEDTLS_PV:-"3.6.7"}
MESA_PV=${MESA_PV:-"9999"}
MIMALLOC_1_PV=${MIMALLOC_1_PV:-"1.15.5"}
MIMALLOC_2_PV=${MIMALLOC_2_PV:-"2.5.5"}
MIMALLOC_3_PV=${MIMALLOC_3_PV:-"3.7.2"}
MINIZIP_NG_PV=${MINIZIP_NG_PV:-"9999"}
MIT_KRB5_PV=${MIT_KRB_PV:-"9999"}
MERCURIAL_PV=${MERCURIAL_PV:-"7.2.1"}
MOD_WSGI_PV=${MOD_WSGI_PV:-"6.1.1"}
MOLD_PV=${MOLD_PV:-"3.0.0"}
MPG123_PV=${MPG123_PV:-"1.33.6"}
MPV_PV=${MPV_PV:-"9999"}
MUJS_PV=${MUJS_PV:-"9999"}
MUPARSER_PV=${MUPARSER_PV:-"9999"}
MUSL_PV=${MUSL_PV:-"1.2.6"}
NAS_PV=${NAS_PV:-"1.9.5"}
NCURSES_PV=${NCURSES_PV:-"6.5_p20251213"}
NETTLE_PV=${NETTLE_PV:-"9999"}
NETWORKMANAGER_PV=${NETWORKMANAGER_PV:-"9999"}
NEWT_PV=${NEWT_PV:-"9999"}
NFTABLES_PV=${NFTABLES_PV:-"9999"}
NGTCP2_PV=${NGTCP2_PV:-"1.23.0"}
NGHTTP2_PV=${NGHTTP2_PV:-"9999"}
NGHTTP3_PV=${NGHTTP3_PV:-"1.16.0"}
NGINX_PV=${NGINX_PV:-"1.31.11"}
NGINX_1_31_PV=${NGINX_1_31_PV:-"1.31.11"}
NGINX_1_30_PV=${NGINX_1_30_PV:-"1.30.9"}
NLOHMANN_JSON_PV=${NLOHMANN_JSON_PV:-"9999"}
NOCTALIA_5_PV=${NOCTALIA_5_PV:-"5.9999"}
NOCTALIA_QS_PV=${NOCTALIA_QS_PV:-"9999"}
NODEJS_26_PV=${NODEJS_26_PV:-"26.15.0"}
NODEJS_24_PV=${NODEJS_24_PV:-"24.24.0"}
NODEJS_22_PV=${NODEJS_22_PV:-"22.24.0"}
NSPR_PV=${NSPR_PV:-"4.41"}
NSS_PV=${NSS_PV:-"3.135"}
NUMACTL_PV=${NUMACTL_PV:-"9999"}
NVIDIA_DRIVERS_620_PV=${NVIDIA_DRIVERS_620_PV:-"620.85"} # RTM
NVIDIA_DRIVERS_595_PV=${NVIDIA_DRIVERS_595_PV:-"595.112"}
NVIDIA_DRIVERS_580_PV=${NVIDIA_DRIVERS_580_PV:-"580.196"}
PAMBASE_PV=${PAMBASE_PV:-"20251104"}
PGVECTOR_PV=${PGVECTOR_PV:-"0.8.7"}
OFONO_PV=${OFONO_PV:-"2.17"}
OGRE_PV=${OGRE_PV:-"9999"}
OLLAMA_PV=${OLLAMA_PV:-"9999"}
ONNXRUNTIME_PV=${ONNXRUNTIME_PV:-"1.29.0"}
OPENAL_PV=${OPENAL_PV:-"1.25.2"}
OPENBLAS_PV=${OPENBLAS_PV:-"9999"}
OPENCOLORIO_PV=${OPENCOLORIO_PV:-"9999"}
OPENCORE_AMR_PV=${OPENCORE_AMR_PV:-"0.1.6"}
OPENCV4_PV=${OPENCV4_PV:-"4.9999"}
OPENCV5_PV=${OPENCV4_PV:-"5.9999"}
OPENEXR_PV=${OPENEXR_PV:-"9999"}
OPENIMAGEIO_3_0_PV=${OPENIMAGEIO_3_0_PV:-"3.0.9999"}
OPENIMAGEIO_3_1_PV=${OPENIMAGEIO_3_1_PV:-"3.1.9999"}
OPENJPEG_PV=${OPENJPEG_PV:-"9999"}
OPENJPH_PV=${OPENJPH_PV:-"0.30.0"}
OPENLDAP_PV=${OPENLDAP_PV:-"9999"}
OPENRC_PV=${OPENRC_PV:-"0.64.1"}
OPENSSL_PV_4_1_PV=${OPENSSL_PV_4_1_PV:-"4.1.9999"}
OPENSSL_PV_4_0_PV=${OPENSSL_PV_4_0_PV:-"4.0.9999"}
OPENSSL_PV_3_6_PV=${OPENSSL_PV_3_6_PV:-"3.6.9999"} # EOL
OPENSSL_PV_3_5_PV=${OPENSSL_PV_3_5_PV:-"3.5.9999"}
OPUS_PV=${OPUS_PV:-"9999"}
OPENH264_PV=${OPENH264_PV:-"9999"}
OPENSUBDIV_PV=${OPENSUBDIV_PV:-"9999"}
OPENUSD_25_PV=${OPENUSD_26_PV:-"25.11"}
OPENUSD_26_PV=${OPENUSD_26_PV:-"26.9999"}
OPENVINO_PV=${OPENVINO_PV:-"9999"}
OPUSFILE_PV=${OPUSFILE_PV:-"9999"}
ORC_PV=${ORC_PV:-"0.4.42"}
OSL_PV=${OSL_PV:-"9999"}
PAM_PV=${PAM_PV:-"9999"}
PANGO_PV=${PANGO_PV:-"1.58.0"}
PERL_PV=${PERL_PV:-"5.40.5"}
PERL_5_44_PV=${PERL_5_44_PV:-"5.44.0"}
PERL_5_42_PV=${PERL_5_42_PV:-"5.42.3"}
PERL_5_40_PV=${PERL_5_40_PV:-"5.40.5"}
PIGZ_PV=${PIGZ_PV:-"2.8"}
PIPEWIRE_PV=${PIPEWIRE_PV:-"9999"}
PIXMAN_PV=${PIXMAN_PV:-"9999"}
PHP_8_6_PV=${PHP_8_5_PV:-"8.6.1"}
PHP_8_5_PV=${PHP_8_5_PV:-"8.5.14"}
PHP_8_4_PV=${PHP_8_4_PV:-"8.4.29"}
PHP_8_3_PV=${PHP_8_3_PV:-"8.3.38"}
PHP_8_2_PV=${PHP_8_2_PV:-"8.2.37"}
PLZIP_PV=${PLZIP_PV:-"1.11"}
PROXYCHAINS_PV=${PROXYCHAINS_PV:-"9999"}
PUGIXML_PV=${PUGIXML_PV:-"1.16"}
POLKIT_PV=${POLKIT_PV:-"9999"}
POPPLER_PV=${POPPLER_PV:-"9999"}
POPT_PV=${POPT_PV:-"1.19"}
PROCPS_PV=${PROCPS_PV:-"9999"}
PCSC_LITE_PV=${PCSC_LITE_PV:-"2.5.1"}
PG_SEARCH_PV=${PG_SEARCH_PV:-"0.25.0"}
PODMAN_5_PV=${PODMAN_5_PV:-"5.8.9"} # We force the latest per major version because of monoslot issue.
PODMAN_6_PV=${PODMAN_6_PV:-"6.1.4"} # We force the latest per major version because of monoslot issue.
POSTGRES_LIVE_PV=${POSTGRES_LIVE_PV:-"9999"}
POSTGRES_19_PV=${POSTGRES_19_PV:-"19_rc2"}
POSTGRES_18_PV=${POSTGRES_18_PV:-"18.7"}
POSTGRES_17_PV=${POSTGRES_17_PV:-"17.12"}
POSTGRES_16_PV=${POSTGRES_16_PV:-"16.16"}
POSTGRES_15_PV=${POSTGRES_15_PV:-"15.20"}
POSTGRES_14_PV=${POSTGRES_14_PV:-"14.25"}
PYSTRING_PV=${PYSTRING_PV:-"1.1.4"}
PYTHON_3_15_PV=${PYTHON_3_15_PV:-"3.15.3"}
PYTHON_3_14_PV=${PYTHON_3_14_PV:-"3.14.11"}
PYTHON_3_13_PV=${PYTHON_3_13_PV:-"3.13.18"}
PYTHON_3_12_PV=${PYTHON_3_12_PV:-"3.12.16"}
PYTHON_3_11_PV=${PYTHON_3_11_PV:-"3.11.18"}
RUBY_4_0_PV=${RUBY_4_0_PV:-"4.0.10"}
RUBY_3_4_PV=${RUBY_3_4_PV:-"3.4.13"}
RUBY_3_3_PV=${RUBY_3_3_PV:-"3.3.14"}
RUNC_PV=${RUNC_PV:-"1.6.0"}
QCORO_PV=${QCORO_PV:-"0.13.0"}
QRENCODE_PV=${QRENCODE_PV:-"4.1.0"} # Same as libqrencode
QT5COMPAT_6_PV=${QT5COMPAT_6_PV:-"6.9999"}
QTBASE_6_PV=${QTBASE_6_PV:-"6.9999"}
QTDECLARATIVE_6_PV=${QTDECLARATIVE_6_PV:-"6.9999"}
QTIMAGEFORMATS_6_PV=${QTIMAGEFORMATS_6_PV:-"6.9999"}
QTQUICK3D_6_PV=${QTQUICK3D_6_PV:-"6.9999"}
QTTOOLS_6_PV=${QTTOOLS_6_PV:-"6.9999"}
QTWAYLAND_6_PV=${QTWAYLAND_6_PV:-"6.9999"}
QTWEBENGINE_6_PV=${QTWEBENGINE_6_PV:-"6.9999"}
QUIRC_PV=${QUIRC_PV:-"1.2"}
RAPIDJSON_PV=${RAPIDJSON_PV:-"9999"}
RAV1E_PV=${RAV1E_PV:-"9999"}
READLINE_PV=${READLINE_PV:-"9999"}
RECASTNAVIGATION_PV=${RECASTNAVIGATION_PV:-"9999"}
REDIS_PV=${REDIS_PV:-"9999"}
RHASH_PV=${RHASH_PV:-"9999"}
RNNOISE_PV=${RNNOISE_PV:-"0.4.1_p20170902"}
RTMPDUMP_PV=${RTMPDUMP_PV:-"9999"}
RUBBERBAND_PV=${RUBBERBAND_PV:-"4.0.0"}
RUSTLS_FFI_PV=${RUSTLS_FFI_PV:-"0.15.1"}
# <x> ago was last evaluated on Nov 17, 2026.
# We use 1 month because 14 or 3 days remediation CISA deadline is assumed for the worst case RCE from miscompilation vulnerability.
RUST_PV=${RUST_PV:-"1.100.0"} # 1w ago, LLVM 23, within 1 month or latest security update, cpe:2.3:a:rust-lang:rust:*:*:*:*:*:*:*:*
RUST_LLVM_ROLLING_PV=${RUST_LLVM_ROLLING_PV:-"1.100.1"} # 1w ago, LLVM 23, for build time stability, network facing allowed
RUST_LLVM_ROLLING_SLOT=${RUST_LLVM_ROLLING_SLOT:-"23"} # LLVM_SLOT
RUST_LLVM_LTS_PV=${RUST_LLVM_LTS_PV:-"1.98.1"} # 3m ago, LLVM 22, for build time stability, network facing disallowed
RUST_LLVM_LTS_SLOT=${RUST_LLVM_LTS_SLOT:-"23"} # LLVM_SLOT
RUST_LLVM_LIVE_PV=${RUST_LLVM_LIVE_PV:-"9999"} # now, LLVM 23, live security-critical, web browser security standard
RUST_LLVM_LIVE_TIMESTAMP=${RUST_LLVM_LIVE_TIMESTAMP:-"Fri, 6 Nov 2026 10:09:36 -0800"} # From https://github.com/rust-lang/rust/commits/main/src/version or https://github.com/rust-lang/rust/commit/<COMMIT_ID>.patch
RUST_LLVM_LIVE_INTERNAL_VERSION=${RUST_LLVM_LIVE_INTERNAL_VERSION:-"1.102.0"} # From https://github.com/rust-lang/rust/commits/main/src/version
RUST_LLVM_LIVE_SLOT=${RUST_LLVM_LIVE_SLOT:-"23"} # LLVM_SLOT, from https://github.com/rust-lang/rust/blob/main/.gitmodules#L28
RUST_LLVM_23_PV=${RUST_LLVM_23_PV:-"1.100.1"} # 1m ago, for C++ and multislot LLVM scenario, network facing allowed
RUST_LLVM_22_PV=${RUST_LLVM_22_PV:-"1.98.1"} # 3m ago, for C++ and multislot LLVM scenario, network facing disallowed
RUST_LLVM_21_PV=${RUST_LLVM_21_PV:-"1.94.1"} # 8m ago, for C++ and multislot LLVM scenario, network facing disallowed
RUST_LLVM_20_PV=${RUST_LLVM_20_PV:-"1.90.0"} # 1y ago, for C++ and multislot LLVM scenario, network facing disallowed
RUST_LLVM_19_PV=${RUST_LLVM_19_PV:-"1.86.0"} # 1y ago, for C++ and multislot LLVM scenario, network facing disallowed
RUST_LLVM_18_PV=${RUST_LLVM_18_PV:-"1.81.0"} # 2y ago, for C++ and multislot LLVM scenario, network facing disallowed
RUST_LLVM_17_PV=${RUST_LLVM_17_PV:-"1.77.2"} # 2y ago, for C++ and multislot LLVM scenario, network facing disallowed
SAMBA_PV=${SAMBA_PV:-"9999"}
SCCACHE_PV=${SCCACHE_PV:-"0.20.1"}
SEATD_PV=${SEATD_PV:-"9999"}
SED_PV=${SED_PV:-"4.10"}
SELENIUM_PV=${SELENIUM_PV:-"4.14.0"}
SHADOW_PV=${SHADOW_PV:-"4.19.3"}
SNAPPY_PV=${SNAPPY_PV:-"9999"}
SNDIO_PV=${SNDIO_PV:-"9999"}
SLANG_PV=${SLANG_2_PV:-"2.3.3"}
SPANDSP_PV=${SPANDSP_PV:-"3.0.0"}
SPEECH_DISPATCHER_PV=${SPEECH_DISPATCHER_PV:-"9999"}
SPEEX_PV=${SPEEX_PV:-"9999"}
SPEEXDSP_PV=${SPEEXDSP_PV:-"1.2.1"}
SPIDERMONKEY_153_PV=${SPIDERMONKEY_153_PV:-"153.5.1"}
SPIDERMONKEY_140_PV=${SPIDERMONKEY_140_PV:-"140.17"}
SPIRV_HEADERS_PV=${SPIRV_HEADERS_PV:-"9999"}
SPIRV_TOOLS_PV=${SPIRV_TOOLS_PV:-"9999"}
SPIRV_LLVM_TRANSLATOR_24_PV=${SPIRV_LLVM_TRANSLATOR_24_PV:-"24.0.9999"}
SPIRV_LLVM_TRANSLATOR_23_PV=${SPIRV_LLVM_TRANSLATOR_23_PV:-"23.1.3"}
SPIRV_LLVM_TRANSLATOR_22_PV=${SPIRV_LLVM_TRANSLATOR_22_PV:-"22.1.8"}
SPIRV_LLVM_TRANSLATOR_21_PV=${SPIRV_LLVM_TRANSLATOR_21_PV:-"21.1.13"}
SPIRV_LLVM_TRANSLATOR_20_PV=${SPIRV_LLVM_TRANSLATOR_20_PV:-"20.1.19"}
SPIRV_LLVM_TRANSLATOR_19_PV=${SPIRV_LLVM_TRANSLATOR_19_PV:-"19.1.24"}
SRT_PV=${SRT_PV:-"9999"}
SQLITE_PV=${SQLITE_PV:-"9999"}
SUBRANDR_PV=${SUBRANDR_PV:-"9999"}
SUBVERSION_PV=${SUBVERSION_PV:-"9999"}
SUDO_PV=${SUDO_PV:-"9999"}
SVT_AV1_PV=${SVG_AV1_PV:-"9999"}
SWAY_PV=${SWAY_PV:-"9999"}
SWAYBG_PV=${SWAYBG_PV:-"1.2.2"}
SYSTEMD_PV=${SYSTEMD_PV:-"9999"}
TABBED_PV=${TABBED_PV:-"0.8"}
TAGLIB_PV=${TAGLIB_PV:-"9999"}
TAR_PV=${TAR:-"9999"}
TBB_PV=${TBB_PV:-"9999"}
THEROCK_PV=${THEROCK_PV:-"10.1"}
TESSERACT_PV=${TESSERACT_PV:-"9999"}
TIFF_PV=${TIFF_PV:-"9999"}
TINYXML_PV=${TINYXML_PV:-"9999"}
TOMLPLUSPLUS_PV=${TOMLPLUSPLUS_PV:-"9999"}
TREMOR_PV=${TREMOR_PV:-"9999"}
TSLIB_PV=${TSLIB_PV:-"1.24"}
TWOLAME_PV=${TWOLAME_PV:-"0.4.0"}
UCHARDET_PV=${UCHARDET_PV:-"9999"}
UNRAR_PV=${UNRAR_PV:-"6.2.3"}
UNZIP_PV=${UNZIP_PV:-"6.0_p32"} # Vendor:  Info-ZIP (base), Debian (patchset)
UTIL_LINUX_PV=${UTIL_LINUX_PV:-"9999"}
UTFCPP_PV=${UTFCPP_PV:-"9999"}
UUTILS_COREUTILS_PV=${UUTILS_COREUTILS_PV:-"9999"}
UVG266_PV=${UVG266_PV:-"9999"}
VAPORSYNTH_PV=${VAPORSYNTH_PV:-"77"}
VIDSTAB_PV=${VIDSTAB_PV:-"9999"}
VIPS_PV=${VIPS_PV:-"8.19.0"}
VO_AMRWBENC_PV=${VO_AMRWBENC_PV:-"9999"}
WAZUH_PV=${WAZUH_PV:-"4.14.8"}
VSCODE_PV=${VSCODE_PV:-"1.123.1"}
VULKAN_PV=${VULKAN_PV:-"1.4.369.0"} # Same as VULKAN_HEADERS_PV, VULKAN_LOADER_PV, VULKAN_TOOLS_PV
VULKANMEMORYALLOCATOR_PV=${VULKANMEMORYALLOCATOR_PV:-"3.4.0"}
VVDEC_PV=${VVDEC_PV:-"9999"}
VVENC_PV=${VVENC_PV:-"9999"}
WAVPACK_PV=${WAVPACK_PV:-"9999"}
WAYLAND_PV=${WAYLAND_PV:-"9999"}
WEBKIT_GTK_PV=${WEBKIT_GTK_PV:-"2.54.4"}
WEBKIT_GTK_STABLE_PV=${WEBKIT_GTK_PV:-"2.54.4"}
WHISPER_CPP_PV=${WHISPER_CPP_PV:-"9999"}
WILDMIDI_PV=${WILDMIDI_PV:-"9999"}
WLROOTS_PV=${WLROOTS_PV:-"9999"}
WOFF2_PV=${WOFF2_PV:-"9999"}
X264_PV=${X264_PV:-"9999"}
# OpenJDK = dev-java/openjdk
OPENJDK_8_PV=${OPENJDK_8_PV:-"8.514_p01"} # https://github.com/openjdk/jdk8u/tags
OPENJDK_11_PV=${OPENJDK_11_PV:-"11.0.33.1_p1"} # https://github.com/openjdk/jdk11u/tags
OPENJDK_17_PV=${OPENJDK_17_PV:-"17.0.21.1_p2"} # https://github.com/openjdk/jdk17u/tags
OPENJDK_21_PV=${OPENJDK_21_PV:-"21.0.13.1_p2"} # https://github.com/openjdk/jdk21u/tags
OPENJDK_25_PV=${OPENJDK_25_PV:-"25.0.5.1_p2"} # https://github.com/openjdk/jdk25u/tags
OPENJDK_27_PV=${OPENJDK_27_PV:-"27.0.1.1_p4"} # https://github.com/openjdk/jdk27u/tags
OPENJDK_28_PV=${OPENJDK_28_PV:-"28_alpha26"} # https://github.com/openjdk/jdk28u/tags
# Eclipse Temurin = dev-java/openjdk-bin, dev-java/openjdk-jre-bin
OPENJDK_BIN_8_PV=${OPENJDK_BIN_8_PV:-"8.514_p01"} # https://github.com/adoptium/temurin8-binaries/tags
OPENJDK_BIN_11_PV=${OPENJDK_BIN_11_PV:-"11.0.33.1_p1"} # https://github.com/adoptium/temurin11-binaries/tags
OPENJDK_BIN_17_PV=${OPENJDK_BIN_17_PV:-"17.0.21.1_p2"} # https://github.com/adoptium/temurin17-binaries/tags
OPENJDK_BIN_21_PV=${OPENJDK_BIN_21_PV:-"21.0.13.1_p2"} # https://github.com/adoptium/temurin21-binaries/tags
OPENJDK_BIN_25_PV=${OPENJDK_BIN_25_PV:-"25.0.5.1_p2"} # https://github.com/adoptium/temurin25-binaries/tags
OPENJDK_BIN_27_PV=${OPENJDK_BIN_27_PV:-"27.0.1.1_p4"} # https://github.com/adoptium/temurin27-binaries/tags
OPENJDK_BIN_28_PV=${OPENJDK_BIN_28_PV:-"28_alpha26"} # https://github.com/adoptium/temurin28-binaries/tags
X265_PV=${X265_PV:-"9999"}
XAUTH_PV=${XAUTH_PV:-"1.1.4"}
XDG_DESKTOP_PORTAL_PV=${XDG_DESKTOP_PORTAL_PV:-"1.21.1"}
XDG_UTILS_PV=${XDG_UTILS_PV:-"1.2.1-r10"}
XKEYBOARD_CONFIG_PV=${XKEYBOARD_CONFIG_PV:-"2.5"}
XINIT_PV=${XINIT_PV:-"1.4.1"}
XKBCOMP_PV=${XKBCOMP_PV:-"1.5.0"}
XORG_SERVER_PV=${XORG_SERVER_PV:-"9999"}
WPA_SUPPLICANT_PV=${WPA_SUPPLICANT_PV:-"9999"}
WGET_PV=${WGET_PV:-"9999"}
WGET2_PV=${WGET_PV:-"9999"}
XPROP_PV=${XPROP_PV:-"1.2.5"}
XSCREENSAVER_PV=${XSCREENSAVER_PV:-"5.45"}
XTRANS_PV=${XTRANS_PV:-"1.5.1"}
XVID_PV=${XVID_PV:-"1.3.5"}
XWAYLAND_PV=${XWAYLAND_PV:-"9999"}
XXHASH_PV=${XXHASH_PV:-"9999"}
XZ_UTILS_PV=${XZ_UTILS_PV:-"9999"}
YAML_CPP_PV=${YAML_CPP_PV:-"9999"}
ZEROMQ_PV=${ZEROMQ_PV:-"9999"}
ZBAR_PV=${ZBAR_PV:-"0.23.93"}
ZIMG_PV=${ZIMG_PV:-"3.0.6"}
ZIP_PV=${ZIP_PV:-"3.0_p16"} # Vendor:  Info-ZIP (base), Debian (patchset)
ZLIB_PV=${ZLIB_PV:-"1.4"}
ZSH_PV=${ZSH_PV:-"9999"}
ZSTD_PV=${ZSTD_PV:-"9999"}
ZXING_CPP_PV=${ZXING_CPP_PV:-"9999"}
ZVBI_PV=${ZVBI_PV:-"0.2.44"}

secure-version_gen_openssl_depends() {
	local range="${1}" # 1, 3.0-4.0, 3.0-, <empty string>
	local usedep="${2}" # [${MULTILIB_USEDEP}], <empty string>
	local t=""
	t+="
		!<dev-libs/openssl-3.5
		!=dev-libs/openssl-3.6*
		dev-libs/openssl:=${usedep}
		|| (
	"
	local l=""
	local r=""
	if [[ -z "${range}" ]] ; then
	# LTS + rolling
		l="3.5"
		r="4.0"
	elif [[ "${range}" =~ "-" ]] ; then
		l="${range%-*}"
		r="${range#*-}"
		if [[ "${l}" == "l" ]] ; then
	# LTS
			r="3.5"
		elif [[ "${l}" == "r" ]] ; then
	# Rolling
			r="4.0"
		elif [[ -z "${l}" ]] ; then
	# LTS
			r="3.5"
		#else
	# User choice
		fi
		if [[ "${r}" == "l" ]] ; then
	# LTS
			r="3.5"
		elif [[ "${r}" == "r" ]] ; then
	# Rolling
			r="4.0"
		elif [[ -z "${r}" ]] ; then
	# Rolling
			r="4.0"
		#else
	# User choice
		fi
	else
		l="${range}"
		r="${range}"
	fi
	local L=(
		"4.0"
		"3.5"
	)
	local x
	for x in "${L[@]}" ; do
		if ver_test "${l}" "-le" "${x}" && ver_test "${x}" "-le" "${r}" ; then
			local u="OPENSSL_PV_${x/./_}_PV"
			t+="
				~dev-libs/openssl-${!u}${usedep}
			"
		fi
	done
	t+="
		)
	"

	local output=""
	local t2=""

	if [[ "${_MULTILIB_BUILD_ECLASS}" == "1" ]] ; then
                t2="${t//\$\{MULTILIB_USEDEP\}/${MULTILIB_USEDEP}}"
	else
		t2="${t}"
	fi

	output="${t2}"
#einfo "${output}"
	echo "${output}"
}

secure-version_gen_ffmpeg_depends() {
	local range="${1}" # 5.1, 5.1-8.1, 5.1-s, 5.1-r, 5.1-l, 5.1-, <empty string>
	local usedep="${2}" # [lame], [${MULTILIB_USEDEP}], [${MULTILIB_USEDEP},${PYTHON_SINGLE_USEEP},lame], <empty string>
	local slot_mode="${3}" # single, multi, any, <empty string>
	local t=""
	t+="
		!<media-video/ffmpeg-5.1
		media-video/ffmpeg:=${usedep}
		|| (
	"
	local l=""
	local r=""
	if [[ -z "${range}" ]] ; then
	# LTS + rolling
		l="5.1"
		r="9.0"
	elif [[ "${range}" == "s" ]] ; then
	# LTS
		l="5.1"
		r="8.0"
	elif [[ "${range}" == "r" ]] ; then
	# Rolling
		l="8.1"
		r="9.0"
	elif [[ "${range}" == "l" ]] ; then
	# Live
		l="9999"
		r="9999"
	elif [[ "${range}" =~ "-" ]] ; then
		l="${range%-*}"
		r="${range#*-}"

		if [[ "${l}" == "s" ]] ; then
	# LTS
			r="5.1"
		elif [[ "${l}" == "r" ]] ; then
	# Rolling
			r="8.1"
		elif [[ "${l}" == "l" ]] ; then
	# Live
			r="9999"
		elif [[ -z "${l}" ]] ; then
	# LTS
			r="5.1"
		#else
	# User choice
		fi

		if [[ "${r}" == "s" ]] ; then
	# LTS
			r="8.0"
		elif [[ "${r}" == "r" ]] ; then
	# Rolling
			r="9.0"
		elif [[ "${r}" == "l" ]] ; then
	# Live
			r="9999"
		elif [[ -z "${r}" ]] ; then
	# Rolling
			r="9.0"
		#else
	# User choice
		fi
	else
		l="${range}"
		r="${range}"
	fi
	local L=(
		"9999"	# 61.63.63
		"9.0"	# 61.63.63
		"8.1"	# 60.62.62
		"8.0"	# 60.62.62
		"7.1"	# 59.61.61
		"6.1"	# 58.60.60
		"5.1"	# 57.59.59
	)
	local x
	for x in "${L[@]}" ; do
		if ver_test "${l}" "-le" "${x}" && ver_test "${x}" "-le" "${r}" ; then
			local u="FFMPEG_${x/./_}_PV"
#einfo "${u} ${x} ${!u}"
			if [[ "${slot_mode}" == "single" ]] ; then
				t+="
					~media-video/ffmpeg-${!u}${usedep}
				"
			elif [[ "${slot_mode}" == "multi" ]] ; then
				t+="
					~media-video/ffmpeg-${!u}m${usedep}
				"
			else
				t+="
					~media-video/ffmpeg-${!u}${usedep}
					~media-video/ffmpeg-${!u}m${usedep}
				"
			fi
		fi
	done
	t+="
		)
	"

	local output=""
	local t2=""

	if [[ "${_MULTILIB_BUILD_ECLASS}" == "1" ]] ; then
                t2="${t//\$\{MULTILIB_USEDEP\}/${MULTILIB_USEDEP}}"
	else
		t2="${t}"
	fi

	if [[ "${_PYTHON_SINGLE_R1_ECLASS}" == "1" ]] ; then
                t2="${t2//\$\{PYTHON_SINGLE_USEDEP\}/${PYTHON_SINGLE_USEDEP}}"
	else
		t2="${t2}"
	fi

	output="${t2}"
#einfo "${output}"
	echo "${output}"
}

secure-version_gen_perl_depends() {
	local range="${1}" # 5.40, 5.40-5.44, 5.40-, <empty string>
	local usedep="${2}" # [berkdb], <empty string>
	local t=""
	t+="
		!<dev-lang/perl-5.40
		dev-lang/perl:=${usedep}
		|| (
	"
	local l=""
	local r=""
	if [[ -z "${range}" ]] ; then
	# LTS + rolling
		l="5.40"
		r="5.44"
	elif [[ "${range}" =~ "-" ]] ; then
		l="${range%-*}"
		r="${range#*-}"

		if [[ "${l}" == "s" ]] ; then
	# LTS
			r="5.40"
		elif [[ "${l}" == "r" ]] ; then
	# Rolling
			r="5.44"
		elif [[ -z "${l}" ]] ; then
	# LTS
			r="5.40"
		#else
	# User choice
		fi

		if [[ "${r}" == "s" ]] ; then
	# LTS
			r="5.40"
		elif [[ "${r}" == "r" ]] ; then
	# Rolling
			r="5.44"
		elif [[ -z "${r}" ]] ; then
	# Rolling
			r="5.44"
		#else
	# User choice
		fi
	else
		l="${range}"
		r="${range}"
	fi
	local L=(
		"5.44"
		"5.42"
		"5.40"
	)
	local x
	for x in "${L[@]}" ; do
		if ver_test "${l}" "-le" "${x}" && ver_test "${x}" "-le" "${r}" ; then
			local u="PERL_${x/./_}_PV"
#einfo "${u} ${x} ${!u}"
			t+="
				>=dev-lang/perl-${!u}:0/${x}${usedep}
			"
		fi
	done
	t+="
		)
	"

	local output=""
	local t2=""

	t2="${t}"
	t2="${t2}"

	output="${t2}"
#einfo "${output}"
	echo "${output}"
}

# Some packages require security-critical security guarantees. (e.g. password manager)
secure-version_gen_python_depends() {
	local range="${1}" # 3.10; 3.10-3.14; 3.11, 3.13; 3.10-r, 3.10-, <empty string>
	local usedep="${2}" # [ssl], <empty string>
	local python_usefix="" # python_targets_python, python_single_target_python

	if [[ "${_PYTHON_R1_ECLASS}" == "1" ]] ; then
		python_usefix="python_targets_python"
	elif [[ "${_PYTHON_SINGLE_R1_ECLASS}" == "1" ]] ; then
		python_usefix="python_single_target_python"
	else
eerror "You must inherit python-r1 or python-single-r1 before inherit secure-version."
		die
	fi

	local t=""
	t+="
		!<dev-lang/python-3.11
	"
	local l=""
	local r=""
	if [[ -z "${range}" ]] ; then
	# Slots used in any distro releases
	# LTS + rolling
		l="3.11"
		r="3.15"
	elif [[ "${range}" == "s" ]] ; then
	# LTS
		l="3.11"
		r="3.14"
	elif [[ "${range}" == "r" ]] ; then
	# Rolling
		l="3.15"
		r="3.15"
	elif [[ "${range}" == "l" ]] ; then
	# Live
		l="3.16"
		r="3.16"
	elif [[ "${range}" =~ "-" ]] ; then
		l="${range%-*}"
		r="${range#*-}"

		if [[ "${l}" == "s" ]] ; then
	# LTS
			l="3.11"
		elif [[ "${l}" == "r" ]] ; then
	# Rolling
			l="3.15"
		elif [[ "${l}" == "l" ]] ; then
	# Live
			l="3.16"
		elif [[ -z "${l}" ]] ; then
	# LTS
			l="3.11"
		#else
	# User choice
		fi

		if [[ "${r}" == "s" ]] ; then
	# LTS
			r="3.14"
		elif [[ "${r}" == "r" ]] ; then
	# Rolling
			r="3.15"
		elif [[ "${r}" == "l" ]] ; then
	# Live
			r="3.16"
		elif [[ -z "${r}" ]] ; then
	# Rolling
			r="3.15"
		#else
	# User choice
		fi
	else
		l="${range}"
		r="${range}"
	fi
	local L=(
	# See https://devguide.python.org/versions/
		"3.15"
		"3.14"
		"3.13"
		"3.12"
		"3.11"
	)
	local x
	for x in "${L[@]}" ; do
		if [[ "${PYTHON_COMPAT[@]}" =~ "python${x/./_}" ]] && ver_test "${l}" "-le" "${x}" && ver_test "${x}" "-le" "${r}" ; then
			local u="PYTHON_${x/./_}_PV"
#einfo "${u} ${x} ${!u}"
			t+="
				${python_usefix}${x/./_}? (
					>=dev-lang/python-${!u}:${x}${usedep}
				)
			"
		fi
	done
	t+="
	"

	local output=""

	output="${t}"
#einfo "${output}"
	echo "${output}"
}

# No ruby_targets_<impl> in IUSE.
secure-version_gen_ruby_single_depends() {
	local range="${1}" # 4.0; 3.3-4.0; 3.3, 3.4; 3.3-r, 3.3-l, 3.3-, <empty string>
	local usedep="${2}" # [gmp], <empty string>
	local python_usefix="" # python_targets_python, python_single_target_python

	local t=""
	# 3.2 is EOL, eject to mitigate LotL
	t+="
		!<dev-lang/ruby-3.3
		dev-lang/ruby:=${usedep}
		|| (
	"
	local l=""
	local r=""
	if [[ -z "${range}" ]] ; then
	# Slots used in any distro releases
		l="3.3"
		r="4.0"
	elif [[ "${range}" == "s" ]] ; then
	# Slots used in LTS distro releases
		l="3.2"
		r="3.3"
	elif [[ "${range}" == "r" ]] ; then
	# Slots used in rolling distro releases
		l="4.0"
		r="4.0"
	elif [[ "${range}" == "l" ]] ; then
	# Slots used in live distro releases
		l="4.0"
		r="4.0"
	elif [[ "${range}" =~ "-" ]] ; then
		l="${range%-*}"
		r="${range#*-}"
		if [[ "${r}" == "r" ]] ; then
	# Slot used in rolling distro releases
			r="4.0"
		elif [[ "${r}" == "s" ]] ; then
	# Slot used in LTS distro releases
			r="3.3"
		elif [[ "${r}" == "l" ]] ; then
	# Slot used in live distro releases
			r="4.0"
		elif [[ -z "${r}" ]] ; then
	# Slot used in live distro releases
			r="4.0"
		#else
	# User choice
		fi
	else
		l="${range}"
		r="${range}"
	fi
	local L=(
		"4.0"
		"3.4"
		"3.3"
	)
	local x
	for x in "${L[@]}" ; do
		if ver_test "${l}" "-le" "${x}" && ver_test "${x}" "-le" "${r}" ; then
			local u="RUBY_${x/./_}_PV"
#einfo "${u} ${x} ${!u}"
			t+="
				>=dev-lang/ruby-${!u}:${x}${usedep}
			"
		fi
	done
	t+="
		)
	"

	local output=""

	output="${t}"
#einfo "${output}"
	echo "${output}"
}

# Exposes ruby_targets_<impl> in IUSE.
secure-version_gen_ruby_ng_depends() {
	local range="${1}" # 4.0; 3.3-4.0; 3.3, 3.4; 3.3-r, 3.3-l, 3.3-, <empty string>
	local usedep="${2}" # [gmp], <empty string>
	local python_usefix="" # python_targets_python, python_single_target_python

	local t=""
	# 3.2 is EOL, eject to mitigate LotL
	t+="
		!<dev-lang/ruby-3.3
		dev-lang/ruby:=${usedep}
	"
	local l=""
	local r=""
	if [[ -z "${range}" ]] ; then
	# Slots used in any distro releases
		l="3.3"
		r="4.0"
	elif [[ "${range}" == "s" ]] ; then
	# Slots used in LTS distro releases
		l="3.2"
		r="3.3"
	elif [[ "${range}" == "r" ]] ; then
	# Slots used in rolling distro releases
		l="4.0"
		r="4.0"
	elif [[ "${range}" == "l" ]] ; then
	# Slots used in live distro releases
		l="4.0"
		r="4.0"
	elif [[ "${range}" =~ "-" ]] ; then
		l="${range%-*}"
		r="${range#*-}"
		if [[ "${r}" == "r" ]] ; then
	# Slot used in rolling distro releases
			r="4.0"
		elif [[ "${r}" == "s" ]] ; then
	# Slot used in LTS distro releases
			r="3.3"
		elif [[ "${r}" == "l" ]] ; then
	# Slot used in live distro releases
			r="4.0"
		elif [[ -z "${r}" ]] ; then
	# Slot used in live distro releases
			r="4.0"
		#else
	# User choice
		fi
	else
		l="${range}"
		r="${range}"
	fi
	local L=(
		"4.0"
		"3.4"
		"3.3"
	)
	local x
	for x in "${L[@]}" ; do
		if ver_test "${l}" "-le" "${x}" && ver_test "${x}" "-le" "${r}" ; then
			local u="RUBY_${x/./_}_PV"
#einfo "${u} ${x} ${!u}"
			# See https://packages.gentoo.org/useflags/ruby_targets_ruby34
			t+="
				ruby_targets_ruby${x/./}? (
					>=dev-lang/ruby-${!u}:${x}=${usedep}
				)
			"
		fi
	done
	t+="
	"

	local output=""

	output="${t}"
#einfo "${output}"
	echo "${output}"
}

secure-version_gen_spirv_llvm_translator_depends() {
	[[ -z "${LLVM_COMPAT[@]}" ]] && die "QA:  Define LLVM_COMPAT"
	local usedep="${1}" # [gmp], <empty string>
	local x
	for x in "${LLVM_COMPAT[@]}" ; do
		local u="SPIRV_LLVM_TRANSLATOR_${x}_PV"
		echo "
			llvm_slot_${x}? (
				>=dev-util/spirv-llvm-translator-${!u}:${x}${usedep}
			)
		"
	done
}

secure-version_gen_nvidia_drivers_depends() {
	local range="${1}"
	local usedep="${2}" # [gmp], <empty string>

	local t=""
	# Ban EOL.
	# Ban beta which typically doesn't receive audit checks across packages.
	t+="
		!=x11-drivers/nvidia-drivers-390*
		!=x11-drivers/nvidia-drivers-470*
		!=x11-drivers/nvidia-drivers-535*
		!=x11-drivers/nvidia-drivers-595.44*
		!=x11-drivers/nvidia-drivers-610*
		!=x11-drivers/nvidia-drivers-615*
		x11-drivers/nvidia-drivers:=
		|| (
	"
	local l=""
	local r=""
	if [[ -z "${range}" ]] ; then
		l="580"
		r="620"
	elif [[ "${range}" =~ "-" ]] ; then
		l="${range%-*}"
		r="${range#*-}"
		if [[ -z "${l}" ]] ; then
	# Oldest
			l="580"
		#else
	# User choice
		fi
		if [[ -z "${r}" ]] ; then
	# Latest
			r="620"
		#else
	# User choice
		fi
	else
		l="${range}"
		r="${range}"
	fi
	local L=(
		"620"
		"595"
		"580"
	)

	local x
	for x in "${L[@]}" ; do
		local u="NVIDIA_DRIVERS_${x}_PV"
		if ver_test "${l}" "-le" "${x}" && ver_test "${x}" "-le" "${r}" ; then
			t+="
				>=x11-drivers/nvidia-drivers-${!u}:0/${x}${usedep}
			"
		fi
	done
	t+="
		)
	"

	local output=""

	output="${t}"
#einfo "${output}"
	echo "${output}"
}

secure-version_gen_nginx_depends() {
	local range="${1}"
	local usedep="${2}" # [http], <empty string>

	local t=""
	t+="
		www-servers/nginx:=${usedep}
		|| (
	"
	local l=""
	local r=""
	if [[ -z "${range}" ]] ; then
		l="1.30"
		r="1.31"
	elif [[ "${range}" =~ "-" ]] ; then
		l="${range%-*}"
		r="${range#*-}"
		if [[ -z "${l}" ]] ; then
	# Oldest supported
			l="1.30"
		#else
	# User choice
		fi
		if [[ -z "${r}" ]] ; then
	# Latest supported
			r="1.31"
		#else
	# User choice
		fi
	else
		l="${range}"
		r="${range}"
	fi
	local L=(
		"9999"
		"1.31"
		"1.30"
	)

	local x
	for x in "${L[@]}" ; do
		local u="NGINX_${x/./_}_PV"
		if ver_test "${l}" "-le" "${x}" && ver_test "${x}" "-le" "${r}" ; then
			t+="
				>=www-servers/nginx-${!u}:0/${x}${usedep}
			"
		fi
	done
	t+="
		)
	"

	local output=""

	output="${t}"
#einfo "${output}"
	echo "${output}"
}

_secure-version_has_llvm_compat() {
	local x="${1}"
	(( ${#LLVM_COMPAT[@]} > 0 )) || die "QA:  LLVM_COMPAT must be defined"
	local y
	for y in "${LLVM_COMPAT[@]}" ; do
		if [[ "${x}" == "${y}" ]] ; then
			return 0
		fi
	done
	return 1
}

secure-version_rust_depends() {
	(( ${#LLVM_COMPAT[@]} > 0 )) || die "QA:  LLVM_COMPAT must be defined"
	local range="${1}" # '', 's', 'r', 'l', '19-', '-22', '19-s', '19-r', '19-l', 'lts', 'rsc', 'lsc' <unset>
	local usedep="${2}" # [http], <empty string>
	local live_slot="23"

	local t=""
	t+="
	"
	local l=""
	local r=""
	if [[ -z "${range}" ]] ; then # LTS (stable)
		l="19"
		r="22"
	elif [[ "${range}" == "lts" ]] ; then # LTS
		l="22"
		r="22"
	elif [[ "${range}" == "rsc" ]] ; then # Rolling Security-Critical
		l="23"
		r="23"
	elif [[ "${range}" == "lsc" ]] ; then # Live Security-Critical
		l="LIVE"
		r="LIVE"
	elif [[ "${range}" == "s" ]] ; then # LTS (stable)
		l="19"
		r="22"
	elif [[ "${range}" == "r" ]] ; then # Rolling
		l="23"
		r="23"
	elif [[ "${range}" == "l" ]] ; then # Live
		l="LIVE"
		r="LIVE"
	elif [[ "${range}" =~ "-" ]] ; then
		l="${range%-*}"
		r="${range#*-}"
		if [[ -z "${l}" ]] ; then
	# LTS (stable)
			l="19"
		elif [[ "${l}" == "s" ]] ; then
	# LTS (stable)
			l="19"
		elif [[ "${l}" == "r" ]] ; then
	# Rolling
			l="23"
		elif [[ "${l}" == "l" ]] ; then
	# Live
			l="23"
		#else
	# User choice
		fi
		if [[ -z "${r}" ]] ; then
	# LTS (stable)
			r="22"
		elif [[ "${r}" == "s" ]] ; then
	# LTS (stable)
			r="22"
		elif [[ "${r}" == "r" ]] ; then
	# Rolling
			r="23"
		elif [[ "${r}" == "l" ]] ; then
	# Live
			r="23"
		#else
	# User choice
		fi
	else
		l="${range}"
		r="${range}"
	fi
	local L=(
		"LIVE"
		"23"
		"22"
		"21"
		"19"
	)

	if [[ "${range}" == "lts" ]] ; then
	# Rust with Python, Node.js, or pure Rust use cases
		local u="RUST_LLVM_LTS_PV"
		t+="
			|| (
				dev-lang/rust-bin:${!u}${usedep}
				dev-lang/rust:${!u}${usedep}
			)
		"
	elif [[ "${range}" == "rsc" ]] ; then
	# Rust with Python, Node.js, or pure Rust use cases
		local u="RUST_LLVM_ROLLING_PV"
		t+="
			|| (
				dev-lang/rust-bin:${!u}${usedep}
				dev-lang/rust:${!u}${usedep}
			)
		"
	elif [[ "${range}" == "lsc" ]] ; then
	# Rust with Python, Node.js, or pure Rust use cases
		local u="RUST_LLVM_LIVE_PV"
		t+="
			|| (
				dev-lang/rust-bin:${!u}${usedep}
				dev-lang/rust:${!u}${usedep}
			)
		"
	else
	# Rust with C++ bindings use case
		local x
		for x in "${L[@]}" ; do
			local u="RUST_LLVM_${x/./_}_PV"
			if [[ "${x}" == "LIVE" && ${range} =~ "l" ]] && ver_test "${l}" "-le" "${x}" && ver_test "${live_slot}" "-le" "${r}" ; then
				_secure-version_has_llvm_compat "${live_slot}" || continue
				t+="
					llvm_slot_${live_slot}? (
						|| (
							dev-lang/rust-bin:${!u}${usedep}
							dev-lang/rust:${!u}${usedep}
						)
					)
				"
			elif [[ "${x}" != "LIVE" ]] && ver_test "${l}" "-le" "${x}" && ver_test "${x}" "-le" "${r}" ; then
				_secure-version_has_llvm_compat "${x}" || continue
				t+="
					llvm_slot_${x}? (
						|| (
							dev-lang/rust-bin:${!u}${usedep}
							dev-lang/rust:${!u}${usedep}
						)
					)
				"
			fi
		done
	fi

	t+="
	"

	local output=""

	output="${t}"
#einfo "${output}"
	echo "${output}"
}

fi
