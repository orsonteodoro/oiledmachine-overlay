# Copyright 2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: secure-timestamp.eclass
# @MAINTAINER: Orson Teodoro <orsonteodoro@hotmail.com>
# @SUPPORTED_EAPIS: 7 8 9
# @BLURB: secure timestamps
# @DESCRIPTION:
# A collection of secure timestamps for live ebuilds for chkl.eclass

case ${EAPI:-0} in
	[789]) ;;
	*) die "${ECLASS}: EAPI ${EAPI:-0} not supported" ;;
esac

if [[ -z ${_SECURE_TIMESTAMP_ECLASS} ]] ; then
_SECURE_TIMESTAMP_ECLASS=1

# This ebuild contains AI inference clarification and info.

# When updating this file, it is better/safer to use the latest commit date for
# under reported vulnerabilties or if you are at a beginner level.

#
# Bump policy:
#
# If the commit history list, Changelog*, NEWS fixes a vulnerability in
# https://github.com/orsonteodoro/oiledmachine-overlay/blob/master/eclass/vf.eclass
# the latest fix will be used as the latest secure timestamp.
#
# If a package is being bump to the newest version has a secure-critical
# dependency, each of the security-critical dependencies must be
# reviewed from master/main or default branch for security fixes.  Both the
# timestamp and the *DEPENDs must be updated.  The tagged release may
# be used in *DEPEND if it contains all the security fixes; otherwise, the
# live ebuild in *DEPENDs is used.
#
#
# Performance regressions and rollbacks:
#
# If the performance impact by a commit is 2x slower or feels that the
# processing time is doubled or more, it is equivalent to a DoS on this overlay.
# Backtrack the commit(s) back to the last known green checkmarks.  The green
# checkmarks hints that the test at least was completable.  Also some repos
# have performance bots that notify that a performance regression exists.
#
# Before the xz-utils incident (Mar 29, 2024), performance regessions were not
# an issue.  They are a big deal now because they may indicate a possible
# supply chain attack.  In the xz-utils incident, a performance regression
# lead to the discovery of a supply chain attack.  The attacks typically
# happen during build time not runtime after install.
#
# Rankings of supply chain attacks by language:
#
# 1. JavaScript / Typescript
# 2. Python
# 3. Java
# 4. Rust
# 5. C / C++
#
get_secure_timestamps() {
	declare -A SECURE_TIMESTAMP
#
# To verify correctness, use:
#
#   date --date="<any timestamp>" +%s			# Abstract example
#   date --date="2026-04-06 08:00:12 +0000" +%s		# Real world example
#
#
# IMPORTANT:  There is a bug were the web interface landing date disagrees with the Date field of the commit.
# Use the most recent push date or landing date instead.
#
# Normalization and sanitization is required to prevent BASH to interpret the key as a mathematical expression.
#
# Normalization rules for the key:
#
#   [a-zA-Z0-9] -> [a-zA-Z0-9]
#   all non-alphanumeric -> _
#
# Normalization example:
#
#   dev-libs/openssl-4.0.9999 -> dev_libs_openssl_4_0_9999
#
SECURE_TIMESTAMP["app_accessibility_at_spi2_core_9999"]="Apr 29, 2026 8:10:31 AM PDT"
SECURE_TIMESTAMP["app_accessibility_espeak_ng_9999"]="Jan 20, 2025 2:21 AM PST"
SECURE_TIMESTAMP["app_accessibility_speech_dispatcher_9999"]="May 3, 2026 5:56 PM PDT"
SECURE_TIMESTAMP["app_accessibility_whisper_cpp_9999"]="Jun 19, 2026 2:53 AM PDT"
SECURE_TIMESTAMP["app_admin_sudo_9999"]="Jul 19, 2026 3:50 PM PDT"
SECURE_TIMESTAMP["app_containers_podman_9999"]="Sep 29, 2026 6:00 AM PDT"
SECURE_TIMESTAMP["app_misc_jq_9999"]="Oct 24, 2026 10:40 PM PDT"
SECURE_TIMESTAMP["app_misc_ollama_9999"]="Dec 4, 2026 3:15 PM PST"
SECURE_TIMESTAMP["app_antivirus_clamav_9999"]="Nov 16, 2026 6:05 PM PST"
SECURE_TIMESTAMP["app_arch_brotli_9999"]="Oct 21, 2026 4:57 AM PDT"
SECURE_TIMESTAMP["app_arch_bzip2_9999"]="2026-07-12 00:14:43 +0200"
SECURE_TIMESTAMP["app_arch_cpio_9999"]="2025-05-29 08:28:33 +0300"
SECURE_TIMESTAMP["app_arch_gzip_9999"]="Sat Nov 14, 2026 16:55:03 -0800"
SECURE_TIMESTAMP["app_arch_lbzip2_9999"]="Jun 20, 2025 4:24 PM PDT"
SECURE_TIMESTAMP["app_arch_libarchive_9999"]="Dec 6, 2026 9:33 AM PST"
SECURE_TIMESTAMP["app_arch_libdeflate_9999"]="Nov 23, 2026 11:05 PM PST"
SECURE_TIMESTAMP["app_arch_lz4_9999"]="Nov 23, 2026 4:04 PM PST"
SECURE_TIMESTAMP["app_arch_snappy_9999"]="Oct 23, 2026 2:56 AM PDT"
SECURE_TIMESTAMP["app_arch_tar_9999"]="Sun Nov 22, 2026 12:45:52 -0800"
SECURE_TIMESTAMP["app_arch_xz_utils_9999"]="Nov 23, 2026 2:27 AM PST"
SECURE_TIMESTAMP["app_arch_zstd_9999"]="Nov 24, 2026 11:14 AM PST"
SECURE_TIMESTAMP["app_crypt_mit_krb5_9999"]="Jun 22, 2026 2:26 PM PDT"
SECURE_TIMESTAMP["app_crypt_rhash_9999"]="Nov 22, 2026 7:24 PM PST"
SECURE_TIMESTAMP["app_i18n_uchardet_9999"]="Jun 7, 2025 4:35:44 PM PDT"
SECURE_TIMESTAMP["app_shells_dash_9999"]="2026-06-07 13:18:35 +0800"
SECURE_TIMESTAMP["app_shells_ksh_9999"]="Jun 19, 2026 2:06 PDT"
SECURE_TIMESTAMP["app_shells_bash_9999"]="2026-06-10 08:56:30 -0400"
SECURE_TIMESTAMP["app_shells_zsh_9999"]="Jun 9, 2026 8:20 PM PDT"
SECURE_TIMESTAMP["app_text_ghostscript_gpl_9999"]="Nov 20, 2026 8:55 AM PST"
SECURE_TIMESTAMP["app_text_poppler_9999"]="2026-11-07 T22:32:29 +01:00"
SECURE_TIMESTAMP["app_text_tesseract_9999"]="Feb 9 2026 3:36 AM PST"
SECURE_TIMESTAMP["dev_build_ninja_9999"]="Sat, 11 May 2024 13:43:36 +0200"
SECURE_TIMESTAMP["dev_cpp_abseil_cpp_9999"]="Tue, 21 Apr 2026 12:08:14 -0700"
SECURE_TIMESTAMP["dev_cpp_cpp_httplib_9999"]="Dec 6, 2026 11:41 AM PST"
SECURE_TIMESTAMP["dev_cpp_fast_float_9999"]="Oct 6, 2026 4:48 PM PDT"
SECURE_TIMESTAMP["dev_cpp_highway_9999"]="Sep 8, 2026 8:23 AM PDT"
SECURE_TIMESTAMP["dev_cpp_muParser_9999"]="Apr 10, 2026 2:18 PM PDT"
SECURE_TIMESTAMP["dev_cpp_nlohmann_json_9999"]="Dec 10, 2026 11:34 PM PST"
SECURE_TIMESTAMP["dev_cpp_simdutf_9999"]="Jan 13, 2026 12:30 PST"
SECURE_TIMESTAMP["dev_cpp_tbb_9999"]="Nov 11, 2026 7:00 AM PST"
SECURE_TIMESTAMP["dev_cpp_tomlplusplus_9999"]="Mar 23, 2026 8:33 AM PDT"
SECURE_TIMESTAMP["dev_cpp_yaml_cpp_9999"]="Aug 23, 2026 10:32 PM PDT"
SECURE_TIMESTAMP["dev_db_redis_9999"]="Oct 27, 2026 4:48 AM PDT"
SECURE_TIMESTAMP["dev_db_sqlite_9999"]="Dec 10, 2026 1:04 PM PST"
SECURE_TIMESTAMP["dev_db_postgresql_9999"]="Nov 14, 2026 9:43 AM PST"
SECURE_TIMESTAMP["dev_qt_qt5compat_6_9999"]="Nov 19, 2026 7:02 PM PST"
SECURE_TIMESTAMP["dev_qt_qtbase_6_9999"]="Nov 21, 2026 3:08 PM PST"
SECURE_TIMESTAMP["dev_qt_qtdeclarative_6_9999"]="Nov 21, 2026 8:42 AM PST"
SECURE_TIMESTAMP["dev_qt_qtimageformats_6_9999"]="Nov 19, 2026 3:17 AM PST"
SECURE_TIMESTAMP["dev_qt_qtmultimedia_6_9999"]="Nov 20, 2026 8:28 AM PST"
SECURE_TIMESTAMP["dev_qt_qtquick3d_6_9999"]="Nov 20, 2026 8:43 AM PST"
SECURE_TIMESTAMP["dev_qt_qtsvg_6_9999"]="Nov 19, 2026 3:17 AM PST"
SECURE_TIMESTAMP["dev_qt_qttools_6_9999"]="Nov 19, 2026 7:03 PM PST"
SECURE_TIMESTAMP["dev_qt_qtwayland_6_9999"]="Nov 19, 2026 7:03 PM PDT"

#
# Security note:
#
# qtwebengine uses aggressively the backport technique for Chromium updates and
# does whole syncs on new Qt versions.
#
SECURE_TIMESTAMP["dev_qt_qtwebengine_6_9999"]="Dec 4, 2026 11:55 AM PST"

SECURE_TIMESTAMP["dev_games_ogre_9999"]="Jun 19, 2026 10:03 AM PDT"
SECURE_TIMESTAMP["dev_games_recastnavigation_9999"]="Feb 26, 2026 11:16 PM PST"
SECURE_TIMESTAMP["dev_lang_go_9999"]="Oct 19, 2026 6:26 PM PDT"
SECURE_TIMESTAMP["dev_lang_python_3_15_9999"]="Oct 20, 2026 10:55 PM PDT"
SECURE_TIMESTAMP["dev_lang_python_3_14_9999"]="Oct 20, 2026 11:02 PM PDT"
SECURE_TIMESTAMP["dev_lang_python_3_13_9999"]="Oct 21, 2026 6:48 AM PDT"
SECURE_TIMESTAMP["dev_lang_python_3_12_9999"]="Sep 30, 2026 3:04 PM PDT"
SECURE_TIMESTAMP["dev_lang_python_3_11_9999"]="Sep 30, 2026 5:48 PM PDT"
SECURE_TIMESTAMP["dev_lang_python_3_10_9999"]="Sep 30, 2026 5:48 PM PDT"
SECURE_TIMESTAMP["dev_libs_cJSON_9999"]="Sep 15, 2026 6:55 PM PDT"
SECURE_TIMESTAMP["dev_libs_crc32c_9999"]="Fri, 1 Mar 2019 15:37:35 -0800"
SECURE_TIMESTAMP["dev_libs_dotconf_9999"]="Apr 5, 2024 11:51 AM PDT"
SECURE_TIMESTAMP["dev_libs_double_conversion_9999"]="Jul 19, 2026 7:33 AM PDT"
SECURE_TIMESTAMP["dev_libs_glib_2_91_9999"]="2026-11-24 T13:27:22 +00:00"
SECURE_TIMESTAMP["dev_libs_gmp_9999"]="Wed, 27 Aug 2025 08:08:18 +0200"
SECURE_TIMESTAMP["dev_libs_elfutils_9999"]="Jul 23, 2026 03:32 PM PDT"
SECURE_TIMESTAMP["dev_libs_expat_9999"]="Dec 10, 2026 3:00 AM PST"
SECURE_TIMESTAMP["dev_libs_flatbuffers_9999"]="Mon, 15 Dec 2025 08:59:17 +0900"
SECURE_TIMESTAMP["dev_libs_fribidi_9999"]="Apr 13, 2026 12:07 PM PDT"
SECURE_TIMESTAMP["dev_libs_hyprlang_9999"]="Feb 23, 2026 9:02 AM PST"
SECURE_TIMESTAMP["dev_libs_icu_80_0_9999"]="Dec 9, 2026 2:01 PM PST"
SECURE_TIMESTAMP["dev_libs_jemalloc_9999"]="Sep 16, 2026 3:01 PM PDT"
SECURE_TIMESTAMP["dev_libs_jemalloc_usd_9999"]="Sep 16, 2026 3:01 PM PDT" # Same as above
SECURE_TIMESTAMP["dev_libs_jansson_9999"]="Nov 26, 2026 11:43 AM PST"
SECURE_TIMESTAMP["dev_libs_json_c_9999"]="Jul 4, 2026 8:40 AM PDT"
SECURE_TIMESTAMP["dev_libs_jsoncpp_9999"]="Jul 1, 2026 4:19 PM PDT"
SECURE_TIMESTAMP["dev_libs_leveldb_9999"]="Nov 12, 2026 12:07 PM PST"
SECURE_TIMESTAMP["dev_libs_libcdio_9999"]="Jun 11, 2026 6:16 AM PDT"
SECURE_TIMESTAMP["dev_libs_libcdio_paranoia_9999"]="Dec 24, 2024 4:17 AM PST"
SECURE_TIMESTAMP["dev_libs_libdatachannel_9999"]="Jun 8, 2026 2:32 AM PDT"
SECURE_TIMESTAMP["dev_libs_libei_9999"]="Jun 23, 2026 6:59:13 PM PDT"
SECURE_TIMESTAMP["dev_libs_libevent_9999"]="Jun 21, 2026 4:49 PM PDT"
SECURE_TIMESTAMP["dev_libs_libbpf_9999"]="May 30, 2026 8:45 PM PDT"
SECURE_TIMESTAMP["dev_libs_libcgroup"]="Mar 19, 2026 12:08 PM PDT"
SECURE_TIMESTAMP["dev_libs_libedit_99999999"]="2026-03-05 13:41:25"
SECURE_TIMESTAMP["dev_libs_libffi_9999"]="Nov 25, 2026 11:31 AM PST"
SECURE_TIMESTAMP["dev_libs_libfmt_9999"]="Nov 8, 2026 9:49 PM PST"
SECURE_TIMESTAMP["dev_libs_libgcrypt_9999"]="Apr 16, 2026 6:13 PM PDT"
SECURE_TIMESTAMP["dev_libs_libinput_9999"]="Jun 10, 2026 6:17:53 PM PDT"
SECURE_TIMESTAMP["dev_libs_libliftoff_9999"]="May 15, 2025 8:25:35 PM PDT"
SECURE_TIMESTAMP["dev_libs_libmspack_9999"]="Jun 15 2026 9:33 AM PDT"
SECURE_TIMESTAMP["dev_libs_libpcre2_9999"]="Sep 3, 2026 2:49 AM PDT"
SECURE_TIMESTAMP["dev_libs_libsodium_9999"]="Apr 16, 2026 2:00 PM PDT"
SECURE_TIMESTAMP["dev_libs_libusb_9999"]="Dec 8, 2026 11:54 PM PST"
SECURE_TIMESTAMP["dev_libs_libuv_9999"]="Jun 3, 2026 7:09 AM PDT"
SECURE_TIMESTAMP["dev_libs_libxml2_9999"]="2026-12-10 T19:02:47 +01:00"
SECURE_TIMESTAMP["dev_libs_libxslt_9999"]="2025-11-30 T00:51:29 -06:00"
SECURE_TIMESTAMP["dev_libs_xxhash_9999"]="Oct 28, 2026 10:45 PM PDT"
SECURE_TIMESTAMP["dev_libs_libzip_9999"]="Jun 9, 2026 1:27 AM PDT"
SECURE_TIMESTAMP["dev_libs_lief_9999"]="Jul 11, 2026 5:51 AM PDT"
SECURE_TIMESTAMP["dev_libs_nettle_9999"]="May 8, 2026 6:29 AM PDT"
SECURE_TIMESTAMP["dev_libs_newt_9999"]="2025-06-19 06:48:28 UTC"
SECURE_TIMESTAMP["dev_libs_nspr_9999"]="05-May-2026 13:21"
SECURE_TIMESTAMP["dev_libs_nss_9999"]="Dec 8, 2026 10:24 AM PST"

# For EOL dates, see
# https://openssl-library.org/source/
# https://openssl-library.org/policies/releasestrat/index.html
SECURE_TIMESTAMP["dev_libs_openssl_4_1_9999"]="Dec 8, 2026 4:26 AM PST"
SECURE_TIMESTAMP["dev_libs_openssl_4_0_9999"]="Dec 8, 2026 4:43 AM PST"
SECURE_TIMESTAMP["dev_libs_openssl_3_6_9999"]="Oct 30, 2026 6:51 AM PDT"
SECURE_TIMESTAMP["dev_libs_openssl_3_5_9999"]="Dec 8, 2026 3:20 AM PST"

SECURE_TIMESTAMP["dev_libs_pugixml_9999"]="Jun 15, 2026 1:38 PM PDT"
SECURE_TIMESTAMP["dev_libs_qcoro_9999"]="Feb 13, 2026 1:28 PM PST"
SECURE_TIMESTAMP["dev_libs_rapidjson_9999"]="Feb 5, 2025 5:28 AM PST"
SECURE_TIMESTAMP["dev_libs_re2_9999"]="Thu, 22 Jan 2026 16:05:23 -0500"
SECURE_TIMESTAMP["dev_libs_spdlog_9999"]="Jul 10, 2026 2:23 PM PDT"
SECURE_TIMESTAMP["dev_libs_tinyxml_9999"]="May 23, 2026 4:36 PM PDT"
SECURE_TIMESTAMP["dev_libs_utfcpp_9999"]="May 20, 2026 2:59 PM PDT"
SECURE_TIMESTAMP["dev_libs_wayland_9999"]="2026-09-26 T12:25:11 +00:00"
SECURE_TIMESTAMP["dev_lang_ispc_9999"]="Nov 9, 2026 2:03 PM PST"
SECURE_TIMESTAMP["dev_lang_mujs_9999"]="May 6, 2026 8:40 AM PDT"
SECURE_TIMESTAMP["dev_lang_rust_9999"]="Fri, 6 Nov 2026 10:09:36 -0800" # Same as latest version bump.  See https://github.com/rust-lang/rust/commits/main/src/version
SECURE_TIMESTAMP["dev_lang_rust_bin_9999"]="Fri, 6 Nov 2026 10:09:36 -0800" # Same as latest version bump.  See https://github.com/rust-lang/rust/commits/main/src/version
SECURE_TIMESTAMP["dev_qt_qtbase_6_9999"]="Jun 24, 2026 7:51 AM PDT"
SECURE_TIMESTAMP["dev_util_ccache_9999"]="Nov 22, 2026 12:28 AM PST"
SECURE_TIMESTAMP["dev_util_glslang_9999"]="Dec 1, 2026 3:20 PM PST"
SECURE_TIMESTAMP["dev_util_spirv_headers_9999"]="Nov 25, 2026 8:47 AM PST"
SECURE_TIMESTAMP["dev_util_spirv_llvm_translator_9999"]="Nov 25, 2026 1:14 PM PST"
SECURE_TIMESTAMP["dev_util_spirv_tools_9999"]="Nov 25, 2026 2:25 PM PST"
SECURE_TIMESTAMP["dev_util_vulkan_headers_9999"]="Nov 19, 2026 5:23 PM PST"
SECURE_TIMESTAMP["dev_util_vulkan_tools_9999"]="Nov 19, 2026 9:55 PM PST"
SECURE_TIMESTAMP["dev_vcs_git_9999_r3"]="Jun 15, 2025 9:57 PM PDT"
SECURE_TIMESTAMP["dev_vcs_git_9999_r2"]="Jun 15, 2025 9:57 PM PDT"
SECURE_TIMESTAMP["dev_vcs_git_9999_r1"]="Jun 15, 2025 9:57 PM PDT"
SECURE_TIMESTAMP["dev_vcs_git_9999"]="Jun 15, 2025 9:57 PM PDT"
SECURE_TIMESTAMP["dev_vcs_subversion_9999"]="May 30, 2026, 1:40 PM PDT"
SECURE_TIMESTAMP["dev_vcs_mercurial_9999"]="Tue, 17 Mar 2026 18:37:39 +0000"
SECURE_TIMESTAMP["gnome_base_librsvg_9999"]="2026-11-13 T21:48:27 +00:00"
SECURE_TIMESTAMP["gui_apps_noctalia_5_9999"]="Dec 4, 2026 6:11 AM PST"
SECURE_TIMESTAMP["gui_apps_noctalia_qs_9999"]="Apr 19, 2026 12:59 AM PDT"
SECURE_TIMESTAMP["gui_libs_gtk_4_25_9999"]="2026-11-24 T06:52:49 +00:00" # Refresh after switching tag to avoid out of sync bug with commits feedd.
SECURE_TIMESTAMP["gui_libs_hyprtoolkit_9999"]="Dec 3, 2026 12:03 PM PST"
SECURE_TIMESTAMP["gui_libs_hyprutils_9999"]="Jul 19, 2026 3:56 AM PDT"
SECURE_TIMESTAMP["gui_libs_wlroots_9999"]="2026-10-09 T10:51:23 -04:00"
SECURE_TIMESTAMP["gui_wm_hyprland_9999"]="Nov 9, 2026 3:05 AM PST"
SECURE_TIMESTAMP["gui_wm_sway_9999"]="Dec 3, 2026 6:02 AM PST"
SECURE_TIMESTAMP["llvm_core_clang_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_core_clang_23_0_0_9999"]="Sep 9, 2026 8:47 PM PDT"
SECURE_TIMESTAMP["llvm_core_clang_24_0_0_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_core_lld_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_core_lld_23_0_0_9999"]="Sep 9, 2026 8:47 PM PDT"
SECURE_TIMESTAMP["llvm_core_lld_24_0_0_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_core_llvm_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_core_llvm_23_0_0_9999"]="Sep 9, 2026 8:47 PM PDT"
SECURE_TIMESTAMP["llvm_core_llvm_24_0_0_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_runtimes_compiler_rt_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_runtimes_compiler_rt_23_0_0_9999"]="Sep 9, 2026 8:47 PM PDT"
SECURE_TIMESTAMP["llvm_runtimes_compiler_rt_24_0_0_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_runtimes_compiler_rt_sanitizers_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_runtimes_compiler_rt_sanitizers_23_0_0_9999"]="Sep 9, 2026 8:47 PM PDT"
SECURE_TIMESTAMP["llvm_runtimes_compiler_rt_sanitizers_24_0_0_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_runtimes_libcxx_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_runtimes_libcxx_23_0_0_9999"]="Sep 9, 2026 8:47 PM PDT"
SECURE_TIMESTAMP["llvm_runtimes_libcxx_24_0_0_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_runtimes_libcxxabi_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["llvm_runtimes_libcxxabi_23_0_0_9999"]="Sep 9, 2026 8:47 PM PDT"
SECURE_TIMESTAMP["llvm_runtimes_libcxxabi_24_0_0_9999"]="Sep 5, 2026 9:22 AM PDT"
SECURE_TIMESTAMP["media_gfx_graphicsmagick_9999"]="2026-12-09 T08:57:29 -06:00"
SECURE_TIMESTAMP["media_gfx_inkscape_9999"]="Aug 10, 2026 11:11:14 AM PDT"
SECURE_TIMESTAMP["media_gfx_inkscape_5.9999"]="Aug 10, 2026 11:11:14 AM PDT"
SECURE_TIMESTAMP["media_gfx_inkscape_4.9999"]="2026-05-05 T00:06:31 +08:00"
SECURE_TIMESTAMP["media_libs_alsa_lib_9999"]="Jul 5, 2026 9:28 AM PDT"
SECURE_TIMESTAMP["media_libs_assimp_9999"]="Dec 10, 2026 12:40 PM PST"
SECURE_TIMESTAMP["media_libs_chromaprint_9999"]="Jun 16, 2026 4:22 AM PDT"
SECURE_TIMESTAMP["media_libs_dav1d_9999"]="2026-12-09 T10:47:00 +02:00"
SECURE_TIMESTAMP["media_libs_embree_9999"]="Aug 26, 2026 3:18 AM PDT"
SECURE_TIMESTAMP["media_libs_faac_9999"]="May 16, 2026 1:40 AM PDT"
SECURE_TIMESTAMP["media_libs_faad2_9999"]="Jun 18, 2026 11:50 AM PDT"
SECURE_TIMESTAMP["media_libs_flac_9999"]="Oct 28 2026 1:35 PM PDT"
SECURE_TIMESTAMP["media_libs_fontconfig_9999"]="2026-10-09 T13:54:50 +00:00"
SECURE_TIMESTAMP["media_libs_freetype_9999"]="2026-11-17 T18:15:46 -05:00" # The 2.14.3 doesn't have the b6bcd217 OF check but the live does.
SECURE_TIMESTAMP["media_libs_gavl_9999"]="Jan 26, 2026 1:24 PM PST"
SECURE_TIMESTAMP["media_libs_gd_9999"]="Oct 6, 2026 5:18 PM PDT"
SECURE_TIMESTAMP["media_libs_giflib_9999"]="2026-06-11 10:01:15"
SECURE_TIMESTAMP["media_libs_glfw_9999"]="Mar 20, 2026 8:04 AM PDT"
SECURE_TIMESTAMP["media_libs_harfbuzz_9999"]="Nov 18, 2026 9:15 PM PST"
SECURE_TIMESTAMP["media_libs_jbig2dec_9999"]="Jul 15, 2024 7:38 AM PDT"
SECURE_TIMESTAMP["media_libs_kvazaar_9999"]="Mar 6, 2026 2:53 AM PST"
SECURE_TIMESTAMP["media_libs_lcms_9999"]="Dec 2, 2026 7:52 AM PST"
SECURE_TIMESTAMP["media_libs_lensfun_9999"]="Nov 16, 2025 10:32 AM PST"
SECURE_TIMESTAMP["media_libs_lerc_9999"]="Apr 29 2026 12:42 PM PDT"
SECURE_TIMESTAMP["media_libs_libaom_9999"]="Thu Dec 10, 2026 14:17:15 -0800"
SECURE_TIMESTAMP["media_libs_libavif_9999"]="Nov 24, 2026 1:05 AM PST"
SECURE_TIMESTAMP["media_libs_libcaca_9999"]="Apr 12, 2026 12:06 PM PDT"
SECURE_TIMESTAMP["media_libs_libde265_9999"]="Jun 3, 2026 8:05 AM PDT"
SECURE_TIMESTAMP["media_libs_libdisplay_info_9999"]="2026-11-26 T09:17:06 +00:00"
SECURE_TIMESTAMP["media_libs_libdvdnav_9999"]="Tue, Sep 23, 2025 7:48:59 AM PDT"
SECURE_TIMESTAMP["media_libs_libdvdread_9999"]="Apr 1, 2026 9:38:43 AM PDT"
SECURE_TIMESTAMP["media_libs_libepoxy_9999"]="Tue, 12 Oct 2021 02:41:41 +0900"
SECURE_TIMESTAMP["media_libs_libexif_9999"]="Dec 9, 2026 12:22 AM PST"
SECURE_TIMESTAMP["media_libs_libglvnd_9999"]="Tue, 12 Sep 2023 08:02:00 -0600"
SECURE_TIMESTAMP["media_libs_libheif_9999"]="Oct 26, 2026 4:16 AM PDT"
SECURE_TIMESTAMP["media_libs_libid3tag_9999"]="May 27, 2026 04:20 PM PDT"
SECURE_TIMESTAMP["media_libs_libglvnd_9999"]="Apr 4, 2023 5:49:16 AM PDT"
SECURE_TIMESTAMP["media_libs_libjpeg_turbo_9999"]="Dec 8, 2026 11:07 AM PST"
SECURE_TIMESTAMP["media_libs_libjxl_9999"]="Dec 8, 2026 8:32 AM PST"
SECURE_TIMESTAMP["media_libs_libmodplug_9999"]="Jan 29, 2022 4:54 AM PST"
SECURE_TIMESTAMP["media_libs_libogg_9999"]="Mar 2, 2026 5:10 AM PST"
SECURE_TIMESTAMP["media_libs_libplacebo_9999"]="Jun 1 2026 11:39 AM PDT"
SECURE_TIMESTAMP["media_libs_libpng_9999"]="Fri Nov 27, 2026 08:33 PM UTC"
SECURE_TIMESTAMP["media_libs_libprojectm_9999"]="Nov 20, 2026 6:49 AM PST"
SECURE_TIMESTAMP["media_libs_libpulse_9999"]="Sep 14, 2025"
SECURE_TIMESTAMP["media_libs_libraw_9999"]="Jun 17, 2026 9:58 AM PDT"
SECURE_TIMESTAMP["media_libs_libsdl_9999"]="Nov 16, 2026 9:23 PM PST"
SECURE_TIMESTAMP["media_libs_libsdl2_9999"]="Nov 28, 2026 2:57 PM PST"
SECURE_TIMESTAMP["media_libs_libsdl3_9999"]="Dec 10, 2026 9:19 PM PST"
SECURE_TIMESTAMP["media_libs_libspng_9999"]="May 8, 2023 6:45 AM PDT"
SECURE_TIMESTAMP["media_libs_libsndfile_9999"]="Jul 14, 2026 1:06 PM PDT"
SECURE_TIMESTAMP["media_libs_libtheora_9999"]="Apr 26, 2026 11:27:53 AM PDT"
SECURE_TIMESTAMP["media_libs_libultrahdr_9999"]="Sep 11, 2026 3:04 PM PDT"
SECURE_TIMESTAMP["media_libs_libwebp_9999"]="Fri Dec 11 01:26:22 2026"
SECURE_TIMESTAMP["media_libs_libva_9999"]="Jul 31, 2026 2:06 AM PDT"
SECURE_TIMESTAMP["media_libs_libvisual_9999"]="Jan 21, 2025 6:32 PM PST"
SECURE_TIMESTAMP["media_libs_libvorbis_9999"]="2026-08-03 T18:51:25 -07:00"
SECURE_TIMESTAMP["media_libs_libvpx_9999"]="Fri Dec 11 05:21:12 2026"
SECURE_TIMESTAMP["media_libs_libyuv_9999"]="Fri Nov 20 00:47:29 2026"
SECURE_TIMESTAMP["media_libs_libwmf_9999"]="Sep 4, 2026 9:20 AM PDT"
SECURE_TIMESTAMP["media_libs_libzen_9999"]="Dec 10, 2026 6:59 AM PST"
SECURE_TIMESTAMP["media_libs_lv2_9999"]="Sep 28, 2025 4:27 PM PDT"

# Use the commit's feed to get the monotonic timestamp because the commit log
# HTML interface is inconsistent.
# The feed is buried at the 3 dots top right of the commit log.
# https://gitlab.freedesktop.org/mesa/mesa/-/commits/main?format=atom
SECURE_TIMESTAMP["media_libs_mesa_9999"]="2026-11-19 T16:57:47 +00:00"

SECURE_TIMESTAMP["media_libs_opencolorio_9999"]="Sep 30, 2026 6:27 PM PDT"
SECURE_TIMESTAMP["media_libs_opencv_4_9999"]="Dec 10, 2026 10:43 AM PST"
SECURE_TIMESTAMP["media_libs_opencv_5_9999"]="Dec 10, 2026 9:40 PM PST"
SECURE_TIMESTAMP["media_libs_openexr_9999"]="Jun 22, 2026 6:25 AM PDT"
SECURE_TIMESTAMP["media_libs_openh264_9999"]="May 10, 2026 11:27 PM PDT"
SECURE_TIMESTAMP["media_libs_openimageio_3_0_9999"]="Jul 30, 2026 9:16 PM PDT"
SECURE_TIMESTAMP["media_libs_openimageio_3_1_9999"]="Nov 10, 2026 12:43 AM PST"
SECURE_TIMESTAMP["media_libs_openjpeg_9999"]="Sep 5, 2026 5:48 AM PDT"
SECURE_TIMESTAMP["media_libs_openjph_9999"]="Jun 21, 2026 5:45 AM PDT"
SECURE_TIMESTAMP["media_libs_opensubdiv_9999"]="Oct 26, 2026 8:09 AM PDT"
SECURE_TIMESTAMP["media_libs_openusd_26_9999"]="Nov 10, 2026 11:05 AM PST"
SECURE_TIMESTAMP["media_libs_opus_9999"]="Dec 10, 2026 12:52 PM PST"
SECURE_TIMESTAMP["media_libs_opusfile_9999"]="2026-03-28 T14:59:03 -07:00"
SECURE_TIMESTAMP["media_libs_osl_9999"]="Aug 15, 2026 5:30 PM PDT"
SECURE_TIMESTAMP["media_libs_rnnoise_9999"]="Sep 2, 2017 5:51 PM PDT"
SECURE_TIMESTAMP["media_libs_rubberband_9999"]="Oct 25, 2026 9:26 AM PDT"
SECURE_TIMESTAMP["media_libs_speex_9999"]="2026-10-31 T10:31:58 -04:00"
SECURE_TIMESTAMP["media_libs_subrandr_9999"]="May 13, 2026 6:54 AM PDT"
SECURE_TIMESTAMP["media_libs_svt_av1_9999"]="2026-07-22 00:57:06 +00:00"
SECURE_TIMESTAMP["media_libs_taglib_9999"]="Nov 27, 2026 4:01 AM PST"
SECURE_TIMESTAMP["media_libs_tiff_9999"]="2026-12-11 T07:55:18 +00:00"
SECURE_TIMESTAMP["media_libs_tremor_9999"]="Fri Jun 14, 2024 6:53:53 AM PDT"
SECURE_TIMESTAMP["media_libs_uvg266_9999"]="Jul 14, 2025 3:46 AM PDT"
SECURE_TIMESTAMP["media_libs_vidstab_9999"]="Jan 7, 2024 12:46 PM PST"
SECURE_TIMESTAMP["media_libs_vips_9999"]="Nov 30, 2026 3:41 AM PST"
SECURE_TIMESTAMP["media_libs_vo_amrwbenc_9999"]="Nov 7, 2014 1:07 AM PST"
SECURE_TIMESTAMP["media_libs_vulkan_loader_9999"]="Jul 16, 2026 9:40 PM PDT"
SECURE_TIMESTAMP["media_libs_vvdec_9999"]="Jun 15, 2026 2:40 AM PDT"
SECURE_TIMESTAMP["media_libs_vvenc_9999"]="Apr 13, 2026 5:22 AM PDT"
SECURE_TIMESTAMP["media_libs_woff2_9999"]="Nov 30, 2026 4:30 PM PST"
SECURE_TIMESTAMP["media_libs_x264_9999"]="Oct 5, 2022 1:36 PM"
SECURE_TIMESTAMP["media_libs_x265_9999"]="May 19, 2026 6:35:51 AM PDT"
SECURE_TIMESTAMP["media_libs_zxing_cpp_9999"]="Jun 17, 2026 2:40 AM PDT"
SECURE_TIMESTAMP["media_gfx_gimp_9999"]="Nov 12, 2026 3:06 PM PST"
SECURE_TIMESTAMP["media_gfx_graphite2_9999"]="Mon, 1 Jun 2026 03:21:42 +0700"
SECURE_TIMESTAMP["media_gfx_imagemagick_9999"]="Dec 10, 2026 6:53 PM PST"
SECURE_TIMESTAMP["media_plugins_frei0r_plugins_9999"]="Jun 9, 2026 5:44 AM PDT"
SECURE_TIMESTAMP["media_sound_cdparanoia_9999"]="Dec 24, 2024 4:17 AM PST"
SECURE_TIMESTAMP["media_sound_csound_9999"]="May 31, 2026 3:15 AM PDT"
SECURE_TIMESTAMP["media_sound_jack2"]="Feb 2, 2023 3:04 AM PST"
SECURE_TIMESTAMP["media_sound_sndio_9999"]="Nov 11, 2025 4:41 AM PST"
SECURE_TIMESTAMP["media_sound_wavpack_9999"]="Jun 21, 2026 1:22 PM PDT"
SECURE_TIMESTAMP["media_sound_wildmidi_9999"]="Jun 21, 2026 1:55 AM PDT"
SECURE_TIMESTAMP["media_video_ffmpeg_9999"]="Dec 2, 2026 9:28 AM PST"
SECURE_TIMESTAMP["media_video_ffmpeg_9999m"]="Dec 2, 2026 9:28 AM PST"
SECURE_TIMESTAMP["media_video_mpv_9999"]="Dec 11, 2026 3:39 PM PST"
SECURE_TIMESTAMP["media_video_pipewire_9999"]="Dec 2, 2026 1:56:54 AM PST"
SECURE_TIMESTAMP["media_video_rav1e_9999"]="Jun 11, 2025 10:16 AM PDT"
SECURE_TIMESTAMP["media_video_rtmpdump_9999"]="Mar 30, 2019 2:33 PM PDT"
SECURE_TIMESTAMP["net_dns_avahi_9999"]="Nov 23, 2026 11:20 AM PST"
SECURE_TIMESTAMP["net_dns_c_ares_9999"]="Oct 31, 2026 9:27 PM PDT"
SECURE_TIMESTAMP["net_dns_libidn_9999"]="Tue, 16 Jun 2026 17:23:38 +0200"
SECURE_TIMESTAMP["net_firewall_iptables_9999"]="2026-10-02 14:47:26 +0200"
SECURE_TIMESTAMP["net_firewall_nftables_9999"]="2026-09-01 17:28:56 +0200"
SECURE_TIMESTAMP["net_fs_samba_9999"]="Fri, Jun 19, 2026 4:15:46 AM PDT"
SECURE_TIMESTAMP["net_libs_enet_9999"]="Nov 13, 2024 9:50 PM PST"
SECURE_TIMESTAMP["net_libs_gnutls_3_8_9999"]="Thu Oct 29, 2026 17:44:18 +0000"
SECURE_TIMESTAMP["net_libs_libmicrodns_9999"]="Jun 11, 2026 3:05 AM PDT"
SECURE_TIMESTAMP["net_libs_libnftnl_9999"]="2026-10-06 13:32:39 +0200"
SECURE_TIMESTAMP["net_libs_libpcap_9999"]="Oct 16, 2026 3:05 PM PDT"
SECURE_TIMESTAMP["net_libs_libproxy_9999"]="Feb 26, 2026 10:16 PM PST"
SECURE_TIMESTAMP["net_libs_librist_9999"]="Jun 21, 2026 11:46:56 AM PDT"
SECURE_TIMESTAMP["net_libs_libsoup_2_74_9999"]="2025-04-12 T15:51:32 -04:00"
SECURE_TIMESTAMP["net_libs_libsoup_3_9999"]="2026-12-05 T11:07:51 -06:00" # Same as 9999
SECURE_TIMESTAMP["net_libs_libsoup_9999"]="2026-11-05 T12:00:11 -06:00"
SECURE_TIMESTAMP["net_libs_libsrtp_3_9999"]="May 11, 2026 7:46 AM PDT"
SECURE_TIMESTAMP["net_libs_libsrtp_2_9999"]="Mar 14, 2026 2:38 AM PDT"
SECURE_TIMESTAMP["net_libs_libssh_9999"]="2026-07-21 13:38:11 +02:00"
SECURE_TIMESTAMP["net_libs_libssh2_9999"]="Dec 6, 2026 4:11 PM PST"
SECURE_TIMESTAMP["net_libs_mbedtls_9999"]="Jun 18, 2026 3:36 AM PDT"
SECURE_TIMESTAMP["net_libs_nghttp2_9999"]="Nov 19, 2026 7:19 AM PST"
SECURE_TIMESTAMP["net_libs_nghttp3_9999"]="Jan 21, 2026 2:08 AM PST"
SECURE_TIMESTAMP["net_libs_ngtcp2_9999"]="May 8, 2026 5:25 AM PDT"
SECURE_TIMESTAMP["net_libs_nodejs_99999999"]="Dec 10, 2026 5:37 PM PST"
SECURE_TIMESTAMP["net_libs_rustls_ffi_9999"]="Mar 21, 2026 1:52 AM PDT"
SECURE_TIMESTAMP["net_libs_srt_9999"]="May 21, 2026 5:20 AM PDT"
SECURE_TIMESTAMP["net_libs_zeromq_9999"]="Dec 19, 2023 7:21 AM PST"
SECURE_TIMESTAMP["net_misc_connman_9999"]="2026-02-09 15:45:56 +0100"
SECURE_TIMESTAMP["net_misc_curl_9999"]="Nov 24, 2026 12:29 AM PST"
SECURE_TIMESTAMP["net_misc_dhcpcd_9999"]="Jun 22 2026 1:14 PM PDT"
SECURE_TIMESTAMP["net_misc_iputils_99999999"]="Oct 14, 2025 3:14 AM PDT"
SECURE_TIMESTAMP["net_misc_networkmanager_9999"]="2026-08-20 T16:08:15 +02:00"
SECURE_TIMESTAMP["net_misc_proxychains_9999"]="Aug 27, 2026 7:20 AM PDT"
SECURE_TIMESTAMP["net_misc_wget_9999"]="2026-11-05 21:24:27 +0100"
SECURE_TIMESTAMP["net_misc_wget2_9999"]="2026-10-21 T21:31:34 +02:00"
SECURE_TIMESTAMP["net_nds_openldap_9999"]="Jun 8, 2026 8:56 AM PDT"
SECURE_TIMESTAMP["net_print_cups_9999"]="Nov 26, 2026 11:53 AM PST"
SECURE_TIMESTAMP["net_wireless_bluez_9999"]="Jun 16, 2026 2:06 PM PDT"
SECURE_TIMESTAMP["net_wireless_iwd_9999"]="2026-03-13 14:22:48 +0100"
SECURE_TIMESTAMP["net_wireless_wpa_supplicant_9999"]="2026-07-10 16:26:12 +0300"
SECURE_TIMESTAMP["sci_libs_gdal_9999"]="Jun 22, 2026 1:11 PM PDT"
SECURE_TIMESTAMP["sci_libs_hdf5_9999"]="Aug 25, 2026 10:07 AM PDT"
SECURE_TIMESTAMP["sci_libs_openblas_9999"]="Nov 7, 2026 3:52 PM PST"
SECURE_TIMESTAMP["sci_ml_openvino_9999"]="Jun 22, 2026 1:59 AM PDT"
SECURE_TIMESTAMP["sci_ml_therock_9999"]="Oct 16, 2026 5:58 PM PDT" # Same branch as main
SECURE_TIMESTAMP["sys_apps_acl_9999"]="2026-06-29 11:00:28 +0200"
SECURE_TIMESTAMP["sys_apps_attr_9999"]="2026-06-29 10:59:33 +0200"
SECURE_TIMESTAMP["sys_apps_bubblewrap_9999"]="Apr 24, 2026 12:56 AM PDT"
SECURE_TIMESTAMP["sys_apps_busybox_9999"]="Mar 11, 2026 11:25 PM PDT"
SECURE_TIMESTAMP["sys_apps_coreutils_9999"]="Dec 5, 2026 6:20 AM PST"
SECURE_TIMESTAMP["sys_apps_gnu_coreutils_9999"]="Dec 5, 2026 6:20 AM PST" # Same as sys_apps_uutils_coreutils_9999
SECURE_TIMESTAMP["sys_apps_file_9999"]="Jun 7, 2026 4:44 PM PDT"
SECURE_TIMESTAMP["sys_apps_findutils_9999"]="2025-01-26 18:17:10 +0100"
SECURE_TIMESTAMP["sys_apps_firejail_9999"]="Oct 23, 2026 8:55 AM PDT"
SECURE_TIMESTAMP["sys_apps_dbus_9999"]="Aug 11, 2025 8:30:12 AM PDT"
SECURE_TIMESTAMP["sys_apps_kmod_9999"]="2026-04-23 00:23:07 -0500"
SECURE_TIMESTAMP["sys_apps_openrc_9999"]="Sep 23, 2026 12:54 AM PDT"
SECURE_TIMESTAMP["sys_apps_systemd_9999"]="Aug 15, 2026 9:18 AM PDT"
SECURE_TIMESTAMP["sys_apps_util_linux_9999"]="Dec 3, 2026 4:42 AM PST"
SECURE_TIMESTAMP["sys_apps_uutils_coreutils_9999"]="Dec 6, 2026 9:44 AM PST"
SECURE_TIMESTAMP["sys_apps_uutils_coreutils_alt_9999"]="Dec 6, 2026 9:44 AM PST" # Same as sys_apps_uutils_coreutils_9999
SECURE_TIMESTAMP["sys_apps_uutils_coreutils_bin_9999"]="Dec 6, 2026 9:44 AM PST" # Same as sys_apps_uutils_coreutils_9999
SECURE_TIMESTAMP["sys_auth_elogind_257_9999"]="Nov 6, 2026 2:36 AM PST"
SECURE_TIMESTAMP["sys_auth_pambase_999999999"]="Jul 30, 2026 12:30 PM PDT"
SECURE_TIMESTAMP["sys_auth_polkit_9999"]="May 11, 2026 9:29 AM PDT"
SECURE_TIMESTAMP["sys_auth_seatd_9999"]="Apr 20, 2026 5:27 AM PDT"
# For binutils, monitor binutils, bfd, gold folders commit messages.
SECURE_TIMESTAMP["sys_devel_binutils_9999"]="Sun, 22 Nov 2026 03:03:06 -0800" # For a list of exes, do `ls /usr/*-pc-linux-*/binutils-bin/9999`
SECURE_TIMESTAMP["sys_devel_mold_9999"]="Oct 4, 2026 11:40 PM PDT"
SECURE_TIMESTAMP["sys_fs_btrfs_progs_9999"]="Jul 14, 2026 3:41 PM PDT"
SECURE_TIMESTAMP["sys_kernel_amdgpu_9999"]="Sep 21, 2026 8:36 AM PDT" # Same branch as master
SECURE_TIMESTAMP["sys_kernel_linux_next_9999"]="2026-12-05 18:31:31 -0800"
SECURE_TIMESTAMP["sys_kernel_ot_sources_7_4_9999"]="2026-12-05 18:31:31 -0800"
SECURE_TIMESTAMP["sys_kernel_raspberrypi_image_9999"]="Dec 3, 2026 12:54 PM PST"
SECURE_TIMESTAMP["sys_kernel_vanilla_kernel_6_1_9999"]="2026-12-06 09:01:12 +0900"
SECURE_TIMESTAMP["sys_kernel_vanilla_kernel_6_6_9999"]="2026-12-06 09:03:58 +0900"
SECURE_TIMESTAMP["sys_kernel_vanilla_kernel_6_12_9999"]="2026-12-06 09:07:50 +0900"
SECURE_TIMESTAMP["sys_kernel_vanilla_kernel_6_18_9999"]="2026-12-06 09:09:31 +0900"
SECURE_TIMESTAMP["sys_process_audit_9999"]="May 10, 2026 7:54 AM PDT"
SECURE_TIMESTAMP["sys_libs_binutils_libs_9999"]="Sun, 22 Nov 2026 03:03:06 -0800" # Same as binutils
SECURE_TIMESTAMP["sys_libs_libbacktrace_9999"]="Feb 10, 2025 3:04 PM PST"
SECURE_TIMESTAMP["sys_libs_libcap_9999"]="Jun 19, 2026 06:04:20 -0700"
SECURE_TIMESTAMP["sys_libs_libseccomp_9999"]="Jul 1, 2026 12:09 PM PDT"
SECURE_TIMESTAMP["sys_libs_libselinux_9999"]="Jul 30, 2026 10:36 AM PDT"
SECURE_TIMESTAMP["sys_libs_libsepol_9999"]="Jul 31, 2026 1:03 PM PDT"
SECURE_TIMESTAMP["sys_libs_libunwind_9999"]="Jun 19, 2026 9:44 AM PDT"
SECURE_TIMESTAMP["sys_libs_minizip_ng_9999"]="Aug 6, 2026 9:47 PM PDT"
SECURE_TIMESTAMP["sys_libs_readline_9999"]="2025-12-10 8:10 AM PST"
SECURE_TIMESTAMP["sys_libs_pam_9999"]="Nov 19, 2026 2:44 AM PST"

#
# The linux-firmware timestamp currently tracks based on vulnerability keyword
# search.
#
# repo date  - security or release quality issue keywords:
#
# 2026-10-09 - bound
# 2026-10-09 - stuck
# 2026-08-14 - deadlock
# 2026-03-25 - page fault [it is unknown if it is a hard/soft fault but it is assumed that all are hard faults or result in fatal errors]
# 2026-03-23 - stability
# 2026-03-03 - corrupt
# 2026-02-25 - problem
# 2026-01-09 - freeze
# 2025-12-01 - hangs
# 2025-10-09 (consumer), 2026-05-14 (enterprise) - secur
# 2025-07-15 - unstable
# 2025-06-19 - crash
# 2025-03-10 - overflow
# 2023-11-27 - malicious
# 2023-02-22 - vulner
# 2022-02-24 - invalid
# 2022-02-24 - race
# 2022-02-24 - unencry
# 2021-10-25 - uninitialized
# 2021-09-19 - memory leak
# 2021-01-07 - cve
# 2018-12-10 - hanging
# 2010-08-04 - dereference, null pointer
#
# Types of firmware updates
#
# SEV update - for protecting guest (Confidential Virtual Machines) CVMs on enterprise/cloud CPUs
# µcode update - for fixing CPU bugs on consumer or enterprise grade CPUs
#
# Repo date fix - Advisories
#
# 2025-02-20 to 2021-09-12 - AMD-SB-3023 multiple security mitigations with SEV update
# 2023-08-28 to 2021-09-12 - AMD-SB-3016 security mitigation with SEV update
# 2025-07-29               - AMD-SB-3023, AMD-SB-3027 (StackWarp) security mitigation with µcode update
# 2023-07-24               - AMD-SB-3005 (CacheWarp) security mitigation for µcode an SEV update
# The AI recommends the latest SEV FW build to mitigate CacheWarp and StackWarp.
# The ate used is based on minimum version available on the repo that remediates it.
# The minimal version is chosen to mitigate the costs or damages in testing in production, DoS, or bricking.
#

SECURE_TIMESTAMP["sys_kernel_linux_firmware_99999999"]="2026-10-09 21:07:57 +0000"

SECURE_TIMESTAMP["sys_process_numactl_9999"]="Jun 30, 2026 3:51 PM PST"
SECURE_TIMESTAMP["sys_process_procps_9999"]="Mar 26, 2026 4:03:17 AM PDT"
SECURE_TIMESTAMP["www_servers_apache_9999"]="Dec 9, 2026 7:35 AM PST"
SECURE_TIMESTAMP["www_servers_civetweb_9999"]="Sep 2, 2025 7:51 AM PDT"
SECURE_TIMESTAMP["www_servers_nginx_9999"]="Dec 9, 2026 7:55 AM PST"
SECURE_TIMESTAMP["x11_base_xcb_proto_9999"]="2026-11-02 T12:28:39 +01:00"
SECURE_TIMESTAMP["x11_base_xorg_server_9999"]="2026-11-10 T13:45:09 +01:00"
SECURE_TIMESTAMP["x11_base_xwayland_9999"]="2026-11-10 T13:45:09 +01:00" # Keep timestamp the same as xorg-server for simplified remediation
SECURE_TIMESTAMP["x11_libs_libdrm_9999"]="2026-09-17 T18:36:18 -04:00"
SECURE_TIMESTAMP["x11_libs_libX11_9999"]="2026-10-16 T12:05:48 -07:00"
SECURE_TIMESTAMP["x11_libs_libxcb_9999"]="2026-11-08 T00:19:28 +00:00"
SECURE_TIMESTAMP["x11_libs_libXcursor_9999"]="2026-01-04 03:00:04 +0100"
SECURE_TIMESTAMP["x11_libs_libxcvt_9999"]="Apr 30, 2026 2:02:28 AM PDT"
SECURE_TIMESTAMP["x11_libs_libXfont2_9999"]="2026-09-30 T22:34:14 +00:00"
SECURE_TIMESTAMP["x11_libs_libxkbcommon_9999"]="Oct 14, 2026 4:00 AM PDT"
SECURE_TIMESTAMP["x11_libs_cairo_9999"]="2026-11-24 T18:20:50 +00:00"
SECURE_TIMESTAMP["x11_libs_gdk_pixbuf_9999"]="Mon, 30 Mar 2026 9:55:53 AM PDT"
SECURE_TIMESTAMP["x11_libs_gtk+_3_24_9999"]="2026-11-18 T21:22:47 +00:00"
SECURE_TIMESTAMP["x11_libs_libdrm_9999"]="2026-04-06 08:00:12 +0000"
SECURE_TIMESTAMP["x11_libs_pango_9999"]="Jun 1, 2026 3:30 PM PDT"
SECURE_TIMESTAMP["x11_libs_pixman_9999"]="Aug 1, 2025 9:38:49 AM PDT"
SECURE_TIMESTAMP["x11_misc_colord_9999"]="Feb 2, 2026 1:31 AM PST"
#SECURE_TIMESTAMP[""]=""

	declare -p SECURE_TIMESTAMP
}

fi
