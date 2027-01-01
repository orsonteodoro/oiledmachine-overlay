# Copyright 2022-2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 2009-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Add `www-client/chromium -llvm_slot_24` to `/etc/portage/profile/package.use.mask` to bypass the distro's FAFO hard mask guardrail.

# This ebuild uses AI interence to fix build issue and uses AI suggested configure time option.
# This ebuild and metadata.xml contains some AI generated code and synthetic data.
# It contains patches (in extra folder) that were derived from AI generated code.

# TODO:  test/verify and require system-clang for cromite and ungoogled-chromium builds.

# D12, D13, U22, U24, U26

#
# For security updates, check
#   https://chromereleases.googleblog.com/search/label/Dev%20updates
# They are announced faster than NVD.
# See https://chromiumdash.appspot.com/releases?platform=Linux for the latest linux version.
#

#
# The G23 distro patchset is banned for failing to meet weekly update.
#
# Patchsets:
#
# | Provider name             | URI                                                                                       | Notes                                                                                       |
# | --------------------------|-------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------|
# | Alpine (rolling, Edge)    | https://github.com/alpinelinux/aports/tree/master/community/chromium                      | Used for musl support                                                                       |
# | Arch Linux (rolling)      | https://gitlab.archlinux.org/archlinux/packaging/packages/chromium                        | Used for configure time or build time fixes                                                 |
# | copium                    | https://codeberg.org/selfisekai/copium                                                    | Used for build time fixes in C/C++ sources and musl fixes                                   |
# | Cromite                   | https://github.com/uazo/cromite                                                           | Used for improving privacy                                                                  |
# | Debian (rolling, Sid)     | https://salsa.debian.org/chromium-team/chromium                                           | Used for system-libs support, LoongArch support                                             |
# | Fedora (rolling, Rawhide) | https://src.fedoraproject.org/rpms/chromium/tree/f45                                      | Used for security fixes                                                                     |
# | Gentoo                    | https://gitlab.com/Matt.Jolly/chromium-patches                                            | (DEPRECATED) Used for unbundle, system toolchain compatibility                              |
# | Raptor Engineering        | https://gitlab.raptorengineering.com/raptor-engineering-public/chromium/openpower-patches | Used for ppc64le support                                                                    |
# | ungoogled-chromium        | https://github.com/ungoogled-software/ungoogled-chromium                                  | Originally added to decrapify for performance/minimalism, but later kept to improve privacy |
#

# For the oiledmachine-overlay patchset, it is for mold, compiler flags,
# CPU flags, x86-64 ISA Level 1 support

# For the Fedora patchset, it may used for fixes for Rust, LLVM/Clang, ppc64,
# security

#
# Ebuild diff or sync update notes:
#
# 128.0.6613.119 -> 128.0.6613.137
# 129.0.6668.89 -> 129.0.6668.100
# 129.0.6668.100 -> 130.0.6723.91
# 130.0.6723.91 -> 131.0.6778.69
# 131.0.6778.108 -> 131.0.6778.139
# 131.0.6778.139 -> 131.0.6778.264
# 132.0.6834.83 -> 133.0.6943.53
# 133.0.6943.53 -> 134.0.6998.35
# 134.0.6998.35 -> 134.0.6998.88
# 134.0.6998.88 -> 135.0.7049.84
# 135.0.7049.84 -> 135.0.7049.114
# 135.0.7049.114 -> 136.0.7103.59
# 136.0.7103.59 -> 136.0.7103.92
# 136.0.7103.92 -> 137.0.7151.55
# 137.0.7151.55 -> 137.0.7151.68
# 138.0.7204.49 -> 138.0.7204.100
# 138.0.7204.100 -> 139.0.7258.66
# 139.0.7258.66 -> 140.0.7339.80
# 140.0.7339.80 -> 140.0.7339.127
# 140.0.7339.127 -> 141.0.7390.54
# 141.0.7390.54 -> 142.0.7444.59
# 142.0.7444.59 -> 142.0.7444.162
# 142.0.7444.162 -> 142.0.7444.175
# 142.0.7444.175 -> 143.0.7499.40
# 143.0.7499.40 -> 143.0.7499.109
# 143.0.7499.109 -> 143.0.7499.169
# 143.0.7499.169 -> 143.0.7499.192
# 143.0.7499.192 -> 144.0.7559.59
# 144.0.7559.59 -> 144.0.7559.109
# 144.0.7559.109 -> 144.0.7559.132
# 144.0.7559.132 -> 145.0.7632.45
# 145.0.7632.45 -> 145.0.7632.67
# 145.0.7632.67 -> 145.0.7632.75
# 145.0.7632.75 -> 145.0.7632.109
# 145.0.7632.109 -> 145.0.7632.116
# 145.0.7632.116 -> 145.0.7632.159
# 145.0.7632.159 -> 146.0.7680.71
# 146.0.7680.71 -> 146.0.7680.75
# 146.0.7680.75 -> 146.0.7680.80
# 146.0.7680.80 -> 146.0.7680.153
# 146.0.7680.153 -> 146.0.7680.164
# 146.0.7680.164 -> 146.0.7680.177
# 146.0.7680.177 -> 147.0.7727.55
# 147.0.7727.55 -> 147.0.7727.137
# 147.0.7727.137 -> 148.0.7778.96
# 147.0.7778.96 -> 148.0.7778.167
# 148.0.7778.167 -> 149.0.7827.102
# 149.0.7827.102 -> 149.0.7827.114
# 149.0.7827.114 -> 150.0.7871.46
# 150.0.7871.46 -> 150.0.7871.114
# 150.0.7871.114 -> 150.0.7871.128
# 150.0.7871.128 -> 150.0.7871.181
# 150.0.7871.181 -> 151.0.7922.108
# 151.0.7922.108 -> 151.0.7922.137
# 151.0.7922.137 -> 151.0.7922.173
# 151.0.7922.173 -> 152.0.7977.82
# 151.0.7922.173 -> 154.0.8037.57
# 154.0.8037.57 -> 155.0.8059.79
# 155.0.8059.84 -> 156.0.8078.47
# 156.0.8078.47 -> 156.0.8078.79
# 156.0.8078.79 -> 157.0.8103.38
# 157.0.8103.38 -> 157.0.8103.78
# 157.0.8103.78 -> 158.0.8127.36
# 158.0.8127.107 -> 159.0.8154.58
# 159.0.8154.58 -> 159.0.8154.107
# 159.0.8154.107 -> 159.0.8154.112

#
# For depends see:
#
# https://github.com/chromium/chromium/tree/159.0.8154.112/build/linux/sysroot_scripts/generated_package_lists				# Stable, Last update 20250523, D11
#   alsa-lib, at-spi2-core, bluez (bluetooth), cairo, cups, curl, expat,
#   flac [older], fontconfig [older], freetype [older], gcc, gdk-pixbuf, glib,
#   glibc [missing check], gtk+3, gtk4, harfbuzz [older], libdrm [older], libffi, libglvnd,
#   libjpeg-turbo [older], libpng [older], libva, libwebp [older], libxcb,
#   libxcomposite, libxcursor, libxdamage, libxext, libxfixes, libx11, libxi,
#   libxkbcommon, libxml2 [older], libxrandr, libxrender, libxshmfence,
#   libxslt [older], nspr, nss, opus [older], pango, pciutils, pipewire,
#   libpulse, qt5, qt6, re2 [older], systemd, udev, wayland, zlib [older]
# https://github.com/chromium/chromium/blob/159.0.8154.112/build/install-build-deps.py							# Stable
#

#
# Additional DEPENDS versioning info:
#
# All links below except for node are marked security-critical by upstream.
# For "stable used instead", the stable is rounded up to the minimum required to the one containing the commit.
#
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/abseil-cpp/README.chromium					# Live at 20261103
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/brotli/README.chromium						# Live
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/crc32c/README.chromium						# Stable used instead.  The commit id is newer than the suggested version but both are old.
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/dav1d/version/vcs_version.h#L2					# Live
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/flatbuffers							# Stable.  See also include/flatbuffers/base.h and goldens/cpp/basic_generated.h
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/highway								# Stable
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/jsoncpp								# Stable used instead.  Both the submodule and version are old, but the submodule is newer.
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/libaom/source/config/config/aom_version.h#L19			# Stable
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/libpng/png.h#L288						# Stable
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/libusb								# Stable
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/libvpx								# Live
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/libwebp								# Live, used the version suggested in cpe prefix not the commit
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/libxml/linux/config.h#L86					# Live
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/libxslt/linux/config.h#L116					# Stable
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/node/update_node_binaries#L18					# Stable, marked no for security-critical by upstream
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/re2								# Live.  Submodule is newer commit than readme.
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/simdutf								# Stable used instead.  The version listed is newer than the revision, so the version is used.
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/snappy								# Stable used instead.  The submodule is newer than the version.git.revision listed in readme, but
#																	# it is older than the latest commit tag.
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/sqlite/README.chromium						# Stable used instead.  Upstream uses custom fork.
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/spirv-headers							# Live.  Relaxed stable version used.
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/spirv-tools							# Live.  Relaxed stable version used.
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/wayland								# Stable
# https://github.com/chromium/chromium/tree/159.0.8154.112/third_party/wayland-protocols						# Stable used instead.  The submodule is old.
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/woff2/README.chromium						# Live
# https://github.com/chromium/chromium/blob/159.0.8154.112/third_party/zlib/zlib.h#L40							# Stable
# https://github.com/chromium/chromium/blob/159.0.8154.112/tools/rust/update_rust.py#L35						#


#   https://github.com/rust-lang/rust/blob/4c4205163abcbd08948b3efab796c543ba1ea687/src/version						# Live
# /usr/share/chromium/159.0.8154.112/sources/third_party/expat/README.chromium								# Stable
# /usr/share/chromium/159.0.8154.112/sources/third_party/ffmpeg/README.chromium								# Live but old at 8.0.git (20261002)
# /usr/share/chromium/159.0.8154.112/sources/third_party/flac/BUILD.gn								L122	# Stable
# /usr/share/chromium/159.0.8154.112/sources/third_party/fontconfig/src/fontconfig/fontconfig.h.in				L56     # Stable used instead, upstream provided old version id
# /usr/share/chromium/159.0.8154.112/sources/third_party/freetype/src/CMakeLists.txt						L165	# Live.  The readme is confusing.  The commit is used instead.
# /usr/share/chromium/159.0.8154.112/sources/third_party/harfbuzz/README.chromium							# Stable used instead, upstream provided old revision than tagged.
# /usr/share/chromium/159.0.8154.112/sources/third_party/icu/source/configure							L609	# Stable
# /usr/share/chromium/159.0.8154.112/sources/third_party/libdrm/src/meson.build							L24	# Stable
# /usr/share/chromium/159.0.8154.112/sources/third_party/libjpeg_turbo/src/jconfig.h						L7	# Stable
# /usr/share/chromium/159.0.8154.112/sources/third_party/libyuv/README.chromium								# Live snapshot, main branch
# /usr/share/chromium/159.0.8154.112/sources/third_party/ninja/README.chromium								# Stable
# /usr/share/chromium/159.0.8154.112/sources/third_party/openh264/src/meson.build						L2	# Stable
# /usr/share/chromium/159.0.8154.112/sources/third_party/opus/README.chromium							L3	# Stable used instead of suggested old commit
#   https://gitlab.xiph.org/xiph/opus/-/commit/55513e81d8f606bd75d0ff773d2144e5f2a732f5							# Stable
# /usr/share/chromium/159.0.8154.112/sources/third_party/zstd/README.chromium								# Live
#   https://github.com/facebook/zstd/commit/3ae099b48dfcfe02b1b3ba81ab85457f8a922e9f							# Live
#   https://github.com/facebook/zstd/blob/3ae099b48dfcfe02b1b3ba81ab85457f8a922e9f/lib/zstd.h#L107					# Version
#
# https://github.com/chromium/chromium/blob/159.0.8154.112/DEPS#L542									# Live, for libcxx
#
# /usr/share/chromium/159.0.8154.112/sources/third_party/libc++/src/include/__configuration/compiler.h					# Stable, update LIBCXX_SLOT_MIN


#
# About PGO version compatibility
#
# The answer to the profdata compatibility is answered in
# https://clang.llvm.org/docs/SourceBasedCodeCoverage.html#format-compatibility-guarantees
#
# The profdata (aka indexed profile) version is 10 corresponding from LLVM 16+
# and is after the magic (lprofi - i for index) in the profdata file located in
# chrome/build/pgo_profiles/*.profdata.
#
# Profdata versioning (ProfVersion):
# https://github.com/llvm/llvm-project/blob/7b473dfe/llvm/include/llvm/ProfileData/InstrProf.h#L1116
# LLVM version:
# https://github.com/llvm/llvm-project/blob/7b473dfe/cmake/Modules/LLVMVersion.cmake
#

#
# The LLVM timestamp can be obtained from
# https://github.com/chromium/chromium/blob/159.0.8154.112/tools/clang/scripts/update.py#L42
# https://github.com/llvm/llvm-project/commit/7b473dfe
# Also change LLVM_VENDORED_SLOT
#

#
# For FFMPEG_SLOT, see also
#
# /usr/share/chromium/159.0.8154.112/sources/third_party/ffmpeg/libavutil/version.h
# /usr/share/chromium/159.0.8154.112/sources/third_party/ffmpeg/libavcodec/version*.h
# /usr/share/chromium/159.0.8154.112/sources/third_party/ffmpeg/libavformat/version*.h
#
# libavutil_sover_maj.libavcodec_sover_maj.libformat_sover_maj - slot
# 61.63.63 - 9.0, 9.1, live

# The unbundle build files logic is in
# /usr/share/chromium/159.0.8154.112/sources/build/linux/unbundle/replace_gn_files.py

# Use `USE="-system-clang -system-rust" ebuild chromium-toolchain-159.0.8154.112.ebuild digest clean unpack prepare compile install merge` to obtain numbers.
TC_COUNT_EXPECTED_CLANG=423
TC_COUNT_EXPECTED_GN=1340
TC_COUNT_EXPECTED_RUST=7442
#SOURCES_COUNT_EXPECTED=547182 # tarball-lite.  Update with DOWNLOAD_FLAVOR change
SOURCES_COUNT_EXPECTED=1200131 # tarball-full.  lite Update with DOWNLOAD_FLAVOR change
MAINTENANCE_MODE=0 # Also set GEN_LICENSE_FILE
GEN_LICENSE_FILE=0

ALPINE_PATCHSET=${ALPINE_PATCHSET:-0}
ARCH_PATCHSET=${ARCH_PATCHSET:-1}
COPIUM_PATCHSET=${COPIUM_PATCHSET:-1}
DEBIAN_PATCHSET=${DEBIAN_PATCHSET:-1}
GENTOO_PATCHSET=${GENTOO_PATCHSET:-1}
OILEDMACHINE_OVERLAY_PATCHSET=${OILEDMACHINE_OVERLAY_PATCHSET:-1}
OPENPOWER_PATCHSET=${OPENPOWER_PATCHSET:-0}
EXTERNAL_V8=${EXTERNAL_V8:-0} # For faster updates but not really compatible
FEDORA_PATCHSET=${FEDORA_PATCHSET:-0}
PPC64_PATCHSET_PROVIDER=${PPC64_PATCHSET_PROVIDER:-"debian"} # Valid values debian, openpower

inherit secure-version

ABSEIL_CPP_SLOT="20261103"
ALLOW_MKSNAPSHOT=1 # Ebuild maintainer value.  Setting to a value other than 1 is untested.
CFI_CAST=0 # Global variable
CFI_ICALL=0 # Global variable
CFI_VCALL=0 # Global variable
CFLAGS_ASSEMBLERS="gas inline nasm"
CFLAGS_HARDENED_BUILDFILES_SANITIZERS="asan cfi hwasan lsan msan scs tsan ubsan"
CFLAGS_HARDENED_LANGS="asm c-lang cxx"
CFLAGS_HARDENED_SANITIZERS="address hwaddress undefined"
#CFLAGS_HARDENED_SANITIZERS_COMPAT="clang"
CFLAGS_HARDENED_SSP_LEVEL="2" # Global variable
CFLAGS_HARDENED_USE_CASES="copy-paste-password jit network scripting security-critical sensitive-data untrusted-data web-browser"
CFLAGS_HARDENED_VULNERABILITY_HISTORY="CE DF HO II IO ISPE IV NPD OOBA OOBR OOBW PE RC SO UAF TC"
CHROMIUM_SOURCES_PREFIX="/usr/share/chromium/${PV}/sources"
CHROMIUM_TOOLCHAIN=1
CHROMIUM_TOOLCHAIN_PREFIX="/usr/share/chromium/${PV}/toolchain"
CURRENT_PROFDATA_VERSION= # Global variable
CURRENT_PROFDATA_LLVM_VERSION= # Global variable
CXX_STANDARD=23
DOWNLOAD_FLAVOR="tarball-full" # tarball-lite, tarball-full, depot_tools; Same as chromium-sources.
# tarball-lite - only system-clang allowed, overprunes third_party/llvm-libclang/lib/libclang.so needed by vendored-clang
# tarball-full - both system-clang and vendored-clang allowed.
DISABLE_AUTOFORMATTING="yes"
DISTRIBUTED_BUILD=0 # Global variable
ENABLE_FULL_OPTIMIZATION=1 # Global variable
FIND_NODE_FILES=${FIND_NODE_FILES:-0}
LIBCXX_USEDEP_SKIP=1
LLVM_SLOT="" # Global variable
LTO_TYPE="" # Global variable
NABIS=0 # Global variable
NODE_SLOT="24"
OSHIT_OPTIMIZED=0 # Global variable
PYTHON_COMPAT=( "python3_"{13..14} ) # Same as llvm-core/chromium[${PYTHON_SINGLE_USEDEP}]
PYTHON_REQ_USE="xml(+)"
USE_LTO=0 # Global variable
RE2_SLOT="20250814"
# https://github.com/chromium/chromium/blob/159.0.8154.112/tools/rust/update_rust.py#L37 \
# grep 'RUST_REVISION = ' ${S}/tools/rust/update_rust.py -A1 | cut -c 17- # \
RUST_MAX_VER="1.100.1" # Pinned for Crubit
RUST_MIN_VER="1.100.1"
RUST_VER="${RUST_MAX_VER}"
RUST_NEEDS_LLVM="yes please"
RUST_REQ_USE="rustfmt" # Upstream run rustfmt on bindgen output, so we need it to be available.
RUST_SLOT_VENDORED="1.101.0" # Check every major version bump
RUST_OPTIONAL="yes" # Not actually optional, but we don't need system Rust (or LLVM) with USE=-system-clang
RUSTFLAGS_HARDENED_USE_CASES="copy-paste-password jit network scripting security-critical sensitive-data untrusted-data web-browser"
SHADOW_CALL_STACK=0 # Global variable
WEB_KERNEL_CONFIG_CHECK_LANDLOCK=1
WEB_KERNEL_CONFIG_CHECK_YAMA=1

# Default:  Allow expensive hardening and optimization between 19-29 of each month after billing time.
: ${CHROMIUM_LTO_CFI_START:=19}
: ${CHROMIUM_LTO_CFI_END:=29}
: ${BUILD_TIME_TOLERANCE:=2.0}     # Only used as fallback / manual override

# Allow user override via make.conf or package.env
if [[ -n "${CHROMIUM_LTO_CFI_WINDOW}" ]]; then
    CHROMIUM_LTO_CFI_START=${CHROMIUM_LTO_CFI_WINDOW%-*}
    CHROMIUM_LTO_CFI_END=${CHROMIUM_LTO_CFI_WINDOW#*-}
fi

inherit multilib-build

ALPINE_PATCHSET_BRANCH="master"
ALPINE_PATCHSET_COMMIT="c2733471f3354b7b16ba2bdf352f5c04fcafa399"
ALPINE_PATCHSET_VER="159.0.8154.58"
ARCH_PATCHSET_VER="159.0.8154.112"
ARCH_PATCHSET_REV="1"
COPIUM_VER="159.3"
CROMITE_VER="153.0.8010.37"
CROMITE_ID="11507ac1061b5ea227806f5e84db5a57df6ccf6a" # Not the same as the tagged commit but the ID from the commit message
DEBIAN_PATCHSET_VER="156.0.8078.149"
DEBIAN_PATCHSET_REV="1"
DEBIAN_PATCHSET_TAG="" # It can be "" for (sid/unstable), "_deb13u1", "_deb12u1"	# Use the version closest for latest glibc, gcc, llvm with G23.
FEDORA_PATCHSET_BRANCH="rawhide"							# Use only the version with similar versions for glibc, GCC, LLVM, Rust with G23
FEDORA_PATCHSET_VER="159.0.8154.107"
FEDORA_PATCHSET_COMMIT="efb43388a0a24f614b1d35243c1e9f2888fdc5eb"
GCC_PV="10.2.1" # Minimum
OPENPOWER_PATCHES_COMMIT="fccedec8b13e2b874cda5746097065dac26286a2" # Same as latest for the chromium-156 branch
UNGOOGLED_CHROMIUM_VER="159.0.8154.112-1"

CRUBIT_COMMIT="6cdbd6b427cbaf539e32c84d8df42a4830981304" # See https://github.com/chromium/chromium/blob/159.0.8154.112/tools/rust/update_rust.py#L48
GN_VER="0.2616"
ESBUILD_VER="0.28.2" # third_party/devtools-frontend/src/node_modules/esbuild/package.json
ROLLUP_WASM_NODE_VER="4.63.1" # third_party/chromium-bidi/node_modules/@rollup/wasm-node/package.json
SIMDUTF_PV="9.6.0" # Replacing the old vendored 7.x copy.
TEST_FONT="9c07d19d9c5ee1ff94f717e6fb17e0c8c354e6f9" # https://github.com/chromium/chromium/blob/159.0.8154.112/DEPS#L3151 at object_name row
TYPESCRIPT_VER="7.0.2" # third_party/typescript/linux-amd64/src/package.json
QT6_VER="${QTBASE_6_PV}"
# Testing this V8 version to avoid breaking security.  The 13.6 series cause the \
# mksnapshot "Return code is -11" error.  To fix it, it required to either \
# disable the V8 sandbox, or pointer compression and DrumBrake.  Before it was \
# possible to use all 3.  The 13.7 series fixes contains the 5c595ad commit \
# to fix a compile error when DrumBrake is enabled. \
V8_VER="15.9.128.73" # From v8/include/v8-version.h.  The V8
# current version for 159.  tools/builtins-pgo/profiles/ folder contains the PGO
# profile for V8.  The AI said no version guarantees for V8 compatibility.

# SHA512 about_credits.html fingerprint:
LICENSE_FINGERPRINT_UNGOOGLED_CHROMIUM="0cfc400a0b0664077e3bdfd09616a933fded663de3cb91edac4b1100807237bd50d1bc3d55d49e0bc9b1e40201dd0f9c6fd0cdb0cb7c3044c12f41b2d33b29f7"
LICENSE_FINGERPRINT_VANILLA="a6a6b27fd2403107d8f296e45530434df43880c91dfaaa1589e7e78aa3d158281ec584ffd5cd8d2b0ff4aa7795cee8e4e389d621afbbf22766684129dbb807a7"

# Mitigate flood the zone vulnerability.
# If there is a live ebuild, it needs a check.
# Ideally every one should get a live check because users can convert it to live ebuild in their local repo.
# We triage the ones that upstream explicitly uses for live followed by public ebuild ecosystem.
# Most will use `emerge @system` or `emerge @world` but forget `emerge @live-rebuild`.
CHKL_TIMESTAMPS=(
# The timestamp policy most recent version patched version vulnerabilities or head-snapshot provided by upstream.
# All used live security-critical system packages and live ebuilds must be verified.
# See vf.eclass for a list of vulnerabilities.
	"app-accessibility/at-spi2-core-9999"
	"app-arch/brotli-9999"
	"app-arch/bzip2-9999"
	"app-arch/gzip-9999"
	"app-arch/snappy-9999"
	"app-arch/zstd-9999"
	"dev-build/ninja-9999"
	"dev-cpp/abseil-cpp-99999999"
	"dev-cpp/highway-9999"
	"dev-cpp/simdutf-9999"
	"dev-db/sqlite-9999"
	"media-libs/alsa-lib-9999"
	"media-libs/fontconfig-9999"
	"dev-lang/go-9999"
	"dev-libs/crc32c-9999"
	"dev-libs/double-conversion-9999"
	"dev-libs/expat-9999"
	"dev-libs/flatbuffers-9999"
	"dev-libs/glib-2.91.9999"
	"dev-libs/icu-80.0.9999"
	"dev-libs/jsoncpp-9999"
	"dev-libs/libffi-9999"
	"dev-libs/libusb-9999"
	"dev-libs/libxml2-9999"
	"dev-libs/libxslt-9999"
	"dev-libs/re2-9999"
	"dev-libs/wayland-9999"
	"dev-lang/rust-9999"
	"dev-lang/rust-bin-9999"
	"dev-util/spirv-headers-9999"
	"dev-util/spirv-tools-9999"
	"llvm-core/clang-9999"
	"llvm-core/clang-24.0.0.9999"
	"llvm-core/lld-9999"
	"llvm-core/lld-24.0.0.9999"
	"llvm-core/llvm-9999"
	"llvm-core/llvm-24.0.0.9999"
	"llvm-runtimes/compiler-rt-9999"
	"llvm-runtimes/compiler-rt-24.0.0.9999"
	"llvm-runtimes/compiler-rt-sanitizers-9999"
	"llvm-runtimes/compiler-rt-sanitizers-24.0.0.9999"
	"llvm-runtimes/libcxx-9999"
	"llvm-runtimes/libcxx-24.0.0.9999"
	"llvm-runtimes/libcxxabi-9999"
	"llvm-runtimes/libcxxabi-24.0.0.9999"
	"media-libs/dav1d-9999"
	"media-libs/flac-9999"
	"media-libs/freetype-9999"
	"media-libs/harfbuzz-9999"
	"media-libs/lcms-9999"
	"media-libs/libaom-9999"
	"media-libs/libjpeg-turbo-9999"
	"media-libs/libpulse-9999"
	"media-libs/libwebp-9999"
	"media-libs/libva-9999"
	"media-libs/libvpx-9999"
	"media-libs/libyuv-9999"
	"media-libs/openh264-9999"
	"media-libs/openjpeg-9999"
	"media-video/pipewire-9999"
	"media-libs/tiff-9999"
	"media-libs/woff2-9999"
	"net-libs/nodejs-99999999"
	"net-misc/curl-9999"
	"net-print/cups-9999"
	"sys-apps/dbus-9999"
	"x11-libs/cairo-9999"
	"x11-libs/gtk+-3.24.9999"
	"x11-libs/libdrm-9999"
	"x11-libs/libX11-9999"
	"x11-libs/libxcb-9999"
	"x11-libs/libXcursor-9999"
	"x11-libs/pango-9999"
)

# One of the major sources of lag comes from dependencies
# These are strict to match performance to competition or normal builds.
declare -A CFLAGS_RDEPEND=(
	["media-libs/dav1d"]=">=;-O2" # -O0 skippy, -O1 faster but blurry, -Os blurry still, -O2 not blurry
)

# LANGS obtainable from:
# src="./build/config/locales.gni"
# s=$(grep -n "all_chrome_locales =" "${src}" | cut -f 1 -d ":") ; \
# f=$(grep -F -n "+ pseudolocales" "${src}" | cut -f 1 -d ":") ; \
# sed -ne "${s},${f}p" "${src}" \
#	| grep "\"" \
#	| cut -f 2 -d "\"" \
#	| tr "\n" " " \
#	| sed -E -e "s/(as|az|be|bs|cy|eu|fr-CA|gl|hy|is|ka|kk|km|ky|lo|mk|mn|my|ne|or|pa|si|sq|sr-Latn|uz|zh-HK|zu)[ ]?//g" \
#	| fold -s -w 80 \
#	| sed -e "s| $||g"

_CHROMIUM_LANGS=(
	"af"
	"am"
	"ar"
	"bg"
	"bn"
	"ca"
	"cs"
	"da"
	"de"
	"el"
	"en-GB"
	"en-US"
	"es"
	"es-419"
	"et"
	"fa"
	"fi"
	"fil"
	"fr"
	"gu"
	"he"
	"hi"
	"hr"
	"hu"
	"id"
	"it"
	"ja"
	"kn"
	"ko"
	"lt"
	"lv"
	"ml"
	"mr"
	"ms"
	"nb"
	"nl"
	"pl"
	"pt-BR"
	"pt-PT"
	"ro"
	"ru"
	"sk"
	"sl"
	"sr"
	"sv"
	"sw"
	"ta"
	"te"
	"th"
	"tr"
	"uk"
	"ur"
	"vi"
	"zh-CN"
	"zh-TW"
)
CHROMIUM_LANGS="${_CHROMIUM_LANGS[@]}"

CPU_FLAGS_ARM=(
	"aes"
	"armv4"
	"armv6"
	"armv8_2-a"
	"bf16"
	"bti"
	"crc32"
	"dotprod"
	"edsp"
	"fp16"
	"i8mm"
	"neon"
	"mte"
	"neon"
	"pac"
	"sme"
	"sve"
	"sve_256"
	"sve2"
	"sve2_128"
	"thumb"
)

CPU_FLAGS_LOONG=(
	"lsx"
	"lasx"
)

CPU_FLAGS_MIPS=(
	"dsp"
	"dspr2"
	"msa"
)

CPU_FLAGS_PPC=(
	"altivec"
	"crypto"
	"power8-vector"
	"power9-vector"
	"power10-vector"
	"vsx"
	"vsx3"
)

CPU_FLAGS_RISCV=(
	"c"
	"v"
)

CPU_FLAGS_S390=(
	"z15"
	"z16"
)

CPU_FLAGS_X86=(
	"3dnow"
	"aes"
	"amx-int8"
	"amx-tile"
	"avx"
	"avx2"
	"avx10_2"
	"avx512bitalg"
	"avx512bf16"
	"avx512bw"
	"avx512cd"
	"avx512dq"
	"avx512f"
	"avx512fp16"
	"avx512vbmi"
	"avx512vbmi2"
	"avx512vl"
	"avx512vnni"
	"avx512vpopcntdq"
	"avxvnni"
	"avxvnniint8"
	"bmi"
	"bmi2"
	"f16c"
	"fma"
	"gfni"
	"lzcnt"
	"mmx"
	"pclmul"
	"popcnt"
	"sse"
	"sse2"
	"sse3"
	"sse4_1"
	"sse4_2"
	"ssse3"
	"vaes"
	"vpclmulqdq"
)

inherit ffmpeg
FFMPEG_COMPAT_SLOTS=(
	"${FFMPEG_COMPAT_SLOTS_9[@]}"
)
FFMPEG_SLOT="61.63.63" # Same as FFmpeg 9.0, 9.1, live; 0/libavutil_sover_maj.libavcodec_sover_maj.libformat_sover_maj

# CFI Basic (.a) mode requires all third party modules built as static.

# Option defaults based on patent status
IUSE_CODECS=(
	"+dav1d"
	"+libaom"
	"-openh264"
	"+opus"
	"-vaapi"
	"-vaapi-hevc"
	"+vorbis"
	"+vpx"
)

MITIGATION_DATE="Dec 17, 2026" # Official annoucement (blog)
MITIGATION_LAST_UPDATE=1797456033 # From `date +%s -d "Wed, 16 Dec 2026 13:20:33 -0800"` From GitHub date
MITIGATION_URI="https://chromereleases.googleblog.com/2026/12/stable-channel-update-for-desktop_01147941507.html"
VULNERABILITIES_FIXED=(
	# 159.0.8154.112
	"CVE-2026-155242;UAF;"
	"CVE-2026-155243;UAF;"
	"CVE-2026-155244;IAPC;"
	"CVE-2026-155245;UAF;"
	"CVE-2026-155246;IAPC;"
	"CVE-2026-155247;UAF;"
	"CVE-2026-155248;UAF;"
	"CVE-2026-155249;BO;"
	"CVE-2026-155250;IV;"
	"CVE-2026-155251;RC;"
	"CVE-2026-155252;IO;"
	"CVE-2026-155253;UAF;"
	"CVE-2026-155254;UAF;"
	"CVE-2026-155255;;"
	"CVE-2026-155256;WPP2BWBUI, UI;"
	"CVE-2026-155257;IAPC;"

	# 159.0.8154.107
	"CVE-2026-153134;UAF;"
	"CVE-2026-153207;UAF;"
	"CVE-2026-153241;BO;"
	"CVE-2026-153227;;"
	"CVE-2026-153324;TC;"
	"CVE-2026-153226;BO;"
	"CVE-2026-153268;UAF;"
	"CVE-2026-153270;UAF;"
	"CVE-2026-153124;UAF;"
	"CVE-2026-153315;UAF;"
	"CVE-2026-153260;UAF;"
	"CVE-2026-153100;UAF;"
	"CVE-2026-153102;UAF;"
	"CVE-2026-153115;UAF;"
	"CVE-2026-153117;UAF;"
	"CVE-2026-153119;UAF;"
	"CVE-2026-153280;UAF;"
	"CVE-2026-153281;UAF;"
	"CVE-2026-153284;UAF;"
	"CVE-2026-153285;UAF;"
	"CVE-2026-153299;UAF;"
	"CVE-2026-153172;UAF;"
	"CVE-2026-153205;IAPC;"
	"CVE-2026-153196;UAF;"
	"CVE-2026-153130;UAF;"
	"CVE-2026-153150;UAF;"
	"CVE-2026-153173;UAF;"
	"CVE-2026-153182;UAF;"
	"CVE-2026-153259;IAPC;"
	"CVE-2026-153201;IAPC;"
	"CVE-2026-153127;;"
	"CVE-2026-153277;IAPC;"
	"CVE-2026-153109;UAF;"
	"CVE-2026-153269;UAF;"
	"CVE-2026-153231;TC;"
	"CVE-2026-153210;IAPC;"
	"CVE-2026-153170;UAF;"
	"CVE-2026-153308;BO;"
	"CVE-2026-153311;INFOLEAK, ID;"
	"CVE-2026-153250;UAF;"
	"CVE-2026-153317;URES;"
	"CVE-2026-153143;UAF;"
	"CVE-2026-153136;URES;"
	"CVE-2026-153305;OOBR;"
	"CVE-2026-153209;IAPC;"
	"CVE-2026-153287;UAF;"
	"CVE-2026-153307;IAPC;"
	"CVE-2026-153298;;"
	"CVE-2026-153161;UoRR;"
	"CVE-2026-153329;IV;"
	"CVE-2026-153159;UAF;"
	"CVE-2026-153165;UAF;"
	"CVE-2026-153110;UAF;"
	"CVE-2026-153212;URES;"
	"CVE-2026-153186;RC;"
	"CVE-2026-153114;IO;"
	"CVE-2026-153131;RC;"
	"CVE-2026-153290;URES;"
	"CVE-2026-153258;;"
	"CVE-2026-153154;UAF;"
	"CVE-2026-153245;UAF;"
	"CVE-2026-153111;RC;"
	"CVE-2026-153248;UAF;"
	"CVE-2026-153149;IV;"
	"CVE-2026-153184;IAPC;"
	"CVE-2026-153156;IV;"
	"CVE-2026-153181;UAF;"
	"CVE-2026-153319;IAPC;"
	"CVE-2026-153125;UAF;"
	"CVE-2026-153302;IAPC;"
	"CVE-2026-153141;UAF;"
	"CVE-2026-153135;;"
	"CVE-2026-153236;UAF;"
	"CVE-2026-153192;TC;"
	"CVE-2026-153195;RC;"
	"CVE-2026-153108;RC;"
	"CVE-2026-153155;IAPC;"
	"CVE-2026-153106;PE, CD;"
	"CVE-2026-153229;UAF;"
	"CVE-2026-153276;URES;"
	"CVE-2026-153331;OOBW;"
	"CVE-2026-153304;IV;"
	"CVE-2026-153171;OOBW;"
	"CVE-2026-153244;BO;"
	"CVE-2026-153217;UAF;"
	"CVE-2026-153238;UAF;"
	"CVE-2026-153272;IAPC;"
	"CVE-2026-153249;TC;"
	"CVE-2026-153257;ICU;"
	"CVE-2026-153282;UAF;"
	"CVE-2026-153288;IV;"
	"CVE-2026-153292;UAF;"
	"CVE-2026-153239;BO;"
	"CVE-2026-153214;IAPC;"
	"CVE-2026-153219;UAF;"
	"CVE-2026-153220;UAF;"
	"CVE-2026-153222;TC;"
	"CVE-2026-153223;IAPC;"
	"CVE-2026-153301;TC;"
	"CVE-2026-153306;UAF;"
	"CVE-2026-153266;TC;"
	"CVE-2026-153176;UAF;"
	"CVE-2026-153118;RC;"
	"CVE-2026-153122;UAF;"
	"CVE-2026-153113;UAF;"
	"CVE-2026-153325;UAF;"
	"CVE-2026-153326;UAF;"
	"CVE-2026-153328;UAF;"
	"CVE-2026-153137;UAF;"
	"CVE-2026-153203;UAF;"
	"CVE-2026-153204;UAF;"
	"CVE-2026-153213;;"
	"CVE-2026-153191;UAF;"
	"CVE-2026-153194;UAF;"
	"CVE-2026-153262;IAPC;"
	"CVE-2026-153264;RC;"
	"CVE-2026-153267;UoRR;"
	"CVE-2026-153251;UAF;"
	"CVE-2026-153255;UAF;"
	"CVE-2026-153121;IV;"
	"CVE-2026-153228;UAF;"
	"CVE-2026-153098;UAF;"
	"CVE-2026-153103;UAF;"
	"CVE-2026-153104;UAF;"
	"CVE-2026-153105;UAF;"
	"CVE-2026-153116;UAF;"
	"CVE-2026-153123;UAF;"
	"CVE-2026-153279;UAF;"
	"CVE-2026-153286;UAF;"
	"CVE-2026-153291;UAF;"
	"CVE-2026-153309;WPP2BWBUI, UI;"
	"CVE-2026-153310;IAPC;"
	"CVE-2026-153312;INFOLEAK, ID;"
	"CVE-2026-153313;IAPC;"
	"CVE-2026-153233;UAF;"
	"CVE-2026-153240;ICU;"
	"CVE-2026-153112;UAF;"
	"CVE-2026-153183;UAF;"
	"CVE-2026-153278;UAF;"
	"CVE-2026-153283;UAF;"
	"CVE-2026-153221;UAF;"
	"CVE-2026-153162;UAF;"
	"CVE-2026-153256;UAF;"
	"CVE-2026-153230;UAF;"
	"CVE-2026-153138;UAF;"
	"CVE-2026-153126;UAF;"
	"CVE-2026-153128;UAF;"
	"CVE-2026-153216;UAF;"
	"CVE-2026-153318;UAF;"
	"CVE-2026-153202;UAF;"
	"CVE-2026-153133;IO;"
	"CVE-2026-153234;OOBR;"
	"CVE-2026-153193;UAF;"
	"CVE-2026-153197;UAF;"
	"CVE-2026-153199;UAF;"
	"CVE-2026-153200;UAF;"
	"CVE-2026-153185;UAF;"
	"CVE-2026-153187;UAF;"
	"CVE-2026-153225;UAF;"
	"CVE-2026-153180;OOBR;"
	"CVE-2026-153316;UAF;"
	"CVE-2026-153321;UAF;"
	"CVE-2026-153322;UAF;"
	"CVE-2026-153323;UAF;"
	"CVE-2026-153243;UAF;"
	"CVE-2026-153247;UAF;"
	"CVE-2026-153174;UAF;"
	"CVE-2026-153177;UAF;"
	"CVE-2026-153179;UAF;"
	"CVE-2026-153157;UAF;"
	"CVE-2026-153296;UAF;"
	"CVE-2026-153300;UAF;"
	"CVE-2026-153303;UAF;"
	"CVE-2026-153208;UAF;"
	"CVE-2026-153242;UAF;"
	"CVE-2026-153107;UAF;"
	"CVE-2026-153142;BO;"
	"CVE-2026-153297;BO;"
	"CVE-2026-153158;OOBW;"
	"CVE-2026-153232;BO;"
	"CVE-2026-153294;MC;"
	"CVE-2026-153097;UAF;"
	"CVE-2026-153101;UAF;"
	"CVE-2026-153151;UAF;"
	"CVE-2026-153175;UAF;"
	"CVE-2026-153178;UAF;"
	"CVE-2026-153146;OOBW;"
	"CVE-2026-153164;UAF;"
	"CVE-2026-153167;UAF;"
	"CVE-2026-153169;UAF;"
	"CVE-2026-153273;UAF;"
	"CVE-2026-153211;UAF;"
	"CVE-2026-153215;UAF;"
	"CVE-2026-153188;UAF;"
	"CVE-2026-153189;UAF;"
	"CVE-2026-153190;UAF;"
	"CVE-2026-153144;UAF;"
	"CVE-2026-153099;UAF;"
	"CVE-2026-153235;UAF;"
	"CVE-2026-153152;UAF;"
	"CVE-2026-153168;UAF;"
	"CVE-2026-153274;UAF;"
	"CVE-2026-153289;OOBW;"
	"CVE-2026-153147;TC;"
	"CVE-2026-153096;TC;"
	"CVE-2026-153129;TC;"
	"CVE-2026-153265;BO;"
	"CVE-2026-153198;UAF;"
	"CVE-2026-153314;UAF;"
	"CVE-2026-153320;UAF;"
	"CVE-2026-153327;RC;"
	"CVE-2026-153275;UAF;"
	"CVE-2026-153132;UAF;"
	"CVE-2026-153252;UAF;"
	"CVE-2026-153139;UAF;"
	"CVE-2026-153145;RC;"
	"CVE-2026-153148;UAF;"
	"CVE-2026-153120;UAF;"
	"CVE-2026-153253;RC;"
	"CVE-2026-153246;PE;"
	"CVE-2026-153271;UAF;"
	"CVE-2026-153254;IV;"
	"CVE-2026-153224;RC;"
	"CVE-2026-153293;ICU;"
	"CVE-2026-153160;URES;"
	"CVE-2026-153261;RC;"
	"CVE-2026-153237;RC;"
	"CVE-2026-153163;RC;"
	"CVE-2026-153295;TC;"
	"CVE-2026-153330;WPP2BWBUI, UI;"
	"CVE-2026-153206;IAPC;"
	"CVE-2026-153263;;"
	"CVE-2026-153140;UAF;"
	"CVE-2026-153218;;"
	"CVE-2026-153166;OOBR;"
	"CVE-2026-153153;UAF;"

	# 159.0.8154.58
	"CVE-2026-147933;BO;"
	"CVE-2026-148045;BO;"
	"CVE-2026-147989;UVAR;"
	"CVE-2026-147913;UAF;"
	"CVE-2026-147937;UAF;"
	"CVE-2026-147970;BO;"
	"CVE-2026-147976;URES;"
	"CVE-2026-148031;BO;"
	"CVE-2026-147961;IAPC;"
	"CVE-2026-147941;OOBW;"
	"CVE-2026-148039;BO;"
	"CVE-2026-147973;PE;"
	"CVE-2026-147994;IAPC;"
	"CVE-2026-148103;IAPC;"
	"CVE-2026-148023;BO;"
	"CVE-2026-148017;UAF;"
	"CVE-2026-147866;IAPC;"
	"CVE-2026-147915;URES;"
	"CVE-2026-147894;URES;"
	"CVE-2026-148112;URES;"
	"CVE-2026-147864;URES;"
	"CVE-2026-147857;UAF;"
	"CVE-2026-148096;URES;"
	"CVE-2026-148114;UAF;"
	"CVE-2026-148036;UAF;"
	"CVE-2026-148106;BO;"
	"CVE-2026-147884;OOBR;"
	"CVE-2026-148048;UAF;"
	"CVE-2026-147945;;"
	"CVE-2026-148066;BO;"
	"CVE-2026-148077;OOBW;"
	"CVE-2026-148116;URES;"
	"CVE-2026-148120;URES;"
	"CVE-2026-147874;URES;"
	"CVE-2026-147881;BO;"
	"CVE-2026-147922;UVAR;"
	"CVE-2026-148012;UAF;"
	"CVE-2026-147930;IAPC;"
	"CVE-2026-148062;IAPC;"
	"CVE-2026-147947;IV;"
	"CVE-2026-148007;URES;"
	"CVE-2026-147969;IAPC;"
	"CVE-2026-147910;OOBW;"
	"CVE-2026-147871;IAPC;"
	"CVE-2026-148009;IAPC;"
	"CVE-2026-148033;TC;"
	"CVE-2026-147926;RC;"
	"CVE-2026-147895;UAF;"
	"CVE-2026-147882;URES;"
	"CVE-2026-147907;URES;"
	"CVE-2026-147987;MC;"
	"CVE-2026-148037;UAF;"
	"CVE-2026-148121;UAF;"
	"CVE-2026-148038;OOBR;"
	"CVE-2026-148091;UAF;"
	"CVE-2026-148030;IAPC;"
	"CVE-2026-148081;IAPC;"
	"CVE-2026-147955;OOBW;"
	"CVE-2026-148024;;"
	"CVE-2026-147965;OOBW;"
	"CVE-2026-147856;URES;"
	"CVE-2026-148108;URES;"
	"CVE-2026-147916;OOBR;"
	"CVE-2026-147852;IV;"
	"CVE-2026-147905;UAF;"
	"CVE-2026-147863;;"
	"CVE-2026-148093;OOBW;"
	"CVE-2026-147996;OOBW;"
	"CVE-2026-147873;URES;"
	"CVE-2026-147998;UAF;"
	"CVE-2026-147993;IAPC;"
	"CVE-2026-148117;UAF;"
	"CVE-2026-147878;URES;"
	"CVE-2026-147980;IAPC;"
	"CVE-2026-148052;UAF;"
	"CVE-2026-148083;UAF;"
	"CVE-2026-148097;RC;"
	"CVE-2026-147862;UAF;"
	"CVE-2026-147885;IAPC;"
	"CVE-2026-148071;IAPC;"
	"CVE-2026-148016;URES;"
	"CVE-2026-148085;UAF;"
	"CVE-2026-147960;UAF;"
	"CVE-2026-147927;BO, CRSH, DoS;"
	"CVE-2026-148032;INFOLEAK, ID;"
	"CVE-2026-148105;UAF;"
	"CVE-2026-147911;UAF;"
	"CVE-2026-148080;UAF;"
	"CVE-2026-148109;II;"
	"CVE-2026-148078;OOBR;"
	"CVE-2026-148107;UAF;"
	"CVE-2026-148051;UAF;"
	"CVE-2026-147890;UAF;"
	"CVE-2026-147938;MC;"
	"CVE-2026-147903;UoRR;"
	"CVE-2026-148088;;"
	"CVE-2026-148115;BO;"
	"CVE-2026-147952;IV;"
	"CVE-2026-148089;UAF;"
	"CVE-2026-147982;UAF;"
	"CVE-2026-147966;UAF;"
	"CVE-2026-148124;UAF;"
	"CVE-2026-148125;RC;"
	"CVE-2026-147984;OOBR;"
	"CVE-2026-147931;BO;"
	"CVE-2026-148026;IAPC;"
	"CVE-2026-147855;UAF;"
	"CVE-2026-147972;TC;"
	"CVE-2026-147975;TC;"
	"CVE-2026-147967;UAF;"
	"CVE-2026-147940;IAPC;"
	"CVE-2026-148102;IV;"
	"CVE-2026-147954;UAF;"
	"CVE-2026-148056;PE, CD;"
	"CVE-2026-147962;UAF;"
	"CVE-2026-148076;OOBR;"
	"CVE-2026-148044;UAF;"
	"CVE-2026-147956;UAF;"
	"CVE-2026-148061;;"
	"CVE-2026-148040;IV;"
	"CVE-2026-147897;UAF;"
	"CVE-2026-147876;INFOLEAK, ID;"
	"CVE-2026-147880;UAF;"
	"CVE-2026-147858;;"
	"CVE-2026-148011;IAPC;"
	"CVE-2026-147896;UAF;"
	"CVE-2026-148065;UAF;"
	"CVE-2026-148086;UAF;"
	"CVE-2026-147854;IV;"
	"CVE-2026-147928;INFOLEAK, ID;"
	"CVE-2026-148075;IAPC;"
	"CVE-2026-148041;IAPC;"
	"CVE-2026-147898;IAPC;"
	"CVE-2026-147919;IV;"
	"CVE-2026-147892;INFOLEAK, ID;"
	"CVE-2026-147860;IAPC;"
	"CVE-2026-147959;;"
	"CVE-2026-148053;ICU;"
	"CVE-2026-147988;;"
	"CVE-2026-148003;IV;"
	"CVE-2026-148073;IAPC;"
	"CVE-2026-147943;;"
	"CVE-2026-147932;IAPC;"
	"CVE-2026-148057;INFOLEAK, ID;"
	"CVE-2026-147942;PE;"
	"CVE-2026-147950;UAF;"
	"CVE-2026-147891;UAF;"
	"CVE-2026-147951;IV;"
	"CVE-2026-148020;IAPC;"
	"CVE-2026-147875;UAF;"
	"CVE-2026-147853;IAPC;"
	"CVE-2026-148094;IAPC;"
	"CVE-2026-147953;IAPC;"
	"CVE-2026-148101;PE, CD;"
	"CVE-2026-148095;;"
	"CVE-2026-147906;IAPC;"
	"CVE-2026-148000;;"
	"CVE-2026-148004;IAPC;"
	"CVE-2026-147936;URES;"
	"CVE-2026-148008;INFOLEAK, ID;"
	"CVE-2026-148098;PE;"
	"CVE-2026-147964;UAF;"
	"CVE-2026-147986;INFOLEAK, ID;"
	"CVE-2026-147939;UAF;"
	"CVE-2026-148068;UAF;"
	"CVE-2026-147900;IAPC;"
	"CVE-2026-147992;URES;"
	"CVE-2026-147879;BO;"
	"CVE-2026-147918;WPP2BWBUI, UI;"
	"CVE-2026-148028;;"
	"CVE-2026-147904;INFOLEAK, ID;"
	"CVE-2026-148122;IAPC;"
	"CVE-2026-148084;IO;"
	"CVE-2026-148013;IAPC;"
	"CVE-2026-148099;INFOLEAK, ID;"
	"CVE-2026-148074;;"
	"CVE-2026-148029;UAF;"
	"CVE-2026-147999;URES;"
	"CVE-2026-148002;UAF;"
	"CVE-2026-148042;IAPC;"
	"CVE-2026-148035;WPP2BWBUI, UI;"
	"CVE-2026-147963;UAF;"
	"CVE-2026-147865;;"
	"CVE-2026-148069;IV;"
	"CVE-2026-148005;UAF;"
	"CVE-2026-147991;IV;"
	"CVE-2026-147971;URES;"
	"CVE-2026-147883;;"
	"CVE-2026-148059;TC;"
	"CVE-2026-147924;INFOLEAK, ID;"
	"CVE-2026-148050;IAPC;"
	"CVE-2026-147886;IAPC;"
	"CVE-2026-147995;UAF;"
	"CVE-2026-147983;INFOLEAK, ID;"
	"CVE-2026-148010;WPP2BWBUI, UI;"
	"CVE-2026-147899;IAPC;"
	"CVE-2026-147870;UAF;"
	"CVE-2026-147920;UAF;"
	"CVE-2026-147877;UAF;"
	"CVE-2026-148110;IV;"
	"CVE-2026-147921;UAF;"
	"CVE-2026-147979;IV;"
	"CVE-2026-148100;BO, CRSH, DoS;"
	"CVE-2026-147997;IV;"
	"CVE-2026-148049;UAF;"
	"CVE-2026-147909;UAF;"
	"CVE-2026-147929;;"
	"CVE-2026-148022;IV;"
	"CVE-2026-147944;IAPC;"
	"CVE-2026-147917;PE, CD;"
	"CVE-2026-148092;IAPC;"
	"CVE-2026-148072;IAPC;"
	"CVE-2026-147861;IAPC;"
	"CVE-2026-147935;RC;"
	"CVE-2026-148064;PE;"
	"CVE-2026-147934;INFOLEAK, ID;"
	"CVE-2026-148060;TC;"
	"CVE-2026-147977;IAPC;"
	"CVE-2026-147887;;"
	"CVE-2026-148006;OOBR;"
	"CVE-2026-147990;IAPC;"
	"CVE-2026-148025;PE, CD;"
	"CVE-2026-148123;IV;"
	"CVE-2026-147867;IAPC;"
	"CVE-2026-147901;PE;"
	"CVE-2026-147889;IAPC;"
	"CVE-2026-147968;IAPC;"
	"CVE-2026-148015;RC;"
	"CVE-2026-148119;IAPC;"
	"CVE-2026-147893;IAPC;"
	"CVE-2026-148046;PE, CD;"
	"CVE-2026-147946;WPP2BWBUI, UI;"
	"CVE-2026-147872;IAPC;"
	"CVE-2026-148043;II;"
	"CVE-2026-147948;;"
	"CVE-2026-148070;IAPC;"
	"CVE-2026-147978;RC;"
	"CVE-2026-147923;IAPC;"
	"CVE-2026-147958;IAPC;"
	"CVE-2026-148118;WPP2BWBUI, UI;"
	"CVE-2026-148034;UAF;"
	"CVE-2026-147957;IAPC;"
	"CVE-2026-147949;IAPC;"
	"CVE-2026-148001;IV;"
	"CVE-2026-147868;UAF;"
	"CVE-2026-148021;IAPC;"
	"CVE-2026-148054;UAF;"
	"CVE-2026-148087;IAPC;"
	"CVE-2026-148104;IAPC;"
	"CVE-2026-148063;;"
	"CVE-2026-147869;IAPC;"
	"CVE-2026-148014;IAPC;"
	"CVE-2026-147974;WPP2BWBUI, UI;"
	"CVE-2026-148047;UAF;"
	"CVE-2026-148067;OOBR;"
	"CVE-2026-147908;INFOLEAK, ID;"
	"CVE-2026-147902;RC;"
	"CVE-2026-147985;OOBR;"
	"CVE-2026-148079;UAF;"
	"CVE-2026-147888;RC;"
	"CVE-2026-148019;IAPC;"
	"CVE-2026-148090;IAPC;"
	"CVE-2026-147981;IAPC;"
	"CVE-2026-148111;WPP2BWBUI, UI;"
	"CVE-2026-148058;UAF;"
	"CVE-2026-148027;BO;"
	"CVE-2026-147859;IAPC;"
	"CVE-2026-148082;WPP2BWBUI, UI;"
	"CVE-2026-147925;RC;"
	"CVE-2026-148055;;"
	"CVE-2026-147914;PE;"
	"CVE-2026-147912;OOBR;"
	"CVE-2026-148018;PE;"
)

PATENT_STATUS=(
	"patent_status_nonfree"
	"patent_status_sponsored_ncp_nb"
)

inherit libstdcxx-compat
GCC_COMPAT=(
	"${LIBSTDCXX_COMPAT_STDCXX23[@]}" # 15-16
)
LIBSTDCXX_USEDEP_LTS="gcc_slot_skip(+)"

# See use_cxx23 in build/config/compiler/compiler.gni and build/config/compiler/BUILD.gn
inherit libcxx-compat
LLVM_COMPAT=(
	#"${LIBCXX_COMPAT_STDCXX23[@]/llvm_slot_}" # 21-22
	# The latest slot *must* be used because any of the LTS will fail on of
	# the ~15 sanitizers tests.  The code generated from the failed ones may
	# result in miscompilation vulnerability that leads to sandbox escape.
	# Also, only the one that passes all the fuzz tests is allowed, this
	# means that the compiler must be pinned to the exact commit that meets
	# all security requirements (A+ grade commit snapshot).
	24 # system-clang, vendored-slot, official
)
LIBCXX_USEDEP_LTS="llvm_slot_skip(+)"
LIBCXX_SLOT_MIN="21"
LLVM_SYSTEM_SLOT="24"
LLVM_VENDORED_SLOT="24" # Cr official slot
# For simplicity, the PGO profdata compatibility assumes the same as
# LLVM_VENDORED_SLOT to LLVM_VENDORED_SLOT + 1.

PGO_LLVM_SUPPORTED_VERSIONS=(
	"$(( ${LLVM_VENDORED_SLOT} + 1 )).0.0.9999"
	"$(( ${LLVM_VENDORED_SLOT} + 1 )).0.0"
	"${LLVM_VENDORED_SLOT}.0.0.9999"
	"${LLVM_VENDORED_SLOT}.0.0"
)

#
# See https://libcxx.llvm.org/Hardening.html
#
# The above are specific examples of iterators, bounds checks, and
# locations where undefined behavior or out-of-bounds read/write/access
# may occur with -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_EXTENSIVE.
#
# Use `grep -E -r -e "(<algorithm>|<array>|<bit>|<deque>|<expected>|<forward_list>|<list>|<mdspan>|<memory>|<numeric>|<optional>|<span>|<string>\
#|<string_view>|<unordered_map>|<unordered_set>|<unordered_multimap>|<unordered_multiset>|<variant>|<valarray>|<vector>|<wstring>|\
#)" third_party/libyuv`
# example to find if the C++ package needs to be in secure-cxx.
#
# If it contains the above then the system-* USE flag should be added as
# disabled to the secure-cxx section if it is an unbundled lib (but not for
# built-in units used as wrappers) to take advantage of the mitigation.
#
# Keep the list below in sync with secure-cxx section if they benefit
# in the secure-cxx section in REQUIRED_USE.
# Mitigates ACE, ID, MC, OOBR, OOBW, OOBA, RCE, SBE.
#
# HAS_CXX was formerly HAS_GLIBCXX.
# The GLIBCXX symbol indicates the so file is C++, but if missing it can still be C++.
# It is more sensitive to ABI breakage.
#
HAS_CXX=(
	# Package				# Security-critical criticality		CFLAGS_HARDENED_USE_CASES		# Notes
	"-system-abseil-cpp"			# S1					untrusted-data				# 92.5% C++, contains #include <vector>
	"-system-crc32c"			# S2					sensitive-data				# 74.1% C++, contains #include <string> and uses std::string
	"-system-double-conversion"		# S2					sensitive-data				# 100% C++, does not require hardened C++
	"-system-flatbuffers"			# S1					untrusted-data				# 38.8% C++, contains #include <vector>
	"-system-harfbuzz"			# S0					security-critical			# 73.2% C++, C++ is only used for command line tools and tests but not lib
																# While there is no benefit for hardened libc++ for HarfBuzz,
																# we want to use the mitigated ICU dependency to follow the secure by default policy.
																# The vendored HarfBuzz resolves to mitigated vendored ICU.
																# The system HarfBuzz resolves to unmitgated system ICU.
	"-system-highway"			# S2					sensitive-data				# 97.4% C++, contains #include <vector>
	"-system-icu"				# S1					untrusted-data				# 43.9% C++, contains #include <string_view>
	"-system-jsoncpp"			# S1					untrusted-data				# 81.1% C++, contains #include <vector>
	"-system-libyuv"			# S1					untrusted-data				# 97.5% C++, does not require hardened C++
	"-system-minigbm"			# S0/S1					security-critical, untrusted-data	# 25.6% C++, contains #include <array> but only for cros builds
	"-system-openh264"			# S0					security-critical			# 60.4% C++, secure-cxx patterns above are not yet found in in lib portion
																# TODO dedupe/simplify *DEPENDs
	"-system-protobuf"			# S0/S1					security-critical, untrusted-data	# 37.1% C++, contains #include <vector>
	"-system-re2"				# S1					untrusted-data				# 90.7% C++, contains #include <vector>
	"-system-simdutf"			# S2					sensitive-data				# 70.3% C++, contains #include <vector>
	"-system-snappy"			# S2					sensitive-data				# 88.4% C++, contains #include <vector>
	"-system-woff2"				# S0					security-critical			# 93.6% C++, contains #include <vector>
	"-system-spirv-headers"			# S3					sensitive-data				# 28.4% C++, contains #include <vector>, header only package
	"-system-spirv-tools"			# S1					untrusted-data				# 94.5% C++, contains #include <vector>
	"-system-vulkan-memory-allocator"	# S1/S2					untrusted-data, sensitive-data		# 38.8% C++, header only package, does not require hardened C++
)

# Does not have GLIBCXX symbol indicating C lang
# Less sensitive to ABI breakage
HAS_NO_CXX=(
	# Package				# Security-critical criticality		CFLAGS_HARDENED_USE_CASES		# Notes
	"-system-brotli"			# S0					security-critical			# 0% C++
	"-system-dav1d"				# S0					security-critical			# 0% C++
	"-system-ffmpeg"			# S0					security-critical			# 0.3% C++, TODO dedupe/simplify *DEPENDs
	"-system-flac"				# S0					security-critical			# 13% C++, does not require hardened C++
	"-system-fontconfig"			# S1					untrusted-data				# 1.5% C++, does not require hardened C++
	"-system-freetype"			# S0					security-critical			# 0% C++
	"-system-lcms"				# S0/S1					security-critical, untrusted-data	# 3.3% C++, does not require hardened C++
	"-system-libaom"			# S0					security-critical			# 10% C++, C++ is only used for testing, fuzzing, tools
	"-system-libjpeg-turbo"			# S0					security-critical			# 0% C++
	"-system-libopenjpeg"			# S0					security-critical			# 9.3% C++, does not require hardened C++
	"-system-libpng"			# S0					security-critical			# 0% C++
	"-system-libtiff"			# S0					security-critical			# 43.8% C++, does not require hardened C++
	"-system-libusb"			# S0					security-critical			# 4.3% C++, does not require hardened C++
	"-system-libvpx"			# S0					security-critical			# 12.3% C++, C++ is only used for tests and fuzzer only
	"-system-libwebp"			# S0					security-critical			# 18.5% C++, C++ is only used for fuzzer and tests only
	"-system-libxml"			# S1					untrusted-data				# 3.9% C++, contains #include <vector>, but the AI said it is not required because the C++ is a wrapper
	"-system-libxnvctrl"			# S3/S4					sensitive-data
	"-system-libxslt"			# S1					untrusted-data				# 0% C++
	"-system-opus"				# S0					security-critical			# 0% C++, TODO dedupe/simplify *DEPENDs
	"-system-sqlite"			# S0/S1					security-critical, untrusted-data	# 0% C++
	"-system-zlib"				# S0					security-critical			# 2% C++, C++ is only used in contrib but not used in lib
	"-system-zstd"				# S0					security-critical			# 11.6% C++, C++ is only used in contrib but contrib is not used
)

SYSTEM_IUSE=(
	# S0 - Critical, Full RCE
	# S1 - Medium, Sandboxed RCE
	# S2 - Medium, ID or DoS
	# S3 - Low, ID or DoS
	# S4 - Performance critical (outside threat model)

	# Deps for unbundle
	# Package				# Security-critical criticality		CFLAGS_HARDENED_USE_CASES	# Notes
	"-system-abseil-cpp"			# S1					untrusted-data			# Missing package
	"-system-brotli"			# S0					security-critical
	"-system-crc32c"			# S2					sensitive-data
	"-system-dav1d"				# S0					security-critical
	"-system-double-conversion"		# S2					sensitive-data
	"-system-flatbuffers"			# S1					untrusted-data
	"-system-ffmpeg"			# S0					security-critical		# TODO dedupe/simplify *DEPENDs
	"-system-flac"				# S0					security-critical
	"-system-fontconfig"			# S1					untrusted-data
	"-system-freetype"			# S0					security-critical
	"-system-harfbuzz"			# S0					security-critical
	"-system-highway"			# S2					sensitive-data
	"-system-icu"				# S1					untrusted-data
	"-system-jsoncpp"			# S1					untrusted-data
	"-system-libaom"			# S0					security-critical
	"-system-libdrm"			# S0					security-critical
	"-system-libjpeg-turbo"			# S0					security-critical
	"-system-libpng"			# S0					security-critical
	"-system-libusb"			# S0					security-critical
	"-system-libvpx"			# S0					security-critical
	"-system-libwebp"			# S0					security-critical
	"-system-libxml"			# S1					untrusted-data
	"-system-libxnvctrl"			# S3/S4					sensitive-data
	"-system-libxslt"			# S1					untrusted-data
	"-system-libyuv"			# S1					untrusted-data
	"-system-openh264"			# S0					security-critical		# TODO dedupe/simplify *DEPENDs
	"-system-opus"				# S0					security-critical		# TODO dedupe/simplify *DEPENDs
	"-system-re2"				# S1					untrusted-data
	"-system-simdutf"			# S2					sensitive-data
	"-system-snappy"			# S2					sensitive-data
	"-system-spirv-headers"			# S3					sensitive-data
	"-system-spirv-tools"			# S1					untrusted-data
	"-system-vulkan-memory-allocator"	# S1/S2					untrusted-data, sensitive-data
	"-system-woff2"				# S0					security-critical
	"-system-zlib"				# S0					security-critical
	"-system-zstd"				# S0					security-critical

	# pdfium deps
	"-system-libtiff"			# S0					security-critical
	"-system-libopenjpeg"			# S0					security-critical
	"-system-lcms"				# S0/S1					security-critical, untrusted-data

	# For distro desktop version
	"-system-minigbm"			# S0/S1					security-critical, untrusted-data

	# perfetto deps
	"-system-sqlite"			# S0/S1					security-critical, untrusted-data
	"-system-protobuf"			# S0/S1					security-critical, untrusted-data

	# compilers
	"-system-clang"				# S0/S1					security-critical
	"-system-esbuild"			#					security-critical
	"-system-go"				#					security-critical
	"-system-node"				#					security-critical
	"-system-rust"				# S0/S1					security-critical
	"-system-typescript"			#					security-critical
)

# C++ needs LLVM 23.
# Rust needs LLVM 22, but LLVM 23 is not allowed in rust.eclass
# We avoid inheriting llvm and rust because the custom rust eclass mod breaks with LLVM 23 present in LLVM_COMPAT.
inherit abseil-cpp cflags-depends cflags-hardened check-compiler-switch
inherit check-linker check-reqs chkl chromium-2 dhms dep-prepare desktop edo
inherit flag-o-matic flag-o-matic-om git-r3 lcnr libcxx-slot libstdcxx-slot
inherit linux-info multilib-minimal multiprocessing ninja-utils node pax-utils
inherit python-single-r1 re2 readme.gentoo-r1 rustflags-hardened sandbox-changes
inherit systemd toolchain-funcs vf web-kernel-config xdg-utils

is_cromite_compatible() {
	local c4_min=$(ver_cut "4" "${PV}")
	local c4_max=$(ver_cut "4" "${PV}")
	local tolerance=40
	c4_min=$(( ${c4_min} - ${tolerance} ))
	c4_max=$(( ${c4_max} + ${tolerance} ))

	if ver_test "${CROMITE_VER%%.*}" "-eq" "${PV%%.*}" && ver_test "${PV%.*}.${c4_min}" -le "${CROMITE_VER}" && ver_test "${CROMITE_VER}" -le "${PV%.*}.${c4_max}" ; then
		return 0
	else
		return 1
	fi
}

is_ungoogle_chromium_compatible() {
	local c4_min=$(ver_cut "4" "${PV}")
	local c4_max=$(ver_cut "4" "${PV}")
	local tolerance=30
	c4_min=$(( ${c4_min} - ${tolerance} ))
	c4_max=$(( ${c4_max} + ${tolerance} ))

	if ver_test "${UNGOOGLED_CHROMIUM_VER%%.*}" "-eq" "${PV%%.*}" && ver_test "${PV%.*}.${c4_min}" -le "${UNGOOGLED_CHROMIUM_VER%-*}" && ver_test "${UNGOOGLED_CHROMIUM_VER%-*}" -le "${PV%.*}.${c4_max}" ; then
		return 0
	else
		return 1
	fi
}

if [[ "${MAINTENANCE_MODE}" == "1" ]] ; then
	:
else
	# amd64 - tested in older releases
	# loong - untested, but available
	# ppc64 - untested, but available
	KEYWORDS="~amd64"
fi

S_CROMITE="${WORKDIR}/cromite-${CROMITE_VER}-${CROMITE_ID}"
S_UNGOOGLED_CHROMIUM="${WORKDIR}/ungoogled-chromium-${UNGOOGLED_CHROMIUM_VER}"

# For build files fixes
if [[ "${ARCH_PATCHSET}" == "1" ]] ; then
	ARCH_PATCHSET_URI="
https://gitlab.archlinux.org/archlinux/packaging/packages/chromium/-/archive/${ARCH_PATCHSET_VER}-${ARCH_PATCHSET_REV}/chromium-${ARCH_PATCHSET_VER}-${ARCH_PATCHSET_REV}.tar.gz?ref_type=tags
	-> chromium-arch-patchset-${ARCH_PATCHSET_VER}-${ARCH_PATCHSET_REV}.tar.gz
	"
else
	ARCH_PATCHSET_URI="
	"
fi

# For source code level fixes, musl fixes
if [[ "${COPIUM_PATCHSET}" == "1" ]] ; then
	COPIUM_PATCHSET_URI="
https://codeberg.org/selfisekai/copium/archive/${COPIUM_VER}.tar.gz
	-> copium-${COPIUM_VER}.tar.gz
	"
else
	COPIUM_PATCHSET_URI="
	"
fi

# For LoongArch, ppc64le, LLVM 19, LLVM 22, Rust 1.85, system deps support
if [[ "${DEBIAN_PATCHSET}" == "1" ]] ; then
	DEBIAN_PATCHSET_URI="
https://salsa.debian.org/chromium-team/chromium/-/archive/debian/${DEBIAN_PATCHSET_VER}-${DEBIAN_PATCHSET_REV}${DEBIAN_PATCHSET_TAG}/chromium-debian-${DEBIAN_PATCHSET_VER}-${DEBIAN_PATCHSET_REV}${DEBIAN_PATCHSET_TAG}.tar.gz?ref_type=tags
	-> chromium-debian-patchset-${DEBIAN_PATCHSET_VER}-${DEBIAN_PATCHSET_REV}${DEBIAN_PATCHSET_TAG}.tar.gz
	"
else
	DEBIAN_PATCHSET_URI="
	"
fi


if [[ "${OPENPOWER_PATCHSET}" == "1" ]] ; then
	OPENPOWER_PATCHSET_URI="
https://gitlab.raptorengineering.com/raptor-engineering-public/chromium/openpower-patches/-/archive/${OPENPOWER_PATCHES_COMMIT}/openpower-patches-${OPENPOWER_PATCHES_COMMIT}.tar.gz
	-> chromium-openpower-patches-${OPENPOWER_PATCHES_COMMIT:0:7}.tar.gz
	"
else
	OPENPOWER_PATCHSET_URI="
	"
fi

if [[ "${EXTERNAL_V8}" == "1" ]] ; then
	V8_URI="
https://github.com/v8/v8/archive/refs/tags/${V8_VER}.tar.gz
	-> v8-${V8_VER}.tar.gz
	"
else
	V8_URI="
	"
fi

SRC_URI+="
	${ARCH_PATCHSET_URI}
	${COPIUM_PATCHSET_URI}
	${DEBIAN_PATCHSET_URI}
	${OPENPOWER_PATCHSET_URI}
	${V8_URI}
	test? (
https://chromium-fonts.storage.googleapis.com/${TEST_FONT}
        -> chromium-testfonts-${TEST_FONT:0:10}.tar.gz
	)
https://github.com/simdutf/simdutf/releases/download/v${SIMDUTF_PV}/singleheader.zip
	-> simdutf-singleheader-${SIMDUTF_PV}.zip
"

LICENSE=""

if is_cromite_compatible ; then
	IUSE+="
		cromite
	"
	SRC_URI+="
		cromite? (
https://github.com/uazo/cromite/archive/refs/tags/v${CROMITE_VER}-${CROMITE_ID}.tar.gz
	-> cromite-${CROMITE_VER}-${CROMITE_ID}.tar.gz
		)
	"
fi

if is_ungoogle_chromium_compatible ; then
	IUSE+="
		ungoogled-chromium
	"
	SRC_URI+="
		ungoogled-chromium? (
https://github.com/ungoogled-software/ungoogled-chromium/archive/refs/tags/${UNGOOGLED_CHROMIUM_VER}.tar.gz
	-> ungoogled-chromium-${UNGOOGLED_CHROMIUM_VER}.tar.gz
		)
	"
fi

if is_cromite_compatible && is_ungoogle_chromium_compatible ; then
	LICENSE+="
		!cromite? (
			!ungoogled-chromium? (
				chromium-${PV%.*}.x.html
			)
		)
		cromite? (
			chromium-${PV%.*}.x-with-cromite.html
		)
		ungoogled-chromium? (
			chromium-${PV%.*}.x-with-ungoogled-chromium.html
		)
	"
elif is_cromite_compatible ; then
	LICENSE+="
		!cromite? (
			chromium-${PV%.*}.x.html
		)
		cromite? (
			chromium-${PV%.*}.x-with-cromite.html
		)
	"
elif is_ungoogle_chromium_compatible ; then
	LICENSE+="
		!ungoogled-chromium? (
			chromium-${PV%.*}.x.html
		)
		ungoogled-chromium? (
			chromium-${PV%.*}.x-with-ungoogled-chromium.html
		)
	"
fi

DESCRIPTION="The open-source version of the Chrome web browser"
HOMEPAGE="https://www.chromium.org/"
# emerge does not understand ^^ in the LICENSE variable and have been replaced
# with ||.  You should choose at most one at some instances.
LICENSE+="
"
if is_cromite_compatible ; then
	LICENSE+="
		cromite? (
			GPL-3
			GPL-2+
		)
	"
fi
if is_ungoogle_chromium_compatible ; then
	LICENSE+="
		ungoogled-chromium? (
			BSD
		)
	"
fi
# Since M142 tests have been segfaulting on Gentoo systems; disabling for now.
RESTRICT="
	mirror
	!bindist? (
		bindist
	)
	!test? (
		test
	)
	arm64? (
		test
	)
" # Tests require CFI, which requires LTO, which is broken on arm64 with LLVM 21.
SLOT="0"
#
# vaapi is enabled by default upstream for some arches \
# See https://github.com/chromium/chromium/blob/159.0.8154.112/media/gpu/args.gni#L24
#
# Using the system-ffmpeg or system-icu breaks cfi-icall or cfi-cast which is
#   incompatible as a shared lib.
#
# The suid is built by default upstream but not necessarily used:  \
#   https://github.com/chromium/chromium/blob/159.0.8154.112/sandbox/linux/BUILD.gn
#

# Upstream uses official ON
# Upstream uses proprietary codecs ON

# Most option defaults are based on build files.
IUSE+="
${CPU_FLAGS_ARM[@]/#/cpu_flags_arm_}
${CPU_FLAGS_LOONG[@]/#/cpu_flags_loong_}
${CPU_FLAGS_MIPS[@]/#/cpu_flags_mips_}
${CPU_FLAGS_PPC[@]/#/cpu_flags_ppc_}
${CPU_FLAGS_RISCV[@]/#/cpu_flags_riscv_}
${CPU_FLAGS_S390[@]/#/cpu_flags_s390_}
${CPU_FLAGS_X86[@]/#/cpu_flags_x86_}
${IUSE_CODECS[@]}
${LLVM_COMPAT[@]/#/llvm_slot_}
${PATENT_STATUS[@]}
${SYSTEM_IUSE[@]}
+accessibility bindist bluetooth +cfi -cet +cups +css-hyphen -debug -drumbrake
+encode +extensions ffmpeg-chromium firejail -force-unbundler -gtk3 -gtk4
-gwp-asan -hangouts -headless +hidpi +jit +js-type-check +kerberos +miracleptr
mold +mpris -official +partitionalloc pax-kernel +pdf pic +pgo +plugins
+pulseaudio +reporting-api -qt6 +rar +screencast +secure-cxx selinux
systemd test +v8-snapshot +wayland +webassembly -widevine +X
ebuild_revision_46
"
# What is considered a proprietary codec can be found at:
#
#   https://github.com/chromium/chromium/blob/159.0.8154.112/media/filters/BUILD.gn#L160
#   https://github.com/chromium/chromium/blob/159.0.8154.112/media/media_options.gni#L38
#   https://github.com/chromium/chromium/blob/159.0.8154.112/media/base/supported_types.cc#L203
#   https://github.com/chromium/chromium/blob/159.0.8154.112/media/base/supported_types.cc#L284
#
# Codec upstream default:
#   https://github.com/chromium/chromium/blob/159.0.8154.112/tools/mb/mb_config_expectations/chromium.linux.json#L89
#

#
# For cfi-vcall, cfi-icall defaults status, see \
#   https://github.com/chromium/chromium/blob/159.0.8154.112/build/config/sanitizers/sanitizers.gni
# For cfi-cast default status, see \
#   https://github.com/chromium/chromium/blob/159.0.8154.112/build/config/sanitizers/sanitizers.gni#L123
# For pgo default status, see \
#   https://github.com/chromium/chromium/blob/159.0.8154.112/build/config/compiler/pgo/pgo.gni#L15
# For libcxx default, see \
#   https://github.com/chromium/chromium/blob/159.0.8154.112/build/config/c++/c++.gni#L14
# For cdm availability see third_party/widevine/cdm/widevine.gni#L28
#

#
# vaapi is not conditioned on proprietary-codecs upstream, but should
# be or by case-by-case (i.e. h264_vaapi, vp9_vaapi, av1_vaapi)
# with additional USE flags.
# The system-ffmpeg comes with aac which is unavoidable.  This is why
# there is a block with !proprietary-codecs.
# cfi-icall, cfi-cast requires static linking.  See
#   https://clang.llvm.org/docs/ControlFlowIntegrity.html#indirect-function-call-checking
#   https://clang.llvm.org/docs/ControlFlowIntegrity.html#bad-cast-checking
#

#
# The ffmpeg-chromium ebuild enables aac,h264 unconditionally which the patents have not expired.
#
PATENT_USE_FLAGS="
	!patent_status_nonfree? (
		!official
		!system-openh264
		!vaapi
		!vaapi-hevc
	)
	!patent_status_sponsored_ncp_nb? (
		!system-openh264? (
			!openh264
		)
	)
	ffmpeg-chromium? (
		patent_status_nonfree
	)
	official? (
		patent_status_nonfree
	)
	openh264? (
		patent_status_sponsored_ncp_nb? (
			!system-openh264
		)
		system-openh264? (
			patent_status_nonfree
		)
	)
	vaapi? (
		patent_status_nonfree
	)
	vaapi-hevc? (
		patent_status_nonfree
	)
	widevine? (
		patent_status_nonfree
	)
"

# Unconditionals
# Retesting disablement
DISTRO_REQUIRE_USE="
	-system-harfbuzz
	system-flac
	system-fontconfig
	system-freetype
	system-libjpeg-turbo
	system-libwebp
	system-libxml
	system-libxslt
	system-openh264
	system-zlib
"
#
# Dawn needs partition alloc
#ERROR Unresolved dependencies.
#//third_party/dawn/src/dawn/partition_alloc:partition_alloc(//build/toolchain/linux:clang_x64)
#  needs //base/allocator/partition_allocator:partition_alloc(//build/toolchain/linux:clang_x64)
#

#
# Chromium is always built as libc++ to avoid adding libstdc++
# compatibility patches.  The project to maintain Chromium libstdc++
# (stha09/chromium-patches) was abandoned.
#
# The check is typically done in build scripts configure time, but
# preform the check early to avoid time penalty.
#
# The only ones allowed undefined symbols are the SIMD functions if the code is unreachable and guarded.
#
# These are unconditional because of the __Cr namespace that is lacking in the system's version.
# It is to avoid a load time error that will likely prevent the browser to load.
#
UNDEFINED_SYMBOLS_USE=(
	# mold: warning: undefined symbol: absl::log_internal::LogMessage::operator<<(std::__Cr::basic_string_view<char, std::__Cr::char_traits<char> >)
	"system-abseil-cpp"

	# mold: warning: undefined symbol: icu::UnicodeString::doAppend(std::__Cr::basic_string_view<char16_t, std::__Cr::char_traits<char16_t> >)
	"system-icu"

	# Avoid early compile check:
# Usage of the system libre2.so is not supported with use_custom_libcxx=true because the library's interface relies on libstdc++'s std::string and std::vector.
# See //content/test/BUILD.gn:2038:5: which caused the file to be included.
#     "//third_party/re2",
#     ^------------------
	"system-re2"

	# mold: warning: undefined symbol: simdutf::atomic_binary_to_base64(char const*, unsigned long, char*, simdutf::base64_options)
	# The system's simdutf is missing the atomic base64 APIs.
	# The vendored copy of simdutf (7.x) is older than the system's (9.x).
	# When USE=-official, src_unpack will replace the 7.x with 9.x.
	"system-simdutf"

	# mold: warning: undefined symbol: woff2::WOFF2StringOut::WOFF2StringOut(std::__Cr::basic_string<char, std::__Cr::char_traits<char>, std::__Cr::allocator<char> >*)
	"system-woff2"

	# mold: warning: undefined symbol: spvtools::Optimizer::SetMessageConsumer(std::__Cr::function<void (spv_message_level_t, char const*, spv_position_t const&, char const*)>)
	# These two are always enabled/disabled together for version alignment.
	"system-spirv-headers"
	"system-spirv-tools"
)

LIBCXX_REQUIRED_USE=(
	# Add C++ libraries here
	"!system-abseil-cpp"			# Vendored required to build chrome, mksnapshot
	"!system-brotli"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-dav1d"				# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-ffmpeg"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-flac"				# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-flatbuffers"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-fontconfig"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-freetype"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-highway"			# Vendored required to build chrome, mksnapshot
	"!system-icu"				# Vendored required to build chrome, mksnapshot
	"!system-jsoncpp"			# Vendored required to build chrome, mksnapshot
	"!system-libjpeg-turbo"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-libpng"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-libvpx"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-libwebp"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-libxml"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-libxslt"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-libyuv"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-openh264"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-re2"				# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-simdutf"			# Vendored required to build chrome, mksnapshot
	"!system-snappy"			# Vendored required to build chrome, v8_context_snapshot_generator
	"!system-zlib"				# Vendored required to build chrome, mksnapshot

#	"!system-opus"				#
#	"!system-spirv-headers"			#
#	"!system-spirv-tools"			#
	"!system-woff2"				# Disabled because live ebuild is required and not available
	"!system-zstd"				# Disabled because live ebuild is required and not available

#	"!system-vulkan-memory-allocator"	# ? TODO:  RETEST
#	"!system-libxnvctrl"			# ? TODO:  RETEST
)

# Drumbrake is broken in this release and off by default.
#	!system-harfbuzz
# Mold 2.40.4 is segfaulting
#	vendored-libcxx? (
#		${LIBCXX_REQUIRED_USE[@]}
#	)
#		llvm_slot_22
# system-ffmpeg is not ready on this overlay
# system-clang patches not ready yet
# system-rust patches not ready yet
#	!system-clang
#	!system-rust
#	!drumbrake

if [[ "${DOWNLOAD_FLAVOR}" == "tarball-lite" ]] ; then
	REQUIRED_USE+="
		system-clang
	"
fi

#
# Vendored rust required at this time (Dec 2026) for building Crubit and to pass
# the third_party/rust-toolchain/lib/rustlib/src/rust/library/alloc/src/byte_str.rs
# build script check.
#
#
# The system-re2 (which may be built with libstdc++) cannot be used with
# vendored Clang (which the configuation/ebuild is simplified to just using
# libc++) for the following reason:
#
# Chromium never generates VulkanMemoryAllocator.so when unbundled, so forced disabled.
#
REQUIRED_USE+="
	${PATENT_USE_FLAGS}
	${PYTHON_REQUIRED_USE}
	${UNDEFINED_SYMBOLS_USE[@]/#/!}
	!system-rust
	!headless (
		extensions
		pdf
		plugins
		|| (
			wayland
			X
		)
	)
	?? (
		gtk3
		gtk4
	)
	?? (
		ffmpeg-chromium
		system-ffmpeg
	)
	partitionalloc
	^^ (
		${GCC_COMPAT[@]}
	)
	^^ (
		${LLVM_COMPAT[@]/#/llvm_slot_}
	)
	amd64? (
		cpu_flags_x86_sse2
	)
	bindist? (
		!system-ffmpeg
	)
	cfi? (
		${SYSTEM_IUSE[@]/-/!}
		!mold
	)

	cpu_flags_ppc_power8-vector? (
		cpu_flags_ppc_altivec
		cpu_flags_ppc_crypto
	)
	cpu_flags_ppc_power9-vector? (
		cpu_flags_ppc_power8-vector
	)
	cpu_flags_ppc_power10-vector? (
		cpu_flags_ppc_power9-vector
	)
	cpu_flags_ppc_vsx3? (
		cpu_flags_ppc_vsx
	)

	cpu_flags_x86_3dnow? (
		cpu_flags_x86_mmx
	)

	cpu_flags_x86_sse? (
		cpu_flags_x86_mmx
	)
	cpu_flags_x86_sse2? (
		cpu_flags_x86_sse
	)
	cpu_flags_x86_sse3? (
		cpu_flags_x86_sse2
	)
	cpu_flags_x86_ssse3? (
		cpu_flags_x86_sse3
	)
	cpu_flags_x86_aes? (
		cpu_flags_x86_pclmul
	)
	cpu_flags_x86_sse4_1? (
		cpu_flags_x86_ssse3
	)
	cpu_flags_x86_sse4_2? (
		cpu_flags_x86_sse4_1
	)

	cpu_flags_x86_bmi? (
		cpu_flags_x86_sse4_2
	)
	cpu_flags_x86_bmi2? (
		cpu_flags_x86_bmi
	)

	cpu_flags_x86_pclmul? (
		cpu_flags_x86_sse4_2
	)
	cpu_flags_x86_f16c? (
		cpu_flags_x86_sse4_2
	)

	cpu_flags_x86_avx? (
		cpu_flags_x86_sse4_2
	)
	cpu_flags_x86_fma? (
		cpu_flags_x86_f16c
	)
	cpu_flags_x86_avx2? (
		cpu_flags_x86_avx
		cpu_flags_x86_f16c
		cpu_flags_x86_fma
	)

	cpu_flags_x86_lzcnt? (
		cpu_flags_x86_avx2
		cpu_flags_x86_bmi
		cpu_flags_x86_bmi2
		cpu_flags_x86_f16c
	)

	cpu_flags_x86_avx10_2? (
		cpu_flags_x86_avx2
	)

	cpu_flags_x86_avx512f? (
		cpu_flags_x86_avx2
		cpu_flags_x86_avx512cd
	)
	cpu_flags_x86_avx512cd? (
		cpu_flags_x86_avx512f
	)
	cpu_flags_x86_avx512bw? (
		cpu_flags_x86_avx512dq
		cpu_flags_x86_avx512f
		cpu_flags_x86_avx512vl
	)
	cpu_flags_x86_avx512dq? (
		cpu_flags_x86_avx512bw
		cpu_flags_x86_avx512vl
	)
	cpu_flags_x86_avx512vl? (
		cpu_flags_x86_avx512bw
		cpu_flags_x86_avx512dq
	)

	cpu_flags_x86_avx512vnni? (
		cpu_flags_x86_avx512bw
		cpu_flags_x86_f16c
	)

	cpu_flags_x86_avx512bf16? (
		cpu_flags_x86_avx512vnni
	)

	cpu_flags_x86_vpclmulqdq? (
		cpu_flags_x86_avx2
		cpu_flags_x86_vaes
	)
	cpu_flags_x86_vaes? (
		cpu_flags_x86_aes
		cpu_flags_x86_vpclmulqdq
	)
	cpu_flags_x86_avx512vbmi? (
		cpu_flags_x86_avx512bw
		cpu_flags_x86_f16c
		cpu_flags_x86_vpclmulqdq
	)

	cpu_flags_x86_avx512vbmi2? (
		cpu_flags_x86_avx512bitalg
		cpu_flags_x86_avx512vbmi
		cpu_flags_x86_avx512vnni
		cpu_flags_x86_avx512vpopcntdq
	)
	cpu_flags_x86_avx512bitalg? (
		cpu_flags_x86_avx512vbmi2
		cpu_flags_x86_avx512vnni
		cpu_flags_x86_avx512vpopcntdq
	)
	cpu_flags_x86_avx512vpopcntdq? (
		cpu_flags_x86_avx512bitalg
		cpu_flags_x86_avx512vbmi2
		cpu_flags_x86_avx512vnni
	)
	cpu_flags_x86_gfni? (
		cpu_flags_x86_avx512bitalg
		cpu_flags_x86_avx512vbmi2
		cpu_flags_x86_avx512vnni
		cpu_flags_x86_avx512vpopcntdq
	)


	cpu_flags_x86_avx512fp16? (
		cpu_flags_x86_avx512vbmi2
		cpu_flags_x86_avx512bf16
	)

	cpu_flags_x86_amx-tile? (
		cpu_flags_x86_amx-int8
		cpu_flags_x86_avx512fp16
	)

	cpu_flags_x86_amx-int8? (
		cpu_flags_x86_amx-tile
		cpu_flags_x86_avx512fp16
	)
	cpu_flags_x86_avxvnni? (
		cpu_flags_x86_aes
		cpu_flags_x86_bmi2
		cpu_flags_x86_f16c
		cpu_flags_x86_fma
		cpu_flags_x86_vaes
	)

	cups? (
		pdf
	)
	drumbrake? (
		webassembly
	)
	ffmpeg-chromium? (
		bindist
		patent_status_nonfree
	)
	kernel_Darwin? (
		!system-libusb
	)
	miracleptr? (
		partitionalloc
	)
	official? (
		${SYSTEM_IUSE[@]/-/!}
		!cet
		!debug
		!drumbrake
		!hangouts
		!mold
		!system-clang
		!system-esbuild
		!system-go
		!system-node
		!system-rust
		!system-typescript
		!gtk4
		accessibility
		css-hyphen
		cups
		dav1d
		encode
		extensions
		hidpi
		jit
		kerberos
		libaom
		llvm_slot_${LLVM_VENDORED_SLOT}
		miracleptr
		mpris
		openh264
		opus
		partitionalloc
		pdf
		pgo
		plugins
		reporting-api
		screencast
		vaapi
		vaapi-hevc
		vorbis
		vpx
		wayland
		webassembly
		X
		!amd64? (
			!cfi
		)
		amd64? (
			pulseaudio
			cfi
		)
		arm64? (
			cpu_flags_arm_bti
			cpu_flags_arm_pac
		)
	)
	pdf? (
		plugins
	)
	pgo? (
		official
	)
	screencast? (
		wayland
	)
	secure-cxx? (
		!system-abseil-cpp
		!system-crc32c
		!system-flatbuffers
		!system-harfbuzz
		!system-highway
		!system-jsoncpp
		!system-icu
		!system-libxml
		!system-protobuf
		!system-re2
		!system-simdutf
		!system-snappy
		!system-spirv-headers
		!system-spirv-tools
		!system-woff2
	)
	!system-spirv-headers? (
		!system-spirv-headers
	)
	!system-spirv-tools? (
		!system-spirv-tools
	)
	system-spirv-headers? (
		system-spirv-headers
	)
	system-spirv-tools? (
		system-spirv-tools
	)
	test? (
		!system-flatbuffers
		cfi
	)
	vaapi-hevc? (
		vaapi
	)
	webassembly? (
		jit
	)
	widevine? (
		!arm64
		!ppc64
	)
"
if is_cromite_compatible ; then
	# USE=pgo is default ON in Cromite but dropped for user choice.
	# USE=official is default ON in Cromite, but this ebuild reserves it
	# for authentic Chromium.
	#
	# The rest are the same defaults as the patchset.
	#
	# The reason that these USE flags are forced to match the patchset
	# defaults is because I don't know if these were pruned by the scripts.
	#
	# The patchset build scripts say ffmpeg_branding="Chrome" which enables aac.
	#
	# Force require the use of the reviewed system-clang and system-rust
	# compilers to prevent the possibility of a trojanized compiler
	# injecting user fingerprinting code.
	#
	REQUIRED_USE+="
		!patent_status_nonfree? (
			!cromite
		)
		cromite? (
			!css-hyphen
			!hangouts
			!official
			!openh264
			!rar
			!reporting-api
			!widevine
			amd64
			patent_status_nonfree
			dav1d
			pdf
			plugins
		)
		official? (
			!cromite
		)
	"
fi
if is_ungoogle_chromium_compatible ; then
	#
	# USE=widevine is default ON, implying that it is allowed, in
	# ungoogled-chromium but dropped from being forced ON to allow the user
	# to decide.
	#
	# The rest are the same defaults as the patchset.
	#
	# The reason that these USE flags are forced to match the patchset
	# defaults is because I don't know if these were pruned by the scripts.
	#
	# Force require the use of the reviewed system-clang and system-rust
	# compilers to prevent the possibility of a trojanized compiler
	# injecting user fingerprinting code.
	#
	REQUIRED_USE+="
		ungoogled-chromium? (
			!hangouts
			!pgo
			!reporting-api
		)
		official? (
			!ungoogled-chromium
		)
	"
fi

if is_ungoogle_chromium_compatible && is_cromite_compatible ; then
	REQUIRED_USE+="
		?? (
			cromite
			ungoogled-chromium
		)
	"
fi

LIBVA_DEPEND="
	vaapi? (
		>=media-libs/libva-${LIBVA_PV}:=[${MULTILIB_USEDEP},drm(+),wayland?,X?]
		virtual/vaapi:=[${MULTILIB_USEDEP},patent_status_nonfree=]
		system-ffmpeg? (
			$(secure-version_gen_ffmpeg_depends '9.0-' '[${MULTILIB_USEDEP},patent_status_nonfree=,vaapi]' 'single')
		)
	)
"

COMMON_X_DEPEND="
	>=x11-libs/libXi-${LIBXI_PV}:=[${MULTILIB_USEDEP}]
	>=x11-libs/libXcomposite-0.4.5:=[${MULTILIB_USEDEP}]
	>=x11-libs/libXcursor-${LIBXCURSOR_PV}:=[${MULTILIB_USEDEP}]
	>=x11-libs/libXdamage-1.1.5:=[${MULTILIB_USEDEP}]
	>=x11-libs/libXfixes-${LIBXFIXES_PV}:=[${MULTILIB_USEDEP}]
	>=x11-libs/libXrandr-${LIBXRANDR_PV}:=[${MULTILIB_USEDEP}]
	>=x11-libs/libXrender-${LIBXRENDER_PV}:=[${MULTILIB_USEDEP}]
	>=x11-libs/libxshmfence-${LIBXSHMFENCE_PV}:=[${MULTILIB_USEDEP}]
	>=x11-libs/libXtst-${LIBXTST_PV}:=[${MULTILIB_USEDEP}]
"

# virtual/zlib: https://bugs.gentoo.org/930365; -ng is not compatible.
# We _could_ use the bundled minizip, but that's against policy.
# The re2 version requirement has been relaxed because no live ebuild.
#
# For live commits in system-* sections, they are used when upstream explicitly
# uses non-tagged and when no stable equivalent containing the commit exists.
#
COMMON_SNAPSHOT_DEPEND="
	!headless? (
		${LIBVA_DEPEND}
		>=dev-libs/glib-${GLIB_PV}:=[${MULTILIB_USEDEP}]
		>=media-libs/alsa-lib-${ALSA_LIB_PV}:=[${MULTILIB_USEDEP}]
		>=media-video/pipewire-${PIPEWIRE_PV}:=[${MULTILIB_USEDEP}]
		>=sys-apps/pciutils-3.7.0:=[${MULTILIB_USEDEP}]
		>=x11-libs/libxkbcommon-${LIBXKBCOMMON_PV}:=[${MULTILIB_USEDEP}]
		kerberos? (
			virtual/krb5:*[${MULTILIB_USEDEP}]
		)
		pulseaudio? (
			>=media-libs/libpulse-${LIBPULSE_PV}:=[${MULTILIB_USEDEP}]
		)
		vaapi? (
			>=media-libs/libva-${LIBVA_PV}:=[${MULTILIB_USEDEP},wayland?,X?]
		)
		wayland? (
			>=dev-libs/libffi-${LIBFFI_PV}:=[${MULTILIB_USEDEP}]
			>=dev-libs/wayland-${WAYLAND_PV}:=[${MULTILIB_USEDEP}]
			screencast? (
				>=media-video/pipewire-${PIPEWIRE_PV}:=[${MULTILIB_USEDEP}]
			)
		)
		X? (
			>=x11-libs/libX11-${LIBX11_PV}:=[${MULTILIB_USEDEP}]
			>=x11-libs/libxcb-${LIBXCB_PV}:=[${MULTILIB_USEDEP}]
			>=x11-libs/libXext-${LIBXEXT_PV}:=[${MULTILIB_USEDEP}]
		)
	)
	>=dev-libs/nss-${NSS_PV}:=[${MULTILIB_USEDEP}]
	>=dev-libs/nspr-${NSPR_PV}:=[${MULTILIB_USEDEP}]
	>=media-libs/mesa-${MESA_PV}:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP},gbm(+)]
	patent_status_nonfree? (
		system-openh264? (
			>=media-libs/openh264-${OPENH264_PV}:=[${MULTILIB_USEDEP}]
		)
	)
	system-abseil-cpp? (
		dev-cpp/abseil-cpp:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP}]
		|| (
			dev-cpp/abseil-cpp:20261103=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP}]
		)
	)
	system-brotli? (
		>=app-arch/brotli-${BROTLI_PV}:=[${MULTILIB_USEDEP}]
	)
	system-crc32c? (
		>=dev-libs/crc32c-${CRC32C_PV}:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP}]
	)
	system-dav1d? (
		>=media-libs/dav1d-${DAV1D_PV}:=[${MULTILIB_USEDEP},8bit]
	)
	system-double-conversion? (
		>=dev-libs/double-conversion-${DOUBLE_CONVERSION_PV}:=[${MULTILIB_USEDEP}]
	)
	system-flatbuffers? (
		>=dev-libs/flatbuffers-${FLATBUFFERS_PV}:=
	)
	system-fontconfig? (
		>=media-libs/fontconfig-${FONTCONFIG_PV}:=[${MULTILIB_USEDEP}]
	)
	system-freetype? (
		>=media-libs/freetype-${FREETYPE_PV}:=[${MULTILIB_USEDEP}]
	)
	system-harfbuzz? (
		>=media-libs/harfbuzz-${HARFBUZZ_PV}:=[${MULTILIB_USEDEP},icu(-)]
	)
	system-highway? (
		>=dev-cpp/highway-${HIGHWAY_PV}:=
	)
	system-icu? (
		>=dev-libs/icu-${ICU_PV}:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP}]
	)
	system-jsoncpp? (
		>=dev-libs/jsoncpp-${JSONCPP_PV}:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP}]
	)
	system-lcms? (
		>=media-libs/lcms-${LCMS_PV}:=[${MULTILIB_USEDEP}]
	)
	system-libaom? (
		>=media-libs/libaom-${LIBAOM_PV}:=[${MULTILIB_USEDEP}]
	)
	system-libjpeg-turbo? (
		>=media-libs/libjpeg-turbo-${LIBJPEG_TURBO_PV}:=[${MULTILIB_USEDEP}]
	)
	system-libopenjpeg? (
		>=media-libs/openjpeg-${OPENJPEG_PV}:=[${MULTILIB_USEDEP}]
	)
	system-libpng? (
		>=media-libs/libpng-${LIBPNG_PV}:=[${MULTILIB_USEDEP}]
	)
	system-libtiff? (
		>=media-libs/tiff-${TIFF_PV}:=[${MULTILIB_USEDEP}]
	)
	system-libusb? (
		>=dev-libs/libusb-${LIBUSB_PV}:=[${MULTILIB_USEDEP}]
	)
	system-libvpx? (
		>=media-libs/libvpx-${LIBVPX_PV}:=[${MULTILIB_USEDEP}]
	)
	system-libwebp? (
		>=media-libs/libwebp-${LIBWEBP_PV}:=[${MULTILIB_USEDEP}]
	)
	system-libxml? (
		>=dev-libs/libxml2-${LIBXML2_PV}:=[${MULTILIB_USEDEP},icu]
	)
	system-libxnvctrl? (
		x11-drivers/nvidia-drivers:*
	)
	system-libxslt? (
		>=dev-libs/libxslt-${LIBXSLT_PV}:=[${MULTILIB_USEDEP}]
	)
	system-libyuv? (
		>=media-libs/libyuv-${LIBYUV_PV}:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP}]
	)
	system-protobuf? (
		dev-libs/protobuf:6/6.33[${MULTILIB_USEDEP}]
	)
	system-re2? (
		>=dev-libs/re2-0.2026.10.02:${RE2_SLOT}=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP}]
	)
	system-simdutf? (
		>=dev-cpp/simdutf-8.0.0:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS}]
	)
	system-snappy? (
		>=app-arch/snappy-${SNAPPY_PV}:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP}]
	)
	system-spirv-tools? (
		>=dev-util/spirv-tools-${SPIRV_TOOLS_PV}:=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},${MULTILIB_USEDEP}]
	)
	system-sqlite? (
		>=dev-db/sqlite-${SQLITE_PV}:=[${MULTILIB_USEDEP}]
	)
	system-vulkan-memory-allocator? (
		>=media-libs/VulkanMemoryAllocator-${VULKANMEMORYALLOCATOR_PV}:=
	)
	system-woff2? (
		>=media-libs/woff2-${WOFF2_PV}:=
	)
	system-zlib? (
		>=virtual/zlib-${ZLIB_PV}:=[${MULTILIB_USEDEP}]
	)
	system-zstd? (
		>=app-arch/zstd-${ZSTD_PV}:=[${MULTILIB_USEDEP}]
	)
"

# No multilib for this virtual/udev when it should be.
VIRTUAL_UDEV="
	systemd? (
		>=sys-apps/systemd-${SYSTEMD_PV}:=[${MULTILIB_USEDEP}]
	)
	!systemd? (
		>=sys-apps/systemd-utils-260.1-r1:=[${MULTILIB_USEDEP},udev]
	)
"

# The libva and others are removed to prevent inadvertant encoding to nonfree
# formats due to package/drivers not selectively dropping codecs like the mesa
# package.
PATENT_STATUS_DEPEND="
	!patent_status_nonfree? (
		!media-video/ffmpeg-chromium
	)
	system-ffmpeg? (
		>=media-libs/mesa-${MESA_PV}:=[${MULTILIB_USEDEP},patent_status_nonfree=]
		patent_status_nonfree? (
			$(secure-version_gen_ffmpeg_depends '9.0-' '[${MULTILIB_USEDEP},encode?,opus?,patent_status_nonfree,vorbis?,vpx?]' 'single')
		)
		!patent_status_nonfree? (
			$(secure-version_gen_ffmpeg_depends '9.0-' '[${MULTILIB_USEDEP},-amf,-cuda,encode?,-fdk,-kvazaar,-mmal,-nvdec,-nvenc,-openh264,opus?,-patent_status_nonfree,-qsv,-vaapi,-vdpau,vorbis?,-vulkan,vpx?,-vulkan,-x264,-x265]' 'single')
		)
	)
"
COMMON_DEPEND="
	${COMMON_SNAPSHOT_DEPEND}
	${PATENT_STATUS_DEPEND}
	!headless? (
		${VIRTUAL_UDEV}
		(
			>=media-libs/libglvnd-${LIBGLVND_PV}:=[${MULTILIB_USEDEP},X?]
			>=media-libs/mesa-${MESA_PV}:=[${MULTILIB_USEDEP},wayland?,X?]
		)
		>=x11-libs/cairo-${CAIRO_PV}:=[${MULTILIB_USEDEP}]
		>=x11-libs/gdk-pixbuf-${GDK_PIXBUF_PV}:=[${MULTILIB_USEDEP}]
		>=x11-libs/libdrm-${LIBDRM_PV}:=[${MULTILIB_USEDEP}]
		>=x11-libs/pango-${PANGO_PV}:=[${MULTILIB_USEDEP}]
		accessibility? (
			>=app-accessibility/at-spi2-core-${AT_SPI2_CORE_PV}:=[${MULTILIB_USEDEP}]
		)
		cups? (
			>=net-print/cups-${CUPS_PV}:=[${MULTILIB_USEDEP}]
		)
		qt6? (
			>=dev-qt/qtbase-${QT6_VER}:6=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},widgets,X?]
		)
		X? (
			${COMMON_X_DEPEND}
		)
	)
	>=app-arch/bzip2-${BZIP2_PV}:=[${MULTILIB_USEDEP}]
	>=dev-libs/expat-${EXPAT_PV}:=[${MULTILIB_USEDEP}]
	>=net-misc/curl-${CURL_PV}:=[${MULTILIB_USEDEP},ssl]
	>=sys-apps/dbus-${DBUS_PV}:=[${MULTILIB_USEDEP}]
	>=sys-devel/gcc-${GCC_PV}:=
	>=sys-libs/zlib-${ZLIB_PV}:=[${MULTILIB_USEDEP},minizip]
	virtual/libc:=
	bluetooth? (
		>=net-wireless/bluez-${BLUEZ_PV}:=[${MULTILIB_USEDEP}]
	)
	elibc_glibc? (
		>=sys-libs/glibc-${GLIBC_PV}:=
	)
	elibc_musl? (
		>=sys-libs/musl-${MUSL_PV}:=
	)
	system-ffmpeg? (
		system-opus? (
			>=media-libs/opus-${OPUS_PV}:=[${MULTILIB_USEDEP}]
		)
		$(secure-version_gen_ffmpeg_depends '9.0-' '[${MULTILIB_USEDEP}]' 'single')
	)
	system-flac? (
		>=media-libs/flac-${FLAC_PV}:=[${MULTILIB_USEDEP}]
	)
"

# For M149+ pipewire is a mandatory build-time dependency, but it's optional at
# runtime for most configurations.
RDEPEND_DISABLED="
	>=www-client/chromium-common-2:*
"
RDEPEND+="
	!www-client/chromium-common
	${COMMON_DEPEND}
	!<www-client/chromium-${PV}
	sys-kernel/secure-kernel:*[landlock,mseal]
	virtual/ttf-fonts:*
	virtual/patent-status:*[patent_status_nonfree=,patent_status_sponsored_ncp_nb=]
	!headless? (
		gtk3? (
			>=x11-libs/gtk+-${GTK3_PV}:3=[${MULTILIB_USEDEP},wayland?,X?]
		)
		gtk4? (
			>=gui-libs/gtk-${GTK4_PV}:4=[wayland?,X?]
		)
		qt6? (
			>=dev-qt/qtbase-${QT6_VER}:6=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},gui,wayland?,X?]
			wayland? (
				>=dev-qt/qtdeclarative-${QT6_VER}:6=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},opengl]
				>=dev-qt/qtwayland-${QT6_VER}:6=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS}]
			)
		)
	)
	selinux? (
		>=sys-libs/libselinux-${LIBSELINUX_PV}:=[${MULTILIB_USEDEP}]
		sec-policy/selinux-chromium:*
	)
	bindist? (
		ffmpeg-chromium? (
			!<media-video/ffmpeg-chromium-${PV}
			~media-video/ffmpeg-chromium-${PV}:0=[patent_status_nonfree=]
		)
	)
"
DEPEND+="
	${COMMON_DEPEND}
	!<www-client/chromium-sources-${PV}
	~www-client/chromium-sources-${PV}:0=
	!headless? (
		>=media-video/pipewire-${PIPEWIRE_PV}:=
		gtk3? (
			>=x11-libs/gtk+-${GTK3_PV}:3=[${MULTILIB_USEDEP},wayland?,X?]
		)
		gtk4? (
			>=gui-libs/gtk-${GTK4_PV}:4=[wayland?,X?]
		)
		system-spirv-headers? (
			>=dev-util/spirv-headers-${SPIRV_HEADERS_PV}:=
		)
		wayland? (
			>=dev-libs/wayland-protocols-1.46:=
		)
	)
"

PDEPEND+="
	firejail? (
		>=sys-apps/firejail-${FIREJAIL_PV}[X?]
	)
"

# Upstream uses live rust.  Rust version is relaxed.
# Mold was relicensed as MIT in 2.0.  >=2.0 was used to avoid legal issues.
# Using system-mimalloc with mold causes link failure.
BDEPEND+="
	${COMMON_SNAPSHOT_DEPEND}
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/setuptools[${PYTHON_USEDEP}]
	')
	$(secure-version_gen_perl_depends)
	>=app-arch/gzip-${GZIP_PV}
	>=dev-util/gperf-3.2[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS}]
	>=dev-util/pkgconf-1.3.7[${MULTILIB_USEDEP},pkg-config(+)]
	>=sys-devel/bison-2.4.3
	app-alternatives/ninja
	app-alternatives/lex
	dev-util/patchutils
	dev-vcs/git
	sys-apps/hwdata
	sys-devel/flex
	net-misc/rsync
	!<www-client/chromium-toolchain-${PV}
	~www-client/chromium-toolchain-${PV}:0=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP},${PYTHON_SINGLE_USEDEP},cfi,pgo,system-clang=,system-rust=]
	x11-misc/xdg-utils
	mold? (
		>=sys-devel/mold-${MOLD_PV}[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS}]
	)
	system-esbuild? (
		dev-util/esbuild:${ESBUILD_VER}
	)
	system-go? (
		>=dev-lang/go-${GO_PV}:=
	)
	system-node? (
		>=net-libs/nodejs-${NODEJS_24_PV}:${NODE_SLOT}=[${LIBCXX_USEDEP_LTS},${LIBSTDCXX_USEDEP_LTS},inspector]
	)
	system-rust? (
		>=dev-util/bindgen-0.72.1
	)
	system-typescript? (
		>=dev-lang/chromium-typescript-${TYPESCRIPT_VER}:7.0=
	)
	vaapi? (
		media-video/libva-utils
	)
"

# Upstream uses llvm:16
# When CFI + PGO + official was tested, it didn't work well with LLVM12.  Error noted in
# https://github.com/orsonteodoro/oiledmachine-overlay/blob/f0c13049dc89f068370511b4664f7fb111df2d3a/www-client/chromium/bug_notes
# This is why LLVM13 was set as the minimum and did fix the problem.

# For the current llvm for this project, see
#   https://github.com/chromium/chromium/blob/159.0.8154.112/tools/clang/scripts/update.py#L42
# Use the same clang for official USE flag because of older llvm bugs which
#   could result in security weaknesses (explained in the llvm:12 note below).
# Used llvm >= 12 for arm64 for the same reason in the Linux kernel CFI comment.
#   Links below from https://github.com/torvalds/linux/commit/cf68fffb66d60d96209446bfc4a15291dc5a5d41
#     https://bugs.llvm.org/show_bug.cgi?id=46258
#     https://bugs.llvm.org/show_bug.cgi?id=47479
# To confirm the hash version match for the reported by CR_CLANG_REVISION, see
#   https://github.com/llvm/llvm-project/blob/98033fdc/llvm/CMakeLists.txt

# The preference now is CFI Cross-DSO if one prefers unbundled libs.
# CFI Cross-DSO is preferred to reduce duplicate pages at the cost of some
# security usually cfi-icall.  This is why CFI Basic mode (.a) is preferred
# and better security quality because cfi-icall is less buggy.  Using
# CFI Basic mode require more ebuild modding to isolate both .so/.a
# builds for -fvisibility changes.  Most ebuilds combine both, so for now
# only CFI Cross-DSO is the only practical recourse.

# Some libs here cannot be CFIed in @system due to IR incompatibility because
# gcc cannot use LLVM bitcode in .a files.  This is why the internal zlib is
# preferred over systemwide zlib in systems without CFI hardware implementation.

# Some require CFI flags because they support both CFI Cross-DSO mode (.so) and
# CFI Basic mode (.a).  Some should have the CFI flag so that CFI packages
# are properly prioritized in *DEPENDs to avoid missing symbols problems.

if ! has chromium_pkg_die ${EBUILD_DEATH_HOOKS} ; then
	EBUILD_DEATH_HOOKS+=" chromium_pkg_die";
fi

DOC_CONTENTS="

Some web pages may require additional fonts to display properly.  Try installing
some of the following packages if some characters are not displayed properly:

  - media-fonts/arphicfonts
  - media-fonts/droid
  - media-fonts/ipamonafont
  - media-fonts/ja-ipafonts
  - media-fonts/noto
  - media-fonts/takao-fonts
  - media-fonts/wqy-microhei
  - media-fonts/wqy-zenhei


To fix broken icons on the Downloads page, you should install an icon theme that
covers the appropriate MIME types, and configure this as your GTK+ icon theme.


For native file dialogs in KDE, install kde-apps/kdialog.


To make password storage work with your desktop environment you may have install
one of the supported credentials management applications:

  - kde-frameworks/kwallet (KDE)

If you have one of above packages installed, but don't want to use them in
Chromium, then add --password-store=basic to CHROMIUM_FLAGS in
/etc/chromium/default.

"

python_check_deps() {
	python_has_version "dev-python/setuptools[${PYTHON_USEDEP}]"
}

# needs_clang() ~ is_using_clang()
# needs_lld() ~ is_using_lld()

is_using_lld() {
	# #641556: Force lld for lto and pgo builds, otherwise disable
	# #918897: Temporary hack w/ use arm64
	# oiledmachine-overlay:  dropped use lto
	use pgo || use arm64
}

_system_toolchain_checks() {
	if [[ "${MERGE_TYPE}" != "binary" ]]; then
	# The _check_ram_and_storage_space are all about compilation resources, no need to
	# run it for a binpkg.
		_check_ram_and_storage_space

		if tc-is-gcc && ! ver_test "$(gcc-version)" -ge "${GCC_PV}" ; then
eerror "At least gcc ${GCC_PV} is required"
			die
		fi

		if use pgo && tc-is-cross-compiler ; then
eerror "The pgo USE flag cannot be used when cross-compiling"
			die
		fi
	fi
}

has_zswap() {
	# 2.1875 is the average compression ratio
	# (or ratio of uncompressed:compressed)
	if grep -q -e "Y" "${BROOT}/sys/module/zswap/parameters/enabled" ; then
		return 0
	fi
	return 1
}

is_debug_flags() {
	is-flagq '-g?(gdb)?([1-9])'
}

# Partially AI generated section.
_check_total_memory() {
	local expected_total_kib="${1}"
	local message="${2}"
	if use kernel_linux ; then
	# MemTotal and SwapTotal are reported in KiB
	# 32 GiB = 32 * 1024 * 1024 = 33554432 KiB
		local mem_total swap_total actual_total_kib
		mem_total=$(free | grep "Mem:" | sed -E -e "s|[[:space:]]+| |g" | cut -f 2 -d " ")
		swap_total=$(free | grep "Swap:" | sed -E -e "s|[[:space:]]+| |g" | cut -f 2 -d " ")
		actual_total_kib=$(( ${mem_total:-0} + ${swap_total:-0} ))

		if (( actual_total_kib < ${expected_total_kib} )); then
			local actual_total_gib=$(( actual_total_kib / 1024 / 1024 ))
ewarn "${message}"
ewarn "Detected approximately ${total_gib} GiB total (${mem_total} KiB RAM + ${swap_total} KiB swap)."
			if [[ -z ${CHECKREQS_DONOTHING} ]]; then
eerror "Insufficient total memory (RAM + swap)."
eerror "Add swap or set CHECKREQS_DONOTHING=1."
				die
			fi
		fi
	fi
}

_get_total_storage_space() {
	local sources_gib=${1}
	local out_gib=${2}
	local ed_gib=1
	# ED_size = 410 MiB exact or simply 1 GiB
	# slack_size = patch_size + tempfiles_size.  The unpacked patchsets total is around 179 MiB.
	# WORKDIR_size = sources_size + out_size + slack_size
	# disk_total = WORKDIR_size + ED_size
	python -c "import math;print(math.ceil(${sources_gib} + ${out_gib} + ${ed_gib}))"
}

_check_ram_and_storage_space() {
	# Last updated:  159.0.8154.112 (Dec 29, 2026)
	# 1.8 GiB - vendored toolchain
	# 28 GiB - sources (tarball-full decompressed)
	# 410 MiB - install (estimate based on -bin package)
	# Check build requirements: bugs #471810, #541816, #914220
	CHECKREQS_DISK_USR="410M"		# Install size
	if use official ; then
	# https://github.com/chromium/chromium/blob/159.0.8154.112/docs/linux/build_instructions.md
		CHECKREQS_DISK_BUILD="100G"	# ${T} size
		CHECKREQS_MEMORY="16G"		# RAM
	else
		local sources_gib
		local vendored_toolchain_gib
		local out_gib

		if [[ "${DOWNLOAD_FLAVOR}" =~ ("tarball-full"|"depot_tools") ]] ; then
	# These flavors already have the toolchains in third_party.
			sources_gib="28"
		else
	# The sources and toolchain are disjoint and must be added.
			sources_gib="6.5"											# Estimated, TODO update
			vendored_toolchain_gib="1.8"
			sources_gib=$(python -c "import math;print(math.ceil(${sources_gib} + ${vendored_toolchain_gib}))")
		fi

	# out/ size (LTO only) = 25 - 40 GiB
	# out/ size (Minimal) = 15 - 22 GiB
	# out/ size (Official, symbols) = 45 - 75 GiB
	# out/ size (Official, no symbols) = 25 - 35 GiB
	# out/ size (PGO with prebuilt profile) = 20 - 30 GiB
	# out/ size (PGO with 2 phase build) = 45 - 65 GiB
		if is-flagq '-flto*' ; then
	# Similar to official build
			out_gib=25												# 33 - 54 GiB total disk space
		else
	# Similar to minimal or fastest build time
			out_gib=15												# 23 - 44 GiB total disk space
		fi
		CHECKREQS_DISK_BUILD=$(_get_total_storage_space ${sources_gib} ${out_gib})"G"					# ${T} size, assuming 1 partition
		CHECKREQS_MEMORY="8G"												# RAM not total memory

		if is_debug_flags && (( ${out_gib} < 100 )) ; then
	# Minimal debug only build
	# out/ size (component) = 85 - 120 GiB
	# out/ size (static) = 100 - 140 GiB
			out_gib=100
			CHECKREQS_DISK_BUILD=$(_get_total_storage_space ${sources_gib} ${out_gib})"G"				# 108 - 129 GiB total disk space
		fi
	fi

	# This is a nice idea but doesn't help noobs.
ewarn "Set CHECKREQS_DONOTHING=1 to bypass build requirements not met check"
	check-reqs_pkg_setup

	_check_total_memory $((16 * 1024 * 1024 )) "Building Chromium with minimal settings requires at least 16 GiB of total memory (RAM + swap)."
	if is-flagq '-flto*' ; then
		_check_total_memory $((32 * 1024 * 1024)) "Building Chromium with LTO requires at least 32 GiB of total memory (RAM + swap)."
	fi
	if use cfi ; then
		_check_total_memory $((32 * 1024 * 1024 )) "Building Chromium with USE=cfi requires at least 32 GiB of total memory (RAM + swap)."
	fi
	if use debug ; then
		_check_total_memory $((32 * 1024 * 1024 )) "Building Chromium with USE=debug requires at least 32 GiB of total memory (RAM + swap)."
	fi
	if use official ; then
		_check_total_memory $((64 * 1024 * 1024 )) "Building Chromium with USE=official requires at least 64 GiB of total memory (RAM + swap)."
	fi
}

get_olast() {
	local olast=$(echo "${CFLAGS}" \
		| grep -o -E -e "-O(0|1|z|s|2|3|4|fast)" \
		| tr " " "\n" \
		| tail -n 1)
	echo "${olast}"
}

usex_flag() {
	local flag="${1}"
	local t="${2}"
	local f="${3}"

	if is-flagq "${flag}" ; then
		echo "${t}"
	else
		echo "${f}"
	fi
}

pkg_pretend() {
	_check_ram_and_storage_space
	if [[ "${MERGE_TYPE}" != "binary" ]]; then
	# The _check_ram_and_storage_space are all about compilation resources, no need to
	# run it for a binpkg
		_check_ram_and_storage_space
	fi

	if use headless ; then
		local headless_unused_flags=(
			"cups"
			"kerberos"
			"pulseaudio"
			"qt6"
			"vaapi"
			"wayland"
		)
		local myiuse
		for myiuse in "${headless_unused_flags[@]}"; do
			if use "${myiuse}" ; then
ewarn "Ignoring USE=${myiuse}.  USE=headless is set."
			fi
		done
	fi
	if ! use bindist && use ffmpeg-chromium ; then
ewarn "Ignoring USE=ffmpeg-chromium.  USE=bindist is not set."
	fi
}

# Generated from:
# for x in $(equery f chromium) ; do \
#	objdump -p ${x} 2>/dev/null | grep NEEDED ; \
# done \
# | sort \
# | uniq
PKG_LIBS=(
	#"ld-linux-x86-64.so.2"
	"libX11.so.6"
	"libXcomposite.so.1"
	"libXdamage.so.1"
	"libXext.so.6"
	"libXfixes.so.3"
	"libXrandr.so.2"
	"libasound.so.2"
	"libatk-1.0.so.0"
	"libatk-bridge-2.0.so.0"
	"libatspi.so.0"
	#"libc.so.6"
	"libcairo.so.2"
	"libdbus-1.so.3"
	"libdrm.so.2"
	"libexpat.so.1"
	"libffi.so.8"
	"libgbm.so.1"
	#"libgcc_s.so.1"
	"libgio-2.0.so.0"
	"libglib-2.0.so.0"
	"libgobject-2.0.so.0"
	"libm.so.6"
	"libnspr4.so"
	"libnss3.so"
	"libnssutil3.so"
	"libpango-1.0.so.0"
	"libsmime3.so"
	"libxcb.so.1"
	"libxkbcommon.so.0"
)

# Check the system for security weaknesses.
check_deps_cfi_cross_dso() {
	if ! use cfi ; then
einfo "Skipping CFI Cross-DSO checks"
		return
	fi
	# These are libs required by the prebuilt bin version.
	# This list was generated from the _maintainer_notes/get_package_libs script.
	# TODO:  Update list for source build.

	# TODO: check dependency n levels deep.
	# We are assuming CFI Cross-DSO.
einfo
einfo "Evaluating system for possible weaknesses."
einfo "Assuming systemwide CFI Cross-DSO."
einfo
	local f
	for f in "${PKG_LIBS[@]}" ; do
		local paths=(
$(realpath "${EPREFIX}/usr/lib/gcc/"*"/"*"/${f}" 2>/dev/null)
$(realpath "${EPREFIX}/usr/lib/gcc/"*"/"*"/32/${f}" 2>/dev/null)
$(realpath "${EPREFIX}/lib"*"/${f}" 2>/dev/null)
$(realpath "${EPREFIX}/usr/lib"*"/${f}" 2>/dev/null)
		)
		if (( "${#paths[@]}" == 0 )) ; then
ewarn "${f} does not exist."
			continue
		fi
		local path
		path=$(echo "${paths[@]}" \
			| tr " " "\n" \
			| tail -n 1)
		local real_path=$(realpath "${path}")
		if "${BROOT}/usr/bin/readelf" -Ws "${real_path}" 2>/dev/null \
			| grep -E -q -e "(cfi_bad_type|cfi_check_fail|__cfi_init)" ; then
einfo "${f} is CFI protected."
		else
ewarn "${f} is NOT CFI protected."
		fi
	done
einfo
einfo "The information presented is a draft report that may not represent your"
einfo "configuration.  Some libraries listed may not be be able to be CFI"
einfo "Cross-DSOed."
einfo
einfo "An estimated >= 37.7% (26/69) of the libraries listed should be"
einfo "marked CFI protected."
einfo
}

is_using_clang() {
	return 0
}

check_security_expire() {
	local safe_period
	local now=${EPOCHSECONDS}
	local dhms_passed=$(dhms_get ${MITIGATION_LAST_UPDATE} ${now})

	local desc=""
	local mitigation_use_case="${MITIGATION_USE_CASE:-socials}"
	if [[ "${mitigation_use_case}" =~ ("donations"|"email"|"legal"|"money"|"shopping") ]] ; then
		safe_period=$((60*60*24*7))
		desc="1 week"
	elif [[ "${mitigation_use_case}" =~ "socials" ]] ; then
		safe_period=$((60*60*24*14))
		desc="2 weeks"
	else
		safe_period=$((60*60*24*30))
		desc="30 days"
	fi

	if (( ${now} > ${MITIGATION_LAST_UPDATE} + ${safe_period} )) ; then
eerror
eerror "This ebuild release period is past ${desc} since release."
eerror "It is considered insecure.  As a precaution, this particular point"
eerror "release will not (re-)install."
eerror
eerror "Time passed since the last security update:  ${dhms_passed}"
eerror "Assumed use case(s):  ${mitigation_use_case}"
eerror
eerror "See metadata.xml for details to adjust MITIGATION_USE_CASE."
eerror
		die
	else
einfo "Time passed since the last security update:  ${dhms_passed}"
	fi
}

check_ulimit() {
	local current_ulimit=$(ulimit -n)
	local ulimit
	if use mold ; then
	# See issue #336 in the mold repo.
		ulimit=${ULIMIT:-16384}
	else
	# The final link uses lots of file descriptors.
		ulimit=${ULIMIT:-2048}
	fi

	if (( ${current_ulimit} < ${ulimit} )) ; then
eerror
eerror "The ulimit is too low and must be ${ulimit} or higher."
eerror
eerror "Expected ulimit:  ${ulimit}"
eerror "Actual ulimit:  ${current_ulimit}"
eerror
eerror "To fix, follow exactly these steps."
eerror
eerror "1.  Add/change /etc/security/limits.conf with the following lines:"
eerror "portage         soft    nofile      ${ulimit}"
eerror "portage         hard    nofile      ${ulimit}"
eerror "2.  Run \`ulimit -n ${ulimit}\`"
eerror "3.  Run \`emerge =${CATEGORY}/${PN}-${PVR}\`"
eerror
		die
	fi
}

setup_system_clang_paths() {
	local slot
	if use official ; then
		slot="${LLVM_VENDORED_SLOT}"
	elif ! use system-clang ; then
	# Clang (vendored)
		slot="${LLVM_VENDORED_SLOT}"
	else
	# Clang (system)
		slot="${LLVM_SYSTEM_SLOT}"
	fi

	LLVM_SLOT="${slot}"

einfo "PATH:  ${PATH} (Before)"
		export PATH=$(echo "${PATH}" \
			| tr ":" "\n" \
			| sed -e "/llvm/d" \
			| sed -e "/llvm-build/d" \
			| tr "\n" ":" \
			| sed -e "s|/opt/bin|/opt/bin:${BROOT}/usr/lib/llvm/${LLVM_SLOT}/bin:${PWD}/install/bin|g")
einfo "PATH:  ${PATH} (After)"
}

setup_vendor_clang_paths_pre() {
	# Sanitize/isolate before adding
	PATH=$(echo "${PATH}" | tr ":" $'\n' | sed -e "/llvm/d" | tr $'\n' ":")
	PATH=$(echo "${PATH}" | tr ":" $'\n' | sed -e "/llvm-build/d" | tr $'\n' ":")

einfo "PATH:  ${PATH} (Before)"
	export PATH="${BROOT}${CHROMIUM_TOOLCHAIN_PREFIX}/clang/bin:${PATH}"
	export PATH=$(echo "${PATH}" | sed -E -e "s|[:]+|:|g" -e "s|[:]$||g" -e "s|^[:]||g") # Sanitize
einfo "PATH:  ${PATH} (After)"
}

setup_vendor_clang_paths() {
	# Sanitize/isolate before adding
	PATH=$(echo "${PATH}" | tr ":" $'\n' | sed -e "/llvm/d" | tr $'\n' ":")
	PATH=$(echo "${PATH}" | tr ":" $'\n' | sed -e "/llvm-build/d" | tr $'\n' ":")

einfo "PATH:  ${PATH} (Before)"
	export PATH="${S}/third_party/llvm-build/Release+Asserts/bin:${PATH}"
	export PATH=$(echo "${PATH}" | sed -E -e "s|[:]+|:|g" -e "s|[:]$||g" -e "s|^[:]||g") # Sanitize
einfo "PATH:  ${PATH} (After)"
}

setup_vendored_rust_paths_pre() {
	local base_path="/usr/share/chromium/${PV}/toolchain/rust"
	export RUSTC="${base_path}/bin/rustc"
	export RUST_TYPE="vendored"
	export RUST_SLOT="${RUST_SLOT_VENDORED}" # Check every bump
	export LD_LIBRARY_PATH="${base_path}/lib:${LD_LIBRARY_PATH}"

	# Sanitize/isolate before adding
	PATH=$(echo "${PATH}" | tr ":" $'\n' | sed -e "/rust-toolchain/d" | tr $'\n' ":")
	PATH=$(echo "${PATH}" | tr ":" $'\n' | sed -e "\|/rust/bin|d" | tr $'\n' ":")
	PATH=$(echo "${PATH}" | tr ":" $'\n' | sed -e "/rust-bin/d" | tr $'\n' ":")

einfo "PATH:  ${PATH} (Before)"
	export PATH="${base_path}/bin:${PATH}"
	export PATH=$(echo "${PATH}" | sed -E -e "s|[:]+|:|g" -e "s|[:]$||g" -e "s|^[:]||g") # Sanitize
einfo "PATH:  ${PATH} (After)"
}

setup_vendored_rust_paths() {
	local base_path="${S}/third_party/rust-toolchain"
	export RUSTC="${base_path}/bin/rustc"
	export RUST_TYPE="vendored"
	export RUST_SLOT="${RUST_SLOT_VENDORED}" # Check every bump
	export LD_LIBRARY_PATH="${base_path}/lib:${LD_LIBRARY_PATH}"

	# Sanitize/isolate before adding
	PATH=$(echo "${PATH}" | tr ":" $'\n' | sed -e "/rust-toolchain/d" | tr $'\n' ":")
	PATH=$(echo "${PATH}" | tr ":" $'\n' | sed -e "\|/rust/bin|d" | tr $'\n' ":")
	PATH=$(echo "${PATH}" | tr ":" $'\n' | sed -e "/rust-bin/d" | tr $'\n' ":")

einfo "PATH:  ${PATH} (Before)"
	export PATH="${base_path}/bin:${PATH}"
	export PATH=$(echo "${PATH}" | sed -E -e "s|[:]+|:|g" -e "s|[:]$||g" -e "s|^[:]||g") # Sanitize
einfo "PATH:  ${PATH} (After)"
}

verify_system_rust() {
	local is_nightly=$("${RUSTC}" --version | grep -q "nightly")
	is_nightly=$(( "${?}" == 0 ? 1 : 0 ))

	if (( ${is_nightly} == 0 )) ; then
eerror "Only nightly Rust is currently supported."
eerror "Switch to live with \`eselect rust\`"
		die
	fi

	if "${RUSTC}" --version | grep -q -e "nightly" ; then
	# Same as Rust 1.96.0 timestamp
		local compatible_time=$(date --date="Feb 27, 2026 09:38:23 -0800" "+%s")

		local merge_time=0
		local pkg_name=""
		if [[ "${RUSTC}" =~ "rust-bin" ]] ; then
			merge_time=$(cat "/var/db/pkg/dev-lang/rust-bin-9999/BUILD_TIME")
			pkg_name="rust-bin"
		else
			merge_time=$(cat "/var/db/pkg/dev-lang/rust-9999/BUILD_TIME")
			pkg_name="rust"
		fi
		if (( ${merge_time} < ${compatible_time} )) ; then
eerror
eerror "The live merge time is old for ${pkg_name}."
eerror "Re-emerge =dev-lang/${pkg_name}-9999 or switch to Rust 1.96.0 or later to continue."
eerror
eerror "Merge time:  "$(date --date="@${merge_time}")
eerror "Compatible time:  >= "$(date --date="@${compatible_time}")
eerror
			die
		fi
	else
		local actual_pv=$("${RUSTC}" --version | cut -f 2 -d " ")
		if ver_test "${actual_pv}" "-ne" "${RUST_VER}" ; then
eerror "Switch Rust to ${RUST_VER}"
			die
		fi
	fi

einfo "Verifying rustc-dev"
	if has_version "~dev-lang/rust-${RUST_VER}" ; then
		local n=$(find "${BROOT}/usr/lib/rust/${RUST_VER}" -name "librustc_hir*" | wc -l)
		if (( ${n} == 0 )) ; then
eerror "Missing rustc-dev USE flag for dev-lang/rust or dev-lang/rust-bin"
eerror "Use the rust ebuild from either oiledmachine-overlay or bentoo overlay."
			die
		fi
	elif has_version "~dev-lang/rust-bin-${RUST_VER}" ; then
		local n=$(find "${BROOT}/opt/rust-bin-${RUST_VER}" -name "librustc_hir*" | wc -l)
		if (( ${n} == 0 )) ; then
eerror "Missing rustc-dev USE flag for dev-lang/rust or dev-lang/rust-bin"
eerror "Use the rust ebuild from either oiledmachine-overlay or bentoo overlay."
			die
		fi
	fi
}

verify_vendored_rust() {
einfo "RUSTC:  ${RUSTC}"
	"${RUSTC}" --version >/dev/null 2>&1 || die

	local rust_pv=$("${RUSTC}" --version | cut -f 2 -d " ")
einfo "Rust version:  ${rust_pv}"

einfo "Verifying rustc-dev"
	local n=$(find "${BROOT}/usr/share/chromium/${PV}/toolchain/rust/" -name "librustc_hir*" | wc -l)
	if (( ${n} == 0 )) ; then
eerror "Missing rustc-dev for vendored rust"
		die
	fi
}

# This replaces rust_pkg_setup.
# The rust eclass maximum LLVM cannot keep up with the LLVM requirement of Chromium.
setup_system_rust_paths() {
einfo "RUST_VER:  ${RUST_VER}"
	if has_version "~dev-lang/rust-${RUST_VER}" ; then
		local base_path="${BROOT}/usr/lib/rust/${RUST_VER}"
		export PATH="${base_path}/bin:${PATH}"
		export RUSTC="${base_path}/bin/rustc"
		export RUST_TYPE="source"
		export RUST_SLOT="${RUST_VER}"
		export LD_LIBRARY_PATH="${base_path}/lib:${LD_LIBRARY_PATH}"
	elif has_version "~dev-lang/rust-bin-${RUST_VER}" ; then
		local base_path="${BROOT}/opt/rust-bin-${RUST_VER}"
		export PATH="${base_path}/bin:${PATH}"
		export RUSTC="${base_path}/bin/rustc"
		export RUST_TYPE="binary"
		export RUST_SLOT="${RUST_VER}"
		export LD_LIBRARY_PATH="${base_path}/lib:${LD_LIBRARY_PATH}"
	fi
	if use system-rust && [[ -z "${RUSTC}" ]] ; then
eerror
eerror "RUSTC is not set."
eerror
eerror "The following implementations are currently only supported:"
eerror
eerror "USE=system-rust:  ~dev-lang/rust-${RUST_VER}, ~dev-lang/rust-bin-${RUST_VER}"
eerror "USE=-system-rust:  ${CATEGORY}/${PN}"
eerror
		die
	fi
}

has_all_hardening_flags() {
	local pkg="${1}"
	local F
	F=(
		"-O2"
		"-fno-delete-null-pointer-checks"
		"-fstrict-flex-arrays=3"
		"-ftrivial-auto-var-init=zero"
		"-fzero-call-used-regs=all"
		"-fwrapv"
	)

	local found_count=0
	local f
	for f in "${F[@]}" ; do
		if grep -q -e "${f}" "/var/db/pkg/${pkg}-"*"/CFLAGS" 2>/dev/null ; then
			found_count=$(( ${found_count} + 1 ))
		fi
	done

	# Transient execution CPU vulnerability mitigations
	# ID = Information Disclosure
	local found_count_id_mitigation=0
	if [[ "${tags}" =~ "sensitive-data" ]] ; then
		F=(
			"-fcf-protection=full"
			"-fhardened"
			"-mbranch-protection=pac-ret+bti"
			"-mbranch-protection=standard"
			"-mharden-sls=all"
			"-mretpoline"
			"-mindirect-branch=thunk"
			"-mindirect-branch=thunk-extern"
			"-mindirect-branch=thunk-inline"
			"-mfunction-return=thunk"
			"-mfunction-return=thunk-extern"
			"-mfunction-return=thunk-inline"
		)
		for f in "${F[@]}" ; do
			if grep -q -e "${f}" "/var/db/pkg/${pkg}-"*"/CFLAGS" 2>/dev/null ; then
				found_count_id_mitigation=$(( ${found_count_id_mitigation} + 1 ))
			fi
		done
	fi

	if [[ "${tags}" =~ "sensitive-data" ]] ; then
		if (( ${found_count} == 6 && ${found_count_id_mitigation} >= 1 )) ; then
			return 0
		fi
	else
		if (( ${found_count} == 6 )) ; then
			return 0
		fi
	fi
	return 1
}

verify_compiler_flags_hardening() {
	local L1=(
	#
	# Packages that are listed:
	#
	# 1.  Security-critical packages
	# 2.  Processes untrusted-data
	# 3.  Processes trusted-data
	# 4.  A shared library loaded during runtime into the following processes - browser, UI, rendering
	# 5.  Attack surface risks (sandbox escape potential, privilege gain, memory corruption potential)
	#
	#	"<use-flag>:<pkg>:<tags>"

	#
	# Understanding the problem of compiler hardening per process, ranked by
	# compiler hardening triage/remediation rank:
	#
	# 1. Renderer - sandboxed, has web content, limited privileges, security-critical
	# 2. GPU - sandboxed, security-critical
	# 3. Browser (aka broker) - unsanboxed, full privileges, security-critical
	# 4. Network - sandboxed, balanced
	# 5. Utility - sandboxed, task dependent privileges, balanced
	# 6. Audio/speech - sandboxed, balanced
	# 7. Zygote - unsandboxed, balanced
	# 8. Crashpad / crash handler - no or lightly sandboxed, balanced
	#
	# 1-3 should be remediated.
	#

	#
	# Ranks for triaging the attack surface.  The top most is critical.
	#
	# 1. mesa
	# 2. dbus
	# 3. wayland
	# 4. libx11
	# 5. xorg-server
	# 6. libdrm
	# 7. libva + backends
	# 8. libglvnd
	# 9. fontconfig, freetype, harfbuzz-ng
	# 10. gtk:4, gtk+:3, qt6
	# 11. wayland compositors
	#

	#
	# Manual hardening via per-package flags.
	# No ebuild available on the oiledmachine-overlay.
	#

		'!headless:media-libs/alsa-lib:manual,loaded-library'
		"accessibility:app-accessibility/at-spi2-core:manual,loaded-library,sensitive-data"		# Touches PII
		"ffmpeg-chromium:media-video/ffmpeg-chromium:manual,sensitive-data,untrusted-data"		# Touches PII
		"selinux:sys-libs/libselinux:manual,sensitive-data"
		"system-double-conversion:dev-libs/double-conversion:manual,untrusted-data"
		"system-libxnvctrl:x11-drivers/nvidia-drivers:manual"
		"system-openh264:media-libs/openh264:manual,sensitive-data,untrusted-data"			# PII
		"system-vulkan-memory-allocator:media-libs/VulkanMemoryAllocator:manual,untrusted-data"
		"wayland:dev-libs/wayland:manual"

	#
	# Hardened-by-default ebuilds available on the oiledmachine-overlay.
	#
	# The overlay adds the newer hardening flags which may be missing in the
	# default hardening compiler settings.
	#
		'!gtk4:x11-libs/gtk+:loaded-library,sensitive-data'
		'!headless:media-libs/libglvnd:untrusted-data'
		'!headless:x11-libs/cairo:sensitive-data'
		'!headless:x11-libs/gdk-pixbuf:untrusted-data'
		'!headless:x11-libs/libxkbcommon:sensitive-data'
		'!headless:x11-libs/pango:sensitive-data'
		"cups:net-print/cups:loaded-library,sensitive-data,untrusted-data"
		"firejail:sys-apps/firejail:untrusted-data"
		"gtk4:gui-libs/gtk:loaded-library,sensitive-data"
		"qt6:dev-qt/qtbase:sensitive-data"
		"screencast:media-video/pipewire:untrusted-data"
		"vaapi:media-libs/libva:loaded-library,untrusted-data"
		"X:x11-libs/libX11:sensitive-data"
		'X:x11-libs/libxcb:sensitive-data'
		"X:x11-base/xorg-server:sensitive-data"

		"unconditional:app-arch/bzip2:untrusted-data"
		"unconditional:dev-libs/expat:attack-surface-risk,untrusted-data"				# SVG, extensions
		"unconditional:dev-libs/glib:attack-surface-risk,sensitive-data"				# GNOME keyring
		"unconditional:dev-libs/nspr:sensitive-data"
		"unconditional:dev-libs/nss:sensitive-data,untrusted-data"
		#"unconditional:dev-util/spirv-tools:untrusted-data"						# RDEPEND of mesa, deferred to USE=system-spirv-tools
		"unconditional:media-libs/libglvnd:untrusted-data"						# RDEPEND of mesa
		"unconditional:media-libs/mesa:loaded-library,sensitive-data,untrusted-data"
		"unconditional:net-misc/curl:sensitive-data,untrusted-data"
		"unconditional:sys-apps/dbus:loaded-library,sensitive-data"					# Touches PII, keys to crown jewels
		"unconditional:virtual/zlib:untrusted-data"
		"unconditional:x11-libs/libdrm:loaded-library,attack-surface-risk"

	# system-* is marked security-critical by upstream in README.chromium.
		"system-abseil-cpp:dev-cpp/abseil-cpp:untrusted-data"
		"system-brotli:app-arch/brotli:untrusted-data"
		"system-crc32c:dev-libs/crc32c:untrusted-data"
		"system-clang:llvm-runtimes/libcxx:attack-surface-risk,untrusted-data"				# Processes untrusted web data (JS, HTML, CSS, images); HTTP headers, URL data
		"system-clang:llvm-runtimes/libcxxabi:attack-surface-risk"
		"system-dav1d:media-libs/dav1d:sensitive-data,untrusted-data"					# PII
		"system-ffmpeg:media-video/ffmpeg:sensitive-data,untrusted-data"				# Touches PII
		"system-flac:media-libs/flac:untrusted-data"
		"system-flatbuffers:dev-libs/flatbuffers:untrusted-data"
		"system-fontconfig:media-libs/fontconfig:untrusted-data"
		"system-freetype:media-libs/freetype:untrusted-data"
		"system-harfbuzz:media-libs/harfbuzz:loaded-library,sensitive-data"				# PII
		"system-highway:dev-cpp/highway:untrusted-data"
		"system-icu:dev-libs/icu:sensitive-data"							# PII
		"system-jsoncpp:dev-libs/jsoncpp:untrusted-data"
		"system-libaom:media-libs/libaom:sensitive-data,untrusted-data"					# PII
		"system-lcms:media-libs/lcms:untrusted-data"							# Processes untrusted ICC profiles from PDFs
		"system-libjpeg-turbo:media-libs/libjpeg-turbo:sensitive-data,untrusted-data"			# PII
		"system-libopenjpeg:media-libs/openjpeg:untrusted-data"
		"system-libpng:media-libs/libpng:sensitive-data,untrusted-data"					# PII
		"system-libusb:dev-libs/libusb:attack-surface-risk"
		"system-libvpx:media-libs/libvpx:sensitive-data,untrusted-data"					# PII
		"system-libwebp:media-libs/libwebp:sensitive-data,untrusted-data"				# PII
		"system-libxml:dev-libs/libxml2:untrusted-data"
		"system-libxslt:dev-libs/libxslt:untrusted-data"
		"system-libyuv:media-libs/libyuv:untrusted-data"
		"system-opus:media-libs/opus:untrusted-data"
		"system-protobuf:dev-libs/protobuf:untrusted-data"
		"system-re2:dev-libs/re2:sensitive-data,untrusted-data"
		"system-simdutf:dev-cpp/simdutf:attack-surface-risk,untrusted-data"
		"system-snappy:app-arch/snappy:sensitive-data,untrusted-data"					# PII
		"system-spirv-tools:dev-util/spirv-tools:untrusted-data"					# Website shaders for WebGPU and WebGL
		"system-sqlite:dev-db/sqlite:sensitive-data,untrusted-data"					# Browsing history, cookies, session tokens, credentials
		"system-woff2:media-libs/woff2:untrusted-data"
		"system-zlib:virtual/zlib:untrusted-data"
		"system-zstd:app-arch/zstd:untrusted-data"
	)

	local row
	for row in "${L1[@]}" ; do
		local u=$(echo "${row}" | cut -f 1 -d ":")
		local p=$(echo "${row}" | cut -f 2 -d ":")
		local tag=$(echo "${row}" | cut -f 3 -d ":")
		if [[ "${tag}" =~ "manual" ]] ; then
			if [[ "${u}" == "unconditional" ]] ; then
ewarn "The package ${p} must be manually security-critical hardened using per-package package.env.  Use the hardening flags from the build log."
			elif use "${u}" && ! has_all_hardening_flags "${p}" ; then
ewarn "The package ${p} must be manually security-critical hardened using per-package package.env.  Use the hardening flags from the build log."
			fi
		elif [[ "${u}" == "unconditional" ]] ; then
			local repo=$(cat "/var/db/pkg/${p}-"*"/repository" | sed -e "/oiledmachine-overlay/d" | head -n 1)
			if ! grep -q -e "oiledmachine-overlay" "${BROOT}/var/db/pkg/${p}-"*"/repository" ; then
ewarn "The package ${p}::${repo} may not be security-critical hardened.  Use the ${p}::oiledmachine-overlay ebuild instead."
			fi
		elif use "${u}" ; then
			if ! grep -q -e "oiledmachine-overlay" "${BROOT}/var/db/pkg/${p}-"*"/repository" ; then
				local repo=$(cat "/var/db/pkg/${p}-"*"/repository" | sed -e "/oiledmachine-overlay/d" | head -n 1)
ewarn "The package ${p}::${repo} may not be security-critical hardened.  Use the ${p}::oiledmachine-overlay ebuild instead."
			fi
		fi
	done

	local L2=(
		"dev-libs/weston"
		"gui-liri/liri-shell"
		"gui-wm/cage"
		"gui-wm/cagebreak"
		"gui-wm/dwl"
		"gui-wm/kiwmi"
		"gui-wm/hyprland"
		"gui-wm/labwc"
		"gui-wm/mangowc"
		"gui-wm/miracle-wm"
		"gui-wm/newm"
		"gui-wm/niri"
		"gui-wm/river"
		"gui-wm/sway"
		"gui-wm/waybox"
		"gui-wm/wayfire"
		"kde-plasma/kwin"
		"x11-wm/enlightenment"
		"x11-wm/mutter"
	)

	if use wayland ; then
		local found_compositor=0
		local x
		for x in "${L2[@]}" ; do
			if has_version "${x}" ; then
				found_compositor=1
ewarn "${x} must use security-critical hardened ebuilds or per-package package.env hardening.  Use the hardening flags from the build log."
			fi
		done

		if (( ${found_compositor} == 0 )) ; then
ewarn "Wayland compositors must use security-critical hardened ebuilds or per-package package.env hardening.  Use the hardening flags from the build log."
		fi
	fi

ewarn "Packages that interact with ${PN} (e.g. password managers, clipboard managers) must use security-critical hardened ebuilds or per-package package.env hardening.  Use the hardening flags from the build log."
}

check_thp_kernel_config() {
	linux-info_pkg_setup

einfo "Kernel version:  ${KV_MAJOR}.${KV_MINOR}"
einfo "CONFIG_PATH being reviewed:  $(linux_config_path)"

        if ! linux_config_src_exists ; then
eerror "Missing .config in /usr/src/linux"
        fi

	if ! linux_config_exists ; then
ewarn "Missing kernel .config file."
	fi

	CONFIG_CHECK="
		~TRANSPARENT_HUGEPAGE
	"

	WARNING_TRANSPARENT_HUGEPAGE="CONFIG_TRANSPARENT_HUGEPAGE could be enabled for V8 [JavaScript engine] memory access time reduction.  For webservers, music production, realtime, it should be kept disabled."

	check_extra_config
}

_check_gn_file_count() {
	local tc_count_actual_gn=$(cat "${CHROMIUM_TOOLCHAIN_PREFIX}/gn-file-count")
	local tc_count_expected_gn=${TC_COUNT_EXPECTED_GN}
	if (( ${tc_count_actual_gn} != ${tc_count_expected_gn} )) ; then
ewarn
ewarn "The emerge package manager may have overpruned."
ewarn
ewarn "Actual file count (gn):  ${tc_count_actual_gn}"
ewarn "Expected file count (gn):  ${tc_count_expected_gn}"
ewarn
	fi
}

_check_clang_file_count() {
	if ! use system-clang ; then
		local tc_count_actual_clang=$(cat "${CHROMIUM_TOOLCHAIN_PREFIX}/clang-file-count")
		local tc_count_expected_clang=${TC_COUNT_EXPECTED_CLANG}
		if (( ${tc_count_actual_clang} != ${tc_count_expected_clang} )) ; then
ewarn
ewarn "The emerge package manager may have overpruned."
ewarn
ewarn "Actual file count (clang):  ${tc_count_actual_clang}"
ewarn "Expected file count (clang):  ${tc_count_expected_clang}"
ewarn
		fi
	fi
}

_check_rust_file_count() {
	if ! use system-rust ; then
		local tc_count_actual_rust=$(cat "${CHROMIUM_TOOLCHAIN_PREFIX}/rust-file-count")
		local tc_count_expected_rust=${TC_COUNT_EXPECTED_RUST}
		if (( ${tc_count_actual_rust} != ${tc_count_expected_rust} )) ; then
ewarn
ewarn "The emerge package manager may have overpruned."
ewarn
ewarn "Actual file count (rust):  ${tc_count_actual_rust}"
ewarn "Expected file count (rust):  ${tc_count_expected_rust}"
ewarn
ewarn
		fi
	fi
}

_check_source_file_count() {
	local sources_count_actual=$(cat "${CHROMIUM_SOURCES_PREFIX}/file-count")
	local sources_count_expected=${SOURCES_COUNT_EXPECTED}
	if (( ${sources_count_actual} != ${sources_count_expected} )) ; then
ewarn
ewarn "The emerge package system may have overpruned."
ewarn "The chromium-sources file count is not the same.  Please re-emerge the chromium-sources package."
ewarn
ewarn "Actual file count:  ${sources_count_actual}"
ewarn "Expected file count:  ${sources_count_expected}"
ewarn
	fi
}

_is_system_libcxx() (
	if eselect profile list | grep -q -e "llvm.*[*]" ; then
		return 0
	else
		return 1
	fi
)

_is_system_libstdcxx() (
	if eselect profile list | grep -q -e "llvm.*[*]" ; then
		return 1
	else
		return 0
	fi
)

pkg_setup() {
ewarn "This ebuild is still under maintenance."
	if [[ "${MAINTENANCE_MODE}" == "1" || "${GEN_LICENSE_FILE}" == "1" ]] && [[ "${OILEDMACHINE_OVERLAY_MAINTAINER:-0}" == "0" ]] ; then
eerror "The ebuild patch update is still incomplete"
		die
	fi

	dhms_start
	check-compiler-switch_start

	python-single-r1_pkg_setup

	# The emerge package system will over prune when it should not when it
	# uses the mv merge technique with sandbox disabled.

	_check_gn_file_count
	_check_clang_file_count
	_check_rust_file_count
	_check_source_file_count

einfo "Release channel:  Stable"
	if [[ -n "${MITIGATION_URI}" ]] ; then
einfo "Security announcement date:  ${MITIGATION_DATE}"
einfo "Security fixes applied:  ${MITIGATION_URI}"
	fi
	vf_show
	_check_ram_and_storage_space

	if is-flagq '-Oshit' && ! use official ; then
einfo "Detected -Oshit in cflags."
		OSHIT_OPTIMIZED=1
		replace-flags '-Oshit' '-O1'
	else
		if use official ; then
eerror "-Oshit is only available for official USE flag disabled."
eerror "Either remove the official USE flag or remove the -Oshit CFLAG."
			die
		fi
ewarn "-Oshit is missing in cflags for build speed optimized build.  See metadata.xml or \`epkginfo -x =${CATEGORY}/${P}::oiledmachine-overlay\` for details."
		OSHIT_OPTIMIZED=0
	fi

	if use official ; then
		filter-flags "-Oshit"
	fi

	if use kernel_linux ; then
		web-kernel-config_setup
		check_thp_kernel_config
		chromium_suid_sandbox_check_kernel_config
	fi

	if ! use amd64 && [[ "${USE}" =~ "cfi" ]] ; then
ewarn
ewarn "All variations of the cfi USE flags are not defaults for this platform."
ewarn "Disable them if problematic."
ewarn
	fi

	local cprefix
	if tc-is-cross-compiler ; then
		cprefix="${CBUILD}"
	else
		cprefix="${CHOST}"
	fi

	# Do checks here because of references to tc-is-clang in src_prepare.
	export CC=$(tc-getCC)
	export CXX=$(tc-getCXX)
	export CPP=$(tc-getCPP)

	if use system-clang ; then
		setup_system_clang_paths
	else
		setup_vendor_clang_paths_pre
	fi

	if use system-rust ; then
		setup_system_rust_paths
	else
		setup_vendored_rust_paths_pre
	fi

	# We are always using Clang.
	if use system-clang ; then
		_use_system_clang
	else
		_use_vendor_clang
	fi
	strip-unsupported-flags

	if [[ "${MAINTENANCE_MODE}" == "1" ]] ; then
		if [[ -z "${MY_OVERLAY_DIR}" ]] ; then
# For updating license file
eerror
eerror "You need to set MY_OVERLAY_DIR as a per-package envvar to the base path"
eerror "of your overlay or local repo.  The base path should contain all the"
eerror "overlay's categories."
eerror
			die
		fi
	fi

	if use vaapi && ( use x86 || use amd64 ) ; then
		:
	elif use vaapi ; then
ewarn
ewarn "VA-API is not enabled by default for this arch.  Please disable it if"
ewarn "problems are encountered."
ewarn
	fi

einfo
einfo "To remove the hard USE mask for the builtin pgo profile:"
einfo
einfo "  mkdir -p \"${EROOT}/etc/portage/profile\""
einfo "  echo \"www-client/chromium -pgo\" >> \"${EROOT}/etc/portage/profile/package.use.mask\""
einfo

einfo
einfo "To override the distro hard mask for ffmpeg5 do the following:"
einfo
einfo "  mkdir -p \"${EROOT}/etc/portage/profile\""
einfo "  echo \"www-client/chromium -system-ffmpeg\" >> \"${EROOT}/etc/portage/profile/package.use.mask\""
einfo

	local a
	for a in $(multilib_get_enabled_abis) ; do
		NABIS=$((${NABIS} + 1))
	done

	( use system-dav1d || use system-libaom ) && cflags-depends_check
	node_setup
	check_security_expire
	check_ulimit

	if use official ; then
	# Upstream default
	# 5% performance penalty, SSP-basic, performance-critical
		CFLAGS_HARDENED_SSP_LEVEL="1"
	else
	# Overlay default
	# 10% performance penalty, SSP-strong, security-critical
		CFLAGS_HARDENED_SSP_LEVEL="2"
	fi

einfo "CC:  ${CC}"
einfo "CXX:  ${CXX}"
	libcxx-slot_verify
	libstdcxx-slot_verify

	local x
	for x in "${HAS_CXX[@]/-}" ; do
		if use "${x}" ; then
	# It is possible for package to not be CFI protected.
			if eselect profile show 2>/dev/null | grep -q "llvm" ; then
ewarn "Enabling ${x} could weaken the security or have C++ library compatibility issues."
			else
ewarn "Enabling ${x} could weaken the security or have C++ library compatibility issues."
			fi
		fi
	done

	for x in "${HAS_NO_CXX[@]/-}" ; do
		if use "${x}" ; then
ewarn "Enabling ${x} could weaken the security."
		fi
	done

	if use system-rust ; then
einfo "Rust compiler:  Rust (system)"
		setup_system_rust_paths
		verify_system_rust
		if [[ "${RUSTC}" =~ "rust-bin" ]] ; then
	# It is possible that the prebuilt is a trojanized compiler.
ewarn "Using the prebuilt Rust could weaken the security."
		fi
	else
einfo "Rust compiler:  Rust (vendored)"
	# It is possible that the prebuilt is a trojanized compiler.
ewarn "Disabling system-rust could weaken the security or privacy."
		setup_vendored_rust_paths_pre
		verify_vendored_rust
	fi

	if use openh264 && ! use system-openh264 ; then
	# Prebuilt OpenH64
	# Contains BLOB(s) which may fingerprint user, or not fully hardened
ewarn "Enabling openh264 and disabling system-openh264 could weaken the security or privacy."
	fi

	if use widevine ; then
	# Contains BLOB(s) which may fingerprint user, or perform data collection, or not fully hardened, or have a backdoor DoS
ewarn "Enabling widevine could weaken the security or privacy."
	fi

	if in_iuse "cromite" && use cromite ; then
		:
	elif in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		:
	else
ewarn "The default DNS servers and settings could weaken the privacy."
	fi

einfo "RUSTC:  ${RUSTC}"
	"${RUSTC}" --version >/dev/null 2>&1 || die

	local rust_pv=$("${RUSTC}" --version | cut -f 2 -d " ")
einfo "Rust version:  ${rust_pv}"

	verify_compiler_flags_hardening
	chkl_check_many_timestamps

	sandbox-changes_no_network_sandbox "To download the Crubit cargo crates.  Crubit is a bindings generator for interoperability between C++ and Rust."
	if [[ "${FEDORA_PATCHSET}" == "1" ]] ; then
		sandbox-changes_no_network_sandbox "To download the Fedora patchset for security fixes"
	fi
	if [[ "${ALPINE_PATCHSET}" == "1" ]] ; then
		sandbox-changes_no_network_sandbox "To download the Alpine patchset for musl support"
	fi

	if use elibc_musl ; then
ewarn "musl support is untested.  Fork ebuild and modify patches.  Set ALPINE_PATCHSET=1"
	fi

	if _is_system_libcxx ; then
einfo "C++ Standard Library used as the systemwide default:   libc++ (system)"
	else
ewarn "C++ Standard Library used as the systemwide default:   libstdc++ (system)"
	fi
}

src_unpack() {
	# In Chromium 126, upstream decided to change the way that the rust
	# toolchain is packaged, so now we get a fancy src_unpack function to
	# ensure that we don't accidentally unpack one toolchain over the other.
	# The addtional control over over unpacking also helps us ensure that GN
	# doesn't try and use some bundled tool (like bindgen) instead of the
	# system package by just not unpacking it unless we're using the bundled
	# toolchain.
	mkdir -p "${S}" || die


	# Unpack the patches first so we can know the implicit patch order and allow for manual patch review before patching.
	if [[ "${ARCH_PATCHSET}" == "1" ]] ; then
		unpack "chromium-arch-patchset-${ARCH_PATCHSET_VER}-${ARCH_PATCHSET_REV}.tar.gz"
	fi
	if [[ "${COPIUM_PATCHSET}" == "1" ]] ; then
		unpack "copium-${COPIUM_VER}.tar.gz"
	fi
	if [[ "${DEBIAN_PATCHSET}" == "1" ]] ; then
		unpack "chromium-debian-patchset-${DEBIAN_PATCHSET_VER}-${DEBIAN_PATCHSET_REV}${DEBIAN_PATCHSET_TAG}.tar.gz"
	fi
	if [[ "${OPENPOWER_PATCHSET}" == "1" ]] ; then
		unpack "chromium-openpower-patches-${OPENPOWER_PATCHES_COMMIT:0:7}.tar.gz"
	fi
	if [[ "${FEDORA_PATCHSET}" == "1" ]] ; then
		EGIT_BRANCH="${FEDORA_PATCHSET_BRANCH}"
		EGIT_CHECKOUT_DIR="${WORKDIR}/fedora-patchset"
		EGIT_COMMIT="${FEDORA_PATCHSET_COMMIT}"
		EGIT_REPO_URI="https://src.fedoraproject.org/rpms/chromium.git"
		git-r3_fetch
		git-r3_checkout
	fi
	if [[ "${ALPINE_PATCHSET}" == "1" ]] ; then
		EGIT_BRANCH="${ALPINE_PATCHSET_BRANCH}"
		EGIT_CHECKOUT_DIR="${WORKDIR}/alpine-patchset"
		EGIT_COMMIT="${ALPINE_PATCHSET_COMMIT}"
		EGIT_REPO_URI="https://github.com/alpinelinux/aports.git"
		git-r3_fetch
		git-r3_checkout
	fi

	if in_iuse "cromite" && use cromite ; then
		unpack "cromite-${CROMITE_VER}-${CROMITE_ID}.tar.gz"
	fi

	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		unpack "ungoogled-chromium-${UNGOOGLED_CHROMIUM_VER}.tar.gz"
	fi

	#die # For reviewing and updating patch sections.

einfo "Copying Chromium sources to ${S} ..."
einfo "Start time:  "$(date)

	copy_sources_method_0() {
	# Without progress indicator
		if [[ "${DOWNLOAD_FLAVOR}" == "tarball-lite" ]] ; then
ewarn "This recursive copy will take ~70 minutes on laptop HDD, ~35 minutes on desktop HDD, ~10 minutes on SATA SSD, ~4 minutes on NVMe SSD." # Dec 2026
		elif [[ "${DOWNLOAD_FLAVOR}" =~ ("depot_tools"|"tarball-full") ]] ; then
ewarn "This recursive copy will take ~212 minutes on laptop HDD, ~106 minutes on desktop HDD, ~20 minutes on SATA SSD, ~8 minutes on NVMe SSD." # Dec 2026, estimate
		fi
		time cp -aT "${CHROMIUM_SOURCES_PREFIX}" "${S}" || die
	}

	copy_sources_method_1() {
	# With progress percent, transfer speed, ETA (Estimated Time of Arrival)
		if [[ "${DOWNLOAD_FLAVOR}" == "tarball-lite" ]] ; then
ewarn "This recursive copy will take ~46 minutes on laptop HDD, ~23 minutes on desktop HDD, ~4 minutes on SATA SSD, ~2 minutes on NVMe SSD." # Dec 2026
		elif [[ "${DOWNLOAD_FLAVOR}" =~ ("depot_tools"|"tarball-full") ]] ; then
ewarn "This recursive copy will take ~140 minutes on laptop HDD, ~70 minutes on desktop HDD, ~8 minutes on SATA SSD, ~4 minutes on NVMe SSD." # Dec 2026
		fi
		time rsync -a --info=progress2 --no-inc-recursive \
			"${CHROMIUM_SOURCES_PREFIX}/" "${S}/" \
			|| die
	}

	copy_sources_method_1

einfo "End time:  "$(date)
	export PATH="${CHROMIUM_TOOLCHAIN_PREFIX}/gn/out:${PATH}" # Adds gn to PATH.

	if [[ "${DOWNLOAD_FLAVOR}" =~ "depot_tools" ]] ; then
	# See purge_directories in https://source.chromium.org/chromium/chromium/tools/build/+/main:recipes/recipes/publish_tarball.py;l=416
einfo "Removing some dirs to mimic tarball-lite to reduce ebuild changes ..."
		rm -rf "${S}/build/linux/debian_bullseye_amd64-sysroot" || true
		rm -rf "${S}/build/linux/debian_bullseye_i386-sysroot" || true
		if use system-clang ; then
			rm -rf "${S}/third_party/llvm" || true
			rm -rf "${S}/third_party/llvm-build" || true
			rm -rf "${S}/third_party/llvm-build-tools" || true
		fi
		if use system-go ; then
			rm -rf "${S}/third_party/dawn/tools/golang" || true
		fi
		if use system-node ; then
			rm -rf "${S}/third_party/node/linux" || true
		fi
		if use system-rust ; then
			rm -rf "${S}/third_party/rust-toolchain" || true
		fi
	fi

	if ! use official ; then
	# simdutf 7.x -> 9.x update
	# Mitigate HO, OF, IV
einfo "Updating to simdutf ${SIMDUTF_PV} ..."
		local simdutf_basedir="${WORKDIR}/simdutf-singleheader-${SIMDUTF_PV}"
		mkdir -p "${simdutf_basedir}" || true
		pushd "${simdutf_basedir}" >/dev/null 2>&1 || die
			unpack "simdutf-singleheader-${SIMDUTF_PV}.zip"
		popd >/dev/null 2>&1 || die
		cp -a \
			"${simdutf_basedir}/simdutf.h" \
			"${simdutf_basedir}/simdutf.cpp" \
			"${S}/third_party/simdutf" \
			|| die
	fi

einfo "Preparing Rust now to download Crubit in unpack phase ..."
	rm -rf "${S}/third_party/rust-toolchain"
	if use system-rust ; then
einfo "Symlinking system's Rust for portability ..."
		mkdir -p "${S}/third_party/rust-toolchain"
		cat "${CHROMIUM_TOOLCHAIN_PREFIX}/rust/VERSION" > "${S}/third_party/rust-toolchain/VERSION" || die
		cat "${CHROMIUM_TOOLCHAIN_PREFIX}/rust/INSTALLED_VERSION" > "${S}/third_party/rust-toolchain/INSTALLED_VERSION" || die
		"${RUSTC}" --version >/dev/null 2>&1 || die
		local base_path=$(get_rust_base_path)
		ln -s "${base_path}/bin" "${S}/third_party/rust-toolchain/bin" || die
		ln -s "${base_path}/lib" "${S}/third_party/rust-toolchain/lib" || die
	else
einfo "Copying vendored Rust for reproducible builds and security ..."
		dep_prepare_cp "${CHROMIUM_TOOLCHAIN_PREFIX}/rust" "${S}/third_party/rust-toolchain" || die
	fi

	# Rust >= 1.101.0 < 1.102.0 required at this time (Dec 2026)
einfo "Verifying Rust path requirement ..."
	ls "${S}/third_party/rust-toolchain/lib/rustlib/src/rust/library/alloc/src/byte_str.rs" || die "Fails the build script check for Rust"

	# The tarball method doesn't work which is missing Cargo.toml.
	# This must go after Chromium sources copy into ${S} and Rust setup.
einfo "Downloading Crubit ..."
	EGIT_BRANCH="main"
	EGIT_CHECKOUT_DIR="${S}/third_party/rust-toolchain/crubit/lib/third_party/crubit"
	EGIT_COMMIT="${CRUBIT_COMMIT}"
	EGIT_REPO_URI="https://github.com/google/crubit.git"
	git-r3_fetch
	git-r3_checkout

	pushd "${S}/third_party/rust-toolchain/crubit/lib/third_party/crubit" >/dev/null 2>&1 || die
einfo "Downloading Crubit cargo packages ..."
		edo cargo fetch --locked --target "host-tuple"
	popd >/dev/null 2>&1 || die

	if use test ; then
	# This just contains a bunch of font files that need to be unpacked (or
	# moved) to the correct location.
		local testfonts_dir="${WORKDIR}/${P}/third_party/test_fonts/test_fonts"
		local testfonts_tar="${DISTDIR}/chromium-testfonts-${TEST_FONT:0:10}.tar.gz"
einfo "Unpacking test fonts ..."
		tar xf "${testfonts_tar}" -C "${testfonts_dir}" \
			|| die "Failed to unpack testfonts"
	fi

	if [[ "${EXTERNAL_V8}" == "1" ]] ; then
einfo "Replacing vendored V8 with external V8."
einfo "V8 version:  ${V8_VER}"
		unpack "v8-${V8_VER}.tar.gz"
		rm -rf "${S}/v8" || die
		mv "${WORKDIR}/v8-${V8_VER}" "${S}/v8" || die
	fi
}

is_generating_credits() {
	if [[ "${GEN_LICENSE_FILE}" == "1" ]] ; then
		return 0
	else
		return 1
	fi
}

# test_fonts compatibility for system's Fontconfig
apply_gentoo_patchset_1() {
	[[ "${GENTOO_PATCHSET}" == "1" ]] || return

	use system-fontconfig || return

	# So many fontconfig magic numbers to cover
	# TODO: once upstream roll to 2.18.2+ set that as our minimum and remove this logic.
	# <=2.17.1 -> 9
	# >2.17.1 && <2.18.2 -> 11
	# >=2.18.2 -> 12
	local fontconfig_cache_magic=9
	if has_version ">=media-libs/fontconfig-2.18.2"; then
		fontconfig_cache_magic=12
	elif has_version ">media-libs/fontconfig-2.17.1"; then
		fontconfig_cache_magic=11
	fi

	sed -E -i \
		-e "s#(fb5c91b2895aa445d23aebf7f9e2189c-le64\.cache-)(9|10|11|12)#\1${fontconfig_cache_magic}#g" \
		"third_party/test_fonts/fontconfig/BUILD.gn" \
		|| die "Failed to set fontconfig cache magic in BUILD.gn"

	sed -E -i \
		-e "s#(kCacheKey \+ \"/-le64\.cache-)(9|10|11|12)(\")#\1${fontconfig_cache_magic}\3#g" \
		-e "s#(kCacheKey \+ \"-le64\.cache-)(9|10|11|12)(\")#\1${fontconfig_cache_magic}\3#g" \
		"third_party/test_fonts/fontconfig/generate_fontconfig_caches.cc" \
		|| die "Failed to set fontconfig cache magic in generate_fontconfig_caches.cc"
}

# For compatibility with system's rustfmt
change_rustfmt_suffix() {
	use system-rust || return
	[[ -z "${RUST_SLOT}" ]] && die "QA:  RUST_SLOT is not initalized."

	# We can't rely on the eselect'd Rust to actually include rustfmt, so
	# we'll point to the selected slot specifically.
	local suffix=""
	if [[ "${RUST_TYPE}" == "binary" ]]; then
		suffix="-bin-${RUST_SLOT}"
	else
		suffix="-${RUST_SLOT}"
	fi
	sed -i "s|/bin/rustfmt|/bin/rustfmt${suffix}|g" \
		"build/rust/rust_bindgen_generator.gni" \
		|| die "Failed to update rustfmt path"
}

# compiler/toolchain patches
apply_gentoo_patchset_3() {
	[[ "${GENTOO_PATCHSET}" == "1" ]] || return
	change_rustfmt_suffix
}

apply_alpine_patchset() {
	[[ "${ALPINE_PATCHSET}" == "1" ]] || return
einfo "Applying the Alpine patchset ..."
	local base_path="${WORKDIR}/alpine-patchset/community/chromium/"

	local actual_version=""
	local expected_version="${ALPINE_PATCHSET_VER}"
	if ! grep -E "pkgver=${expected_version}" "${base_path}/APKBUILD" >/dev/null 2>&1 ; then
		actual_version=$(grep -E "pkgver=[0-9.]+" "${base_path}/APKBUILD" | cut -f 2 -d "=")
eerror "Rejected the Alpine patchset.  Version out of range."
eerror "Actual version:  ${actual_version}"
eerror "Expected version:  ${expected_version}"
		die
	else
einfo "Applying the Alpine patchset ..."
	fi

	PATCHES+=(
# DO NOT ENABLE ALL PATCHES!
# ENABLE ONLY MINIMAL REQUIRED TO BUILD.

# Keep in sync with https://github.com/alpinelinux/aports/blob/master/community/chromium/APKBUILD

# TODO:  finish

#"${base_path}/compiler.patch"						# TODO rework for G23, it needs the Rust targets patch hunks changed, equivalent to clang22.patch in Debian patchset
"${base_path}/disable-dns_config_service.patch"
"${base_path}/disable-failing-tests.patch"
"${base_path}/fix-ffmpeg-codec-list.patch"
"${base_path}/fstatat-32bit.patch"
"${base_path}/gdbinit.patch"
"${base_path}/headless-shell-no-license.patch"
"${base_path}/musl-conditional-tkill.patch"
"${base_path}/musl-sandbox.patch"
"${base_path}/musl-tid-caching.patch"
"${base_path}/net-test-no-vpython.patch"
"${base_path}/net-test-pyws3-py3.12.patch"
"${base_path}/no-execinfo.patch"
"${base_path}/no-mallinfo.patch"
"${base_path}/no-res-ninit-nclose.patch"
"${base_path}/no-sandbox-settls.patch"
"${base_path}/partalloc-no-tagging-arm64.patch"
"${base_path}/pvalloc.patch"
"${base_path}/temp-failure-retry.patch"
	)
}

apply_arch_patchset() {
	[[ "${ARCH_PATCHSET}" == "1" ]] || return
einfo "Applying the Arch patchset ..."

	local base_path="${WORKDIR}/chromium-${ARCH_PATCHSET_VER}-${ARCH_PATCHSET_REV}"
	PATCHES+=(

# DO NOT ENABLE ALL PATCHES!
# ENABLE ONLY MINIMAL REQUIRED TO BUILD.

# See PKGBUILD for patch order.

#"${base_path}/chromium-138-nodejs-version-check.patch"
#"${base_path}/chromium-147-rust-1.95-bytemuck.patch"
#"${base_path}/chromium-152-unbundle-minizip-undo-unicode.patch"
#"${base_path}/chromium-152-unbundle-opus-devtools.patch"
#"${base_path}/chromium-155-use-system-esbuild.patch"
"${base_path}/chromium-158-isolatedDeclarations.patch"					# For fixing build errors
"${base_path}/chromium-158-revert-gn-check-includes.patch"				# For pre-build step ; patching issues
#"${base_path}/chromium-159-libdrm-includes.patch"
#"${base_path}/enable-widevine-arm64.patch"
"${base_path}/chromium-145-fix-SYS_SECCOMP.patch"					# Enabled like MJ patchset
#"${base_path}/chromium-150-revert-avx-flag-change.patch"
#"${base_path}/chromium-153-hermetic-python.patch"
#"${base_path}/chromium-153-iamf-tools-unbundled-opus.patch"
$(use system-typescript && echo "${base_path}/chromium-157-typescript.patch")		# Unvendor, use system's tsc for portability
#"${base_path}/compiler-rt-adjust-paths.patch"
#"${base_path}/increase-fortify-level.patch"
"${base_path}/use-oauth2-client-switches-as-default.patch"				# Enabled like MJ patchset
#"${base_path}/glibc-2.42-baud-rate-fix.patch"
	)
}

apply_debian_patchset() {
	[[ "${DEBIAN_PATCHSET}" == "1" ]] || return
einfo "Applying the Debian patchset ..."

# DO NOT ENABLE ALL PATCHES!
# ENABLE ONLY MINIMAL REQUIRED TO BUILD.

	local base_path="${WORKDIR}/chromium-debian-${DEBIAN_PATCHSET_VER}-${DEBIAN_PATCHSET_REV}${DEBIAN_PATCHSET_TAG}/debian/patches"

	PATCHES+=(
# From `grep -r -e "^fixes/" /var/tmp/portage/www-client/chromium-159.0.8154.112/work/chromium-debian-156.0.8078.149-1/debian/patches/series`
#"${base_path}/fixes/ps-print.patch"
#"${base_path}/fixes/widevine-locations.patch"
"${base_path}/fixes/rust-clanglib.patch"				# Original used in MJ, Fedora patchsets
#"${base_path}/fixes/material-utils.patch"
#"${base_path}/fixes/gentoo-stylesheet.patch"
#"${base_path}/fixes/libcpp-headers.patch"
#"${base_path}/fixes/memory-allocator-dcheck-assert-fix.patch"
#"${base_path}/fixes/predictor-denial-of-service.patch"
#"${base_path}/fixes/fix-assert-in-vnc-sessions.patch"
#"${base_path}/fixes/armhf-timespec.patch"
#"${base_path}/fixes/updater-test.patch"
#"${base_path}/fixes/armhf-no-thumb.patch"
#"${base_path}/fixes/armhf-icf.patch"
#"${base_path}/fixes/libpng-testonly.patch"
#"${base_path}/fixes/autofill-binarypb.patch"
#"${base_path}/fixes/bindgen-paths.patch"
#"${base_path}/fixes/swiftshader-dependencies.patch"
#"${base_path}/fixes/bytemuck.patch"
#"${base_path}/fixes/arm-logging.patch"
#"${base_path}/fixes/only-address-sanitizer.patch"
#"${base_path}/fixes/tsc-split-comp.patch"
#"${base_path}/fixes/crubit.patch"
#"${base_path}/fixes/verification-tokens.patch"
	)

# For using system-libs instead
# Only enable if build breakage.
	PATCHES+=(
# From `grep "^system/" /var/tmp/portage/www-client/chromium-159.0.8154.112/work/chromium-debian-156.0.8078.149-1/debian/patches/series`
#"${base_path}/system/golang.patch"
#"${base_path}/system/icu-shim.patch"
#"${base_path}/system/jpeg.patch"
#"${base_path}/system/openjpeg.patch"
#"${base_path}/system/opus.patch"
#"${base_path}/system/rapidjson.patch"
#"${base_path}/system/rollup.patch"					# There is a device dependent .node and device independent .wasm file.
#"${base_path}/system/llvm.patch"
#"${base_path}/system/python.patch"
#"${base_path}/system/tsc.patch"
#"${base_path}/system/tsc2.patch"
#"${base_path}/system/node-ts.patch"
	)

	# LLVM support like G23 distro patchset.
	PATCHES+=(
# From `grep -r -e "^llvm-22" /var/tmp/portage/www-client/chromium-159.0.8154.112/work/chromium-debian-156.0.8078.149-1/debian/patches/series`
# Testing all disabled since same llvm slot
#"${base_path}/llvm-22/ignore-for-ubsan.patch"				# Equivalent to cr149-ubsan-feature.patch in MJ patchset
#"${base_path}/llvm-22/clang22.patch"					# Equivalent to cr147-disable-fno-lifetime-dse.patch and cr151-fdiagnostics-show-inlining-chain.patch in MJ patchset, equivalent to compiler.patch.
									# Using chromium-159.0.8154.58-clang22.patch
#"${base_path}/llvm-22/clone-traits.patch"
#"${base_path}/llvm-22/const-profile.patch"
#"${base_path}/llvm-22/keyfactory.patch"
#"${base_path}/llvm-22/raw-ref-map-find.patch"
#"${base_path}/llvm-22/shut-up-clang.patch"
	)

	if [[ "${CHOST}" =~ "powerpc64le" && "${PPC64_PATCHSET_PROVIDER}" == "debian" ]] && use ppc64 ; then
#From `grep -r -e "^ppc64le" /var/tmp/portage/www-client/chromium-159.0.8154.112/work/chromium-debian-156.0.8078.149-1/debian/patches/series`
		PATCHES+=(
"${base_path}/ppc64le/sandbox/0001-sandbox-Enable-seccomp_bpf-for-ppc64.patch"
"${base_path}/ppc64le/sandbox/0009-sandbox-ignore-byte-span-error.patch"
"${base_path}/ppc64le/third_party/0001-third_party-angle-Include-missing-header-cstddef-in-.patch"
"${base_path}/ppc64le/third_party/0001-Add-PPC64-support-for-boringssl.patch"
"${base_path}/ppc64le/third_party/0001-third_party-libvpx-Disable-vsx-on-ppc64.patch"
"${base_path}/ppc64le/third_party/0001-third_party-libvpx-Properly-generate-gni-on-ppc64.patch"
"${base_path}/ppc64le/third_party/0001-third_party-pffft-Include-altivec.h-on-ppc64-with-SI.patch"
"${base_path}/ppc64le/third_party/0001-swiftshader-fix-build.patch"
"${base_path}/ppc64le/third_party/0002-Add-PPC64-generated-files-for-boringssl.patch"
"${base_path}/ppc64le/third_party/0002-third_party-lss-kernel-structs.patch"
"${base_path}/ppc64le/webrtc/Rtc_base-system-arch.h-PPC.patch"
"${base_path}/ppc64le/third_party/0004-third_party-crashpad-port-curl-transport-ppc64.patch"
"${base_path}/ppc64le/workarounds/HACK-third_party-libvpx-use-generic-gnu.patch"
"${base_path}/ppc64le/workarounds/HACK-debian-clang-disable-base-musttail.patch"
"${base_path}/ppc64le/workarounds/HACK-debian-clang-disable-pa-musttail.patch"
"${base_path}/ppc64le/libaom/0001-Add-ppc64-target-to-libaom.patch"
"${base_path}/ppc64le/libaom/0001-Add-pregenerated-config-for-libaom-on-ppc64.patch"
"${base_path}/ppc64le/third_party/0002-third_party-libvpx-Remove-bad-ppc64-config.patch"
"${base_path}/ppc64le/third_party/0003-third_party-libvpx-Add-ppc64-generated-config.patch"
"${base_path}/ppc64le/third_party/0003-third_party-ffmpeg-Add-ppc64-generated-config.patch"
"${base_path}/ppc64le/third_party/0004-third_party-libvpx-work-around-ambiguous-vsx.patch"
"${base_path}/ppc64le/third_party/0001-add-xnn-ppc64el-support.patch"
"${base_path}/ppc64le/third_party/0002-regenerate-xnn-buildgn.patch"
"${base_path}/ppc64le/third_party/skia-vsx-instructions.patch"
"${base_path}/ppc64le/breakpad/0001-Implement-support-for-ppc64-on-Linux.patch"
"${base_path}/ppc64le/crashpad/0001-Implement-support-for-PPC64-on-Linux.patch"
"${base_path}/ppc64le/third_party/0001-Force-baseline-POWER8-AltiVec-VSX-CPU-features-when-.patch"
"${base_path}/ppc64le/fixes/fix-rustc.patch"
"${base_path}/ppc64le/fixes/fix-rust-linking.patch"
"${base_path}/ppc64le/fixes/fix-breakpad-compile.patch"
"${base_path}/ppc64le/fixes/fix-page-allocator-overflow.patch"
"${base_path}/ppc64le/fixes/fix-different-data-layouts.patch"
"${base_path}/ppc64le/v8/0001-Enable-ppc64-pointer-compression.patch"
"${base_path}/ppc64le/third_party/dawn-fix-ppc64le-detection.patch"
"${base_path}/ppc64le/third_party/0005-blink-add-audio-vector-support.patch"
"${base_path}/ppc64le/core/add-ppc64-architecture-string.patch"
"${base_path}/ppc64le/core/add-ppc64-pthread-stack-size.patch"
"${base_path}/ppc64le/fixes/fix-study-crash.patch"
"${base_path}/ppc64le/core/add-ppc64-architecture-to-extensions.diff"
"${base_path}/ppc64le/fixes/fix-unknown-warning-option-messages.diff"
$(use cpu_flags_ppc_vsx3 && echo "${base_path}/ppc64le/core/baseline-isa-3-0.patch")
		)
	fi

	if use loong ; then
# From `grep -r -e "^loongarch64" /var/tmp/portage/www-client/chromium-159.0.8154.112/work/chromium-debian-156.0.8078.149-1/debian/patches/series`
		PATCHES+=(
"${base_path}/loongarch64/0001-loong64-core-add-loong64-architecture-to-extensions.patch"
"${base_path}/loongarch64/0002-loong64-sandbox-Enable-seccomp_bpf-for-loongarch64.patch"
"${base_path}/loongarch64/0003-sandbox-linux-Implement-support-for-loong64-syscalls.patch"
"${base_path}/loongarch64/0004-loong64-sandbox-sandbox-linux-Update-syscall-helpers.patch"
"${base_path}/loongarch64/0005-loong64-sandbox-sandbox-linux-bpf_dsl-Update-syscall.patch"
"${base_path}/loongarch64/0006-loong64-sandbox-sandbox-linux-system_headers-Update-.patch"
"${base_path}/loongarch64/0007-loong64-sandbox-sandbox-linux-seccomp-bpf-Add-loonga.patch"
"${base_path}/loongarch64/0008-loong64-sandbox-sandbox-linux-services-credentials.c.patch"
"${base_path}/loongarch64/0009-loong64-sandbox-sandbox-linux-bpf_dsl-Modify-seccomp.patch"
"${base_path}/loongarch64/0010-loong64-sandbox-seccomp-bpf-helpers-fix-build-for-lo.patch"
"${base_path}/loongarch64/0011-sandbox-linux-system_headers-Update-linux-seccomp-he.patch"
"${base_path}/loongarch64/0012-sandbox-linux-add-statx-support-for-loongarch64.patch"
"${base_path}/loongarch64/0013-swiftshader-support-for-loongarch.patch"
"${base_path}/loongarch64/0014-crashpad-support-for-loongarch.patch"
"${base_path}/loongarch64/0015-ffmpeg-support-for-loongarch.patch"
"${base_path}/loongarch64/0016-medium-cmodel-support-for-loongarch64.patch"
"${base_path}/loongarch64/0017-sys_info-add-loongarch64-architecture-string.patch"
"${base_path}/loongarch64/0018-fix-study-crash.patch"
"${base_path}/loongarch64/0019-boringssl-add-loongarch-support.patch"
"${base_path}/loongarch64/0020-user_agent-add-loongarch-architecture-support.patch"
"${base_path}/loongarch64/0021-components-metrics-add-loongarch64-support.patch"
"${base_path}/loongarch64/0022-blink-fix-lsx-code-of-webgl_image_conversion_lsx.patch"
"${base_path}/loongarch64/0023-loongarch64-enable-lsx-by-default.patch"
		)
	fi
}

apply_copium_patchset() {
	[[ "${COPIUM_PATCHSET}" == "1" ]] || return
einfo "Applying the copium patchset ..."

# Generated from `find /var/tmp/portage/www-client/chromium-159.0.8154.112/work/copium | sort -V`
# There is some overlap so only the ones needed are applied.

# DO NOT ENABLE ALL PATCHES!
# ENABLE ONLY MINIMAL REQUIRED TO BUILD.

	if use elibc_glibc ; then
		PATCHES+=(
#"${WORKDIR}/copium/cr133-ffmpeg-no-noh264parse.patch"
"${WORKDIR}/copium/cr138-node-version-check.patch"				# Equivalent to patch in MJ patchset
#"${WORKDIR}/copium/cr140-musl-prctl.patch"
#"${WORKDIR}/copium/cr145-iwyu-dev_t.patch"
#"${WORKDIR}/copium/cr145-musl-unfortify-SkDescriptor.patch"
#"${WORKDIR}/copium/cr146-swiftshader-unfortify-memset-memcpy.patch"
#"${WORKDIR}/copium/cr146-unfortify-blink-display_item_list.patch"
#"${WORKDIR}/copium/cr147-is-musl-libcxx.patch"
#"${WORKDIR}/copium/cr148-rust-1.95-bytemuck.patch"
#"${WORKDIR}/copium/cr149-musl-alloc-shim-dispatch.patch"
#"${WORKDIR}/copium/cr151-dawn-cgo_enabled.patch"
"${WORKDIR}/copium/cr152-unbundle-minizip-undo-unicode.patch"			# Used in G23 build
#"${WORKDIR}/copium/cr152-unbundle-opus-devtools.patch"
#"${WORKDIR}/copium/cr153-typescript-break-definitions.patch"
#"${WORKDIR}/copium/cr153-unbundle-opus-iamf.patch"
#"${WORKDIR}/copium/cr154-dawn-armv7-is-real.patch"
#"${WORKDIR}/copium/cr154-rust-1.96-no-windows-sys.patch"
#"${WORKDIR}/copium/cr155-no-python-vendoring.patch"
#"${WORKDIR}/copium/cr156-unbundle-icu-remoting.patch"
#"${WORKDIR}/copium/cr157-crubit-fix-rs_bindings_from_cc-breakages.patch"
#"${WORKDIR}/copium/cr158-typescript-no-ninja-validations.patch"
#"${WORKDIR}/copium/cr159-base-flatset-no-ctad.patch"
#"${WORKDIR}/copium/cr159-ffmpeg-no-agtm.patch"
#"${WORKDIR}/copium/cr159-gtk-icon-theme-conflicting.patch"
#"${WORKDIR}/copium/cr159-unbundle-zstd-1.6-net-tests.patch"
#"${WORKDIR}/copium/cr159-unbundle-zstd-caspian.patch"
#"${WORKDIR}/copium/cr159-v8-no-san-trap.patch"
#"${WORKDIR}/copium/cr160-unbundle-libdrm-drm_fourcc.patch"
		)
	elif use elibc_musl ; then
		PATCHES+=(
# Same as Alpine enabled set in APKBUILD
# Enabled means it was used in the Alpine patchset

"${WORKDIR}/copium/cr133-ffmpeg-no-noh264parse.patch"
"${WORKDIR}/copium/cr138-node-version-check.patch"				# Equivalent to patch in MJ patchset
"${WORKDIR}/copium/cr140-musl-prctl.patch"
"${WORKDIR}/copium/cr145-iwyu-dev_t.patch"
"${WORKDIR}/copium/cr145-musl-unfortify-SkDescriptor.patch"
"${WORKDIR}/copium/cr146-swiftshader-unfortify-memset-memcpy.patch"
"${WORKDIR}/copium/cr146-unfortify-blink-display_item_list.patch"
"${WORKDIR}/copium/cr147-is-musl-libcxx.patch"
"${WORKDIR}/copium/cr148-rust-1.95-bytemuck.patch"
"${WORKDIR}/copium/cr149-musl-alloc-shim-dispatch.patch"
"${WORKDIR}/copium/cr151-dawn-cgo_enabled.patch"
"${WORKDIR}/copium/cr152-unbundle-minizip-undo-unicode.patch"			# Used in G23 build
"${WORKDIR}/copium/cr152-unbundle-opus-devtools.patch"
"${WORKDIR}/copium/cr153-typescript-break-definitions.patch"
"${WORKDIR}/copium/cr153-unbundle-opus-iamf.patch"
"${WORKDIR}/copium/cr154-dawn-armv7-is-real.patch"
#"${WORKDIR}/copium/cr154-rust-1.96-no-windows-sys.patch"
"${WORKDIR}/copium/cr155-no-python-vendoring.patch"
"${WORKDIR}/copium/cr156-unbundle-icu-remoting.patch"
"${WORKDIR}/copium/cr157-crubit-fix-rs_bindings_from_cc-breakages.patch"
"${WORKDIR}/copium/cr158-typescript-no-ninja-validations.patch"
"${WORKDIR}/copium/cr159-base-flatset-no-ctad.patch"
"${WORKDIR}/copium/cr159-ffmpeg-no-agtm.patch"
"${WORKDIR}/copium/cr159-gtk-icon-theme-conflicting.patch"
"${WORKDIR}/copium/cr159-unbundle-zstd-1.6-net-tests.patch"
"${WORKDIR}/copium/cr159-unbundle-zstd-caspian.patch"
"${WORKDIR}/copium/cr159-v8-no-san-trap.patch"
#"${WORKDIR}/copium/cr160-unbundle-libdrm-drm_fourcc.patch"
		)
	fi
}

apply_fedora_patchset() {
	[[ "${FEDORA_PATCHSET}" == "1" ]] || return

# DO NOT ENABLE ALL PATCHES!
# ENABLE ONLY MINIMAL REQUIRED TO BUILD.

	local base_path="${WORKDIR}/fedora-patchset"

	local actual_version=""
	local expected_version="${FEDORA_PATCHSET_VER}"
	if ! grep -E "Version: ${expected_version}" "${base_path}/chromium.spec" >/dev/null 2>&1 ; then
		actual_version=$(grep -E "Version: [0-9.]+" "${base_path}/chromium.spec" | cut -f 2 -d " ")
eerror "Rejected the Fedora patchset.  Version out of range."
eerror "Actual version:  ${actual_version}"
eerror "Expected version:  ${expected_version}"
		die
	else
einfo "Applying the Fedora patchset ..."
	fi

# Generated from `for x in $(grep -E "^Patch[0-9]+:" /var/tmp/portage/www-client/chromium-159.0.8154.112/work//fedora-patchset/chromium.spec | cut -f 2 -d " ") ; do echo "#\"\${basepath}/${x}\"" ; done`
	PATCHES+=(
#"${basepath}/chromium-115-initial_prefs-etc-path.patch"
#"${basepath}/chromium-117-widevine-other-locations.patch"
#"${basepath}/chromium-154-widevine-no-download.patch"
#"${basepath}/chromium-154-set-extension-content-verification-enforce_strict.patch"
#"${basepath}/chromium-disable-font-tests.patch"
#"${basepath}/chromium-123-screen-ai-service.patch"
#"${basepath}/chromium-131-fix-qt-ui.pach"
#"${basepath}/chromium-build-error-libpng_for_testonly.patch"
#"${basepath}/glibc-2.42-baud-rate-fix.patch"
#"${basepath}/chromium-153-ftbfs-pipewire-api.patch"
#"${basepath}/chromium-typescript-vendor.patch"
#"${basepath}/chromium-FTBFS-gtk4.patch"
#"${basepath}/chromium-145-disable-enterprise_companion_integration_tests.patch"
#"${basepath}/chromium-142-system-brotli.patch"
#"${basepath}/chromium-121-system-libxml.patch"
#"${basepath}/chromium-108-system-opus.patch"
#"${basepath}/chromium-138-checkversion-nodejs.patch"
#"${basepath}/chromium-csss_style_sheet.patch"
#"${basepath}/chromium-148-v8-sanitize-build-error.patch"
#"${basepath}/chromium-zstd-header-deps.patch"
#"${basepath}/chromium-142-crabbyavif-ftbfs-old-rust.patch"
#"${basepath}/chromium-107-proprietary-codecs.patch"
#"${basepath}/chromium-118-sigtrap_system_ffmpeg.patch"
#"${basepath}/chromium-133-disable-H.264-video-parser-during-demuxing.patch"
#"${basepath}/chromium-workaround-system-ffmpeg-whitelist.patch"
#"${basepath}/chromium-147-system-ffmpeg.patch"
#"${basepath}/chromium-150-ffmpeg-AVDynamicHDRSmpte2094App5.patch"
#"${basepath}/chromium-156-system-ffmpeg-api.patch"
#"${basepath}/chromium-118-dma_buf_export_sync_file-conflict.patch"
#"${basepath}/chromium-149-rust-1.88-build-error.patch"
#"${basepath}/chromium-155-rust-1.88-enable-unstable_features.patch"
#"${basepath}/chromium-146-rust-1.88-undefined-symbol.patch"
#"${basepath}/chromium-124-qt6.patch"
#"${basepath}/chromium-145-swiftshader-missing-include.patch"
#"${basepath}/chromium-139-rust-FTBFS-suppress-warnings.patch"
#"${basepath}/chromium-123-fstack-protector-strong.patch"
#"${basepath}/chromium-llvm-22-unknown-argument.patch"
#"${basepath}/chromium-llvm-23.1-unknown-argument.patch"
#"${basepath}/memory-allocator-dcheck-assert-fix.patch"
#"${basepath}/chromium-143-swiftshader-llvm-16.0.patch"
#"${basepath}/chromium-149-aarch64-log-error.patch"
#"${basepath}/chromium-151-system-golang.patch"
#"${basepath}/chromium-151-histograms_xml-build-error.patch"
#"${basepath}/chromium-117-workaround_for_crash_on_BTI_capable_system.patch"
#"${basepath}/chromium-127-aarch64-duplicate-case-value.patch"
#"${basepath}/chromium-142-split-threshold-for-reg-with-hint.patch"
#"${basepath}/chromium-130-hardware_destructive_interference_size.patch"
#"${basepath}/chromium-141-use_libcxx_modules.patch"
#"${basepath}/chromium-134-type-mismatch-error.patch"
#"${basepath}/chromium-rust-clanglib.patch"
#"${basepath}/add-ppc64-architecture-string.patch"
#"${basepath}/0001-sandbox-Enable-seccomp_bpf-for-ppc64.patch"
#"${basepath}/0001-third_party-angle-Include-missing-header-cstddef-in-.patch"
#"${basepath}/0001-Add-PPC64-support-for-boringssl.patch"
#"${basepath}/0001-third_party-libvpx-Disable-vsx-on-ppc64.patch"
#"${basepath}/0001-third_party-libvpx-Properly-generate-gni-on-ppc64.patch"
#"${basepath}/0001-third_party-pffft-Include-altivec.h-on-ppc64-with-SI.patch"
#"${basepath}/0002-Add-PPC64-generated-files-for-boringssl.patch"
#"${basepath}/0002-third_party-lss-kernel-structs.patch"
#"${basepath}/0001-swiftshader-fix-build.patch"
#"${basepath}/Rtc_base-system-arch.h-PPC.patch"
#"${basepath}/0004-third_party-crashpad-port-curl-transport-ppc64.patch"
#"${basepath}/HACK-third_party-libvpx-use-generic-gnu.patch"
#"${basepath}/HACK-debian-clang-disable-base-musttail.patch"
#"${basepath}/HACK-debian-clang-disable-pa-musttail.patch"
#"${basepath}/0001-Add-ppc64-target-to-libaom.patch"
#"${basepath}/0001-Add-pregenerated-config-for-libaom-on-ppc64.patch"
#"${basepath}/0002-third_party-libvpx-Remove-bad-ppc64-config.patch"
#"${basepath}/0003-third_party-libvpx-Add-ppc64-generated-config.patch"
#"${basepath}/0004-third_party-libvpx-work-around-ambiguous-vsx.patch"
#"${basepath}/skia-vsx-instructions.patch"
#"${basepath}/0001-Implement-support-for-ppc64-on-Linux.patch"
#"${basepath}/0001-Implement-support-for-PPC64-on-Linux.patch"
#"${basepath}/0001-Force-baseline-POWER8-AltiVec-VSX-CPU-features-when-.patch"
#"${basepath}/fix-rustc.patch"
#"${basepath}/fix-rust-linking.patch"
#"${basepath}/fix-breakpad-compile.patch"
#"${basepath}/fix-study-crash.patch"
#"${basepath}/fix-different-data-layouts.patch"
#"${basepath}/fix-page-allocator-overflow.patch"
#"${basepath}/0001-Enable-ppc64-pointer-compression.patch"
#"${basepath}/dawn-fix-ppc64le-detection.patch"
#"${basepath}/add-ppc64-architecture-to-extensions.diff"
#"${basepath}/fix-unknown-warning-option-messages.diff"
#"${basepath}/add-ppc64-pthread-stack-size.patch"
#"${basepath}/0001-add-xnn-ppc64el-support.patch"
#"${basepath}/0002-regenerate-xnn-buildgn.patch"
#"${basepath}/0009-sandbox-ignore-byte-span-error.patch"
#"${basepath}/0005-blink-add-audio-vector-support.patch"
#"${basepath}/chromium-150-pt_regs-kernel-7.2.0.patch"
#"${basepath}/flatpak-Add-initial-sandbox-support.patch"
#"${basepath}/flatpak-Adjust-paths-for-the-sandbox.patch"
#"${basepath}/flatpak-Expose-Widevine-into-the-sandbox.patch"
#"${basepath}/0001-Remove-unused-OpenSSL-config.patch"
#"${basepath}/0001-fips-disable-options.patch"
#"${basepath}/disable-ai.patch"
	)
}

# Deprecated.  Only the minset required for this distro build is kept.
# Dropping these patches will reduce the maintenance cost big time.
# The goal is to offload patching to other patchsets to reduce maintenance cost.
apply_gentoo_patchset_2() {
	[[ "${GENTOO_PATCHSET}" == "1" ]] || return
einfo "Applying the Gentoo patchset ..."

	# For the original patching logic and ebuild before deleted, see also
	# https://github.com/gentoo/gentoo/blob/35b72d3bd058eae4a340612e4ee7ead671bfaad5/www-client/chromium/chromium-151.0.7922.108.ebuild

	PATCHES+=(
		"${FILESDIR}/mj-patchset/cr148-v8-fix-cfi-sanitizer-set-death-callback.patch"					# Fix for USE=test, may drop since USE=test is not used in this overlay
		"${FILESDIR}/mj-patchset/cross-compile.patch"
		"${FILESDIR}/mj-patchset/cr146-empty-parsed_rustc_args.patch"
		$(use system-rust && echo "${FILESDIR}/mj-patchset/${PN}-157.0.8103.78-bindgen-libclang-paths.patch")
		$(use system-rust && echo "${FILESDIR}/mj-patchset/${PN}-157.0.8103.78-fix-rust-2-oxidize-harder.patch")
		$(use system-go && echo "${FILESDIR}/mj-patchset/${PN}-151.0.7922.108-dawn-system-go.patch")
		$(use system-clang && echo "${FILESDIR}/extra-patches/${PN}-159.0.8154.112-drop-compiler-builtins-for-system-clang.patch")
	)
}

apply_openpower_patchset() {
	use ppc64 || return
	[[ "${CHOST}" =~ "powerpc64le" ]] || return
	[[ "${PPC64_PATCHSET_PROVIDER}" == "openpower" ]] || return

	local base_path="${WORKDIR}/work/openpower-patches-${OPENPOWER_PATCHES_COMMIT}/patches"

	# DO NOT ENABLE ALL PATCHES!
	# ENABLE ONLY MINIMAL REQUIRED TO BUILD.

	# Generated from
	# grep -E "^ppc64le|^upstream" /var/tmp/portage/www-client/chromium-159.0.8154.112/work/openpower-patches-800388aa2deef5717f869d051eecafb52a117976/patches/series
	# DO NOT SORT
	PATCHES+=(
"${base_path}/ppc64le/sandbox/0001-sandbox-Enable-seccomp_bpf-for-ppc64.patch"
"${base_path}/ppc64le/sandbox/0009-sandbox-ignore-byte-span-error.patch"
"${base_path}/ppc64le/third_party/0001-third_party-angle-Include-missing-header-cstddef-in-.patch"
"${base_path}/ppc64le/third_party/0001-Add-PPC64-support-for-boringssl.patch"
"${base_path}/ppc64le/third_party/0001-third_party-libvpx-Disable-vsx-on-ppc64.patch"
"${base_path}/ppc64le/third_party/0001-third_party-libvpx-Properly-generate-gni-on-ppc64.patch"
"${base_path}/ppc64le/third_party/0001-third_party-pffft-Include-altivec.h-on-ppc64-with-SI.patch"
"${base_path}/ppc64le/third_party/0001-swiftshader-fix-build.patch"
"${base_path}/ppc64le/third_party/0002-Add-PPC64-generated-files-for-boringssl.patch"
"${base_path}/ppc64le/third_party/0002-third_party-lss-kernel-structs.patch"
"${base_path}/ppc64le/webrtc/Rtc_base-system-arch.h-PPC.patch"
"${base_path}/ppc64le/third_party/0004-third_party-crashpad-port-curl-transport-ppc64.patch"
"${base_path}/ppc64le/workarounds/HACK-third_party-libvpx-use-generic-gnu.patch"
"${base_path}/ppc64le/workarounds/HACK-debian-clang-disable-base-musttail.patch"
"${base_path}/ppc64le/workarounds/HACK-debian-clang-disable-pa-musttail.patch"
"${base_path}/ppc64le/libaom/0001-Add-ppc64-target-to-libaom.patch"
"${base_path}/ppc64le/libaom/0001-Add-pregenerated-config-for-libaom-on-ppc64.patch"
"${base_path}/ppc64le/third_party/0002-third_party-libvpx-Remove-bad-ppc64-config.patch"
"${base_path}/ppc64le/third_party/0003-third_party-libvpx-Add-ppc64-generated-config.patch"
"${base_path}/ppc64le/third_party/0003-third_party-ffmpeg-Add-ppc64-generated-config.patch"
"${base_path}/ppc64le/third_party/0004-third_party-libvpx-work-around-ambiguous-vsx.patch"
"${base_path}/ppc64le/third_party/0001-add-xnn-ppc64el-support.patch"
"${base_path}/ppc64le/third_party/0002-regenerate-xnn-buildgn.patch"
"${base_path}/ppc64le/third_party/skia-vsx-instructions.patch"
"${base_path}/ppc64le/breakpad/0001-Implement-support-for-ppc64-on-Linux.patch"
"${base_path}/ppc64le/crashpad/0001-Implement-support-for-PPC64-on-Linux.patch"
"${base_path}/ppc64le/third_party/0001-Force-baseline-POWER8-AltiVec-VSX-CPU-features-when-.patch"
"${base_path}/ppc64le/fixes/fix-rustc.patch"
"${base_path}/ppc64le/fixes/fix-rust-linking.patch"
"${base_path}/ppc64le/fixes/fix-breakpad-compile.patch"
"${base_path}/ppc64le/fixes/fix-page-allocator-overflow.patch"
"${base_path}/ppc64le/fixes/fix-different-data-layouts.patch"
"${base_path}/ppc64le/v8/0001-Enable-ppc64-pointer-compression.patch"
"${base_path}/ppc64le/third_party/dawn-fix-ppc64le-detection.patch"
"${base_path}/ppc64le/third_party/0005-blink-add-audio-vector-support.patch"
"${base_path}/ppc64le/core/add-ppc64-architecture-string.patch"
"${base_path}/ppc64le/core/add-ppc64-pthread-stack-size.patch"
"${base_path}/ppc64le/fixes/fix-study-crash.patch"
"${base_path}/ppc64le/core/add-ppc64-architecture-to-extensions.diff"
"${base_path}/ppc64le/fixes/fix-unknown-warning-option-messages.diff"
$(use cpu_flags_ppc_vsx3 && echo "${base_path}/ppc64le/core/baseline-isa-3-0.patch")
	)
}

# Separate to prevent patchset from interfering
# Apply as sed patch to work with ungoogle-chromium or vanilla sources.
apply_oiledmachine_overlay_sed_patchset() {
	# This ebuild only supports unbunding packages listed in /usr/share/chromium/159.0.8154.112/sources/build/linux/unbundle/replace_gn_files.py
	local patterns=()
	if use system-abseil-cpp ; then
einfo "Adding sed patterns for system-abseil-cpp ..."
	# Obtained from:  grep -r -e "#include \"third_party/abseil-cpp/absl" ./ | cut -f 2 -d ":" | sort | uniq
		patterns+=(
	# For the iamf_tools case, it will automatically fall back from #include "absl/algorithm/container.h" to #include <absl/algorithm/container.h>

	# non iamf_tools case
			-e 's|#include "third_party/abseil-cpp/absl/algorithm/container.h"|#include <absl/algorithm/container.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/base/attributes.h"|#include <absl/base/attributes.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/base/call_once.h"|#include <absl/base/call_once.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/base/config.h"|#include <absl/base/config.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/base/dynamic_annotations.h"|#include <absl/base/dynamic_annotations.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/base/internal/raw_logging.h"|#include <absl/base/internal/raw_logging.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/base/macros.h"|#include <absl/base/macros.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/base/optimization.h"|#include <absl/base/optimization.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/base/options.h"|#include <absl/base/options.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/base/thread_annotations.h"|#include <absl/base/thread_annotations.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/cleanup/cleanup.h"|#include <absl/cleanup/cleanup.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/container/btree_map.h"|#include <absl/container/btree_map.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/container/fixed_array.h"|#include <absl/container/fixed_array.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/container/flat_hash_map.h"|#include <absl/container/flat_hash_map.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/container/flat_hash_set.h"|#include <absl/container/flat_hash_set.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/container/hash_container_defaults.h"|#include <absl/container/hash_container_defaults.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/container/inlined_vector.h"|#include <absl/container/inlined_vector.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/container/node_hash_map.h"|#include <absl/container/node_hash_map.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/functional/any_invocable.h"|#include <absl/functional/any_invocable.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/functional/function_ref.h"|#include <absl/functional/function_ref.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/functional/overload.h"|#include <absl/functional/overload.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/hash/hash.h"|#include <absl/hash/hash.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/hash/hash_testing.h"|#include <absl/hash/hash_testing.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/memory/memory.h"|#include <absl/memory/memory.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/meta/type_traits.h"|#include <absl/meta/type_traits.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/numeric/bits.h"|#include <absl/numeric/bits.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/numeric/int128.h"|#include <absl/numeric/int128.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/status/status.h"|#include <absl/status/status.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/status/statusor.h"|#include <absl/status/statusor.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/strings/ascii.h"|#include <absl/strings/ascii.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/strings/cord.h"|#include <absl/strings/cord.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/strings/has_absl_stringify.h"|#include <absl/strings/has_absl_stringify.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/strings/has_ostream_operator.h"|#include <absl/strings/has_ostream_operator.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/strings/str_cat.h"|#include <absl/strings/str_cat.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/strings/str_format.h"|#include <absl/strings/str_format.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/strings/str_replace.h"|#include <absl/strings/str_replace.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/strings/str_split.h"|#include <absl/strings/str_split.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/strings/string_view.h"|#include <absl/strings/string_view.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/synchronization/mutex.h"|#include <absl/synchronization/mutex.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/synchronization/notification.h"|#include <absl/synchronization/notification.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/time/time.h"|#include <absl/time/time.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/types/optional.h"|#include <absl/types/optional.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/types/span.h"|#include <absl/types/span.h>|g'
			-e 's|#include "third_party/abseil-cpp/absl/types/variant.h"|#include <absl/types/variant.h>|g'
		)
	fi
	if use system-brotli ; then
einfo "Adding sed patterns for system-brotli ..."
		patterns+=(
			-e 's|#include "third_party/brotli/src/c/include/brotli/decode.h"|#include <brotli/decode.h>|g'
			-e 's|#include "third_party/brotli/src/c/include/brotli/encode.h"|#include <brotli/encode.h>|g'
			-e 's|#include "third_party/brotli/src/c/include/brotli/shared_dictionary.h"|#include <brotli/shared_dictionary.h>|g'
		)
	fi
	if use system-dav1d ; then
einfo "Adding sed patterns for system-dav1d ..."
		patterns+=(
			-e 's|#include "third_party/dav1d/libdav1d/include/dav1d/dav1d.h"|#include <dav1d/dav1d.h>|g'
		)
	fi
	if use system-double-conversion ; then
einfo "Adding sed patterns for system-double-conversion ..."
		patterns+=(
			-e 's|#include "base/third_party/double_conversion/src/double-conversion/double-conversion.h"|#include <double-conversion/double-conversion.h>|g'
		)
	fi
	if use system-flatbuffers ; then
einfo "Adding sed patterns for system-flatbuffers ..."
		patterns+=(
			-e 's|#include "third_party/flatbuffers/src/include/flatbuffers/flatbuffers.h"|#include <flatbuffers/flatbuffers.h>|g'
			-e 's|#include "third_party/flatbuffers/src/include/flatbuffers/flexbuffers.h"|#include <flatbuffers/flexbuffers.h>|g'
			-e 's|#include "third_party/flatbuffers/src/include/flatbuffers/util.h"|#include <flatbuffers/util.h>|g'
			-e 's|#include "third_party/flatbuffers/src/include/flatbuffers/verifier.h"|#include <flatbuffers/verifier.h>|g'
			#-e 's|#include "third_party/flatbuffers/src/tests/monster_test_generated.h"|#include <FIXME>|g'				# Missing monster_test_generated.h in system's flatbuffers for USE=test
		)
	fi
	if use system-ffmpeg ; then
einfo "Adding sed patterns for system-ffmpeg ..."
	# Obtained from:  grep -r -e "#include \"third_party/ffmpeg" ./ | cut -f 2 -d ":" | sort | uniq
		patterns+=(
	# Skipped third_party/ffmpeg/ffmpeg_features.h
			-e 's|#include "third_party/ffmpeg/libavcodec/packet.h"|#include <libavcodec/packet.h>|g'
			-e 's|#include "third_party/ffmpeg/libavformat/avformat.h"|#include <libavformat/avformat.h>|g'
			-e 's|#include "third_party/ffmpeg/libavutil/avutil.h"|#include <libavutil/avutil.h>|g'
			-e 's|#include "third_party/ffmpeg/libavutil/rational.h"|#include <libavutil/rational.h>|g'
		)
	fi
	if use system-flac ; then
einfo "Adding sed patterns for system-flac ..."
		patterns+=(
			-e 's|#include "third_party/flac/include/FLAC/stream_decoder.h"|#include <FLAC/stream_decoder.h>|g'
			-e 's|#include "third_party/flac/include/FLAC/stream_encoder.h"|#include <FLAC/stream_encoder.h>|g'
			-e 's|#include "third_party/flac/include/FLAC/ordinals.h"|#include <FLAC/ordinals.h>|g'
		)
	fi
	if use system-freetype ; then
einfo "Adding sed patterns for system-freetype ..."
	# Found in third_party/pdfium/core/fxge/freetype/fx_freetype.cpp but not in GH search
		patterns+=(
			-e 's|#include "third_party/freetype/include/pstables.h"|#include <freetype2/pstables.h>|g'
		)
	fi
	if use system-highway ; then
einfo "Adding sed patterns for system-highway ..."
		patterns+=(
			-e 's|#include "third_party/highway/src/hwy/highway.h"|#include <hwy/highway.h>|g'
			-e 's|#include "third_party/highway/src/hwy/foreach_target.h"|#include <hwy/foreach_target.h>|g'
		)
	fi
	if use system-icu ; then
einfo "Adding sed patterns for system-icu ..."
	# Obtained from:  grep -r -e "#include \"third_party/icu/source" ./ | cut -f 2 -d ":" | sort | uniq
		patterns+=(
			-e 's|#include "third_party/icu/source/common/unicode/brkiter.h"|#include <unicode/brkiter.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/bytestream.h"|#include <unicode/bytestream.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/casemap.h"|#include <unicode/casemap.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/char16ptr.h"|#include <unicode/char16ptr.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/dtintrv.h"|#include <unicode/dtintrv.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/errorcode.h"|#include <unicode/errorcode.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/localebuilder.h"|#include <unicode/localebuilder.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/localematcher.h"|#include <unicode/localematcher.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/locid.h"|#include <unicode/locid.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/normalizer2.h"|#include <unicode/normalizer2.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/normlzr.h"|#include <unicode/normlzr.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/putil.h"|#include <unicode/putil.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/rbbi.h"|#include <unicode/rbbi.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/schriter.h"|#include <unicode/schriter.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/strenum.h"|#include <unicode/strenum.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/stringpiece.h"|#include <unicode/stringpiece.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/ubidi.h"|#include <unicode/ubidi.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/ubrk.h"|#include <unicode/ubrk.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/uchar.h"|#include <unicode/uchar.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/uclean.h"|#include <unicode/uclean.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/ucnv_cb.h"|#include <unicode/ucnv_cb.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/ucnv_err.h"|#include <unicode/ucnv_err.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/ucnv.h"|#include <unicode/ucnv.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/udata.h"|#include <unicode/udata.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/uidna.h"|#include <unicode/uidna.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/uloc.h"|#include <unicode/uloc.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/umachine.h"|#include <unicode/umachine.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/uniset.h"|#include <unicode/uniset.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/unistr.h"|#include <unicode/unistr.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/urename.h"|#include <unicode/urename.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/ures.h"|#include <unicode/ures.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/uscript.h"|#include <unicode/uscript.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/ustring.h"|#include <unicode/ustring.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/utext.h"|#include <unicode/utext.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/utf16.h"|#include <unicode/utf16.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/utf8.h"|#include <unicode/utf8.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/utrace.h"|#include <unicode/utrace.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/utypes.h"|#include <unicode/utypes.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/uvernum.h"|#include <unicode/uvernum.h>|g'
			-e 's|#include "third_party/icu/source/common/unicode/uversion.h"|#include <unicode/uversion.h>|g'
			-e 's|#include "third_party/icu/source/i18n/astro.h"|#include <unicode/astro.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/calendar.h"|#include <unicode/calendar.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/coll.h"|#include <unicode/coll.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/curramt.h"|#include <unicode/curramt.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/currunit.h"|#include <unicode/currunit.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/datefmt.h"|#include <unicode/datefmt.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/dcfmtsym.h"|#include <unicode/dcfmtsym.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/decimfmt.h"|#include <unicode/decimfmt.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/dtfmtsym.h"|#include <unicode/dtfmtsym.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/dtitvfmt.h"|#include <unicode/dtitvfmt.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/dtptngen.h"|#include <unicode/dtptngen.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/fieldpos.h"|#include <unicode/fieldpos.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/fmtable.h"|#include <unicode/fmtable.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/gregocal.h"|#include <unicode/gregocal.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/listformatter.h"|#include <unicode/listformatter.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/measfmt.h"|#include <unicode/measfmt.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/measunit.h"|#include <unicode/measunit.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/measure.h"|#include <unicode/measure.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/msgfmt.h"|#include <unicode/msgfmt.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/numfmt.h"|#include <unicode/numfmt.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/numsys.h"|#include <unicode/numsys.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/plurrule.h"|#include <unicode/plurrule.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/regex.h"|#include <unicode/regex.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/smpdtfmt.h"|#include <unicode/smpdtfmt.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/timezone.h"|#include <unicode/timezone.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/translit.h"|#include <unicode/translit.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/tzfmt.h"|#include <unicode/tzfmt.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/ucal.h"|#include <unicode/ucal.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/ucol.h"|#include <unicode/ucol.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/ulocdata.h"|#include <unicode/ulocdata.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/unumberformatter.h"|#include <unicode/unumberformatter.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/unum.h"|#include <unicode/unum.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/uregex.h"|#include <unicode/uregex.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/usearch.h"|#include <unicode/usearch.h>|g'
			-e 's|#include "third_party/icu/source/i18n/unicode/uspoof.h"|#include <unicode/uspoof.h>|g'
		)
	fi
	if use system-jsoncpp ; then
einfo "Adding sed patterns for system-jsoncpp ..."
		patterns+=(
			-e 's|#include "third_party/jsoncpp/src/include/json/json.h"|#include <jsoncpp/json/json.h>|g'
		)
	fi
	if use system-libaom ; then
einfo "Adding sed patterns for system-libaom ..."
	# Obtained from:  grep -r -e "#include \"third_party/libaom/source" ./ | cut -f 2 -d ":" | sort | uniq
		patterns+=(
			-e 's|#include "third_party/libaom/source/libaom/aom/aom_codec.h"|#include <aom/aom_codec.h>|g'
			-e 's|#include "third_party/libaom/source/libaom/aom/aom_encoder.h"|#include <aom/aom_encoder.h>|g'
			-e 's|#include "third_party/libaom/source/libaom/aom/aom_image.h"|#include <aom/aom_image.h>|g'
			-e 's|#include "third_party/libaom/source/libaom/aom/aomcx.h"|#include <aom/aomcx.h>|g'
			-e 's|#include "third_party/libaom/source/libaom/aom_util/aom_thread.h"|#include <aom_util/aom_thread.h>|g'
			-e 's|#include "third_party/libaom/source/libaom/av1/ratectrl_rtc.h"|#include <av1/ratectrl_rtc.h>|g'
		)
	fi
	if use system-libdrm ; then
einfo "Adding sed patterns for system-libdrm ..."
		patterns+=(
			-e 's|#include "third_party/libdrm/src/xf86drm.h"|#include <xf86drm.h>|g'
			-e 's|#include "third_party/libdrm/src/include/drm/drm_fourcc.h"|#include <libdrm/drm_fourcc.h>|g'
		)
	fi
	if use system-libpng ; then
einfo "Adding sed patterns for system-libpng ..."
		patterns+=(
			-e 's|#include "third_party/libpng/png.h"|#include <png.h>|g'
		)
	fi
	if use system-libusb ; then
einfo "Adding sed patterns for system-libusb ..."
		patterns+=(
			#-e 's|#include "third_party/libusb/src/libusb/interrupt.h"|#include <libusb-1.0/interrupt.h>|g'		# Chromium only, referenced in services/device/usb/usb_context.cc for mac builds
			-e 's|#include "third_party/libusb/src/libusb/libusb.h"|#include <libusb-1.0/libusb.h>|g'
		)
	fi
	if use system-libwebp ; then
einfo "Adding sed patterns for system-libwebp ..."
		patterns+=(
			-e 's|#include "third_party/libwebp/src/src/webp/decode.h"|#include <webp/decode.h>|g'
		)
	fi
	if use system-libvpx ; then
einfo "Adding sed patterns for system-libvpx ..."
		patterns+=(
			-e 's|#include "third_party/libvpx/source/libvpx/vp8/vp8_ratectrl_rtc.h"|#include <vp8/vp8_ratectrl_rtc.h>|g'
			-e 's|#include "third_party/libvpx/source/libvpx/vp9/common/vp9_blockd.h"|#include <vp9/common/vp9_blockd.h>|g'
			-e 's|#include "third_party/libvpx/source/libvpx/vp9/ratectrl_rtc.h"|#include <vp9/ratectrl_rtc.h>|g'
			-e 's|#include "third_party/libvpx/source/libvpx/vpx/vp8cx.h"|#include <vpx/vp8cx.h>|g'
			-e 's|#include "third_party/libvpx/source/libvpx/vpx/vp8dx.h"|#include <vpx/vp8dx.h>|g'
			-e 's|#include "third_party/libvpx/source/libvpx/vpx/vpx_codec.h"|#include <vpx/vpx_codec.h>|g'
			-e 's|#include "third_party/libvpx/source/libvpx/vpx/vpx_decoder.h"|#include <vpx/vpx_decoder.h>|g'
			-e 's|#include "third_party/libvpx/source/libvpx/vpx/vpx_encoder.h"|#include <vpx/vpx_encoder.h>|g'
			-e 's|#include "third_party/libvpx/source/libvpx/vpx/vpx_ext_ratectrl.h"|#include <vpx/vpx_ext_ratectrl.h>|g'
			-e 's|#include "third_party/libvpx/source/libvpx/vpx/vpx_frame_buffer.h"|#include <vpx/vpx_frame_buffer.h>|g'
			-e 's|#include "third_party/libvpx/source/libvpx/vpx/vpx_image.h"|#include <vpx/vpx_image.h>|g'
			-e 's|#include "third_party/libvpx/source/libvpx/vpx_util/vpx_thread.h"|#include <vpx_util/vpx_thread.h>|g'
		)
	fi
	if use system-libyuv ; then
einfo "Adding sed patterns for system-libyuv ..."
		patterns+=(
			-e 's|#include "third_party/libyuv/include/libyuv.h"|#include <libyuv.h>|g'
			-e 's|#include "third_party/libyuv/include/libyuv/compare.h"|#include <libyuv/compare.h>|g'
			-e 's|#include "third_party/libyuv/include/libyuv/convert.h"|#include <libyuv/convert.h>|g'
			-e 's|#include "third_party/libyuv/include/libyuv/convert_argb.h"|#include <libyuv/convert_argb.h>|g'
			-e 's|#include "third_party/libyuv/include/libyuv/convert_from.h"|#include <libyuv/convert_from.h>|g'
			-e 's|#include "third_party/libyuv/include/libyuv/convert_from_argb.h"|#include <libyuv/convert_from_argb.h>|g'
			-e 's|#include "third_party/libyuv/include/libyuv/planar_functions.h"|#include <libyuv/planar_functions.h>|g'
			-e 's|#include "third_party/libyuv/include/libyuv/scale.h"|#include <libyuv/scale.h>|g'
			-e 's|#include "third_party/libyuv/include/libyuv/scale_argb.h"|#include <libyuv/scale_argb.h>|g'
			-e 's|#include "third_party/libyuv/include/libyuv/video_common.h"|#include <libyuv/video_common.h>|g'
		)
	fi
	if use system-openh264 ; then
einfo "Adding sed patterns for system-openh264 ..."
		patterns+=(
			-e 's|#include "third_party/openh264/src/codec/api/wels/codec_api.h"|#include <openh264/wels/codec_api.h>|g'
		)
	fi
	if use system-opus ; then
einfo "Adding sed patterns for system-opus ..."
		patterns+=(
			-e 's|#include "include/opus.h"|#include <opus/opus.h>|g'
			-e 's|#include "include/opus_defines.h"|#include <opus/opus_defines.h>|g'
			-e 's|#include "include/opus_types.h"|#include <opus/opus_types.h>|g'
			-e 's|#include "third_party/opus/src/include/opus.h"|#include <opus/opus.h>|g'
			-e 's|#include "third_party/opus/src/include/opus_multistream.h"|#include <opus/opus_multistream.h>|g'
		)
	fi
	if use system-re2 ; then
einfo "Adding sed patterns for system-re2 ..."
		patterns+=(
			-e 's|#include "third_party/re2/src/re2/re2.h"|#include <re2/re2.h>|g'
			-e 's|#include "third_party/re2/src/re2/set.h"|#include <re2/set.h>|g'
		)
	fi
	if use system-simdutf ; then
einfo "Adding sed patterns for system-simdutf ..."
		patterns+=(
			-e 's|#include "third_party/simdutf/simdutf.h"|#include <simdutf.h>|g'
		)
	fi
	if use system-snappy ; then
einfo "Adding sed patterns for system-snappy ..."
		patterns+=(
			-e 's|#include "third_party/snappy/src/snappy.h"|#include <snappy.h>|g'
		)
	fi
	if use system-zlib ; then
einfo "Adding sed patterns for system-zlib ..."
		patterns+=(
			-e 's|#include "third_party/zlib/zlib.h"|#include <zlib.h>|g'
		)
	# Skipped third_party/zlib/google/compression_utils.h
	# Skipped third_party/zlib/google/compression_utils_portable.h
	# Skipped third_party/zlib/google/redact.h
	# Skipped third_party/zlib/google/zip.h
	# Skipped third_party/zlib/google/zip_reader.h
	fi
	if use system-zstd ; then
einfo "Adding sed patterns for system-zstd ..."
		patterns+=(
			-e 's|#include "third_party/zstd/src/lib/zstd.h"|#include <zstd.h>|g'
			-e 's|#include "third_party/zstd/src/lib/zstd_errors.h"|#include <zstd_errors.h>|g'
		)
	fi

	# Do this in O(n) time
	if [[ ${#patterns[@]} -gt 0 ]]; then
ewarn "Attempting to replace #include \"vendored-path\" with #include <system-path> for system-* USE flags ..."
		if [[ "${DOWNLOAD_FLAVOR}" == "tarball-lite" ]] ; then
ewarn "This sed replace will take ~22 minutes on laptop HDD, ~11 minutes on desktop HDD, ~1 minutes on SATA SSD, ~0.38 minutes on NVMe SSD." # Dec 2026
		elif [[ "${DOWNLOAD_FLAVOR}" =~ ("depot_tools"|"tarball-full") ]] ; then
ewarn "This sed replace will take ~68 minutes on laptop HDD, ~34 minutes on desktop HDD, ~2 minutes on SATA SSD, ~0.75 minutes on NVMe SSD." # Dec 2026, estimate
		fi
einfo "Start time:  "$(date)
		time find . -type f \( -name '*.cc' -o -name '*.cpp' -o -name '*.h' -o -name '*.gn' -o -name '*.gni' \) \
			-exec sed -i "${patterns[@]}" {} + || die
einfo "End time:  "$(date)
	fi
}

apply_oiledmachine_overlay_patchset() {
	[[ "${OILEDMACHINE_OVERLAY_PATCHSET:-1}" == "1" ]] || return
einfo "Applying the oiledmachine-overlay patchset ..."

	if use system-clang && tc-is-clang ; then
	# Using gcc with these patches results in this error:
	# Two or more targets generate the same output:
	#   lib.unstripped/libEGL.so
		PATCHES+=(
			"${FILESDIR}/extra-patches/${PN}-92-clang-toolchain-1.patch"
			#"${FILESDIR}/extra-patches/${PN}-92-clang-toolchain-2.patch" # Obsolete
		)
	fi

	if use arm64 && has_sanitizer_option "shadow-call-stack" ; then
		PATCHES+=(
			"${FILESDIR}/extra-patches/${PN}-94-arm64-shadow-call-stack.patch"
		)
	fi

	PATCHES+=(
		"${FILESDIR}/extra-patches/${PN}-145.0.7632.45-zlib-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-159.0.8154.58-disable-speech.patch"
		"${FILESDIR}/extra-patches/${PN}-136.0.7103.59-use-memory-tagging.patch"
		"${FILESDIR}/extra-patches/${PN}-148.0.7778.167-highway-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-144.0.7559.59-simd-defaults.patch"
		"${FILESDIR}/extra-patches/${PN}-150.0.7871.46-build-config-compiler-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-145.0.7632.45-libaom-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-153.0.8010.36-libvpx-optionalize-simd.patch"		# Fix missing symbols for disabled SIMD
		"${FILESDIR}/extra-patches/${PN}-157.0.8103.78-pdfium-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-148.0.7778.167-skia-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-152.0.7977.82-perfetto-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-136.0.7103.92-ruy-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-152.0.7977.82-webrtc-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-159.0.8154.58-dav1d-optionalize-simd.patch"		# Fix missing symbols for disabled SIMD
		"${FILESDIR}/extra-patches/${PN}-136.0.7103.92-dav1d-pic.patch"
		"${FILESDIR}/extra-patches/${PN}-148.0.7778.167-libjpeg-turbo-optionalize-simd.patch"	# Fix missing symbols for disabled SIMD
		"${FILESDIR}/extra-patches/${PN}-152.0.7977.82-opus-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-157.0.8103.78-libwebp-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-144.0.7559.59-crc32c-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-136.0.7103.92-blink-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-145.0.7632.45-lzma_sdk-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-136.0.7103.92-libyuv-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-136.0.7103.92-cpuinfo-optionalize-simd.patch"
		"${FILESDIR}/extra-patches/${PN}-136.0.7103.92-opus-inline.patch"
		"${FILESDIR}/extra-patches/${PN}-136.0.7103.92-sanitizers-build-config.patch"
		"${FILESDIR}/extra-patches/${PN}-136.0.7103.92-linker-warn-missing-symbols.patch"
	)

	# See also chromium-151.0.7922.108-mold-unbundle.patch in MJ set
	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
	# Same as USE="ungoogled-chromium cromite" or USE=ungoogled-chromium
		PATCHES+=(
			"${FILESDIR}/extra-patches/${PN}-158.0.8127.107-mold-ungoogled-chromium.patch"
		)
	elif in_iuse "cromite" && use cromite ; then
		PATCHES+=(
			"${FILESDIR}/extra-patches/${PN}-158.0.8127.107-mold.patch"
		)
	else
		PATCHES+=(
			"${FILESDIR}/extra-patches/${PN}-158.0.8127.107-mold.patch"
		)
	fi

	if is-flagq '-Ofast' || is-flagq '-ffast-math' ; then
		PATCHES+=(
			"${FILESDIR}/extra-patches/${PN}-114.0.5735.133-fast-math.patch"
		)
	fi

	if use system-clang ; then
		# Slot 16 is selected but it spits out 17.
	#
	# Fixes:
	#
	# Returned 1 and printed out:
	#
	# The expected clang version is llvmorg-17-init-4759-g547e3456-1 but the actual version is
	# Did you run "gclient sync"?
	#
		sed -i \
			-e "/verify-version/d" \
			"build/config/compiler/BUILD.gn" \
			|| die

		PATCHES+=(
	#
	# Fixes:
	#
	# The expected Rust version is 17c11672167827b0dd92c88ef69f24346d1286dd-1-llvmorg-17-init-8029-g27f27d15-3 (or fallback 17c11672167827b0dd92c88ef69f24346d1286dd-1-llvmorg-17-init-8029-g27f27d15-1 but the actual version is None
	# Did you run "gclient sync"?
			"${FILESDIR}/extra-patches/${PN}-117.0.5938.92-skip-rust-check.patch"

			"${FILESDIR}/extra-patches/${PN}-157.0.8103.78-clang-paths.patch"
		)
	fi

	# Print the current V8 (JavaScript engine) version for external V8
	# compatibility patches and vulnerability advisory discovery.
	local v8_pv_c1=$(grep "V8_MAJOR_VERSION" "${S}/v8/include/v8-version.h" | cut -f 3 -d " ")
	local v8_pv_c2=$(grep "V8_MINOR_VERSION" "${S}/v8/include/v8-version.h" | cut -f 3 -d " ")
	local v8_pv_c3=$(grep "V8_BUILD_NUMBER" "${S}/v8/include/v8-version.h" | cut -f 3 -d " ")
	local v8_pv_c4=$(grep "V8_PATCH_LEVEL" "${S}/v8/include/v8-version.h" | cut -f 3 -d " ")
einfo "V8 version:  ${v8_pv_c1}.${v8_pv_c2}.${v8_pv_c3}.${v8_pv_c4}"

	PATCHES+=(
		"${FILESDIR}/extra-patches/${PN}-158.0.8127.107-custom-optimization-level.patch"
		$((in_iuse "cromite" && use cromite) || echo "${FILESDIR}/extra-patches/${PN}-149.0.7827.114-hardening.patch")
		$((in_iuse "cromite" && use cromite) && echo "${FILESDIR}/extra-patches/${PN}-146.0.7680.71-hardening-cromite.patch")
		"${FILESDIR}/extra-patches/v8-15.2.124.21-custom-optimization-level.patch"			# Patch for the original version in the Chromium tarball.  Different v8 versions needs forward port.
	)

	if ! use official ; then
	# This section contains significant changes.  The above sections contains minor changes.

		PATCHES+=(
			"${FILESDIR}/extra-patches/${PN}-155.0.8059.39-disable-perfetto.patch"
			"${FILESDIR}/extra-patches/${PN}-128.0.6613.137-disable-icu-tracing.patch"
		)

	# Disabling async-dns causes debug crash/spam.
		if in_iuse "async-dns" && ! use async-dns ; then
			PATCHES+=(
				"${FILESDIR}/extra-patches/${PN}-128.0.6613.137-disable-built-in-dns.patch"
			)
		fi

		if in_iuse "screen-capture" && ! use screen-capture ; then
			PATCHES+=(
				"${FILESDIR}/extra-patches/${PN}-128.0.6613.137-disable-screen-capture.patch"
			)
		fi
		if ! use partitionalloc ; then
			PATCHES+=(
				"${FILESDIR}/extra-patches/${PN}-133.0.6943.53-partitionalloc-false.patch"
			)
		fi
	fi

	# For v8 13.6.233.8
#	if ( use webassembly || use drumbrake ) && ( [[ -z "${V8_VER}" ]] || ver_test "${V8_VER}" -eq "13.6.233.8" ) ; then
#		PATCHES+=(
#			"${FILESDIR}/extra-patches/${PN}-136.0.7103.59-v8-5c595ad.patch"
#		)
#	fi

	PATCHES+=(
		"${FILESDIR}/extra-patches/${PN}-143.0.7499.192-custom-march.patch"
		"${FILESDIR}/extra-patches/${PN}-153.0.8010.36-optionalize-sanitize-array-bounds.patch"
		"${FILESDIR}/extra-patches/${PN}-158.0.8127.107-xnnpack-scalar-fallback.patch"
		"${FILESDIR}/extra-patches/${PN}-144.0.7559.59-pdfium-system-deps.patch"
		"${FILESDIR}/extra-patches/${PN}-152.0.7977.82-use-system-opus.patch"
#		$(use system-libpng && echo "${FILESDIR}/extra-patches/${PN}-144.0.7559.59-libpng-test-only.patch")			# Most already removed upstream
		"${FILESDIR}/extra-patches/${PN}-159.0.8154.58-optionalize-clang-flags.patch"
		"${FILESDIR}/extra-patches/${PN}-153.0.8010.36-optionalize-omit-frame-pointer.patch"
		"${FILESDIR}/extra-patches/${PN}-152.0.7977.82-dedupe-use-system-zlib.patch" # It appears twice in cromite build

		"${FILESDIR}/extra-patches/${PN}-159.0.8154.58-optionalize-clang-warning-suppression-mappings.patch" # Depends on use-system-clang.patch if !system-clang, or clang-paths.patch if system-clang
		$(use system-clang || echo "${FILESDIR}/extra-patches/${PN}-159.0.8154.107-use-system-clang.patch") # Required by optionalize-clang-warning-suppression-mappings.patch

		"${FILESDIR}/extra-patches/${PN}-148.0.7778.167-system-clang-flags.patch"
#		"${FILESDIR}/extra-patches/${PN}-145.0.7632.159-libcxx-headers.patch"
		"${FILESDIR}/extra-patches/${PN}-145.0.7632.159-libcxx-hardening-flag.patch"
		"${FILESDIR}/extra-patches/${PN}-148.0.7778.167-v8-disable-vendored-libcxx-check-for-sandbox.patch"
	)

	if use system-clang ; then
		PATCHES+=(
			"${FILESDIR}/extra-patches/${PN}-146.0.7680.80-perfetto-IOV_MAX-header-for-system-clang.patch"
			"${FILESDIR}/extra-patches/${PN}-146.0.7680.80-NZERO-fallback-for-system-clang.patch"
			"${FILESDIR}/extra-patches/${PN}-146.0.7680.80-crashpad-IOV_MAX-fallback-for-system-clang.patch"
			"${FILESDIR}/extra-patches/${PN}-146.0.7680.80-fix-cookie-util-iterator-for-system-clang.patch"
			"${FILESDIR}/extra-patches/${PN}-146.0.7680.80-HOST_NAME_MAX-for-system-clang.patch"
			"${FILESDIR}/extra-patches/${PN}-146.0.7680.80-mojom-bool_values-for-system-clang.patch"
			"${FILESDIR}/extra-patches/${PN}-159.0.8154.58-private_key_factory-find-increment-change-for-system-clang.patch"
			"${FILESDIR}/extra-patches/${PN}-146.0.7680.164-qt_shim-avoid-toStdString-for-system-libcxx.patch"
			"${FILESDIR}/extra-patches/${PN}-159.0.8154.58-include-stddef.patch"
		)
	fi

	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
	# Glic removed
		:
	elif in_iuse "cromite" && use cromite ; then
	# Glic removed
		:
	else
		PATCHES+=(
			"${FILESDIR}/extra-patches/${PN}-151.0.7922.108-optionalize-glic.patch"
		)
	fi

einfo "RUSTC:  ${RUSTC}"
	"${RUSTC}" --version >/dev/null 2>&1 || die

	local rust_pv=$("${RUSTC}" --version | cut -f 2 -d " " | cut -f 1 -d "-")
einfo "Rust version:  ${rust_pv}"

	if ver_test "${rust_pv}" "-ge" "1.95.0" && grep -q -e "SupportedLaneCount" "third_party/rust/chromium_crates_io/vendor/bytemuck-v1/src/zeroable.rs" ; then
einfo "Removing SupportedLaneCount"
		PATCHES+=(
			"${FILESDIR}/extra-patches/${PN}-147-rust-1.95-bytemuck.patch"
		)
	fi

	sed -i \
		-e "s|generate_location_tags = true|generate_location_tags = false|g" \
		"${S}/build/config/gclient_args.gni" \
		|| die

	PATCHES+=(
		"${FILESDIR}/extra-patches/${PN}-158.0.8127.107-fix-unbundle.patch"
		#"${FILESDIR}/extra-patches/${PN}-158.0.8127.107-simdutf-binary_to_base64.patch" # File removed
		"${FILESDIR}/extra-patches/${PN}-159.0.8154.58-zstd-missing-headers.patch"
		"${FILESDIR}/extra-patches/${PN}-159.0.8154.107-disable-version-assert-checks.patch"
		$(use system-clang || echo "${FILESDIR}/extra-patches/${PN}-159.0.8154.107-vendored-clang-paths.patch")
		"${FILESDIR}/extra-patches/${PN}-159.0.8154.112-system-ffmpeg-compat.patch"
		"${FILESDIR}/extra-patches/${PN}-159.0.8154.112-use-system-libcxx.patch"
		"${FILESDIR}/extra-patches/${PN}-159.0.8154.112-icu-downgrade-check-to-warning.patch"
	)
}

is_cromite_patch_non_fatal() {
	local arg="${1}"
	local L=(
#		"Add-support-to-jxl.patch"
	)
	local x
	for x in "${L[@]}" ; do
		[[ "${arg}" == "${x}" ]] && return 1
	done
	return 0
}

apply_cromite_patchset() {
	if in_iuse "cromite" && use cromite ; then
einfo "Applying the Cromite patchset ..."
	else
		return
	fi

	pushd "${S_CROMITE}" >/dev/null 2>&1 || die
		if [[ -n "${CROMITE_PATCH_BLACKLIST}" ]] ; then
			local x
			for x in ${CROMITE_PATCH_BLACKLIST} ; do
einfo "Removing ${x} from cromite"
				if [[ -e "build/cromite_patches_list_new.txt" ]] ; then
					sed -i -e "/${x}/d" "build/cromite_patches_list_new.txt" || die
				else
					sed -i -e "/${x}/d" "build/cromite_patches_list.txt" || die
				fi
			done
		fi

	# We don't hijack official.
	# The official USE flag in this ebuild fork tries to be exact as upstream.
		sed -i \
			-e "/is_official_build/d" \
			"${S_CROMITE}/build/cromite.gn_args" \
			|| die

	# Remove or dedupe debug
		sed -i \
			-e "/blink_symbol_level/d" \
			-e "/dcheck_always_on/d" \
			-e "/is_debug=false/d" \
			-e "/is_debug = true/d" \
			-e "/symbol_level/d" \
			"${S_CROMITE}/build/cromite.gn_args" \
			|| die

	# Use previous working choice
		sed -i \
			-e "/use_sysroot/d" \
			"${S_CROMITE}/build/cromite.gn_args" \
			|| die

	# Unforce optional
		sed -i \
			-e "/chrome_pgo_phase/d" \
			"${S_CROMITE}/build/cromite.gn_args" \
			|| die

		local L=()
		if [[ -e "build/cromite_patches_list_new.txt" ]] ; then
			L+=(
				$(cat "build/cromite_patches_list_new.txt" | sed -e "/^#/d")
			)
		else
			L+=(
				$(cat "build/cromite_patches_list.txt" | sed -e "/^#/d")
			)
		fi

	# Drop missing hunks
		pushd "${S}" >/dev/null 2>&1 || die
			local x
			for x in "${L[@]}" ; do
				[[ "${x}" =~ "Automated-domain-substitution" && "${CROMITE_SKIP_AUTOGENERATED:-1}" == "1" ]] && continue

				if is_cromite_patch_non_fatal "${x}" && grep -q -e "GIT binary patch" "${S_CROMITE}/build/patches/${x}" ; then
einfo "Applying ${x} ... (1)"
					git apply --reject --whitespace=fix "${S_CROMITE}/build/patches/${x}" >/dev/null 2>&1 || true
					#git apply --reject --whitespace=fix "${S_CROMITE}/build/patches/${x}" || true
				elif is_cromite_patch_non_fatal "${x}" ; then
einfo "Applying ${x} ... (2)"
					patch -p1 -i "${S_CROMITE}/build/patches/${x}" >/dev/null 2>&1 || true
					#edo patch -p1 -i "${S_CROMITE}/build/patches/${x}" >/dev/null 2>&1
				elif grep -q -e "GIT binary patch" "${S_CROMITE}/build/patches/${x}" ; then
einfo "Applying ${x} ... (3)"
					git apply --reject --whitespace=fix "${S_CROMITE}/build/patches/${x}" >/dev/null 2>&1 || die
					#git apply --reject --whitespace=fix "${S_CROMITE}/build/patches/${x}" || die
				else
einfo "Applying ${x} ... (4)"
					eapply "${S_CROMITE}/build/patches/${x}"
				fi
			done
		popd >/dev/null 2>&1 || die
	popd >/dev/null 2>&1 || die

	local L=(
		"${FILESDIR}/extra-patches/${PN}-145.0.7632.75-cromite-v145.0.7632.46-c8a1047-flexible-array-member-hack-ignore-v1.patch"
		"${FILESDIR}/extra-patches/${PN}-145.0.7632.75-chromedriver-extention-arg.patch"
	)
	eapply "${L[@]}"
}

_apply_ungoogled_chromium_patches() {
	pushd "${S}" >/dev/null 2>&1 || die
		local x
		for x in $(cat "${S_UNGOOGLED_CHROMIUM}/patches/series") ; do
#			[[ "${x}" =~ "0001-fix-building-without-safebrowsing.patch" ]] && die
			eapply "${S_UNGOOGLED_CHROMIUM}/patches/${x}"
		done
	popd >/dev/null 2>&1 || die
}

apply_ungoogled_chromium_patchset() {
	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
einfo "Applying the ungoogled-chromium patchset ..."
ewarn "Safe Browsing:  N"
	else
		return
	fi

	pushd "${S_UNGOOGLED_CHROMIUM}" >/dev/null 2>&1 || die
		if [[ -n "${UNGOOGLED_CHROMIUM_PATCH_BLACKLIST}" ]] ; then
			local x
			for x in ${UNGOOGLED_CHROMIUM_PATCH_BLACKLIST} ; do
einfo "Removing ${x} from ungoogled-chromium"
				sed -i -e "/${x}/d" "patches/series" || die
			done
		fi

	# For list of dirs this patchset prunes, see https://github.com/ungoogled-software/ungoogled-chromium/blob/159.0.8154.112-1/utils/prune_binaries.py#L22
	# Don't touch the cached toolchain or required files to build
		if ! use system-clang ; then
			sed -i \
				-e "\|'third_party/llvm-build/'|d" \
				-e "\|'third_party/llvm-libclang/'|d" \
				"utils/prune_binaries.py" \
				|| die
		fi
		if ! use system-node ; then
			sed -i \
				-e "\|'third_party/node/linux/'|d" \
				"utils/prune_binaries.py" \
				|| die
		fi
		if ! use system-rust ; then
			sed -i \
				-e "\|'third_party/rust-toolchain/'|d" \
				"utils/prune_binaries.py" \
				|| die
		fi

	# Required to build
		sed -i \
			-e "\|'third_party/devtools-frontend/src/third_party/esbuild/'|d" \
			"utils/prune_binaries.py" \
			|| die

	# Allow the user to decide since it is allowed.
		sed -i \
			-e "\|enable_widevine|d" \
			"flags.gn" \
			|| die

		edo "utils/prune_binaries.py" \
			"${S}" \
			"pruning.list" \
			|| die

	# Use this instead of utils/patches.py for more control
		_apply_ungoogled_chromium_patches

		edo "utils/domain_substitution.py" \
			"apply" \
			-r "domain_regex.list" \
			-f "domain_substitution.list" \
			-c "${WORKDIR}/domsubcache.tar.gz" \
			"${S}" \
			|| die

	popd >/dev/null 2>&1 || die
}

prepare_cromite_with_ungoogled_chromium() {
	# Fix hunk collisions.
	filterdiff \
		-x '*/chrome/browser/ui/browser_commands.cc' \
		-x '*/chrome/browser/ui/lens/lens_overlay_controller.cc' \
		-x '*/components/component_updater/installer_policies/BUILD.gn' \
		"${S_CROMITE}/build/patches/Fix-chromium-build-bugs.patch" \
		> \
		"${S_CROMITE}/build/patches/Fix-chromium-build-bugs.patch.t" \
		|| die
	mv \
		"${S_CROMITE}/build/patches/Fix-chromium-build-bugs.patch"{".t",""} \
		|| die


	# Fixed patches
	local L=(
		# source;dest
		"${FILESDIR}/ungoogled-chromium/129.0.6668.70-1/patches/core/inox-patchset/0001-fix-building-without-safebrowsing.patch;${WORKDIR}/ungoogled-chromium-${UNGOOGLED_CHROMIUM_VER}/patches/core/inox-patchset"
	)
	local x
	for x in "${L[@]}" ; do
		cp -a "${x%;*}" "${x#*;}" || die
	done

	# Listed below are patch conflicts.
	#
	# Using a list generator for this will produce false positives or a
	# eager result.
	#
	# It is possible to do a dry run but it may report failure.  You still
	# can get a hunk dependency within the same patch which it doesn't
	# handle well.
	local rows=(
#		cromite_patch;ungoogle_chromium_patch
		"autofill-miscellaneous.patch;0003-disable-autofill-download-manager.patch"
		"ungoogled-chromium-no-special-hosts-domains.patch;disable-google-host-detection.patch"
		"ungoogled-chromium-Disable-untraceable-URLs.patch;all-add-trk-prefixes-to-possibly-evil-connections.patch"
		"ungoogled-chromium-Disable-untraceable-URLs.patch;disable-untraceable-urls.patch"
		"Disable-crash-reporting.patch;disable-crash-reporter.patch"
		"translate-disable-fetching-of-languages-from-server.patch;toggle-translation-via-switch.patch"
		"Remove-binary-blob-integrations.patch;disable-gcm.patch"
		"ungoogled-chromium-no-special-hosts-domains.patch;disable-domain-reliability.patch"
		"Block-qjz9zk-or-trk-requests.patch;block-trk-and-subdomains.patch"
		"Disable-references-to-fonts.googleapis.com.patch;disable-fonts-googleapis-references.patch"
		"Chrome-web-store-protection.patch;disable-webstore-urls.patch"
		"ungoogled-chromium-Disable-webRTC-log-uploader.patch;disable-webrtc-log-uploader.patch"
		"Fix-chromium-build-bugs.patch;fix-building-with-prunned-binaries.patch"
		"Fix-chromium-build-bugs.patch;disable-mei-preload.patch"
		"ungoogled-chromium-Disable-Network-Time-Tracker.patch;disable-network-time-tracker.patch"
		"ungoogled-chromium-Disable-intranet-detector.patch;disable-intranet-redirect-detector.patch"
		"Enable-native-Android-autofill.patch;fix-building-without-safebrowsing.patch"
		"Modify-default-preferences.patch;remove-unused-preferences-fields.patch"
		"Disable-privacy-sandbox.patch;disable-privacy-sandbox.patch"
		"Replace-DoH-probe-domain-with-RIPE-domain.patch;doh-changes.patch"
		"Disable-fetching-of-all-field-trials.patch;disable-fetching-field-trials.patch"
		"Modify-default-preferences.patch;0006-modify-default-prefs.patch"
		"Restore-classic-new-tab-page.patch;0008-restore-classic-ntp.patch"
		"disable-battery-status-updater.patch;0019-disable-battery-status-service.patch"
		"Do-not-build-API-keys-infobar.patch;google-api-warning.patch"
		"mime_util-force-text-x-suse-ymp-to-be-downloaded.patch;mime_util-force-text-x-suse-ymp-to-be-downloaded.patch"
		"prefs-always-prompt-for-download-directory.patch;prefs-always-prompt-for-download-directory-by-defaul.patch"
		"Remove-EV-certificates.patch;Remove-EV-certificates.patch"
		"Multiple-fingerprinting-mitigations.patch;fingerprinting-flags-client-rects-and-measuretext.patch"
		"Multiple-fingerprinting-mitigations.patch;flag-max-connections-per-host.patch"
		"Multiple-fingerprinting-mitigations.patch;flag-fingerprinting-canvas-image-data-noise.patch"
		"Disable-omission-of-URL-elements.patch;disable-formatting-in-omnibox.patch"
		"dns-send-IPv6-connectivity-probes-to-RIPE-DNS.patch;add-ipv6-probing-option.patch"
		"dns-send-IPv6-connectivity-probes-to-RIPE-DNS.patch;add-flag-to-configure-extension-downloading.patch"
		"dns-send-IPv6-connectivity-probes-to-RIPE-DNS.patch;add-flag-for-search-engine-collection.patch"
		"dns-send-IPv6-connectivity-probes-to-RIPE-DNS.patch;add-flag-to-disable-beforeunload.patch"
	)

	# C_VS_UC_PREFERENCE - space separated list in the format of which patch you prefer.
	# C_VS_UC_PREFERENCE="Chrome-web-store-protection.patch autofill-miscellaneous.patch ..."

	if [[ -z "${C_VS_UC_PREFERENCE}" ]] ; then
einfo "Preferring Cromite over ungoogled-chromium"
	# TODO: remove comment
		#C_VS_UC_PREFERENCE=${C_VS_UC_PREFERENCE:-"cromite"}
	fi

	is_user_choice_cromite() {
		local user_choices="${C_VS_UC_PREFERENCE}"
		local user_choice
		for user_choice in ${user_choices} ; do
			local row
			for row in "${rows[@]}" ; do
				local cromite_patch="${row%;*}"
				[[ "${user_choice}" == "${cromite_patch}" ]] && return 0
			done
		done

		[[ "${user_choices,,}" == "cromite" ]] && return 0

		return 1
	}

	is_user_choice_ungoogled_chromium() {
		local user_choices="${C_VS_UC_PREFERENCE}"
		local user_choice
		for user_choice in ${user_choices} ; do
			local row
			for row in "${rows[@]}" ; do
				local ungoogled_chromium_patch="${row#*;}"
				[[ "${user_choice}" == "${ungoogled_chromium_patch}" ]] && return 0
			done
		done

		[[ "${user_choices,,}" == "ungoogled-chromium" ]] && return 0

		return 1
	}

	local row
	for row in "${rows[@]}" ; do
		local cromite_patch=$(echo "${row}" | cut -f 1 -d ";")
		local ungoogle_chromium_patch=$(echo "${row}" | cut -f 2 -d ";")
		if is_user_choice_cromite ; then
			local x="${ungoogle_chromium_patch}"
			sed -i -e "/${x}/d" "${S_UNGOOGLED_CHROMIUM}/patches/series" || die
		elif is_user_choice_ungoogled_chromium ; then
			local x="${cromite_patch}"
			if [[ -e "build/cromite_patches_list_new.txt" ]] ; then
				sed -i -e "/${x}/d" "${S_CROMITE}/build/cromite_patches_list_new.txt" || die
			else
				sed -i -e "/${x}/d" "${S_CROMITE}/build/cromite_patches_list.txt" || die
			fi
		else
eerror
eerror "Invalid choice.  You must choose on of the patches on the right to resolve this conflict."
eerror
eerror "Valid values:"
eerror
eerror "         Cromite patch:  ${cromite_patch}"
eerror "ungoogle-chromium patch:  ${ungoogle_chromium_patch}"
eerror
			die
		fi
	done

}

_keeplibs_usex() {
	local cond="${1}"
	local left="${2}"
	local right="${3}"
	if use "${1}" ; then
		echo "${left}"
	else
		echo "${right}"
	fi
}

# For path names, see third_party/typescript/typescript.py
_get_typescript_os_arch() {
	if use amd64 && use kernel_linux ; then
		echo "linux-amd64"
	elif use amd64 && use kernel_Darwin ; then
		echo "mac-amd64"
	elif use arm64 && use kernel_Darwin ; then
		echo "mac-arm64"
	else
eerror "The OS=${KERNEL} and ARCH=${ARCH} combo is not supported."
		die
	fi
}

# For path names, see third_party/dawn/tools/src/fileutils/paths.go
_get_golang_os_arch() {
	if use amd64 && use kernel_linux ; then
		echo "linux-amd64"
	elif use arm64 && use kernel_linux ; then
		echo "linux-amd64"
	elif use amd64 && use kernel_Darwin ; then
		echo "mac-amd64"
	elif use arm64 && use kernel_Darwin ; then
		echo "mac-arm64"
	else
eerror "The OS=${KERNEL} and ARCH=${ARCH} combo is not supported."
		die
	fi
}

prepare_symlinks_pre() {
einfo "Preparing symlinkings early ..."

	if ! use system-clang ; then
einfo "Symlinking from vendor's Clang for reproducible builds and security ..."
		local llvm_build_prefix="${S}/third_party/llvm-build"
		rm -rf "${llvm_build_prefix}/Release+Asserts" || true
		mkdir -p "${llvm_build_prefix}" || true
		ln -s "${CHROMIUM_TOOLCHAIN_PREFIX}/clang" "${llvm_build_prefix}/Release+Asserts" || die
	fi

	if ! use system-esbuild ; then
einfo "Symlinking from system's esbuild for portability ..."
		local esbuild_dir_path="${S}/third_party/devtools-frontend/src/third_party/esbuild"
		rm -f "${esbuild_dir_path}/esbuild" || true
		mkdir -p "${esbuild_dir_path}" || true
		ln -s "/usr/bin/esbuild-${ESBUILD_VER}" "${esbuild_dir_path}/esbuild" || die
	fi

einfo "Symlinking from system's gperf for portability ..."
	local gperf_bin_path="${S}/third_party/gperf/cipd/bin"
	rm -f "${gperf_bin_path}/gperf" || true
	mkdir -p "${gperf_bin_path}" || true
	ln -s "/usr/bin/gperf" "${gperf_bin_path}/gperf" || die

	if use system-node ; then
einfo "Symlinking from system's node for portability ..."
		local node_prefix_dest="${S}/third_party/node/linux/node-linux-x64"
		local node_prefix_src="/usr/lib/node/${NODE_SLOT}"
		rm -rf "${node_prefix_dest}/bin" || true
		rm -rf "${node_prefix_dest}/lib" || true
		rm -rf "${node_prefix_dest}/include" || true
		mkdir -p "${node_prefix_dest}/bin" || die
		mkdir -p "${node_prefix_dest}/lib/node_modules" || die
		mkdir -p "${node_prefix_dest}/include" || die
		ln -s "${node_prefix_src}/bin/node" "${node_prefix_dest}/bin/node" || die
		cp -aT "${node_prefix_src}/include" "${node_prefix_dest}/include" || die
	fi
}

# This function is used to fix any overpruning or missing path issues issues
# from remove_bundled_libraries.py.
prepare_symlinks_post() {
einfo "Restoring symlinks after pruning ..."

	# This section must go after remove_bundled_libraries.py.
	if use system-clang ; then
	# Uses the system's dev-python/clang instead of vendored in tarball-full.
einfo "Fixing system Clang's Python bindings detection ..."
		mkdir -p "${S}/third_party/llvm-libclang/bindings/python"
		ln -s \
			"/usr/lib/${EPYTHON}/site-packages/clang" \
			"${S}/third_party/llvm-libclang/bindings/python/clang" \
			|| die
		ls -l "${S}/third_party/llvm-libclang/bindings/python/clang/cindex.py" || die

	# Uses the system's libclang.so instead of vendored libclang.so.
einfo "Fixing system Clang's libclang.so detection ..."
		local libdir=$(get_libdir)
		mkdir -p "${S}/third_party/llvm-libclang/lib"
		ln -sfn \
			"/usr/lib/llvm/${LLVM_SYSTEM_SLOT}/${libdir}/libclang.so" \
			"${S}/third_party/llvm-libclang/lib/libclang.so" || die
		ls -l "${S}/third_party/llvm-libclang/lib/libclang.so" || die
	fi

	if use system-go ; then
einfo "Symlinking from system's Go for portability ..."
		local os_arch=$(_get_golang_os_arch)
		rm -rf "${S}/third_party/dawn/tools/golang/${os_arch}/bin"
		mkdir -p "${S}/third_party/dawn/tools/golang/${os_arch}/bin"
		ln -sfn "/usr/bin/go" "${S}/third_party/dawn/tools/golang/${os_arch}/bin/go"
		ln -sfn "/usr/bin/gofmt" "${S}/third_party/dawn/tools/golang/${os_arch}/bin/gofmt"
	fi
}

src_prepare() {
	# 974899: sometimes people try to build with a non-Unicode locale and python gets very upset
	python_export_utf8_locale || die "Chromium builds require a UTF-8 locale."

	check_deps_cfi_cross_dso

	# We'll fill this in as we go. Patches go in chromium-patches.
	local PATCHES=()

	if in_iuse "ungoogled-chromium" && use ungoogled-chromium && in_iuse "cromite" && use cromite ; then
		prepare_cromite_with_ungoogled_chromium
	fi

	# Unbunding dependencies may introduce a class of vulnerability.  The
	# patchsets below attempts to unbundle, but it may increase the attack
	# surface.  The most secure flavor of CFI requires static linkage.  You
	# can use the dynamic .so linkage which Linux distros and rash users
	# want but the attack surface would increase.  You can try to do Cross
	# DSO CFI flavor (non-static CFI) for ROP mitigation but it requires
	# A/B partitioning for smooth systemwide updates.

	# The ROP attack is used to disable security, run the shell for attacker
	# shell code but using system dependencies which are typically not ROP
	# mitigated by default opens an unattended consequence of this class of
	# vulnerability because the ROP attack can be used across unmitigated
	# dynamic libraries.

	# The ROP attack has a higher attack complexity over typical memory
	# corruption (OOBW, HO, SO, etc).

	# The attack surface of ROP is more reduced compared to memory
	# corruption bugs attack surface.  Most devs are gambling and
	# telegraphing their intent on triaging the memory corruption attack
	# surface mostly, but most skilled threat actors preform reconnaissance.
	# So the proper remediation is to triage both attack surfaces -- ROP
	# attack surface and the memory corruption attack surface.  We mitigate
	# the memory corruption attack surface for the initial attack.  We
	# mitigate the ROP attack surface to block the running of ROP malicious
	# programs used after the initial attack.

	# It is possible that there are threat actors or infiltrators that are
	# aware about this with intent to increase the attack surface to maybe
	# help state level threat actors for state interests or insider threat
	# actors that are maybe trying to sabotage Linux distros.

	apply_alpine_patchset
	apply_cromite_patchset
	apply_ungoogled_chromium_patchset
	apply_copium_patchset
	apply_arch_patchset
	apply_debian_patchset
	apply_gentoo_patchset_1
	apply_gentoo_patchset_2
	apply_gentoo_patchset_3
	apply_openpower_patchset
	apply_fedora_patchset
	# TODO:  If build breakage, get https://github.com/obentoo/bentoo/blob/master/www-client/chromium/files/chromium-155-devtools-tsc-binary-via-node.patch
	apply_oiledmachine_overlay_patchset

	# Rollup references removed from inspector

	default

	apply_oiledmachine_overlay_sed_patchset		# Call must go after applying all patch files to avoid patch failures.

	if use system-typescript ; then
einfo "Changing hardcoded TypeScript path to slotted path ..."
		sed -i \
			-e "s|/usr/bin/tsc|/opt/chromium-typescript/${TYPESCRIPT_VER}/bin/tsc|g" \
			"${S}/third_party/devtools-frontend/src/scripts/build/typescript/typescript_vars.gni" \
			"${S}/third_party/devtools-frontend/src/third_party/typescript/typescript.py" \
			|| die
	fi

	if [[ -e "${S}/tools/slice_string.py" ]] ; then
		chmod +x "${S}/tools/slice_string.py" || die
	fi

	if (( ${#PATCHES[@]} > 0 )) || [[ -f "${T}/epatch_user.log" ]] ; then
		if use official ; then
ewarn "The use of unofficial patches is not endorsed upstream."
		fi

		if use pgo ; then
ewarn "The use of patching can interfere with the pregenerated PGO profile."
		fi
	fi

	prepare_symlinks_pre

	local allow_prune=1
	if in_iuse "ungoogled-chromium" && ! use ungoogled-chromium ; then
		allow_prune=0
	fi
	if in_iuse "cromite" && ! use cromite ; then
		allow_prune=0
	fi
	if true || (( ${allow_prune} == 1 )) ; then
	# Breaks ungoogled-chromium and cromite build
	# Breaks on all cases

# Error: Cannot find module @rollup/rollup-linux-x64-gnu. npm has a bug related to optional dependencies (https://github.com/npm/cli/issues/4828). Please try `npm i` again after removing both package-lock.json and node_modules directory.
# [cause]: Error: Cannot find module '/var/tmp/portage/www-client/chromium-145.0.7632.159/work/chromium-145.0.7632.159/third_party/devtools-frontend/src/node_modules/@rollup/rollup-linux-x64-gnu/rollup-linux-x64-gnu.node'. Please verify that the package.json has a valid "main" entry

elog "Removing bundled binaries from source tree ..."
	# Purge the bundled ELF files.  These are non-portable and cause issues
	# if used instead of system versions.  Use `--wasm` to remove
	# WebAssembly binaries; if desired, they're portable, so they shouldn't
	# break builds.
#		"${EPYTHON}" "${FILESDIR}/bin-finder.py" --elf "${S}" | awk '{print $1}' | xargs rm -f ||
#			die "Failed to remove bundled binaries"

	fi

	# Adjust the python interpreter version
	sed -i -e "s|\(^script_executable = \).*|\1\"${EPYTHON}\"|g" ".gn" || die

	if ! use official ; then
	# Use the system copy of hwdata's usb.ids; upstream is woefully out of date (2015!)
		sed "s|//third_party/usb_ids/usb.ids|/usr/share/hwdata/usb.ids|g" \
			-i "services/device/public/cpp/usb/BUILD.gn" \
			|| die "Failed to set system usb.ids path"
	fi

	#
	# remove_bundled_libraries.py walks the source tree and looks for paths
	# containing the substring 'third_party'.
	#
	# The whitelist uses the right-most matching path component, so we need
	# to whitelist from that point down.
	#
	# Missing libunwind
	# Missing glslang
	# Missing hunspell_dictionaries
	# Missing nlohmann_json
	# Missing wayland-protocols
	local keeplibs=(
	# This set is mostly unconditional by distro ebuild except for the ones
	# with the use which were modified in this ebuild fork.
		"base/third_party/cityhash"
		$(_keeplibs_usex system-double-conversion '' 'base/third_party/double_conversion')
		"base/third_party/icu"
		"base/third_party/nspr"
		"base/third_party/superfasthash"
		"base/third_party/symbolize"
		"base/third_party/xdg_user_dirs"
		"buildtools/third_party/libc++"
		"buildtools/third_party/libc++abi"
		$(in_iuse "cromite" && _keeplibs_usex cromite 'cromite_flags/third_party' '')
		"net/third_party/mozilla_security_manager"
		"net/third_party/quic"
		"net/third_party/uri_template"
		$(_keeplibs_usex system-abseil-cpp '' 'third_party/abseil-cpp')
		"third_party/angle"
		"third_party/angle/src/common/third_party/xxhash"
		"third_party/angle/src/third_party/ceval"
		"third_party/angle/src/third_party/libxnvctrl"
		"third_party/angle/src/third_party/volk"
		"third_party/angle/third_party/libdrm"										# Do not prune with or without system-libdrm.  system-libdrm needs third_party/libdrm/src/gen_table_fourcc.py
		"third_party/anonymous_tokens"
		"third_party/apple_apsl"
		"third_party/axe-core"
		"third_party/blink"
		"third_party/boringssl"
		"third_party/boringssl/src/third_party/fiat"
		"third_party/breakpad"
		"third_party/breakpad/breakpad/src/third_party/curl"
		$(_keeplibs_usex test 'third_party/breakpad/breakpad/src/processor' '')
		$(_keeplibs_usex system-brotli '' 'third_party/brotli')
		"third_party/catapult"
		"third_party/catapult/common/py_vulcanize/third_party/rcssmin"
		"third_party/catapult/common/py_vulcanize/third_party/rjsmin"
		"third_party/catapult/third_party/beautifulsoup4-4.9.3"
		"third_party/catapult/third_party/html5lib-1.1"
		"third_party/catapult/third_party/polymer"
		"third_party/catapult/third_party/six"
		"third_party/catapult/third_party/typ"
		"third_party/catapult/tracing/third_party/d3"
		"third_party/catapult/tracing/third_party/gl-matrix"
		"third_party/catapult/tracing/third_party/jpeg-js"
		"third_party/catapult/tracing/third_party/jszip"
		"third_party/catapult/tracing/third_party/mannwhitneyu"
		"third_party/catapult/tracing/third_party/oboe"
		"third_party/catapult/tracing/third_party/pako"
		"third_party/ced"
		"third_party/chromium-bidi"
		"third_party/cld_3"
		"third_party/closure_compiler"
		"third_party/compiler-rt" # M137 requires atomic
		"third_party/content_analysis_sdk"
		"third_party/cpuinfo"
		"third_party/crabbyavif"
		"third_party/crashpad"
		"third_party/crashpad/crashpad/third_party/lss"
		"third_party/crashpad/crashpad/third_party/zlib"
		"third_party/crc32c"
		"third_party/cros_system_api"
		"third_party/d3"
		$(_keeplibs_usex system-dav1d '' 'third_party/dav1d')
		"third_party/dawn"
		"third_party/dawn/third_party/gn/webgpu-cts"
		"third_party/dawn/third_party/libdrm"										# Do not prune with or without system-libdrm.  system-libdrm needs third_party/libdrm/src/gen_table_fourcc.py
		"third_party/dawn/third_party/OpenGL-Registry"
		"third_party/dawn/third_party/renderdoc"
		"third_party/dawn/third_party/webgpu-headers"
		"third_party/depot_tools"
		"third_party/devscripts"
		"third_party/devtools-frontend"
		"third_party/devtools-frontend/src/front_end/third_party/acorn"
		"third_party/devtools-frontend/src/front_end/third_party/additional_readme_paths.json"
		"third_party/devtools-frontend/src/front_end/third_party/axe-core"
		"third_party/devtools-frontend/src/front_end/third_party/chromium"
		"third_party/devtools-frontend/src/front_end/third_party/codemirror"
		"third_party/devtools-frontend/src/front_end/third_party/csp_evaluator"
		"third_party/devtools-frontend/src/front_end/third_party/diff"
		"third_party/devtools-frontend/src/front_end/third_party/i18n"
		"third_party/devtools-frontend/src/front_end/third_party/intl-messageformat"
		"third_party/devtools-frontend/src/front_end/third_party/json5"
		"third_party/devtools-frontend/src/front_end/third_party/legacy-javascript"
		"third_party/devtools-frontend/src/front_end/third_party/lighthouse"
		"third_party/devtools-frontend/src/front_end/third_party/lit"
		"third_party/devtools-frontend/src/front_end/third_party/marked"
		"third_party/devtools-frontend/src/front_end/third_party/puppeteer"
		"third_party/devtools-frontend/src/front_end/third_party/puppeteer/package/lib/third_party/mitt"
		"third_party/devtools-frontend/src/front_end/third_party/puppeteer/package/lib/third_party/parsel-js"
		"third_party/devtools-frontend/src/front_end/third_party/puppeteer/package/lib/third_party/rxjs"
		"third_party/devtools-frontend/src/front_end/third_party/puppeteer/package/lib/third_party/urlpattern-polyfill"
		"third_party/devtools-frontend/src/front_end/third_party/source-map-scopes-codec"
		"third_party/devtools-frontend/src/front_end/third_party/third-party-web"
		"third_party/devtools-frontend/src/front_end/third_party/vscode.web-custom-data"
		"third_party/devtools-frontend/src/front_end/third_party/wasmparser"
		"third_party/devtools-frontend/src/front_end/third_party/web-vitals"
		"third_party/devtools-frontend/src/third_party"
		'third_party/devtools-frontend/src/third_party/esbuild'
		"third_party/dragonbox"
		"third_party/eigen3"
		"third_party/emoji-segmenter"
		"third_party/farmhash"
		"third_party/fast_float"
		"third_party/fdlibm"
		"third_party/federated_compute/chromium/fcp/confidentialcompute"
		"third_party/federated_compute/chromium/fcp/protos"
		"third_party/federated_compute/chromium/fcp/secagg"
		"third_party/federated_compute/chromium/fcp/client"
		"third_party/federated_compute/src/fcp/base"
		"third_party/federated_compute/src/fcp/confidentialcompute"
		"third_party/federated_compute/src/fcp/protos"
		"third_party/federated_compute/src/fcp/client"
		"third_party/federated_compute/src/fcp/secagg"
		"third_party/federated_compute/third_party/googleapis/src/google"
		"third_party/federated_compute/third_party/tensorflow-federated"
		"third_party/federated_compute/third_party/protodatastore-cpp"
		$(_keeplibs_usex system-ffmpeg '' 'third_party/ffmpeg')
		"third_party/fft2d"
		$(_keeplibs_usex system-flatbuffers '' 'third_party/flatbuffers')
		$(_keeplibs_usex system-flac '' 'third_party/flac')
		$(_keeplibs_usex system-fontconfig '' 'third_party/fontconfig')
		"third_party/fp16"
		$(_keeplibs_usex system-freetype '' 'third_party/freetype')
		"third_party/fusejs"
		$(_keeplibs_usex test 'third_party/fuzztest')
		"third_party/fxdiv"
		"third_party/gemmlowp"
		$(_keeplibs_usex test 'third_party/google_benchmark/src/include/benchmark')
		$(_keeplibs_usex test 'third_party/google_benchmark/src/src')
		"third_party/google_input_tools"
		"third_party/google_input_tools/third_party/closure_library"
		"third_party/google_input_tools/third_party/closure_library/third_party/closure"
		"third_party/googletest"
		"third_party/gperf" # We symlink system gperf, but this will purge the symlink since we tidy up afterwards.
		$(_keeplibs_usex system-harfbuzz '' 'third_party/harfbuzz')
		$(_keeplibs_usex system-highway '' 'third_party/highway')
		"third_party/hunspell"
		"third_party/hyphenation-patterns" # Required to build ungoogled-chromium
		"third_party/iamf_tools"
		$(_keeplibs_usex system-icu '' 'third_party/icu')
		"third_party/ink/src/ink/brush"
		"third_party/ink/src/ink/color"
		"third_party/ink/src/ink/geometry"
		"third_party/ink/src/ink/rendering"
		"third_party/ink/src/ink/rendering/skia/common_internal"
		"third_party/ink/src/ink/rendering/skia/native"
		"third_party/ink/src/ink/rendering/skia/native/internal"
		"third_party/ink/src/ink/strokes"
		"third_party/ink/src/ink/types"
		"third_party/inspector_protocol"
		"third_party/ipcz"
		"third_party/jinja2"
		$(_keeplibs_usex system-jsoncpp '' 'third_party/jsoncpp')
		"third_party/lens_server_proto"
		"third_party/leveldatabase"
		"third_party/libaddressinput"
		$(_keeplibs_usex system-libaom '' 'third_party/libaom')
		$(_keeplibs_usex system-libaom '' 'third_party/libaom/source/libaom/third_party/fastfeat')
		$(_keeplibs_usex system-libaom '' 'third_party/libaom/source/libaom/third_party/x86inc')
		"third_party/libc++"
		"third_party/libdrm"												# Do not prune with or without system-libdrm.  system-libdrm needs third_party/libdrm/src/gen_table_fourcc.py
		"third_party/libgav1"
		"third_party/libjingle"
		$(_keeplibs_usex system-libjpeg-turbo '' 'third_party/libjpeg_turbo')
		"third_party/libpfm4"
		"third_party/libphonenumber"
		$(_keeplibs_usex system-libpng '' 'third_party/libpng')
		"third_party/libsrtp"
		"third_party/libsync"
		"third_party/libtess2/libtess2"
		"third_party/libtess2/src/Include"
		"third_party/libtess2/src/Source"
		"third_party/liburlpattern"
		$(_keeplibs_usex system-libusb '' "third_party/libusb")								# Needs vendored interrupt.h for macos build
		"third_party/libva_protected_content"
		$(_keeplibs_usex system-libvpx '' 'third_party/libvpx')
		$(_keeplibs_usex system-libvpx '' 'third_party/libvpx/source/libvpx/third_party/x86inc')
		$(_keeplibs_usex system-libxslt '' 'third_party/libxslt')
		"third_party/libwebm"
		"third_party/libx11"
		$(_keeplibs_usex system-libxml '' 'third_party/libxml')
		"third_party/libxcb-keysyms"
		"third_party/libxml/chromium"
		$(_keeplibs_usex system-libyuv '' 'third_party/libyuv')
		"third_party/libzip"
		"third_party/lit"
		"third_party/llvm-libc"
		"third_party/llvm-libc/src/shared/"
		$(_keeplibs_usex system-clang '' 'third_party/llvm-libclang')							# Allow vendored prebuilt libclang.so for vendored-clang.
		"third_party/lottie"
		"third_party/lss"
		"third_party/lzma_sdk"
		"third_party/mako"
		"third_party/markupsafe"
		"third_party/material_color_utilities"
		"third_party/metrics_proto"
		$(_keeplibs_usex system-minigbm '' 'third_party/minigbm')
		"third_party/ml_dtypes"
		"third_party/modp_b64"
		"third_party/nasm"
		"third_party/nearby"
		"third_party/neon_2_sse"
		"third_party/node"
		"third_party/oak/chromium/proto"
		"third_party/oak/chromium/proto/attestation"
		"third_party/oak/src/oak_session/tls"
		"third_party/omnibox_proto"
		"third_party/one_euro_filter"
		"third_party/openh264rs"
		"third_party/openscreen"
		"third_party/openscreen/src/third_party/"
		"third_party/openscreen/src/third_party/tinycbor/src/src"
		$(_keeplibs_usex system-openh264 '' 'third_party/openh264')
		"third_party/openxr"
		$(_keeplibs_usex system-opus '' 'third_party/opus')
		"third_party/ots"
		"third_party/pdfium"
		"third_party/pdfium/third_party/agg23"
		"third_party/pdfium/third_party/bigint"
		$(_keeplibs_usex system-freetype '' 'third_party/pdfium/third_party/freetype')
		'third_party/pdfium/third_party/lcms'										# Vendored required
		$(_keeplibs_usex system-libopenjpeg '' 'third_party/pdfium/third_party/libopenjpeg')
		$(_keeplibs_usex system-libtiff '' 'third_party/pdfium/third_party/libtiff')
		"third_party/perfetto"
		"third_party/perfetto/protos/third_party/android"
		"third_party/perfetto/protos/third_party/chromium"
		"third_party/perfetto/protos/third_party/pprof"
		"third_party/perfetto/protos/third_party/primes"
		"third_party/perfetto/protos/third_party/simpleperf"
		"third_party/pffft"
		"third_party/ply"
		"third_party/polymer"
		"third_party/private_membership"
		"third_party/private-join-and-compute"
		$(_keeplibs_usex system-protobuf '' 'third_party/protobuf')
		$(_keeplibs_usex system-protobuf '' 'third_party/protobuf/third_party/utf8_range')
		"third_party/pthreadpool"
		"third_party/puffin"
		"third_party/pyjson5"
		"third_party/pyyaml"
		"third_party/rapidhash"
		$(_keeplibs_usex system-re2 '' 'third_party/re2')
		"third_party/readability"
		"third_party/rnnoise"
		"third_party/rust"
		"third_party/rust-toolchain"
		"third_party/rust-toolchain/crubit/lib/third_party/crubit"
		"third_party/ruy"
		"third_party/s2cellid"
		"third_party/safeint"
		"third_party/search_engines_data"
		"third_party/securemessage"
		"third_party/selenium-atoms"
		"third_party/sentencepiece"
		"third_party/sentencepiece/src/third_party/darts_clone"
		"third_party/sframe"
		"third_party/shell-encryption"
		$(_keeplibs_usex system-simdutf '' 'third_party/simdutf')
		"third_party/simplejson"
		"third_party/six"
		"third_party/skia"
		"third_party/skia/include/third_party/vulkan"
	#	$(_keeplibs_usex system-harfbuzz '' 'third_party/skia/third_party/harfbuzz')
	#	$(_keeplibs_usex system-harfbuzz '' 'third_party/skia/third_party/expat')
	#	$(_keeplibs_usex system-icu '' 'third_party/skia/third_party/icu')
	#	$(_keeplibs_usex system-freetype '' 'third_party/skia/third_party/freetype2')
	#	$(_keeplibs_usex system-libpng '' 'third_party/skia/third_party/libpng')
	#	$(_keeplibs_usex system-libwebp '' 'third_party/skia/third_party/libwebp')
	#	$(_keeplibs_usex system-libjpeg-turbo '' 'third_party/skia/third_party/libjpeg-turbo')
	#	$(_keeplibs_usex system-zlib '' 'third_party/skia/third_party/zlib'
		"third_party/smhasher"
		$(_keeplibs_usex system-snappy '' 'third_party/snappy')
		$(_keeplibs_usex system-spirv-headers '' 'third_party/spirv-headers')
		$(_keeplibs_usex system-spirv-tools '' 'third_party/spirv-tools')
		'third_party/sqlite'												# Vendored required
		"third_party/swiftshader"
		"third_party/swiftshader/third_party/astc-encoder"
		"third_party/swiftshader/third_party/llvm-subzero"
		"third_party/swiftshader/third_party/marl"
		$(_keeplibs_usex system-spirv-headers '' 'third_party/swiftshader/third_party/SPIRV-Headers/include/spirv')
		$(_keeplibs_usex system-spirv-tools '' 'third_party/swiftshader/third_party/SPIRV-Tools')
		$((use arm64 || use ppc64) && echo "third_party/swiftshader/third_party/llvm-10.0")
		"third_party/swiftshader/third_party/subzero"
		"third_party/tensorflow_models"
		"third_party/tensorflow-text"
		$(_keeplibs_usex test 'third_party/test_fonts')
		$(_keeplibs_usex test 'third_party/test_fonts/fontconfig')
		$(_keeplibs_usex test 'third_party/test_fonts/test_fonts')
		"third_party/tflite"
		"third_party/tflite/src/third_party/fft2d"
		"third_party/tflite/src/third_party/xla/third_party/tsl"
		"third_party/tflite/src/third_party/xla/xla/tsl/framework"
		"third_party/tflite/src/third_party/xla/xla/tsl/lib/random"
		"third_party/tflite/src/third_party/xla/xla/tsl/platform"
		"third_party/tflite/src/third_party/xla/xla/tsl/protobuf"
		"third_party/tflite/src/third_party/xla/xla/tsl/util"
		"third_party/ukey2"
		$(in_iuse "cromite" && _keeplibs_usex cromite 'third_party/ungoogled' '')
		$(_keeplibs_usex rar 'third_party/unrar' '')
		"third_party/utf"
		"third_party/vulkan"
		$(_keeplibs_usex system-vulkan-memory-allocator '' 'third_party/vulkan_memory_allocator')
		"third_party/wayland"
		"third_party/webdriver"
		"third_party/webgpu-cts"
		$(_keeplibs_usex system-libwebp '' 'third_party/libwebp')
		"third_party/webrtc"
		"third_party/webrtc/common_audio/third_party/ooura"
		"third_party/webrtc/common_audio/third_party/spl_sqrt_floor"
		"third_party/webrtc/modules/third_party/fft"
		"third_party/webrtc/modules/third_party/g711"
		"third_party/webrtc/modules/third_party/g722"
		"third_party/widevine"
		"third_party/wuffs"
		"third_party/x11proto"
		"third_party/xcbproto"
		"third_party/xnnpack"
		$(_keeplibs_usex system-zlib '' "third_party/zlib")
		"third_party/zlib/google"
		$(_keeplibs_usex system-zstd '' 'third_party/zstd')
		"third_party/zxcvbn-cpp"
		"url/third_party/mozilla"
	#	"v8/third_party/glibc"
		"v8/third_party/inspector_protocol"
		"v8/third_party/rapidhash-v8"
		"v8/third_party/siphash"
		"v8/third_party/utf8-decoder"
		"v8/third_party/v8"
		"v8/third_party/valgrind"
		$(_keeplibs_usex system-woff2 '' 'third_party/woff2')

	# gyp -> gn leftovers
		"third_party/speech-dispatcher"
		"third_party/usb_ids"
	)

	# We need to generate ppc64 stuff because upstream does not ship it yet
	# it has to be done before unbundling.
	if use ppc64 ; then
		pushd "third_party/libvpx" >/dev/null 2>&1 || die
			mkdir -p "source/config/linux/ppc64" || die
	# The script requires git and clang, bug #832803
	# Revert https://chromium.googlesource.com/chromium/src/+/b463d0f40b08b4e896e7f458d89ae58ce2a27165%5E%21/third_party/libvpx/generate_gni.sh
	# and https://chromium.googlesource.com/chromium/src/+/71ebcbce867dd31da5f8b405a28fcb0de0657d91%5E%21/third_party/libvpx/generate_gni.sh
	# since we're not in a git repo
			sed -i \
				-e "s|^update_readme||g"
				-e "s|clang-format|${EPREFIX}/bin/true|g"
				-e "/^git -C/d"
				-e "/git cl/d"
				-e "/cd \$BASE_DIR\/\$LIBVPX_SRC_DIR/ign format --in-place \$BASE_DIR\/BUILD.gn\ngn format --in-place \$BASE_DIR\/libvpx_srcs.gni" \
				"generate_gni.sh" \
				|| die
			"./generate_gni.sh" || die
		popd >/dev/null 2>&1 || die

		if [[ -e "third_party/ffmpeg" ]] ; then
			pushd "third_party/ffmpeg" >/dev/null 2>&1 || die
				cp \
					"libavcodec/ppc/h264dsp.c" \
					"libavcodec/ppc/h264dsp_ppc.c" \
					|| die
				cp \
					"libavcodec/ppc/h264qpel.c" \
					"libavcodec/ppc/h264qpel_ppc.c" \
					|| die
			popd >/dev/null 2>&1 || die
		fi
	fi

	# Sanity check keeplibs, on major version bumps it is often necessary to update this list
	# and this enables us to hit them all at once.
	# There are some entries that need to be whitelisted (TODO: Why? The file is understandable, the rest seem odd)
	whitelist_libs=(
		"net/third_party/quic"
		"third_party/devtools-frontend/src/front_end/third_party/additional_readme_paths.json"
		"third_party/libjingle"
		"third_party/mesa"
		"third_party/skia/third_party/vulkan"
		"third_party/vulkan"
	)

	local not_found_libs=()
	for lib in "${keeplibs[@]}"; do
		if [[ ! -d "${lib}" ]] && ! has "${lib}" "${whitelist_libs[@]}" ; then
			not_found_libs+=( "${lib}" )
		fi
	done

	if (( ${#not_found_libs[@]} > 0 )) ; then
eerror "The following \`keeplibs\` directories were not found in the source tree:"
		local lib
		for lib in "${not_found_libs[@]}"; do
			eerror "  ${lib}"
		done
eerror "Please update the ebuild to remove or disable those keeplibs rows."
		die
	fi

	if ! is_generating_credits ; then
einfo "Unbundling third party internal libraries and packages ..."
	# Remove most bundled libraries. Some are still needed.
		"build/linux/unbundle/remove_bundled_libraries.py" \
			"${keeplibs[@]}" \
			--do-remove \
			|| die
	fi

	prepare_symlinks_post

	if ! is_generating_credits ; then
	# Interferes with our bundled clang path; we don't want stripped binaries anyway.
		sed -i \
			-e 's|${clang_base_path}/bin/llvm-strip|/bin/true|g' \
			-e 's|${clang_base_path}/bin/llvm-objcopy|/bin/true|g' \
			"build/linux/strip_binary.gni" || die
	fi

	(( ${NABIS} > 1 )) && multilib_copy_sources
}

has_sanitizer_option() {
	local needle="${1}"
	local haystack
	for haystack in $(echo "${CFLAGS}" \
		| grep -E -e "-fsanitize=[a-z,]+( |$)" \
		| sed -e "s|-fsanitize||g" | tr "," "\n") ; do
		[[ "${haystack}" == "${needle}" ]] && return 0
	done
	return 1
}

append_all() {
	append-flags "${@}"
	append-ldflags "${@}"
}

# Same as:
# portageq metadata "${repo_root}" installed "${atom}" repository
get_repo() {
	local repo_root="${1}"
	local atom="${2}"
	# This is much faster than portageq
	local f="${repo_root}/var/db/pkg/www-client/google-chrome-120.0.6099.109/repository"
	if [[ -e "${f}" ]] ; then
		local repo=$(cat "${repo_root}/var/db/pkg/www-client/google-chrome-120.0.6099.109/repository")
		echo "${repo}"
	else
		echo ""
	fi
}

show_clang_header_warning() {
	local clang_slot="${1}"
	grep -q -r \
		-e "FORCE_CLANG_STDATOMIC_H" \
		"${BROOT}/usr/lib/clang/${clang_slot}/include/stdatomic.h" \
		&& return
ewarn
ewarn "${BROOT}/usr/lib/clang/${clang_slot}/include/stdatomic.h requires header"
ewarn "modifications.  Solutions ..."
ewarn
ewarn "Solution 1 - Manual edit:"
ewarn
ewarn "  See ebuild for details with keyword search atomic_load."
ewarn
ewarn "Solution 2 - Emerge either:"
ewarn
ewarn "  llvm-core/clang:16::oiledmachine-overlay"
ewarn "  llvm-core/clang:17::oiledmachine-overlay"
ewarn
ewarn "Solution 3 - Emerge this package with gcc."
ewarn
#
# The problem:
#
#../../third_party/boringssl/src/crypto/refcount_c11.c:37:23: error: address argument to atomic operation must be a pointer to a trivially-copyable type ('_Atomic(CRYPTO_refcount_t) *' invalid)
#  uint32_t expected = atomic_load(count);
#                      ^~~~~~~~~~~~~~~~~~
#/usr/lib/gcc/xxx-pc-linux-gnu/12/include/stdatomic.h:142:27: note: expanded from macro 'atomic_load'
##define atomic_load(PTR)  atomic_load_explicit (PTR, __ATOMIC_SEQ_CST)
#                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
#/usr/lib/gcc/xxx-pc-linux-gnu/12/include/stdatomic.h:138:5: note: expanded from macro 'atomic_load_explicit'
#    __atomic_load (__atomic_load_ptr, &__atomic_load_tmp, (MO));        \
#    ^              ~~~~~~~~~~~~~~~~~
#
# The solution:
#
# Change /usr/lib/clang/17/include/stdatomic.h as follows:
#
##if __STDC_HOSTED__ &&                                                          \
#    __has_include_next(<stdatomic.h>) &&                                        \
#    (!defined(_MSC_VER) || (defined(__cplusplus) && __cplusplus >= 202002L)) && \
#    (!defined(FORCE_CLANG_STDATOMIC_H))
#
# "and emerge with clang:17."
#
}

_use_system_clang() {
einfo "C/C++ compiler:  Clang (system)"
	# See build/toolchain/linux/unbundle/BUILD.gn for allowed overridable envvars.
	# See build/toolchain/gcc_toolchain.gni#L657 for consistency.

	setup_system_clang_paths

	if [[ -z "${LLVM_SLOT}" ]] ; then
		die "LLVM_SLOT should not be empty"
	fi

	if tc-is-cross-compiler ; then
		export CC="${CBUILD}-clang-${LLVM_SLOT} -target ${CHOST} --sysroot ${BROOT} $(get_abi_CFLAGS ${ABI})"
		export CXX="${CBUILD}-clang++-${LLVM_SLOT} -target ${CHOST} --sysroot ${BROOT} $(get_abi_CFLAGS ${ABI})"
		export BUILD_CC="${CBUILD}-clang-${LLVM_SLOT}"
		export BUILD_CXX="${CBUILD}-clang++-${LLVM_SLOT}"
		export BUILD_AR="llvm-ar"
		export BUILD_NM="llvm-nm"
	else
		export CC="${CHOST}-clang-${LLVM_SLOT} $(get_abi_CFLAGS ${ABI})"
		export CXX="${CHOST}-clang++-${LLVM_SLOT} $(get_abi_CFLAGS ${ABI})"
	fi

	if tc-is-cross-compiler ; then
		CPP="${CBUILD}-clang-${LLVM_SLOT} -E"
	else
		CPP="${CHOST}-clang-${LLVM_SLOT} -E"
	fi

	# Sometimes, when adding a new LLVM slot, devs (me) forget to install an
	# appropriate lld.
	if tc-ld-is-lld ; then
		local lld_ver=$(ld.lld --version \
			| awk '{split($2,a,"."); print a[1]}' \
			|| die "Failed to check lld version")
		if [[ "${lld_ver}" -lt "${LLVM_SLOT}" ]]; then
eerror
eerror "Your lld version (${lld_ver}) is too old for the selected LLVM slot"
eerror "(${LLVM_SLOT}). Please install a newer lld or select an older LLVM"
eerror "slot."
eerror
			die
		fi
	fi

	export AR="llvm-ar" # Required for LTO
	export NM="llvm-nm"
	export READELF="llvm-readelf"
	export STRIP="llvm-strip"
}

_set_system_cc() {
	# Final CC selected
	LLVM_SLOT=""

	_use_system_clang

	filter-flags "-Wl,--as-needed"

	# Always use Clang.
	# Get the stdatomic.h from clang not from gcc.
	# -stdlib=libc++ was already applied in the system-clang-flags-3.patch
	filter-flags "-stdlib=libc++"

	if ver_test "${LLVM_SLOT}" -ge "16" ; then
#		append-cppflags "-isystem/usr/lib/clang/${LLVM_SLOT}/include"
		show_clang_header_warning "${LLVM_SLOT}"
	else
		local clang_pv=$(best_version "llvm-core/clang:${LLVM_SLOT}" \
			| sed -e "s|llvm-core/clang-||")
		clang_pv=$(ver_cut "1-3" "${clang_pv}")
#		append-cppflags "-isystem/usr/lib/clang/${clang_pv}/include"
		show_clang_header_warning "${clang_pv}"
	fi
	append-cppflags "-DFORCE_CLANG_STDATOMIC_H"

	# Check for missing symbols bug.
	# ${CC} contaims a space.  Do not quote.
	if ! ${CC} --version ; then
eerror
eerror "Failed sanity check."
eerror
eerror "CC:  ${CC} (system)"
eerror "LLVM_SLOT:  ${LLVM_SLOT}"
eerror "PATH:  ${PATH}"
eerror "CFLAGS:  ${CFLAGS}"
eerror
		die
	fi
	_system_toolchain_checks

	# Make sure the build system will use the right tools, bug #340795.
	tc-export AR CC CXX NM READELF STRIP

	strip-unsupported-flags
}

_use_vendor_clang() {
einfo "C/C++ compiler:  Clang (vendored)"
	setup_vendor_clang_paths
	export CC="clang"
	export CXX="clang++"
	export CPP="${CC} -E"
	export AR="llvm-ar"
	export NM="llvm-nm"
	export OBJCOPY="llvm-objcopy"
	export OBJDUMP="llvm-objdump"
	export READELF="llvm-readelf"
	export STRIP="llvm-strip"
	LLVM_SLOT=$(${CC} --version \
		| head -n 1 \
		| cut -f 3 -d " " \
		| cut -f 1 -d ".")
	if [[ "${LLVM_VENDORED_SLOT}" != "${LLVM_SLOT}" ]] ; then
eerror
eerror "Fix LLVM_VENDORED_SLOT.  Set it to LLVM_SLOT."
eerror
eerror "LLVM_VENDORED_SLOT:  ${LLVM_VENDORED_SLOT}"
eerror "LLVM_SLOT:  ${LLVM_SLOT}"
eerror
		die
	fi

	# Check for missing symbols bug.
	# ${CC} contaims a space.  Do not quote.
	if ! ${CC} --version ; then
eerror
eerror "Failed sanity check."
eerror
eerror "CC:  ${CC} (vendored)"
eerror "PATH:  ${PATH}"
eerror "CFLAGS:  ${CFLAGS}"
eerror
		die
	fi
}

_set_vendor_cc() {
	_use_vendor_clang
	strip-unsupported-flags
}

_src_configure_compiler() {
	if use system-clang ; then
		_set_system_cc
	else
		_set_vendor_cc
	fi

	if use system-rust ; then
		setup_system_rust_paths
		verify_system_rust
	else
		setup_vendored_rust_paths
		verify_vendored_rust
	fi

	strip-unsupported-flags
	if use official ; then
		filter-flags "-march=*"
		filter-flags "-O*"
		strip-flags
	fi
	${CC} --version || die
}

src_configure() {
	:
}

_configure_compiler_common() {
	local node_pv=$(node --version | sed -e "s|^v||g")
einfo "Node version:  ${node_pv}"

	# Sanity check esbuild version before we start removing files.
	# We _could_ patch the version check out - in theory esbuild upstream are being super conservative after
	# arch(AUR) packaged an `esbuild` binary and set ESBUILD_BINARY_PATH=/usr/bin/esbuild, causing much breakage,
	# but this is fine too and exactly matches what upstream are expecting.
	# https://github.com/evanw/esbuild/issues/2894
	if use system-esbuild ; then
		local actual_pv=$(grep "version" "${S}/third_party/devtools-frontend/src/node_modules/esbuild/package.json" | cut -f 4 -d '"')
		local expected_pv="${ESBUILD_VER}"
		if ver_test "${actual_pv}" "-ne" "${expected_pv}" ; then
eerror "QA:  Bump dev-util/esbuild ebuild and ESBUILD_VER to ${actual_pv}"
eerror "Actual esbuild PV:  ${actual_pv}"
eerror "Expected ebuild PV:  ${expected_pv}"
			die
		fi
	fi

	local typescript_pv=""
	if use system-typescript ; then
	# The version is messed up for the npm version.
		typescript_pv=$("/opt/chromium-typescript/${TYPESCRIPT_VER}/bin/tsc" --version | cut -f 2 -d " ")
	else
		local os_arch=$(_get_typescript_os_arch)
		typescript_pv=$("${S}/third_party/typescript/${os_arch}/src/lib/tsc" --version | cut -f 2 -d " ")
	fi
einfo "TypeScript version:  ${typescript_pv}"

	if use system-clang ; then
		_configure_system_toolchain
		myconf_gn+=(
			"use_system_clang=true"
		)
	else
		myconf_gn+=(
			"is_clang=true"
			"use_system_clang=false"
		)
	fi

	# Not an issue with vendored Rust.
	# The tarball-lite may possibly work with only system-clang at this time.
	# Using alloc token may require vendored clang.
	if [[ "${DOWNLOAD_FLAVOR}" == "tarball-lite" ]] ; then
ewarn "Detected tarball-lite ..."
ewarn "Disabling alloc token which decreases security, removing mitigation for type confusion and heap grooming attacks."
		myconf_gn+=(
			"use_alloc_token=false"
		)
	fi

	myconf_gn+=(
		"use_glibc=$(usex elibc_glibc true false)"
		"rust_crubit_root=\"//third_party/rust-toolchain/crubit/\""
	)

	# Set in system-clang-flags.patch
	filter-flags \
		"-D_POSIX_SEM_VALUE_MAX=*" \
		"-DMB_LEN_MAX=*" \
		"-DNAME_MAX=*" \
		"-DPATH_MAX=*" \
		"-DSSIZE_MAX=*"

	check-compiler-switch_end

	# Strip incompatable linker flags
	strip-unsupported-flags

	# Handled by the build scripts
	filter-flags "-f*visibility*"

	# Avoid CFLAGS problems, bug #352457, bug #390147.
	if ! use custom-cflags ; then
		strip-flags
	fi

	if use system-clang ; then
		local libdir=$(get_libdir)
		myconf_gn+=(
			"llvm_libdir=\"${libdir}\""
		)
	fi

	if tc-is-clang ; then
		local clang_major_pv=$(clang-major-version)
		local clang_full_pv=$(clang-fullversion)
		if ver_test "${clang_major_pv}" "-ge" "16" ; then
			myconf_gn+=(
				"clang_version=${clang_major_pv}"
			)
		else
			myconf_gn+=(
				"clang_version=${clang_full_pv}"
			)
		fi
	fi

	if use system-go ; then
		myconf_gn+=(
			"tint_use_system_go=true"		# A custom flag associated with the chromium-*-dawn-system-go.patch
		)
	fi

	# We don't use the same clang version as upstream, and with -Werror
	# we need to make sure that we don't get superfluous warnings.
	append-flags "-Wno-unknown-warning-option"
	if tc-is-cross-compiler ; then
		export BUILD_CXXFLAGS+=" -Wno-unknown-warning-option"
		export BUILD_CFLAGS+=" -Wno-unknown-warning-option"
	fi

	if ! use custom-cflags ; then
	# Debug info section overflows without component build
	# Prevent linker from running out of address space, bug #471810.
		filter-flags "-g*"
	fi

	#
	# 949123: Several multimedia components explicitly build with specific CFLAGS and
	# use runtime detection to enable optimisations; unfortunately any of our CFLAGS are suffixed
	# to the end of the command line, which causes build failures.
	#
	# Since M150 `skia` will begin breaking for x86_64 due to compilation of `avx512` code paths;
	# we need to filter these for all arches.
	#
	filter-flags "-march*" "-mtune*" "-mcpu*"

	myconf_gn+=(
	# The sysroot is the oldest debian image that Chromium supports.  We don't need it.
		"use_sysroot=false"

	#
	# Turn off all the static checker stuff, linter stuff, style formatting
	# stuff that is supposed to be only enabled in upstream and dev
	# branches.
	#
	# These are assumed to only do fatal checks but do not actually
	# fix/modify anything.
	#
	# See
	# build/config/clang/BUILD.gn
	# build/config/clang/clang.gni
	#
		"use_clang_modules=false"			# M141 enables this for the linux platform by default.
		"clang_use_raw_ptr_plugin=false"
		"enable_check_raw_ptr_fields=false"
		"enable_check_raw_ref_fields=false"

		"treat_warnings_as_errors=false"

	# Relax check, already handled by ebuild
		"node_version_check=false"
	)

	# Dedupe flags
	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		:
	else
		myconf_gn+=(
			"clang_use_chrome_plugins=false"	# Slows down build.  It should only used for dev builds.
		)
	fi
}

_configure_build_system() {
	if [[ "${FEATURES}" =~ "icecream" ]] ; then
eerror
eerror "FEATURES=icecream is not supported because it requires GCC."
eerror "This ebuild always uses Clang."
eerror
		die
	fi

	if [[ "${FEATURES}" =~ "icecream" ]] && has_version "sys-devel/icecream" ; then
		myconf_gn+=(
			"use_debug_fission=false"
		)
	fi

	# I noticed that the vendored clang doesn't use ccache.  Let us explicitly use ccache if requested.
	# See https://github.com/chromium/chromium/blob/159.0.8154.112/build/toolchain/cc_wrapper.gni#L36
	if ! use system-clang ; then
		if [[ "${FEATURES}" =~ "ccache" ]] && has_version "dev-util/ccache" ; then
			myconf_gn+=(
				"cc_wrapper=\"ccache\""
			)
			export CCACHE_BASEDIR="${TMPDIR}"
		fi

		[[ "${FEATURES}" =~ "distcc" ]] && die "FEATURES=distcc with USE=-system-clang is not supported by the ebuild."
		[[ "${FEATURES}" =~ "icecream" ]] && die "FEATURES=icecream with USE=-system-clang is not supported by the ebuild."
	fi

	if [[ "${FEATURES}" =~ ("distcc"|"icecream") ]] ; then
		export DISTRIBUTED_BUILD=1
	fi
}

# This function replaces get_rust_prefix().
# Do not use the rust.eclass to avoid *DEPENDs issues.
get_rust_base_path() {
	[[ -z "${RUST_SLOT}" ]] && die "QA:  RUST_SLOT is not initalized."
	if [[ "${RUST_TYPE}" == "binary" ]] ; then
		echo "${BROOT}/opt/rust-bin-${RUST_SLOT}"
	elif [[ "${RUST_TYPE}" == "source" ]] ; then
		echo "${BROOT}/usr/lib/rust/${RUST_SLOT}"
	elif [[ "${RUST_TYPE}" == "vendored" ]] ; then
		echo "${S}/third_party/rust-toolchain"
	fi
}

# get_llvm_prefix is part of the llvm* eclass.
# Do not use the llvm eclass to avoid *DEPENDs issues.
# This function replaces get_llvm_prefix()
get_bindgen_libclang_path() {
	[[ -z "${LLVM_SLOT}" ]] && die "QA:  LLVM_SLOT not initalized."
	if use system-clang ; then
		local libdir=$(get_libdir)
		echo "${BROOT}/usr/lib/llvm/${LLVM_SLOT}/${libdir}"
	else
		echo "${BROOT}${CHROMIUM_TOOLCHAIN_PREFIX}/clang/lib/clang/${LLVM_VENDORED_SLOT}/lib"
	fi
}

_configure_system_toolchain() {
einfo "Using the system toolchain"
	# We already forced the "correct" clang via pkg_setup
	# See _set_system_cc

	if tc-is-clang ; then
		myconf_gn+=(
			"is_clang=true"
		)
	# Workaround for build failure with clang-18 and -march=native without
	# avx512. Does not affect e.g. -march=skylake, only native (bug #931623).
		if \
			   use amd64 \
			&& is-flagq "-march=native" \
			&& [[ $(clang-major-version) -eq "18" ]] \
			&& [[ $(clang-minor-version) -lt "6" ]] \
			&& ! use cpu_flags_x86_avx512f \
		; then
			append-flags $(test-flags-CXX "-mevex512")
		fi
	else
		myconf_gn+=(
			"is_clang=false"
		)
	fi

	if tc-is-clang ; then
	# https://bugs.gentoo.org/918897#c32
		append-ldflags "-Wl,--undefined-version"
		myconf_gn+=(
			"use_lld=true"
		)
	else
	# This doesn't prevent lld from being used, but rather prevents gn from
	# forcing it.
		myconf_gn+=(
			"use_lld=false"
		)
	fi

	if is-flagq '-flto' || tc-is-clang ; then
		AR="llvm-ar"
		NM="llvm-nm"
		if tc-is-cross-compiler ; then
			BUILD_AR="llvm-ar"
			BUILD_NM="llvm-nm"
		fi
	fi

	if tc-is-cross-compiler ; then
		tc-export "BUILD_"{"AR","CC","CXX","NM"}
		myconf_gn+=(
			"host_pkg_config=\"$(tc-getBUILD_PKG_CONFIG)\""
			"host_toolchain=\"//build/toolchain/linux/unbundle:host\""
			"pkg_config=\"$(tc-getPKG_CONFIG)\""
			"v8_snapshot_toolchain=\"//build/toolchain/linux/unbundle:host\""
		)

	# Setup cups-config, build system only uses --libs option
		if use cups ; then
			mkdir "${T}/cups-config" || die
			cp \
				"${BROOT}/usr/bin/${CHOST}-cups-config" \
				"${T}/cups-config/cups-config" \
				|| die
			export PATH="${PATH}:${T}/cups-config"
		fi

	# Don't inherit PKG_CONFIG_PATH from environment
		local -x PKG_CONFIG_PATH=""
	else
		myconf_gn+=(
			"host_toolchain=\"//build/toolchain/linux/unbundle:default\""
		)
	fi

	# We don't want to depend on llvm/llvm-r1 eclasses.

	# LLVM_CONFIG is empty when unset when calling llvm_fix_tool_path.  (Default)
	# When LLVM_CONFIG="llvm-config", it is set to LLVM_CONFIG="${BROOT}/usr/lib/llvm/${LLVM_SLOT}/bin/llvm-config".
	# oiledmachine-overlay:  Removed LLVM_CONFIG change

	if use system-rust ; then
		setup_system_rust_paths
	else
		setup_vendored_rust_paths
	fi

	[[ -z "${RUST_SLOT}" ]] && die "QA:  RUST_SLOT is not initalized."
	[[ -z "${RUST_TYPE}" ]] && die "QA:  RUST_TYPE is not initalized."
	einfo "Using Rust slot ${RUST_SLOT}, ${RUST_TYPE} to build"

	# I hate doing this but upstream Rust have yet to come up with a better
	# solution for us poor packagers. Required for Split LTO units, which
	# are required for CFI.
	export RUSTC_BOOTSTRAP=1

	# Add sanity checks for llvm.eclass and other LLVM variables.
	if ver_test "${LLVM_SLOT}" "-lt" "${LIBCXX_SLOT_MIN}" ; then
eerror "QA:  Update _LLVM_KNOWN_SLOTS in llvm.eclass"
eerror "QA:  Update LIBCXX_SLOT_MIN"
eerror "QA:  Update LLVM_SLOT in setup_system_clang_paths()"
		die
	fi


	[[ -z "${RUST_SLOT}" ]] && die "QA:  RUST_SLOT is not initalized."

	myconf_gn+=(
	# From M127 we need to provide a location for libclang and the clang
	# resource dir so that bindgen can find them
	# Referenced in ${WORKDIR}/chromium-patches-150-1/toolchain/cr149-bindgen-libclang-paths.patch (distro patchset)
		"bindgen_libclang_path=\"$(get_bindgen_libclang_path)\""
		"bindgen_clang_resource_dir=\"${EPREFIX}/usr/lib/clang/${LLVM_SLOT}/include\""
		"bindgen_extra_clang_args=[\"-I${EPREFIX}/usr/lib/clang/${LLVM_SLOT}/include\"]"

		"clang_base_path=\"${EPREFIX}/usr/\""
		"custom_toolchain=\"//build/toolchain/linux/unbundle:default\""
		"rust_bindgen_root=\"${EPREFIX}/usr/\""
		"rust_sysroot_absolute=\"$(get_rust_base_path)\""
		"rustc_version=\"${RUST_SLOT}\""

	# Silenced
	# The expected Rust version is [...] but the actual version is None
		#"use_chromium_rust_toolchain=false"
	)

	# mold was already tested

	if [[ ${LLVM_SLOT} -lt 23 ]]; then
	# Workaround for -fsanitize-ignore-for-ubsan-feature (added in LLVM 23)
		myconf_gn+=( 'clang_has_ubsan_feature_ignore=false' )
	fi
}

_remove_hardening_flags() {
	# Dedupe flags.  Handled in build scripts.
	# Prevent duplicates in cross-compile case.
	filter-flags \
		"-D_FORTIFY_SOURCE*" \
		"-U_FORTIFY_SOURCE" \
		"-f*cf-protection=*" \
		"-f*delete-null-pointer-checks" \
		"-f*hardened" \
		"-f*sanitize=*" \
		"-f*sanitize-recover" \
		"-f*stack-clash-protection" \
		"-f*stack-protector" \
		"-f*strict-flex-arrays=*" \
		"-f*strict-overflow" \
		"-f*trapv" \
		"-f*trivial-auto-var-init=*" \
		"-f*visibility=*" \
		"-f*visibility-inlines-hidden" \
		"-f*vtable-verify=*" \
		"-f*wrapv" \
		"-f*zero-call-used-regs=*" \
		"-m*function-return=*" \
		"-m*indirect-branch=*" \
		"-m*indirect-branch-register" \
		"-m*harden-sls=*" \
		"-m*retpoline" \
		"-m*retpoline-external-thunk" \
		"-Wl,-z,now" \
		"-Wl,-z,relro"

	# _FORTIFY_SOURCE integrity loss mitigation flags
	filter-flags \
		"-f*inline" \
		"-f*ipa-cp" \
		"-f*ipa-icf" \
		"-f*lto-promote-static-vtables" \
		"-f*optimize-sibling-calls" \
		"-f*slp-vectorize" \
		"-f*strict-aliasing" \
		"-f*tree-dce" \
		"-f*tree-loop-optimize" \
		"-f*unroll-loops" \
		"-f*vectorize" \
		"-f*whole-program-vtables"

	# Prevent slowdowns with hardening flags
	filter-flags "-fno-inline"

	# Prevent float integrity loss, non-deterministic float issues, or runtime bugs
	filter-flags \
		"-f*fast-math" \
		"-f*fp-contract=*"
}

_remove_debug_flags() {
	# Dedupe flags.  Handled in build scripts.
	# Prevent duplicates in cross-compile case.
	filter-flags \
		"-g1" \
		"-g2" \
		"-g3"
}

_remove_performance_flags() {
	# Dedupe flags.  Handled in build scripts.
	# Prevent duplicates in cross-compile case.
	filter-flags \
		"-f*exceptions" \
		"-f*rtti" \
		"-f*math-errno*" \
		"-f*merge-all-constants" \
		"-f*omit-frame-pointer" \
		"-f*visibility=*" \
		"-f*visibility-inlines-hidden" \
		"-g0" \
		"-m*sse3"
}

_configure_security(){
	if use official ; then
ewarn "Using hardened flag defaults for USE=official."
		_remove_hardening_flags # Do even when cross-compiling
		return
	elif use cpu_flags_arm_bti && use cpu_flags_arm_pac ; then
		:
	elif use cfi ; then
		:
	elif [[ "${ABI}" == "arm64" ]] ; then
ewarn
ewarn "You are missing CFI for execution integrity.  These are associated with"
ewarn "a few top 25 reported vulnerabilities.  Choose one of the following to"
ewarn "mitigate a possible code execution attack."
ewarn
ewarn "The scores:"
ewarn
ewarn "|     Mitigation combo                                           | Score     | Criticality          | Upstream default?             |"
ewarn "|----------------------------------------------------------------|-----------|----------------------|-------------------------------|"
ewarn "|  1. CFI (icall + vcall + cast) + SCS                           | 0.91285   | Security-critical    |                               |"
ewarn "|  2. CFI (icall + vcall + cast) + BTI + PAC                     | 0.9082    | Security-critical    |                               |"
ewarn "|  3. CFI (icall + vcall + cast) + PAC                           | 0.8962    | Security-critical    |                               |"
ewarn "|  4. CFI (icall + vcall + cast) + BTI                           | 0.8815    | Security-critical    |                               |"
ewarn "|  5. CFI (icall + vcall + cast)                                 | 0.87      | Security-critical    |                               |"
ewarn "|  6. CFI (icall + vcall) + ShadowCallStack                      | 0.78725   | Balanced             |                               |"
ewarn "|  7. BTI + PAC                                                  | 0.775     | Balanced             | Yes for arm64 only            |"
ewarn "|  8. CFI (vcall + icall)                                        | 0.705     | Balanced             | Yes for amd64 official only   |"
ewarn "|  9. CFI (vcall) + ShadowCallStack                              | 0.61175   | Performance-critical |                               |"
ewarn "| 10. PAC                                                        | 0.601     | Performance-critical |                               |"
ewarn "| 11. BTI                                                        | 0.544     | Performance-critical |                               |"
ewarn "| 12. ShadowCallStack                                            | 0.5195    | Performance-critical |                               |"
ewarn "| 13. CFI (vcall)                                                | 0.51      | Performance-critical |                               |"
ewarn
ewarn "The scores reflect maximizing mitigation coverage, minimizing overhead,"
ewarn "and rewarding more for combos that attack widely reported CFI related"
ewarn "vulnerabilities."
ewarn
	elif [[ "${ABI}" == "amd64" ]] ; then
ewarn
ewarn "You are missing CFI for execution integrity.  These are associated with"
ewarn "a few top 25 reported vulnerabilities.  Choose one of the following to"
ewarn "mitigate a possible code execution attack."
ewarn
ewarn "The scores:"
ewarn
	# Do not put ShadowCallStack.  It is broken in amd64.
ewarn "|    Mitigation combo                                           | Score     | Criticality          | Upstream default?           |"
ewarn "|---------------------------------------------------------------|-----------|----------------------|-----------------------------|"
ewarn "| 1. CFI (icall + vcall + cast)                                 | 0.87      | Security-critical    |                             |"
ewarn "| 2. CET                                                        | 0.845     | Balanced             |                             |"
ewarn "| 3. CFI (vcall + icall)                                        | 0.705     | Balanced             | Yes for amd64 official only |"
ewarn "| 4. CFI (vcall)                                                | 0.51      | Performance-critical |                             |"
ewarn
ewarn "The scores reflect maximizing mitigation coverage, minimizing overhead,"
ewarn "and rewarding more for combos that attack widely reported CFI related"
ewarn "vulnerabilities."
ewarn
	else
ewarn
ewarn "You are using an ABI or platform without LLVM CFI (Control Flow Integrity) support."
ewarn "CFI associated attacks are a few of the top 25 reported vulnerabilities list."
ewarn "This increases the attack surface of the build."
ewarn
	fi

	if use official ; then
		CFLAGS_HARDENED_SANITIZERS_DEACTIVATE=1
	fi

einfo "RUSTC:  ${RUSTC}"
	"${RUSTC}" --version >/dev/null 2>&1 || die

	local rust_pv=$("${RUSTC}" --version | cut -f 2 -d " ")
einfo "Rust version:  ${rust_pv}"

	"${RUSTC}" -Z help 2>/dev/null 1>/dev/null
	local is_rust_nightly=$?

	if ! use system-clang ; then
		CFLAGS_HARDENED_IGNORE_SANITIZER_CHECK=1
		CFLAGS_HARDENED_NO_COMPILER_SWITCH=1
	fi
	use system-clang || CFLAGS_HARDENED_USE_VENDORED_CHROMIUM_CLANG=1
	use system-clang || RUSTFLAGS_HARDENED_USE_VENDORED_CHROMIUM_CLANG=1
	use system-rust || RUSTFLAGS_HARDENED_USE_VENDORED_CHROMIUM_RUST=1
	cflags-hardened_append
	rustflags-hardened_append

	local wants_fc_protection=0
	if \
		   is-flagq "-fcf-protection=all" \
		|| is-flagq "-fcf-protection=branch" \
		|| is-flagq "-fcf-protection=return" \
	; then
		wants_fc_protection=1
	fi
	if ! use cet && (( ${wants_fc_protection} == 1 )) ; then
eerror "Enable the cet USE flag"
		die
	fi

	if use official ; then
ewarn "You are using official settings.  For strong hardening, disable this USE flag."
	else
		if is-flagq "-fhardened" ; then
			myconf_gn+=(
				"use_fhardened=true"
			)
			filter-flags \
				"-D_FORTIFY_SOURCE=*" \
				"-f*cf-protection=*" \
				"-f*stack-clash-protection" \
				"-f*stack-protector*" \
				"-f*trivial-auto-var-init=*"
		fi

		if ! use debug ; then
	# The production build uses poison test pattern in non-official by default which is not proper.
			myconf_gn+=(
				"init_stack_vars_zero=true"
			)
		else
			myconf_gn+=(
				"init_stack_vars_zero=false"
			)
		fi

		if is-flagq "-fzero-call-used-regs=all" ; then
			myconf_gn+=(
				"use_zero_call_used_regs=\"all\""
			)
		elif is-flagq "-fzero-call-used-regs=used-all" ; then
			myconf_gn+=(
				"use_zero_call_used_regs=\"used-all\""
			)
		elif is-flagq "-fzero-call-used-regs=used-gpr" ; then
			myconf_gn+=(
				"use_zero_call_used_regs=\"used-gpr\""
			)
		fi

		if is-flagq "-fstrict-flex-arrays=3" ; then
			myconf_gn+=(
				"use_strict_flex_arrays=3"
			)
		elif is-flagq "-fstrict-flex-arrays=2" ; then
			myconf_gn+=(
				"use_strict_flex_arrays=2"
			)
		elif is-flagq "-fstrict-flex-arrays=1" ; then
			myconf_gn+=(
				"use_strict_flex_arrays=1"
			)
		elif is-flagq "-fstrict-flex-arrays=0" ; then
			myconf_gn+=(
				"use_strict_flex_arrays=0"
			)
		fi

		if is-flagq "-fvtable-verify=std" ; then
			myconf_gn+=(
				"use_vtable_verify=\"std\""
			)
		elif is-flagq "-fvtable-verify=preinit" ; then
			myconf_gn+=(
				"use_vtable_verify=\"preinit\""
			)
		fi

		if use cet ; then
			if ! is-flagq "-fhardened" ; then
				myconf_gn+=(
					"use_cf_protection=\"full\""
				)
			fi
			myconf_gn+=(
				"use_rust_cet=true"
			)
		else
			myconf_gn+=(
				"use_cf_protection=\"none\""
			)
		fi

		if use cet ; then
			:
		elif is-flagq "-mretpoline" ; then
			myconf_gn+=(
				"use_retpoline=\"thunk\""
				"use_rust_retpoline=true"
			)
			if test-flag-CCLD "-Wl,-z,retpolineplt" ; then
				myconf_gn+=(
					"use_retpolineplt=true"
				)
			fi
		elif is-flagq "-mindirect-branch=thunk-extern" ; then
			myconf_gn+=(
				"use_retpoline=\"thunk-extern\""
			)
		elif is-flagq "-mindirect-branch=thunk-inline" ; then
			myconf_gn+=(
				"use_retpoline=\"thunk-inline\""
			)
		elif is-flagq "-mindirect-branch=thunk" ; then
			myconf_gn+=(
				"use_retpoline=\"thunk\""
			)
		fi

		if use cet ; then
			:
		elif is-flagq "-mretpoline-external-thunk" ; then
			myconf_gn+=(
				"use_retpoline_external_thunk=true"
			)
		fi

		if is-flagq "-mharden-sls=all" ; then
			myconf_gn+=(
				"use_harden_sls=\"all\""
			)
		elif is-flagq "-mharden-sls=indirect-jmp" ; then
			myconf_gn+=(
				"use_harden_sls=\"indirect-jmp\""
			)
		elif is-flagq "-mharden-sls=none" ; then
			myconf_gn+=(
				"use_harden_sls=\"none\""
			)
		elif is-flagq "-mharden-sls=return" ; then
			myconf_gn+=(
				"use_harden_sls=\"return\""
			)
		fi

		if is-flagq "-fstack-clash-protection" ; then
			myconf_gn+=(
				"use_stack_clash_protection=false"
				"use_rust_stack_clash_protection=false"
			)
		fi

		if is-flagq "-ftrapv" ; then
			myconf_gn+=(
				"use_trapv=true"
				"use_rust_overflow_checks=true"
			)
		fi

		if is-flagq "-fwrapv" ; then
			myconf_gn+=(
				"use_wrapv=true"
				"use_rust_overflow_checks=true"
			)
		fi

		if is-flagq "-D_FORTIFY_SOURCE=3" ; then
			myconf_gn+=(
				"use_fortify_source=3"
				"use_rust_fortify_source_level=3"
				"use_fortify_source_integrity_loss_mitigation_level=1"
			)
			if (( ${USE_LTO} == 1 )) ; then
				myconf_gn+=(
					"use_fortify_source_integrity_loss_mitigation_for_lto=true"
				)
			fi
		elif is-flagq "-D_FORTIFY_SOURCE=2" ; then
			myconf_gn+=(
				"use_fortify_source=2"
				"use_rust_fortify_source_level=2"
				"use_fortify_source_integrity_loss_mitigation_level=1"
			)
			if (( ${USE_LTO} == 1 )) ; then
				myconf_gn+=(
					"use_fortify_source_integrity_loss_mitigation_for_lto=true"
				)
			fi
		fi

		# For sanitizers on internal libc++, SSP for Rust
		if is-flagq "-fsanitize=address" ; then
			myconf_gn+=(
				"is_asan=true"
				"use_rust_asan=true"
			)
		fi

		if is-flagq "-fsanitize=hwaddress" ; then
			myconf_gn+=(
				"is_hwasan=true"
				"use_rust_hwasan=true"
			)
		fi

		if is-flagq "-fsanitize=undefined" ; then
			myconf_gn+=(
				"is_ubsan=true"
				"use_rust_ubsan=true"
			)
		fi

		if is-flagq "-fsanitize=address" || is-flagq "-fsanitize=hwaddress" || is-flagq "-fsanitize=undefined" ; then
			myconf_gn+=(
				"use_rust_no_sanitize_recover=true"
			)
		fi

	# It is possible where some compilation units are SSP protected but not
	# ASan protected if both flags are enabled.
		if [[ "${CFLAGS_HARDENED_SSP_LEVEL}" == "0" ]] ; then
			myconf_gn+=(
				"use_stack_protector_level=\"none\""
			)
		elif [[ "${CFLAGS_HARDENED_SSP_LEVEL}" == "1" ]] ; then
			myconf_gn+=(
				"use_stack_protector_level=\"basic\""
			)
		elif [[ "${CFLAGS_HARDENED_SSP_LEVEL}" == "2" ]] ; then
			myconf_gn+=(
				"use_stack_protector_level=\"strong\""
			)
		elif [[ "${CFLAGS_HARDENED_SSP_LEVEL}" == "3" ]] ; then
			myconf_gn+=(
				"use_stack_protector_level=\"all\""
			)
		fi

		if (( ${is_rust_nightly} == 0 )) ; then
			if [[ "${CFLAGS_HARDENED_SSP_LEVEL}" == "0" ]] ; then
				myconf_gn+=(
					"use_rust_stack_protector_level=\"none\""
				)
			elif [[ "${CFLAGS_HARDENED_SSP_LEVEL}" == "1" ]] ; then
				myconf_gn+=(
					"use_rust_stack_protector_level=\"basic\""
				)
			elif [[ "${CFLAGS_HARDENED_SSP_LEVEL}" == "2" ]] ; then
				myconf_gn+=(
					"use_rust_stack_protector_level=\"strong\""
				)
			elif [[ "${CFLAGS_HARDENED_SSP_LEVEL}" == "3" ]] ; then
				myconf_gn+=(
					"use_rust_stack_protector_level=\"all\""
				)
			fi
		fi
	fi

	if is-flagq "-fsanitize=address" || is-flagq "-fsanitize=hwaddress" ; then
einfo "Disabling GWP-ASan which overlaps with ASan or HWASan"
einfo "To deactivate ASan, HWASan, or UBSan sanitizers set CFLAGS_HARDENED_SANITIZERS_DEACTIVATE=1"
		myconf_gn+=(
			"enable_gwp_asan_partitionalloc=false"
			"enable_gwp_asan=false"
		)
	elif tc-is-clang && [[ "${ABI}" == "arm" || "${ABI}" == "ppc" || "${ABI}" == "x86" ]] ; then
einfo "Disabling GWP-ASan for 32-bit"
	# Any 32-bit ABI
		myconf_gn+=(
			"enable_gwp_asan_partitionalloc=false"
			"enable_gwp_asan=false"
		)
	elif tc-is-clang && use gwp-asan && use partitionalloc ; then
einfo "Enabling GWP-ASan for PartitionAlloc"
		myconf_gn+=(
			"enable_gwp_asan_partitionalloc=true"
			"enable_gwp_asan=true"
		)
	elif tc-is-clang && use gwp-asan ; then
einfo "Enabling GWP-ASan for an alternative heap allocator"
		myconf_gn+=(
			"use_allocator_shim=true"
			"enable_gwp_asan=true"
		)
	else
einfo "Disabling GWP-ASan"
		myconf_gn+=(
			"enable_gwp_asan_partitionalloc=false"
			"enable_gwp_asan=false"
		)
	fi

	if use official ; then
		myconf_gn+=(
			"use_memory_tagging=true"
		)
	# It it will be default off.
	elif tc-is-clang && [[ "${ABI}" == "arm64" ]] ; then
		myconf_gn+=(
			"use_memory_tagging=$(usex cpu_flags_arm_mte true false)"
			"use_full_mte=$(usex cpu_flags_arm_mte true false)"
		)
	else
		myconf_gn+=(
			"use_memory_tagging=false"
		)
	fi

	if use official ; then
		:
	elif use partitionalloc && use miracleptr ; then
		:
	elif use cpu_flags_arm_mte ; then
		:
	elif use gwp-asan ; then
		:
	elif [[ "${ABI}" == "arm64" ]] ; then
ewarn
ewarn "You are disabling memory corruption mitigations."
ewarn
ewarn "Enable one of the combos below for increased coverage against memory"
ewarn "corruption attacks."
ewarn
ewarn "|     Mitigation combo                                        | Score | Criticality          | Upstream default? |"
ewarn "|-------------------------------------------------------------|-------|----------------------|-------------------|"
ewarn "|  1. PartitionAlloc + MiraclePtr + MTE                       |  17.8 | Security-critical    |                   |"
ewarn "|  2. PartitionAlloc + MiraclePtr + GWP-ASan                  |  17.2 | Security-critical    |                   |"
ewarn "|  3. MiraclePtr + MTE                                        |  13.6 | Security-critical    |                   |"
ewarn "|  4. MiraclePtr + GWP-ASan                                   |  13.0 | Security-critical    |                   |"
ewarn "|  5. PartitionAlloc + MTE                                    |  12.6 | Balanced             |                   |"
ewarn "|  6. PartitionAlloc + GWP-ASan                               |  12.0 | Balanced             |                   |"
ewarn "|  7. MiraclePtr + PartitionAlloc                             |  11.4 | Balanced             | Yes               |"
ewarn "|  8. MTE                                                     |   8.4 | Performance-critical |                   |"
ewarn "|  9. GWP-ASan                                                |   7.8 | Security-critical    |                   |"
ewarn "| 10. MiraclePtr                                              |   7.8 | Balanced             |                   |"
ewarn "| 11. PartitionAlloc                                          |   7.8 | Performance-critical |                   |"
ewarn
ewarn "The scores reflect maximizing mitigation coverage, minimizing overhead,"
ewarn "and rewarding more for combos that attack widely reported memory"
ewarn "corruption related vulnerabilities."
ewarn
	elif [[ "${ABI}" == "arm" || "${ABI}" == "ppc" || "${ABI}" == "x86" ]] ; then
	# 32-bit fallback
ewarn
ewarn "You are disabling memory corruption mitigations."
ewarn
ewarn "Enable one of the combos below for increased coverage against memory"
ewarn "corruption attacks."
ewarn
ewarn "|    Mitigation combo                                        | Score | Criticality          | Upstream default? |"
ewarn "|------------------------------------------------------------|-------|----------------------|-------------------|"
ewarn "| 1. MiraclePtr + PartitionAlloc                             |  11.4 | Balanced             | Yes               |"
ewarn
ewarn "Use 64-bit instead for a more secure build."
ewarn
	else
	# 64-bit fallback
ewarn
ewarn "You are disabling memory corruption mitigations."
ewarn
ewarn "Enable one of the combos below for increased coverage against memory"
ewarn "corruption attacks."
ewarn
ewarn "|    Mitigation combo                                        | Score | Criticality          | Upstream default? |"
ewarn "|------------------------------------------------------------|-------|----------------------|-------------------|"
ewarn "| 1. PartitionAlloc + MiraclePtr + GWP-ASan                  |  17.2 | Security-critical    |                   |"
ewarn "| 2. MiraclePtr + GWP-ASan                                   |  13.0 | Security-critical    |                   |"
ewarn "| 3. PartitionAlloc + GWP-ASan                               |  12.0 | Balanced             |                   |"
ewarn "| 4. MiraclePtr + PartitionAlloc                             |  11.4 | Balanced             | Yes               |"
ewarn "| 5. GWP-ASan                                                |   7.8 | Security-critical    |                   |"
ewarn "| 6. MiraclePtr                                              |   7.8 | Balanced             |                   |"
ewarn "| 7. PartitionAlloc                                          |   7.8 | Performance-critical |                   |"
ewarn
ewarn "The scores reflect maximizing mitigation coverage, minimizing overhead,"
ewarn "and rewarding more for combos that attack widely reported memory"
ewarn "corruption related vulnerabilities."
ewarn
	fi

	if ! use official ; then
	# The reason why we disable official in this ebuild fork is to drop the
	# lock-in to proprietary settings including proprietary codecs.

	# The MiraclePtr is default enabled on official Linux.
	# MiraclePtr is software based UAF detection.
	# When official is disabled, it reduces the attack surface and adds a
	# UAF critical-high vulnerability.
	# We force MiraclePtr on since GWP-ASan is default off.
	# It may overlap with GWP-ASan's UAF mitigation.
	# See also https://security.googleblog.com/2022/09/use-after-freedom-miracleptr.html
		myconf_gn+=(
			"enable_backup_ref_ptr_support=$(usex miracleptr true false)"
		)
	fi

# LLVM CFI - forward edge protection
# ShadowCallStack - backward edge protection
# -fcf-protection=branch - forward edge protection
# -fcf-protection=return - backward edge protection
# -fcf-protection=full - forward and backward edge protection
	if use pgo ; then
# The compile flags should be the same as the one to generate the profile.
ewarn "You have enabled PGO"
ewarn "For proper hardening, disable the pgo USE flag."
	fi

	# See https://github.com/chromium/chromium/blob/159.0.8154.112/build/config/sanitizers/BUILD.gn#L196
	# See https://github.com/chromium/chromium/blob/159.0.8154.112/tools/mb/mb_config.pyl#L2950
	local is_cfi_custom=0
	if use official ; then
	# Forced because it is the final official settings.
		if [[ "${ABI}" == "amd64" ]] ; then
			myconf_gn+=(
				"is_cfi=true"
				"use_cfi_icall=true"
				"use_cfi_cast=false"
			)
		else
			myconf_gn+=(
				"is_cfi=false"
				"use_cfi_cast=false"
				"use_cfi_icall=false"
			)
		fi
	elif [[ "${ENABLE_FULL_OPTIMIZATION}" == "1" ]] && use cfi ; then
		local f
		local F=(
			"cfi-derived-cast"
			"cfi-icall"
			"cfi-underived-cast"
			"cfi-vcall"
		)
		for f in "${F[@]}" ; do
			if has_sanitizer_option "${f}" ; then
				is_cfi_custom=1
			fi
		done
		(( ${CFI_VCALL} == 1 )) && is_cfi_custom=1
		(( ${CFI_CAST} == 1 )) && is_cfi_custom=1
		(( ${CFI_ICALL} == 1 )) && is_cfi_custom=1

		if (( ${is_cfi_custom} == 1 )) ; then
	# Change by CFLAGS
			if \
				has_sanitizer_option "cfi-vcall" \
					|| \
				(( ${CFI_VCALL} == 1 )) \
			; then
				myconf_gn+=(
					"is_cfi=true"
				)
				CFI_VCALL=1
			fi

			if \
				has_sanitizer_option "cfi-derived-cast" \
					|| \
				has_sanitizer_option "cfi-unrelated-cast" \
					|| \
				(( ${CFI_CAST} == 1 )) \
			; then
				myconf_gn+=(
					"use_cfi_cast=true"
				)
				CFI_CAST=1
			else
				myconf_gn+=(
					"use_cfi_cast=false"
				)
			fi

			if \
				has_sanitizer_option "cfi-icall" \
					|| \
				(( ${CFI_ICALL} == 1 )) \
			; then
				myconf_gn+=(
					"use_cfi_icall=true"
				)
				CFI_ICALL=1
			else
				myconf_gn+=(
					"use_cfi_icall=false"
				)
			fi
		else
	# Fallback to autoset in non-official
			myconf_gn+=(
				"is_cfi=true"
			)

			local cfi_cast_default="false"
			local cfi_icall_default="false"

			if [[ "${ABI}" == "amd64" ]] ; then
				cfi_icall_default="true"
			fi

	# Allow change by environment variables
			if [[ "${USE_CFI_CAST:-${cfi_cast_default}}" == "1" ]] ; then
				myconf_gn+=(
					"use_cfi_cast=true"
				)
			else
				myconf_gn+=(
					"use_cfi_cast=false"
				)
			fi

			if [[ "${USE_CFI_ICALL:-${cfi_icall_default}}" == "1" ]] ; then
				myconf_gn+=(
					"use_cfi_icall=true"
				)
			else
				myconf_gn+=(
					"use_cfi_icall=false"
				)
			fi
		fi
	else
		myconf_gn+=(
			"is_cfi=false"
			"use_cfi_cast=false"
			"use_cfi_icall=false"
		)
	fi

	# Dedupe flags which are already added by build scripts
	strip-flag-value "cfi-vcall"
	strip-flag-value "cfi-icall"
	strip-flag-value "cfi-derived-cast"
	strip-flag-value "cfi-unrelated-cast"

	local expected_lto_type="thinlto"
	if [[ "${myconf_gn}" =~ "is_cfi=true" ]] ; then
		if ! [[ "${LTO_TYPE}" =~ ("${expected_lto_type}") ]] ; then
	# Build scripts can only use ThinLTO for CFI.
eerror
eerror "CFI requires ThinLTO."
eerror
eerror "Contents of ${BROOT}/etc/portage/env/thinlto.conf:"
eerror
eerror "CFLAGS=\"\${CFLAGS} -flto=thin\""
eerror "CXXFLAGS=\"\${CXXFLAGS} -flto=thin\""
eerror "LDFLAGS=\"\${LDFLAGS} -fuse-ld=lld\""
eerror
eerror
eerror "You must apply one of the above linkers to the following file:"
eerror
eerror "Contents of ${BROOT}/etc/portage/package.env"
eerror "www-client/chromium thinlto.conf"
eerror
eerror "Expected LTO type:  ${expected_lto_type}"
eerror "Actual LTO type:    ${LTO_TYPE}"
eerror
			die
		fi
	fi

	if use cfi ; then
einfo "Clang CFI:  Y"
	else
einfo "Clang CFI:  N"
	fi

	if use cet ; then
		myconf_gn+=(
			"v8_enable_cet_ibt=$(usex cet true false)"
			"v8_enable_cet_shadow_stack=false" # unfinished, windows only
		)
	fi

	if use arm64 ; then
		if use official ; then
			myconf_gn+=(
				"arm_control_flow_integrity=standard"
			)
		else
			if use cpu_flags_arm_pac && use cpu_flags_arm_bti ; then
	# ROP + JOP mitigation
				myconf_gn+=(
					"arm_control_flow_integrity=standard"
				)
			elif use cpu_flags_arm_pac ; then
	# ROP mitigation
				myconf_gn+=(
					"arm_control_flow_integrity=pac"
				)
			fi
		fi
	# Dedupe flags
		filter-flags "-mbranch-protection=*"
		if use cpu_flags_arm_bti || use official ; then
			filter-flags "-Wl,-z,force-bti"
		fi
	fi

	if \
		use arm64 \
				&& \
		( \
			has_sanitizer_option "shadow-call-stack" \
				|| \
			(( ${SHADOW_CALL_STACK} == 1 )) \
		) \
	; then
		myconf_gn+=(
			"use_shadow_call_stack=true"
		)
		strip-flag-value "shadow-call-stack" # Dedupe flag
		SHADOW_CALL_STACK=1
	fi

	if is-flagq "-Ofast" ; then
	# Precaution
		append_all $(test-flags-CXX "-fno-allow-store-data-races")
	fi

einfo
einfo "Estimated security scores for Chromium built with libc++ versus libstdc++."
einfo
einfo "| Configuration                                | Score      | Criticality          | Notes                                                                                                                                      |"
einfo "|----------------------------------------------|------------|----------------------|--------------------------------------------------------------------------------------------------------------------------------------------|"
einfo "| Chromium built with libc++ with Clang CFI    | 9 - 9.5    | Security-critical    | Typical for USE=official; adds 8 hrs to build; mitigates HO, IV -> OOBA/SB, NPD -> UB -> SB, OOBR (ID), OOBW (MC -> ACE/RCE), ROP, SBE, SO |"
einfo "| Chromium built with libc++ without Clang CFI | 6.5 - 7.5  | Balanced             | Typical for USE=-official; mitigates HO, IV -> OOBA/SB, NPD -> UB -> SB, OOBR (ID), OOBW (MC -> ACE/RCE), SBE, SO                          |"
einfo "| Chromium built with libstdc++                | 2.0 - 5.0  | Performance-critical | Unsupported, unmitigated                                                                                                                   |"
einfo
einfo "ACE = Arbitrary Code Execution"
einfo "HO = Heap Buffer Overflow"
einfo "ID = Information Disclosure"
einfo "IV = Insufficient Validation"
einfo "MC = Memory Corruption"
einfo "NPD = Null Pointer Dereference"
einfo "OOBA = Out Of Bounds Access"
einfo "OOBR = Out Of Bounds Read"
einfo "OOBW = Out Of Bounds Write"
einfo "RCE = Remote Code Execution"
einfo "ROP = Return Oriented Programming"
einfo "SB = Security Bypass"
einfo "SBE = SandBox Excape"
einfo "SO = Stack Buffer Overflow"
einfo "UB = Undefined Behavior"
einfo "-> = May lead to"
einfo

	#
	# oiledmachine-overlay notes:
	#
	# There was some discussion that libcxx could be ASan-ed which would be
	# a security advantage over the system's libstdc++.
	#
	# Linking with system's libc++ seems to works.
	#
	#
	# Distro notes:
	#
	# Use in-tree libc++ (buildtools/third_party/libc++ and buildtools/third_party/libc++abi)
	# instead of the system C++ library for C++ Standard Library support.
	#
	# libc++ default: true, but let's be explicit (vendored libc++ was forced since 120 ; USE removed 127).
	#
	if _is_system_libcxx ; then
einfo "C++ Standard Library used as the systemwide default:   libc++ (system)"
	else
ewarn "C++ Standard Library used as the systemwide default:   libstdc++ (system)"
	fi

	if use system-clang ; then
einfo "C++ Standard Library used to build Chromium:  libc++ (system)"		# The ebuild will try to build Chromium with -stdlib=libc++.
ewarn "C++ Standard Library hardening:  Partially hardened to unhardened"
		myconf_gn+=(
			"buildconfig_use_custom_libcxx=false"
			"use_custom_libcxx=false"				# This flag when false uses the system's C++ Standard Library as the default.
			"use_system_libcxx=true"

	# Force hardened libc++
			"use_libcpp_hardening=true"

	# Prevent adding -D_GLIBCXX_ASSERTIONS=1 to avoid linker warnings
	#		"use_safe_libstdcxx=false"
		)
	else
einfo "C++ Standard Library used to build Chromium:  libc++ (vendored)"
einfo "C++ Standard Library hardening:  Fully hardened"
		myconf_gn+=(
			"buildconfig_use_custom_libcxx=true"
			"use_custom_libcxx=true"				# This flag when true forces vendored libc++.
			"use_custom_libcxx_for_host=true"
			"use_system_libcxx=false"

	# libc++ is already hardened enabled by default
	#		"use_safe_libcxx=true"
		)
	fi

	myconf_gn+=(
	# May break top_domain_generator
		"use_sanitize_array_bounds=false"
	)

	_remove_hardening_flags
}

_configure_performance_pgo(){
	if [[ "${MAINTENANCE_MODE}" == "1" ]] ; then # Disable annoying check
		:
	elif use pgo ; then

		if ! tc-is-clang ; then
			die "The prebuilt PGO profile requires clang."
		fi
	fi

	# See also build/config/compiler/pgo/BUILD.gn#L71 for PGO flags.
	# See also https://github.com/chromium/chromium/blob/159.0.8154.112/docs/pgo.md
	# profile-instr-use is clang which that file assumes but gcc doesn't have.
	# chrome_pgo_phase:  0=NOP, 1=PGI, 2=PGO
	if use pgo && tc-is-clang  ; then
	# The profile data is already shipped so use it.
	# PGO profile location: chrome/build/pgo_profiles/chrome-linux-*.profdata
		myconf_gn+=(
			"chrome_pgo_phase=2"
		)
	else
	# The pregenerated profiles are not GCC compatible.
		myconf_gn+=(
			"chrome_pgo_phase=0"
		)
	fi
}

_configure_performance_simd(){
	if ! use cpu_flags_arm_armv8_2-a ; then
		sed -r -i -e "/:.*armv8[.]2/d" "third_party/xnnpack/BUILD.gn" || die
	fi
	if ! use cpu_flags_arm_sve2 ; then
		sed -r -i -e "/:.*[+]sve2/d" "third_party/xnnpack/BUILD.gn" || die
	fi
	if ! use cpu_flags_arm_sve ; then
		sed -r -i -e "/:.*[+]sve/d" "third_party/xnnpack/BUILD.gn" || die
	fi

	if ! use cpu_flags_arm_dotprod ; then
		sed -r -i -e "/:.*[+]dotprod/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_ARM_DOTPROD=1|XNN_ENABLE_ARM_DOTPROD=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_arm_fp16 ; then
		sed -r -i -e "/:.*[+]fp16/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_ARM_FP16_SCALAR=1|XNN_ENABLE_ARM_FP16_SCALAR=0|g" \
			-e "s|XNN_ENABLE_ARM_FP16_VECTOR=1|XNN_ENABLE_ARM_FP16_VECTOR=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_arm_i8mm ; then
		sed -r -i -e "/:.*[+]i8mm/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_ARM_I8MM=1|XNN_ENABLE_ARM_I8MM=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi

	if ! use cpu_flags_riscv_c && ! use cpu_flags_riscv_v ; then
		sed -r -i -e "/:.*rv64gcv-/d" "third_party/xnnpack/BUILD.gn" || die

		sed -i \
			-e "s|XNN_ENABLE_RISCV_FP16_VECTOR=1|XNN_ENABLE_RISCV_FP16_VECTOR=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi

	if ! use cpu_flags_x86_avx ; then
		sed -r -i -e "/:.*_avx-/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_AVX=1|XNN_ENABLE_AVX=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_avx2 ; then
		sed -r -i -e "/:.*_avx2/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_AVX2=1|XNN_ENABLE_AVX2=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_avx512f ; then
		sed -r -i -e "/:.*_avx512f/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_AVX512F=1|XNN_ENABLE_AVX512F=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_avx512fp16 ; then
		sed -r -i -e "/:.*-avx512fp16/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_AVX512FP16=1|XNN_ENABLE_AVX512FP16=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_f16c ; then
		sed -r -i -e "/:.*_f16c/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_F16C=1|XNN_ENABLE_F16C=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_fma ; then
	# Same as FMA3
		sed -r -i -e ":/-fma-/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_FMA3=1|XNN_ENABLE_FMA3=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_gfni ; then
		sed -r -i -e "/:.*-gfni/d" "third_party/xnnpack/BUILD.gn" || die
		if ! use cpu_flags_x86_avx2 ; then
			sed -i \
				-e "s|XNN_ENABLE_AVX256VNNIGFNI=1|XNN_ENABLE_AVX256VNNIGFNI=0|g" \
				"third_party/xnnpack/src/build_defs.bzl" \
				"third_party/xnnpack/build_defs.gni" \
				|| die
		fi
		if ! use cpu_flags_x86_avx512f ; then
			sed -i \
				-e "s|XNN_ENABLE_AVX512VNNIGFNI=1|XNN_ENABLE_AVX512VNNIGFNI=0|g" \
				"third_party/xnnpack/src/build_defs.bzl" \
				"third_party/xnnpack/build_defs.gni" \
				|| die
		fi
	fi
	if ! use cpu_flags_x86_sse ; then
		sed -r -i -e "/:.*_sse-/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_SSE=1|XNN_ENABLE_SSE=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_sse2 ; then
		sed -r -i -e "/:.*_sse2/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_SSE2=1|XNN_ENABLE_SSE2=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_sse4_1 ; then
		sed -r -i -e "/:.*_sse4[.]1/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_SSE41=1|XNN_ENABLE_SSE41=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_ssse3 ; then
		sed -r -i -e "/:.*_ssse3/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_SSSE3=1|XNN_ENABLE_SSSE3=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_amx-tile ; then
		sed -r -i -e "/:.*amx-tile/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_AVX512AMX=1|XNN_ENABLE_AVX512AMX=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_amx-int8 ; then
		sed -r -i -e "/:.*amx-int8/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_AVX512AMX=1|XNN_ENABLE_AVX512AMX=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_avxvnni ; then
		sed -r -i -e "/:.*avxvnni-/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_AVXVNNI=1|XNN_ENABLE_AVXVNNI=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi
	if ! use cpu_flags_x86_avxvnniint8 ; then
		sed -r -i -e "/:.*avxvnniint8-/d" "third_party/xnnpack/BUILD.gn" || die
		sed -i \
			-e "s|XNN_ENABLE_AVXVNNIINT8=1|XNN_ENABLE_AVXVNNIINT8=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi

	if [[ "${ARCH}" == "arm64" ]] ; then
	# Allow only arm64 .S files since build files are incomplete for x86 and arm.
		if ! use cpu_flags_arm_armv8_2-a || ! use cpu_flags_arm_fp16 || ! use cpu_flags_arm_dotprod ; then
			sed -i \
				-e "s|XNN_ENABLE_ASSEMBLY=1|XNN_ENABLE_ASSEMBLY=0|g" \
				"third_party/xnnpack/src/build_defs.bzl" \
				"third_party/xnnpack/build_defs.gni" \
				|| die
		fi
	else
		sed -i \
			-e "s|XNN_ENABLE_ASSEMBLY=1|XNN_ENABLE_ASSEMBLY=0|g" \
			"third_party/xnnpack/src/build_defs.bzl" \
			"third_party/xnnpack/build_defs.gni" \
			|| die
	fi

	myconf_gn+=(
	# ARM
		"use_aes=$(usex cpu_flags_arm_aes true false)"
		"use_armv4=$(usex cpu_flags_arm_armv4 true false)"
		"use_armv6=$(usex cpu_flags_arm_armv6 true false)"
		"use_bf16=$(usex cpu_flags_arm_bf16 true false)"
		"use_crc32=$(usex cpu_flags_arm_crc32 true false)"
		"use_dotprod=$(usex cpu_flags_arm_dotprod true false)"
		"use_edsp=$(usex cpu_flags_arm_edsp true false)"
		"use_fp16=$(usex cpu_flags_arm_fp16 true false)"
		"use_i8mm=$(usex cpu_flags_arm_i8mm true false)"
		"use_neon=$(usex cpu_flags_arm_neon true false)"
		"use_sve=$(usex cpu_flags_arm_sve true false)"
		"use_sve_256=$(usex cpu_flags_arm_sve_256 true false)"
		"use_sve2=$(usex cpu_flags_arm_sve2 true false)"
		"use_sve2_128=$(usex cpu_flags_arm_sve2_128 true false)"

	# LOONG
		"use_lsx=$(usex cpu_flags_loong_lsx true false)"
		"use_lasx=$(usex cpu_flags_loong_lasx true false)"

	# MIPS
		"use_dsp=$(usex cpu_flags_mips_dsp true false)"
		"use_dspr2=$(usex cpu_flags_mips_dspr2 true false)"
		"use_msa=$(usex cpu_flags_mips_msa true false)"

	# PPC
		"use_altivec=$(usex cpu_flags_ppc_altivec true false)"
		"use_crypto=$(usex cpu_flags_ppc_crypto true false)"
		"use_ppc8=$(usex cpu_flags_ppc_power8-vector true false)"
		"use_ppc9=$(usex cpu_flags_ppc_power9-vector true false)"
		"use_ppc10=$(usex cpu_flags_ppc_power10-vector true false)"
		"use_vsx=$(usex cpu_flags_ppc_vsx true false)"

	# RISCV
		"use_rvv=$(usex cpu_flags_riscv_v true false)"

	# S390
		"use_z15=$(usex cpu_flags_s390_z15 true false)"
		"use_z16=$(usex cpu_flags_s390_z16 true false)"

	# X86
		"use_3dnow=$(usex cpu_flags_x86_3dnow true false)"
		"use_aes=$(usex cpu_flags_x86_aes true false)"
		"use_avx=$(usex cpu_flags_x86_avx true false)"
		"use_avx2=$(usex cpu_flags_x86_avx2 true false)"
		"use_avx10_2=$(usex cpu_flags_x86_avx10_2 true false)"
		"use_avx512fp16=$(usex cpu_flags_x86_avx512fp16 true false)"		# Sapphire Rapids or better
		"use_avx512bf16=$(usex cpu_flags_x86_avx512bf16 true false)"		# Zen 4 or better
		"use_avxvnni=$(usex cpu_flags_x86_avxvnni true false)"
		"use_avxvnniint8=$(usex cpu_flags_x86_avxvnniint8 true false)"
		"use_bmi=$(usex cpu_flags_x86_bmi true false)"
		"use_bmi2=$(usex cpu_flags_x86_bmi2 true false)"
		"use_f16c=$(usex cpu_flags_x86_f16c true false)"
		"use_fma=$(usex cpu_flags_x86_fma true false)"
		"use_gfni=$(usex cpu_flags_x86_gfni true false)"
		"use_pclmul=$(usex cpu_flags_x86_pclmul true false)"
		"use_popcnt=$(usex cpu_flags_x86_popcnt true false)"
		"use_sse=$(usex cpu_flags_x86_sse true false)"
		"use_sse2=$(usex cpu_flags_x86_sse2 true false)"
		"use_sse3=$(usex cpu_flags_x86_sse3 true false)"
		"use_sse4_1=$(usex cpu_flags_x86_sse4_1 true false)"
		"use_sse4_2=$(usex cpu_flags_x86_sse4_2 true false)"
		"use_ssse3=$(usex cpu_flags_x86_ssse3 true false)"

	# LIBYUV
		"libyuv_disable_rvv=$(usex cpu_flags_riscv_v false true)"
		"libyuv_use_lasx=$(usex cpu_flags_loong_lasx true false)"
		"libyuv_use_lsx=$(usex cpu_flags_loong_lsx true false)"
		"libyuv_use_msa=$(usex cpu_flags_mips_msa true false)"
		"libyuv_use_neon=$(usex cpu_flags_arm_neon true false)"
		"libyuv_use_sme=$(usex cpu_flags_arm_sme true false)"
		"libyuv_use_sve=$(usex cpu_flags_arm_sve2 true false)" # This line is not a typo.

	# RTC
		"rtc_enable_avx2=$(usex cpu_flags_x86_avx2 true false)"
		"rtc_build_with_neon=$(usex cpu_flags_arm_neon true false)" # webrtc

	# WASM
		"use_wasm=$(usex webassembly true false)"
	)

	if [[ "${ABI}" == "arm" || "${ABI}" == "arm64" ]] ; then
		myconf_gn+=(
			"arm_use_neon=$(usex cpu_flags_arm_neon true false)" # blink, ffmpeg, libjpeg_turbo, libpng, libvpx, lzma_sdk, opus, pdfium, pffft, skia, webrtc, zlib
			"arm_use_thumb=$(usex cpu_flags_arm_thumb true false)" # compiler
			"arm_optionally_use_neon=false"
		)
	fi

	if [[ "${ARCH}" == "loong" ]] ; then
		myconf_gn+=(
			"loongarch64_use_lasx=$(usex cpu_flags_loong_lasx true false)" # libyuv
			"loongarch64_use_lsx=$(usex cpu_flags_loong_lsx true false)" # libpng, libyuv
		)
	fi

	if [[ "${ABI}" =~ "mips" ]] ; then
		myconf_gn+=(
			"mips_use_msa=$(usex cpu_flags_mips_msa true false)" # libyuv, libpng
		)
	fi

	# C{,XX}FLAGS changes only work in cross-compile only in this ebuild fork.
	if ! use custom-cflags ; then
	# Prevent libvpx/xnnpack build failures.
	# Bug 530248, 544702, 546984, 853646.
		if [[ "${myarch}" == "amd64" || "${myarch}" == "x86" ]] ; then
			filter-flags \
				"-mno-avx*" \
				"-mno-fma*" \
				"-mno-mmx*" \
				"-mno-sse*" \
				"-mno-ssse*" \
				"-mno-xop"
		fi
	fi

	# For AVX3, see \
	# https://github.com/google/highway/blob/00fe003dac355b979f36157f9407c7c46448958e/hwy/ops/set_macros-inl.h#L136
	# For AVX3_DL, see \
	# https://github.com/google/highway/blob/00fe003dac355b979f36157f9407c7c46448958e/hwy/ops/set_macros-inl.h#L138

	if \
		   use cpu_flags_x86_avx512vbmi \
		&& use cpu_flags_x86_avx512vbmi2 \
		&& use cpu_flags_x86_avx512vnni \
		&& use cpu_flags_x86_avx512bitalg \
		&& use cpu_flags_x86_avx512vpopcntdq \
		&& use cpu_flags_x86_gfni \
		&& use cpu_flags_x86_vaes \
		&& use cpu_flags_x86_vpclmulqdq \
	; then
	# Ice Lake or better
		myconf_gn+=(
			"use_avx512vbmi2=true"
		)
	else
		myconf_gn+=(
			"use_avx512vbmi2=false"
		)
	fi

	if \
		   use cpu_flags_x86_avx512bw \
		&& use cpu_flags_x86_avx512cd \
		&& use cpu_flags_x86_avx512dq \
		&& use cpu_flags_x86_avx512f  \
		&& use cpu_flags_x86_avx512vl \
	; then
	# The same as AVX512
		myconf_gn+=(
			"use_avx512=true"
		)
	else
		myconf_gn+=(
			"use_avx512=false"
		)
	fi

	if use webassembly ; then
		if [[ "${ABI}" == "x86" || "${ABI}" == "amd64" ]] ; then
			myconf_gn+=(
				"use_wasm_emu256=$(usex cpu_flags_x86_sse2 true false)"
			)
		elif [[ "${ABI}" == "arm" || "${ABI}" == "arm64" ]] ; then
			myconf_gn+=(
				"use_wasm_emu256=$(usex cpu_flags_arm_neon true false)"
			)
		else
			myconf_gn+=(
				"use_wasm_emu256=false"
			)
		fi
	fi

	if use cpu_flags_x86_avx ; then
	# Default on upstream for 64-bit with wasm enabled
		myconf_gn+=(
			"v8_enable_wasm_simd256_revec=true"
		)
	else
		myconf_gn+=(
			"v8_enable_wasm_simd256_revec=false"
		)
	# It will override the config.
		sed -i -e "s|v8_enable_wasm_simd256_revec = true|v8_enable_wasm_simd256_revec = false|g" \
			"v8/BUILD.gn" \
			"v8/test/unittests/BUILD.gn" \
			|| die
	fi

	if [[ "${ABI}" == "amd64" ]] ; then
		if \
			   use cpu_flags_x86_bmi \
			&& use cpu_flags_x86_bmi2 \
			&& use cpu_flags_x86_avx2 \
			&& use cpu_flags_x86_popcnt \
			&& use cpu_flags_x86_lzcnt \
			&& use cpu_flags_x86_sse4_2 \
		; then
			myconf_gn+=(
				"enable_perfetto_x64_cpu_opt=true"
			)
		else
			myconf_gn+=(
				"enable_perfetto_x64_cpu_opt=false"
			)
		fi
	else
		myconf_gn+=(
			"enable_perfetto_x64_cpu_opt=false"
		)
	fi
}

get_drive_type() {
	local nprocs=$(get_nproc) # It is the same as the number of cores.
	local block_dev_path=$(df "${WORKDIR}" | tail -n 1 | cut -f 1 -d " ")
	local dev_name=$(basename "${block_dev_path}")
	if [[ ! -e "/sys/block/${dev_name}/queue/rotational" ]] ; then
ewarn "Did not detect block device backing ${WORKDIR}"
		echo "hdd"
		return
	fi
	local block_status=$(cat "/sys/block/${dev_name}/queue/rotational") # 0 = SSD, 1 = HDD
	if [[ "${block_status}" == "0" ]] ; then
		echo "ssd"
	else
		echo "hdd"
	fi
}

# Deadcode
chromium_lto_build_allowed() {
	local tolerance=${1:-${BUILD_TIME_TOLERANCE:-2.0}}

	# Inside optimization window we accept higher cost → always allow
	if [[ ${ENABLE_FULL_OPTIMIZATION} -eq 1 ]] ; then
einfo "chromium_lto_build_allowed(): ALLOWED (inside optimization window - full opt accepted)"
		return 0
	fi

	# Outside window → apply cost check (fast build mode)
	local cores=$(get_nproc)
	local storage=$(get_drive_type)

	local base_hours=0

	if use mold ; then
		base_hours=$(( cores >= 16 ? 3.5 : cores >= 8 ? 6 : 11 ))
	elif (( ${USE_LTO} == 1 )); then
		base_hours=$(( cores >= 16 ? 4.5 : cores >= 8 ? 7.5 : 13 ))
	else
		base_hours=$(( cores >= 16 ? 2 : cores >= 8 ? 4 : 9 ))
	fi

	[[ "${storage}" == "hdd" ]] && base_hours=$(( base_hours * 13 / 10 ))

	local allowed=$(awk -v base="${base_hours}" -v tol="${tolerance}" '
		BEGIN { print (base <= tol) ? 0 : 1 }
	')

	if (( allowed == 0 )) ; then
einfo "chromium_lto_build_allowed(): ALLOWED (est. ${base_hours} hrs <= ${tolerance} hrs)"
		return 0
	else
einfo "chromium_lto_build_allowed(): DENIED (est. ${base_hours} hrs > ${tolerance} hrs)"
		return 1
	fi
}

get_current_month() {
	date +%-b
}

get_current_day() {
	date +%-d
}

is_in_optimization_window() {
	local day=$(get_current_day)
	(( day >= CHROMIUM_LTO_CFI_START && day <= CHROMIUM_LTO_CFI_END ))
}

_configure_linker() {
	# =============================================================================
	# === Optimization Window Decision ===========================================
	# =============================================================================

	local month=$(get_current_month)
	local day=$(get_current_day)
einfo "Full optimization days:  ${month} ${CHROMIUM_LTO_CFI_START}-${CHROMIUM_LTO_CFI_END}"
einfo "Current day:  ${month} ${day}"
	if is_in_optimization_window || use official ; then
		ENABLE_FULL_OPTIMIZATION=1
einfo "Expensive optimizations:  ON"
	else
		ENABLE_FULL_OPTIMIZATION=0
einfo "Expensive optimizations:  OFF"
	fi

	# =============================================================================
	# === Basic Setup & Safety ===================================================
	# =============================================================================

	local use_thinlto=0

	if is-flagq '-flto' || is-flagq '-flto=*' ; then
		USE_LTO=1
	fi

	if check-compiler-switch_is_flavor_slot_changed ; then
einfo "Detected compiler switch. Disabling LTO."
		filter-lto
		USE_LTO=0
	fi

	# =============================================================================
	# === Linker Priority Logic ==================================================
	# =============================================================================

	if [[ -z "${LTO_TYPE}" ]] ; then
		LTO_TYPE=$(check-linker_get_lto_type)
	fi

	# 1. Highest Priority: ThinLTO + Clang CFI (Security-critical configuation)
	if \
		[[ ${ENABLE_FULL_OPTIMIZATION} -eq 1 ]] && \
		(( ${USE_LTO} == 1 )) && \
		tc-is-clang && \
		[[ "${LTO_TYPE}" == "thinlto" ]] && \
		use cfi \
	; then
einfo "Linker:  ThinLTO"
einfo "LTO:  ON"
		myconf_gn+=(
			"use_thin_lto=true"
			"is_cfi=true"
			"use_cfi_icall=true"
		)
		use_thinlto=1

	# 2. ThinLTO only (Inside or outside expensive optimization window)
	elif (( ${USE_LTO} == 1 )) && tc-is-clang && [[ "${LTO_TYPE}" == "thinlto" ]] ; then
einfo "Linker:  ThinLTO"
einfo "LTO:  ON"
		myconf_gn+=(
			"use_thin_lto=true"
			"is_cfi=false"
		)
		use_thinlto=1

	# 3. Mold (Performance is a secondary priority)
	elif use mold ; then
einfo "Linker:  mold"
einfo "LTO:  OFF"
		myconf_gn+=(
			"use_mold=true"
			"use_thin_lto=false"
			"is_cfi=false"
			"experimental_linker_path=\"${BROOT}/usr/bin/mold\""
		)

	# 4. Fallback: No LTO
	else
einfo "Linker:  Compiler default"
einfo "LTO:  OFF"
		myconf_gn+=(
			"use_thin_lto=false"
			"is_cfi=false"
		)
	fi

	# =============================================================================
	# === Extra ThinLTO options & Cleanup ========================================
	# =============================================================================

	if (( ${use_thinlto} == 1 )) ; then
		if [[ "${THINLTO_OPT:-1}" == "1" ]] ; then
			myconf_gn+=("thin_lto_enable_optimizations=true")
		fi
		filter-lto
		filter-flags "-fuse-ld=*"
		filter-flags "-Wl,--lto-O*"
	fi

	# Final GN flags
	myconf_gn+=("fatal_linker_warnings=false")

	# Handled by build scripts
	filter-flags "-fuse-ld=*"
}

get_target_cpu() {
	local myarch="$(tc-arch)"
	local target_cpu
	if [[ "${myarch}" == "amd64" ]] ; then
		target_cpu="x64"
	elif [[ "${myarch}" == "x86" ]] ; then
		target_cpu="x86"
	elif [[ "${myarch}" == "arm64" ]] ; then
		target_cpu="arm64"
	elif [[ "${myarch}" == "arm" ]] ; then
		target_cpu="arm"
	elif [[ "${myarch}" == "ppc64" ]] ; then
		target_cpu="ppc64"
	else
eerror "Failed to determine target arch, got '${myarch}'."
		die
	fi
	echo "${target_cpu}"
}

get_host_cpu() {
	local myarch="$(tc-arch)"
	local host_cpu
	if [[ "${myarch}" == "amd64" ]] ; then
		local L=(
	# Level 1 ISA
			"x86-64"

	# Pure K8 and older AMD (no SSE3)
			"athlon"
			"athlon-tbird"
			"athlon-4"
			"athlon-xp"
			"athlon-mp"
			"k8"
			"opteron"
			"athlon64"
			"athlon-fx"

	# VIA / Centaur / Zhaoxin pre-SSE3 or optional
			"esther"
			"eden-x2"
			"nano"
			"nano-1000"
			"nano-2000"
			"nano-3000"
			"nano-x2"
			"nano-x4"
			"lujiazui"

	# Else fallback to Level 2 for non-safe list
		)

		local is_x86_64_v1=0
		local x
		for x in "${L[@]}" ; do
			if is-flagq "${x}" ; then
				is_x86_64_v1=1
				break
			fi
		done

		if (( ${is_x86_64_v1} == 0 )) && use cpu_flags_x86_mmx && use cpu_flags_x86_sse && ! use cpu_flags_x86_avx ; then
			is_x86_64_v1=1
		fi

	#
	# The vendored Clang may make x86-64 Level 2 ISA default but the AIs
	# assistants disagree with each other.
	#
	# TODO:  Review the claim with actual vendored Clang code review for the
	# march default.
	#
		if (( ${is_x86_64_v1} == 1 )) || [[ "${HOST_CPU_X86_64_V1:-0}" == "1" ]] ; then
einfo "Using x86-64 Level 1 ISA"
			host_cpu="x86-64-v1"
		else
einfo "Using x86-64 Level 2 ISA"
			host_cpu="x64"
		fi
	elif [[ "${myarch}" == "x86" ]] ; then
		host_cpu="x86"
	elif [[ "${myarch}" == "arm64" ]] ; then
		host_cpu="arm64"
	elif [[ "${myarch}" == "arm" ]] ; then
		host_cpu="arm"
	elif [[ "${myarch}" == "ppc64" ]] ; then
		host_cpu="ppc64"
	else
eerror "Failed to determine target arch, got '${myarch}'."
		die
	fi
	echo "${host_cpu}"
}

# JavaScript engine
_configure_v8() {
	if use official ; then
		: # Automagic
	else
		_jit_level_0() {
	# ~20%/~50% performance similar to light swap, but a feeling of less progress (20-25%)
			myconf_gn+=(
				"v8_enable_drumbrake=false"
				"v8_enable_gdbjit=false"
				"v8_enable_lite_mode=true"
				"v8_enable_maglev=false"
				"v8_enable_sparkplug=false"
				"v8_enable_turbofan=false"
				"v8_enable_webassembly=false"
				"v8_jitless=true"
			)
		}

		_jit_level_1() {
	# 28%/71% performance similar to light swap, but a feeling of more progress (33%)
			myconf_gn+=(
				"v8_enable_drumbrake=$(usex drumbrake true false)"
				"v8_enable_gdbjit=$(usex debug true false)"
				"v8_enable_lite_mode=false"
				"v8_enable_maglev=false" # Requires turbofan
				"v8_enable_sparkplug=true"
				"v8_enable_turbofan=false"
				"v8_enable_webassembly=false"
				"v8_jitless=false"
			)
		}

		_jit_level_2() {
	# > 75% performance
			myconf_gn+=(
				"v8_enable_drumbrake=$(usex drumbrake true false)"
				"v8_enable_gdbjit=$(usex debug true false)"
				"v8_enable_lite_mode=false"
				"v8_enable_maglev=false"
				"v8_enable_sparkplug=false"
				"v8_enable_turbofan=true"
				"v8_enable_webassembly=$(usex webassembly true false)"
				"v8_jitless=false"
			)
		}

		_jit_level_5() {
	# > 90% performance
			myconf_gn+=(
				"v8_enable_drumbrake=$(usex drumbrake true false)"
				"v8_enable_gdbjit=$(usex debug true false)"
				"v8_enable_lite_mode=false"
				"v8_enable_maglev=false"
				"v8_enable_sparkplug=true"
				"v8_enable_turbofan=true"
				"v8_enable_webassembly=$(usex webassembly true false)"
				"v8_jitless=false"
			)
		}

		_jit_level_6() {
	# 100% performance
			myconf_gn+=(
				"v8_enable_drumbrake=$(usex drumbrake true false)"
				"v8_enable_gdbjit=$(usex debug true false)"
				"v8_enable_lite_mode=false"
			)
	# See L553 in /usr/share/chromium/159.0.8154.112/sources/v8/BUILD.gn
			if \
				[[ \
					"${ARCH}"  == "amd64" \
						|| \
					"${ARCH}"  == "arm" \
						|| \
					"${ARCH}"  == "arm64" \
						|| \
					"${CHOST}" =~ "riscv64" \
						|| \
					"${CHOST}" =~ "s390x" \
				]] \
			; then
				myconf_gn+=(
					"v8_enable_maglev=true" # %5 runtime benefit
				)
			else
				myconf_gn+=(
					"v8_enable_maglev=false"
				)
			fi
			myconf_gn+=(
				"v8_enable_sparkplug=true" # 5% benefit
				"v8_enable_turbofan=true"  # Subset of -O1, -O2, -O3; 100% performance
				"v8_enable_webassembly=$(usex webassembly true false)" # Requires it turbofan
				"v8_jitless=false"
			)
		}

		if [[ "${olast}" =~ "-Ofast" ]] ; then
			jit_level=7
		elif [[ "${olast}" =~ "-O3" ]] ; then
			jit_level=6
		elif [[ "${olast}" =~ "-O2" ]] ; then
			jit_level=5
		elif [[ "${olast}" =~ "-Os" ]] ; then
			jit_level=4
		elif [[ "${olast}" =~ "-Oz" ]] ; then
			jit_level=3
		elif [[ "${olast}" =~ "-O1" ]] ; then
			jit_level=2
		elif [[ "${olast}" =~ "-O0" ]] && use jit ; then
			jit_level=1
		elif [[ "${olast}" =~ "-O0" ]] ; then
			jit_level=0
		fi

		if [[ -n "${JIT_LEVEL_OVERRIDE}" ]] ; then
			jit_level=${JIT_LEVEL_OVERRIDE}
		fi

	# Place hardware limits here
	# Disable the more powerful JIT for older machines to speed up build time.
		use jit || jit_level=0

		local jit_level_desc
		if (( ${jit_level} == 7 )) ; then
			jit_level_desc="fast" # 100%
		elif (( ${jit_level} == 6 )) ; then
			jit_level_desc="3" # 95%
		elif (( ${jit_level} == 5 )) ; then
			jit_level_desc="2" # 90%
		elif (( ${jit_level} == 4 )) ; then
			jit_level_desc="s" # 75%
		elif (( ${jit_level} == 3 )) ; then
			jit_level_desc="z"
		elif (( ${jit_level} == 2 )) ; then
			jit_level_desc="1" # 60 %
		elif (( ${jit_level} == 1 )) ; then
			jit_level_desc="0"
		elif (( ${jit_level} == 0 )) ; then
			jit_level_desc="0" # 5%
		fi

		if (( ${jit_level} >= 6 )) ; then
einfo "JIT is similar to -O${jit_level_desc}."
			_jit_level_6
		elif (( ${jit_level} >= 3 )) ; then
einfo "JIT is similar to -O${jit_level_desc}."
			_jit_level_5
		elif (( ${jit_level} >= 2 )) ; then
einfo "JIT is similar to -O${jit_level_desc}."
			_jit_level_2
		elif (( ${jit_level} >= 1 )) ; then
einfo "JIT is similar to -O${jit_level_desc} best case."
			_jit_level_1
		else
einfo "JIT off is similar to -O${jit_level_desc} worst case."
			_jit_level_0
		fi
	fi

# [15742/26557] python3.11 ../../v8/tools/run.py ./mksnapshot --turbo_instruction_scheduling --stress-turbo-late-spilling --target_os=linux --target_arch=x64 --embedded_src gen/v8/embedded.S --predictable --no-use-ic --turbo-elide-frames --embedded_variant Default --random-seed 314159265 --startup_blob snapshot_blob.bin --no-native-code-counters --concurrent-builtin-generation --concurrent-turbofan-max-threads=0
# FAILED: gen/v8/embedded.S snapshot_blob.bin 
# python3.11 ../../v8/tools/run.py ./mksnapshot --turbo_instruction_scheduling --stress-turbo-late-spilling --target_os=linux --target_arch=x64 --embedded_src gen/v8/embedded.S --predictable --no-use-ic --turbo-elide-frames --embedded_variant Default --random-seed 314159265 --startup_blob snapshot_blob.bin --no-native-code-counters --concurrent-builtin-generation --concurrent-turbofan-max-threads=0
# Return code is -11

# ERROR:
#
# Reported by elfx86exts:
# Instruction set extensions used: AVX, AVX2, AVX512, BMI, BMI2, BWI, CMOV, DQI, MODE64, NOVLX, PCLMUL, SSE1, SSE2, SSE3, SSE41, SSSE3, VLX
#
# It is a mess really
# v8_enable_pointer_compression_shared_cage depends on v8_enable_pointer_compression
# v8_enable_drumbrake depend on v8_enable_pointer_compression
# v8_enable_sandbox depends on v8_enable_external_code_space
# v8_enable_external_code_space depends on v8_enable_pointer_compression
# Disabling pointer compression will disable both v8 sandbox and drumbrake.
#
# To fix disable either v8_enable_sandbox=false or v8_enable_pointer_compression=false

	local target_cpu=$(get_target_cpu)
	myconf_gn+=(
#		"${myconf_gn//v8_enable_drumbrake=true/v8_enable_drumbrake=false}"
	# For Node.js, the v8 sandbox is disabled.  This is temporary until a
	# fix can be found or fixed in the next major version.
	# Disabling pointer compression disables the v8 sandbox.
#		"v8_enable_pointer_compression=false"
#		"v8_enable_pointer_compression_shared_cage=false"

		"v8_current_cpu=\"${target_cpu}\""

	# It's only enabled for Clang, but GCC has endian macros too.
		"v8_use_libm_trig_functions=true"
	)

	if [[ "${ABI}" == "arm" || "${ABI}" == "x86" || "${ABI}" == "ppc" ]] ; then
# Upstream doesn't support it.
ewarn "The v8 sandbox is not supported for 32-bit.  Consider using 64-bit only to avoid high-critical severity memory corruption that leads to code execution."
		myconf_gn+=(
			"v8_enable_sandbox=false"
		)
	fi
}

_configure_optimization_level() {
	#
	# Oflag and or compiler flag requirements:
	#
	# 1. Smooth playback (>=25 FPS) for vendored codecs like dav1d.
	# 2. Fast build time to prevent systemwide vulnerability backlog.
	# 3. Critical vulnerabilities should be fixed in one day, which implies
	#    that the ebuild has to be completely merged within a day.
	# 4. Does not introduce more vulnerabilities or increase the estimated CVSS score.
	#

	replace-flags "-Ofast" "-O2"
	replace-flags "-O4" "-O2"
	replace-flags "-O3" "-O2"
	replace-flags "-Os" "-O2"
	replace-flags "-Oz" "-O2"
	replace-flags "-O1" "-O2"
	replace-flags "-O0" "-O2"
	if ! is-flagq "-O2" ; then
	# Optimize for performance by default.
	# GCC/Clang uses -O0 by default
		append-flags "-O2"
	fi

	if ! use system-clang ; then
	# The vendored clang/rust is likely built for portability not performance
	# that is why it is very slow.
		replace-flags "-O*" "-O2"
	fi
	if (( ${nprocs} <= 4 )) ; then
		replace-flags "-O*" "-O2"
	fi

	# Prevent crash for now
	filter-flags "-ffast-math"

	if (( ${OSHIT_OPTIMIZED} == 1 )) ; then
		replace-flags "-O*" "-O1"
	fi

	local olast=""
	if use official ; then
		filter-flags "-O*"
	else
		olast=$(get_olast)
		replace-flags "-O*" "${olast}"
	fi

einfo "CFLAGS:  ${CFLAGS}"
einfo "CXXFLAGS:  ${CXXFLAGS}"
einfo "LDFLAGS:  ${LDFLAGS}"
einfo "CPPFLAGS:  ${CPPFLAGS}"

	local oshit_opt_level_dav1d
	local oshit_opt_level_libaom
	local oshit_opt_level_libvpx
	local oshit_opt_level_openh264
	local oshit_opt_level_opus
	local oshit_opt_level_rnnoise
	local oshit_opt_level_ruy
	local oshit_opt_level_tflite
	local oshit_opt_level_v8
	local oshit_opt_level_xnnpack
	if use official ; then
		:
	else
		oshit_opt_level_dav1d=${OSHIT_OPT_LEVEL_DAV1D:-"2"}
		oshit_opt_level_libaom=${OSHIT_OPT_LEVEL_LIBAOM:-"2"}
		oshit_opt_level_libvpx=${OSHIT_OPT_LEVEL_LIBVPX:-"2"}
		oshit_opt_level_openh264=${OSHIT_OPT_LEVEL_OPENH264:-"2"}
		oshit_opt_level_opus=${OSHIT_OPT_LEVEL_OPUS:-"2"}
		oshit_opt_level_rnnoise=${OSHIT_OPT_LEVEL_RNNOISE:-"2"}
		oshit_opt_level_ruy=${OSHIT_OPT_LEVEL_RUY:-"2"}
		oshit_opt_level_tflite=${OSHIT_OPT_LEVEL_TFLITE:-"2"}
		oshit_opt_level_v8=${OSHIT_OPT_LEVEL_V8:-"2"}
		oshit_opt_level_xnnpack=${OSHIT_OPT_LEVEL_XNNPACK:-"2"}
	fi
	# For more subprojects to optimize, see also
	# IMO, some are premature-optimized.
	# grep -E -e "build/config/compiler:(optimize_max|optimize_speed)" $(find . -name "*.gn*")

	# gemmlowp ML (not used)
	# xnnpack ML (used in amd64)
	# ruy ML (used in arm64)
	# sentencepiece ML
	# rnnoise ML
	# eigen3 3D
	# libgav1 av1 parsing for webrtc

	# Safety/sanity checks

	if [[ "${oshit_opt_level_dav1d}" =~ ("2") ]] ; then
		:
	else
		oshit_opt_level_dav1d="2"
	fi

	if [[ "${oshit_opt_level_libaom}" =~ ("1"|"2") ]] ; then
	# If you don't care, then just use -O1.
	# If you have hardware av1 encoding, use -O1.
	# If you have a lot of CPU cores, use Ofast.
		:
	else
		oshit_opt_level_libaom="2" # I don't use, and it is too slow for realtime encoding.
	fi

	if [[ "${oshit_opt_level_libvpx}" =~ ("2") ]] ; then
		:
	else
		oshit_opt_level_libvpx="2"
	fi

	if [[ "${oshit_opt_level_openh264}" =~ ("1"|"2") ]] ; then
	# If you have hardware acceleration or don't use it, then just use -O1.
		:
	else
		oshit_opt_level_openh264="2"
	fi

	if [[ "${oshit_opt_level_opus}" =~ ("1"|"2") ]] ; then
	# If you don't care, then just use -O1.
		:
	else
		oshit_opt_level_opus="1"
	fi

	if [[ "${oshit_opt_level_rnnoise}" =~ ("1"|"2") ]] ; then
	# If you don't care about AI/ML or noise reduction, then just use -O1.
		:
	else
		oshit_opt_level_rnnoise="2"
	fi

	if [[ "${oshit_opt_level_ruy}" =~ ("1"|"2") ]] ; then
	# If you don't care about AI/ML, then just use -O1.
		:
	else
		oshit_opt_level_ruy="2"
	fi

	if [[ "${oshit_opt_level_tflite}" =~ ("1"|"2") ]] ; then
	# If you don't care, then just use -O1.
		:
	else
		oshit_opt_level_tflite="2"
	fi

	if [[ "${oshit_opt_level_v8}" =~ ("2") ]] ; then
		:
	else
		oshit_opt_level_v8="2"
	fi

	if [[ "${oshit_opt_level_xnnpack}" =~ ("1"|"2") ]] ; then
	# If you don't care, then just use -O1.
		:
	else
		oshit_opt_level_xnnpack="2"
	fi

	if use official ; then
		:
	elif (( ${OSHIT_OPTIMIZED} == 1 )) ; then
einfo "OSHIT_OPT_LEVEL_DAV1D=${oshit_opt_level_dav1d}"
einfo "OSHIT_OPT_LEVEL_LIBAOM=${oshit_opt_level_libaom}"
einfo "OSHIT_OPT_LEVEL_LIBVPX=${oshit_opt_level_libvpx}"
einfo "OSHIT_OPT_LEVEL_OPENH264=${oshit_opt_level_openh264}"
einfo "OSHIT_OPT_LEVEL_OPUS=${oshit_opt_level_opus}"
einfo "OSHIT_OPT_LEVEL_RNNOISE=${oshit_opt_level_rnnoise}"
einfo "OSHIT_OPT_LEVEL_RUY=${oshit_opt_level_ruy}"
einfo "OSHIT_OPT_LEVEL_TFLITE=${oshit_opt_level_tflite}"
einfo "OSHIT_OPT_LEVEL_V8=${oshit_opt_level_v8}"
einfo "OSHIT_OPT_LEVEL_XNNPACK=${oshit_opt_level_xnnpack}"
		myconf_gn+=(
			"dav1d_custom_optimization_level=${oshit_opt_level_dav1d}"
			"libaom_custom_optimization_level=${oshit_opt_level_libaom}"
			"libvpx_custom_optimization_level=${oshit_opt_level_libvpx}"
			"openh264_custom_optimization_level=${oshit_opt_level_openh264}"
			"opus_custom_optimization_level=${oshit_opt_level_opus}"
			"rnnoise_custom_optimization_level=${oshit_opt_level_rnnoise}"
			"ruy_custom_optimization_level=${oshit_opt_level_ruy}"
			"tflite_custom_optimization_level=${oshit_opt_level_tflite}"
			"v8_custom_optimization_level=${oshit_opt_level_v8}"
			"xnnpack_custom_optimization_level=${oshit_opt_level_xnnpack}"
		)
	fi

	if use official ; then
		:
	elif is-flagq "-Ofast" ; then
	# DO NOT USE
		myconf_gn+=(
			"custom_optimization_level=fast"
		)
	elif is-flagq "-O4" ; then
		myconf_gn+=(
			"custom_optimization_level=4"
		)
	elif is-flagq "-O3" ; then
		myconf_gn+=(
			"custom_optimization_level=3"
		)
	elif is-flagq "-O2" ; then
		myconf_gn+=(
			"custom_optimization_level=2"
		)
	elif is-flagq "-O1" ; then
		myconf_gn+=(
			"custom_optimization_level=1"
		)
	elif is-flagq "-O0" ; then
	# DO NOT USE
		myconf_gn+=(
			"custom_optimization_level=0"
		)
	fi

	local target_cpu=$(get_target_cpu)
	local host_cpu=$(get_host_cpu)
	myconf_gn+=(
		"current_cpu=\"${target_cpu}\""
		"host_cpu=\"${target_cpu}\""
		"target_cpu=\"${target_cpu}\""
	)

	# Try to fix top_domain_generator invalid opcode in dmesg
	# Use_march is required because //build/toolchain/linux/unbundle:host
	# or //build/toolchain/linux/unbundle:default are not applied and
	# only applied with system-clang USE flag.
	if [[ "${host_cpu}" == "x86-64-v1" ]] ; then
		if use official ; then
eerror "-march=${a} is not supported with USE=official."
eerror "Only x86-64 Level 2 ISA or above CPUs for amd64 are supported with the official build settings."
eerror "Disable the official USE flag to continue."
			die
		fi
		if [[ "${CFLAGS}" =~ "-march" ]] ; then
			local a=$(echo "${CFLAGS}" \
				| grep -E -e "-march=[a-z0-9-]+" \
				| tr " " $'\n' \
				| tail -n 1 \
				| sed -e "s|-march=||g")
			if ! tc-is-cross-compiler ; then
				myconf_gn+=(
					"use_march=\"${a}\""
				)
			fi
		else
			if ! tc-is-cross-compiler ; then
				myconf_gn+=(
					"use_march=\"x86-64\""
				)
			fi
		fi
		filter-flags "-march=*"
	else
		if ! use official ; then
			if [[ "${CFLAGS}" =~ "-march" ]] ; then
				local a=$(echo "${CFLAGS}" \
					| grep -E -e "-march=[a-z0-9.+-]+" \
					| tr " " $'\n' \
					| tail -n 1 \
					| sed -e "s|-march=||g")
				if ! tc-is-cross-compiler ; then
					myconf_gn+=(
						"use_march=\"${a}\""
					)
				fi
			fi
			filter-flags "-march=*"
		fi
	fi
	if ! use official ; then
		if [[ "${CFLAGS}" =~ "-mcpu" ]] ; then
			local a=$(echo "${CFLAGS}" \
				| grep -E -e "-mcpu=[a-z0-9.+-]+" \
				| tr " " $'\n' \
				| tail -n 1 \
				| sed -e "s|-mcpu=||g")
			if ! tc-is-cross-compiler ; then
				myconf_gn+=(
					"use_mcpu=\"${a}\""
				)
			fi
			filter-flags "-mcpu=*"
		fi
		if [[ "${CFLAGS}" =~ "-mtune" ]] ; then
			local a=$(echo "${CFLAGS}" \
				| grep -E -e "-mtune=[a-z0-9.+-]+" \
				| tr " " $'\n' \
				| tail -n 1 \
				| sed -e "s|-mtune=||g")
			if ! tc-is-cross-compiler ; then
				myconf_gn+=(
					"use_mtune=\"${a}\""
				)
			fi
			filter-flags "-mtune=*"
		fi
	fi

	if ! use official ; then
		myconf_gn+=(
			$(usex_flag "-fmerge-all-constants" "use_merge_all_constants=true" "use_merge_all_constants=false")
		)
	fi

	_remove_performance_flags
}

_configure_performance_thp() {
	if use debug ; then
		myconf_gn+=(
			"v8_enable_hugepage=false"
		)
	elif use official ; then
		: # Use automagic
	elif use kernel_linux && linux_chkconfig_present "TRANSPARENT_HUGEPAGE" ; then
		myconf_gn+=(
			"v8_enable_hugepage=true"
		)
	else
		myconf_gn+=(
			"v8_enable_hugepage=false" # Upsteam default
		)
	fi
}

_configure_debug() {
	myconf_gn+=(
	# Disable profiling/tracing these should not be enabled in production.
		"content_browser_rtc_use_perfetto=$(usex official true false)"
		"rtc_use_perfetto=$(usex official true false)"
		"v8_use_perfetto=$(usex official true false)"

	# Disable code formating of generated files
		"blink_enable_generated_code_formatting=false"

	# Enable DCHECK with USE=debug only, increases chrome binary size by 30%, bug #811138.
	# DCHECK is fatal by default, make it configurable at runtime, #bug 807881.
		"dcheck_always_on=$(usex debug true false)"
		"dcheck_is_configurable=$(usex debug true false)"

	# GN needs explicit config for Debug/Release as opposed to inferring it from build directory.
		"is_debug=false"

	# Don't need nocompile checks and GN crashes with our config (verify with modern GN)
		"enable_nocompile_tests=false"

	# Pseudolocales are only used for testing
		"enable_pseudolocales=false"

	# Component build isn't generally intended for use by end users. It's mostly useful
	# for development and debugging.
		"is_component_build=false"

	# Disable tests
		"angle_build_tests=$(usex test true false)"
		"angle_has_histograms=$(usex test true false)"
		"build_angle_perftests=$(usex test true false)"
		"build_dawn_tests=$(usex test true false)"
		"chrome_test_libpng_test_only=$(usex test true false)"
		"generate_location_tags=false"
		"libpng_test_only=$(usex test true false)"
		"tools_imagediff_libpng_test_only=$(usex test true false)"
		"ui_gfx_libpng_test_only=$(usex test true false)"

	# Colored console output
		$(usex_flag "-fcolor-diagnostics" "use_color_diagnostics=true" "use_color_diagnostics=false")
	)

	if ! use official ; then
		myconf_gn+=(
			$(usex debug "enable_frame_pointers=true" "enable_frame_pointers=false")
		)
	fi

	# Dedupe flags
	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		:
	else
		myconf_gn+=(
	# Chromium builds provided by Linux distros should disable the testing config
			"disable_fieldtrial_testing_config=true"
		)
	fi

	# Skipping typecheck is only supported on amd64, bug #876157
	if ! use amd64 ; then
		myconf_gn+=(
			"devtools_skip_typecheck=false"
		)
	fi

	myconf_gn+=(
		"v8_enable_backtrace=true" # false by default
	)

	if ! use debug ; then
		myconf_gn+=(
			"blink_symbol_level=0"
			"symbol_level=0"
			"v8_enable_vtunejit=false"
			"v8_symbol_level=0"
		)
	fi

	if in_iuse "ungoogled-chromium" && use ungoogled-chromium && in_iuse "cromite" && use cromite ; then
		TARGET_ISDEBUG=$(usex debug "true" "false")
	elif in_iuse "cromite" && use cromite ; then
		TARGET_ISDEBUG=$(usex debug "true" "false")
	fi
	_remove_debug_flags
}

_add_abseil_cpp_stubs() {
	# AI generated section
	if use system-abseil-cpp; then
ewarn "The system-abseil-cpp USE flag is experimental with multislot abseil-cpp.  Consider disabling the abseil-cpp USE flag if it fails."
		abseil-cpp_src_configure # Setup pkg-config to point search path to specific abseil-cpp SLOT.

		einfo "Generating missing system-abseil-cpp GN stubs"
"${EPYTHON}" - "${FILESDIR}/chromium-159.0.8154.112-abseil-cpp-log.txt" <<-'EOF' || die
import os
import re
import subprocess
import sys
from collections import defaultdict

log_file = sys.argv[1]

def get_non_test_sets(gn_text, prefix=""):
    sets = []
    for m in re.finditer(r'source_set\("([^"]+)"\)\s*\{([^}]*)\}', gn_text):
        name, body = m.group(1), m.group(2)
        if any(k in name for k in ("test", "mock", "benchmark")):
            continue
        if "testonly = true" in body:
            continue
        sets.append(f"{prefix}:{name}")
    return sets

# Dynamically locate the active multislotted abseil-cpp include directory via pkg-config
absl_inc_dir = "/usr/include"
try:
    cflags = subprocess.check_output(
        ["pkg-config", "--cflags-only-I", "absl_base"],
        text=True,
        stderr=subprocess.DEVNULL,
    )
    for flag in cflags.split():
        if flag.startswith("-I") and "abseil-cpp" in flag:
            absl_inc_dir = flag[2:]
            break
except Exception:
    pass

with open(log_file, "r", encoding="utf-8", errors="replace") as f:
    output = f.read()

pattern = re.compile(r"needs\s+//(third_party/abseil-cpp/[^:\s]+):([^(\s]+)")
missing = defaultdict(set)

for match in pattern.finditer(output):
    missing[match.group(1)].add(match.group(2))

for rel_dir, targets in sorted(missing.items()):
    os.makedirs(rel_dir, exist_ok=True)
    build_gn = os.path.join(rel_dir, "BUILD.gn")

    existing = ""
    if os.path.exists(build_gn):
        with open(build_gn, "r", encoding="utf-8") as f:
            existing = f.read()

    # Collect existing non-test source_sets in this BUILD.gn (or parent module's BUILD.gn)
    local_sets = get_non_test_sets(existing)

    if not local_sets:
        parent_dir = os.path.dirname(rel_dir)
        parent_gn = os.path.join(parent_dir, "BUILD.gn")
        if os.path.exists(parent_gn):
            with open(parent_gn, "r", encoding="utf-8") as pf:
                local_sets = get_non_test_sets(pf.read(), f"//{parent_dir}")

    # Prefix like "absl/algorithm/"
    absl_prefix = rel_dir.replace("third_party/abseil-cpp/", "") + "/"

    with open(build_gn, "a", encoding="utf-8") as f:
        if 'import("//build/shim_headers.gni")' not in existing:
            f.write('\nimport("//build/shim_headers.gni")\n')

        for t in sorted(targets):
            if f'"{t}"' in existing:
                continue

            if t.endswith(("_test", "_mock", "_benchmark")) or "test" in t or "mock" in t:
                f.write(f'\nsource_set("{t}") {{\n  testonly = true\n}}\n')
                continue

            # Expose <target>.h from /usr/lib/abseil-cpp/<slot>/include/absl/... if present
            sys_header = os.path.join(absl_inc_dir, absl_prefix, f"{t}.h")
            shim_dep = ""
            if os.path.exists(sys_header):
                f.write(
                    f'\nshim_headers("{t}_shim") {{\n'
                    f'  root_path = "."\n'
                    f'  prefix = "{absl_prefix}"\n'
                    f'  headers = [ "{t}.h" ]\n'
                    f"}}\n"
                )
                shim_dep = f'":{t}_shim"'

            deps = ([shim_dep] if shim_dep else []) + local_sets
            deps_str = ", ".join(f'"{d}"' if not d.startswith('"') else d for d in deps)
            public_deps_line = f"  public_deps = [ {deps_str} ]\n" if deps else ""

            f.write(
                f'\nsource_set("{t}") {{\n'
                f"{public_deps_line}"
                f"}}\n"
            )
EOF
		sed -i \
			-e '/source_set("mock_helpers")/a\  testonly = true' \
			"${S}/third_party/abseil-cpp/absl/random/internal/BUILD.gn" \
			|| die

		sed -i \
			-e '/source_set("mocking_access")/,/}/ s/testonly = true//' \
			"${S}/third_party/abseil-cpp/absl/random/BUILD.gn" \
			|| die
	fi

}

_system_ffmpeg_inject_rpath() {
	# Proposed fix to:
# [44988/54704] python3.13 ../../build/gn_run_binary.py generate_colors_info gen/chrome/browser/new_tab_page/chrome_colors/generated_colors_info.h
# [44989/54704] python3.13 ../../build/gn_run_binary.py ./v8_context_snapshot_generator --snapshot_blob=snapshot_blob.bin --output_file=v8_context_snapshot.bin
# FAILED: [code=127] v8_context_snapshot.bin
# python3.13 ../../build/gn_run_binary.py ./v8_context_snapshot_generator --snapshot_blob=snapshot_blob.bin --output_file=v8_context_snapshot.bin
# ././v8_context_snapshot_generator: error while loading shared libraries: libavcodec.so.63: cannot open shared object file: No such file or directory
# ./v8_context_snapshot_generator failed with exit code 127

ewarn "The system-ffmpeg USE flag is experimental with multislot ffmpeg.  Consider disabling the ffmpeg USE flag if it fails."
	ffmpeg_src_configure

	local ffmpeg_libdir=$(pkg-config --variable=libdir libavcodec)

	local L=(
		"build/linux/unbundle/ffmpeg.gn"
		"third_party/ffmpeg/BUILD.gn"
	)
	local gn_file
	for gn_file in "${L[@]}" ; do
		if [[ -f "${gn_file}" ]] ; then
			sed -i "/source_set(\"ffmpeg\") {/i config(\"ffmpeg_rpath\") {\n  ldflags = [ \"-Wl,-rpath,${ffmpeg_libdir}\" ]\n}\n" "${gn_file}" || die
			sed -i 's/public_configs = \[ ":system_ffmpeg" \]/public_configs = [ ":system_ffmpeg", ":ffmpeg_rpath" ]/' "${gn_file}" || die
		fi
	done
}

_apply_replace_gn_files_fixes() {
	_add_abseil_cpp_stubs
	if use system-vulkan-memory-allocator ; then
		eapply "${FILESDIR}/extra-patches/chromium-159.0.8154.112-fix-unbundle-vulkan-memory-allocator.patch"
	fi
	if use system-ffmpeg ; then
		_system_ffmpeg_inject_rpath
	fi
}

_configure_features() {
	# Bug 491582.
	export TMPDIR="${WORKDIR}/temp"
	mkdir -p -m 755 "${TMPDIR}" || die

	# https://bugs.gentoo.org/654216
	addpredict "/dev/dri/" #nowarn

	if use official ; then
	# Allow building against system libraries in official builds
		sed -i \
			's/OFFICIAL_BUILD/GOOGLE_CHROME_BUILD/' \
			"tools/generate_shim_headers/generate_shim_headers.py" \
			|| die
	fi

	# Use system-provided libraries.
	# TODO: freetype -- remove sources
	# (https://bugs.chromium.org/p/pdfium/issues/detail?id=733).
	# TODO: use_system_hunspell (upstream changes needed).  No such flag.
	# TODO: use_system_protobuf (bug #525560).  No such flag.
	# TODO: use_system_sqlite (http://crbug.com/22208).  No such flag.

	# libevent: https://bugs.gentoo.org/593458
	# [B] all of gn_system_libraries set
	# List obtained from /usr/share/chromium/159.0.8154.112/sources/build/linux/unbundle/
	local gn_system_libraries=(
		$(use system-abseil-cpp && echo "
			absl_algorithm
			absl_base
			absl_cleanup
			absl_container
			absl_crc
			absl_debugging
			absl_flags
			absl_functional
			absl_hash
			absl_log
			absl_log_internal
			absl_memory
			absl_meta
			absl_numeric
			absl_random
			absl_status
			absl_strings
			absl_synchronization
			absl_time
			absl_types
			absl_utility
		")
		$(use system-brotli && echo "
			brotli
		")
		$(use system-crc32c && echo "
			crc32c
		")
		$(use system-dav1d && echo "
			dav1d
		")
		$(use system-double-conversion && echo "
			double-conversion
		")
		$(use system-ffmpeg && echo "
			ffmpeg
		")
		$(use system-flac && echo "
			flac
		")
		$(use system-flatbuffers && echo "
			flatbuffers
		")
		$(use system-fontconfig && echo "
			fontconfig
		")
		$(use system-freetype && echo "
			freetype
		")
	# We need the harfbuzz_from_pkgconfig target.
		$(use system-harfbuzz && echo "
			harfbuzz
		")
		$(use system-highway && echo "
			highway
		")
		$(use system-icu && echo "
			icu
		")
		$(use system-jsoncpp && echo "
			jsoncpp
		")
		$(use system-libaom && echo "
			libaom
		")
		$(use system-libdrm && echo "
			libdrm
		")
		$(use system-libjpeg-turbo && echo "
			libjpeg
		")
		$(use system-libpng && echo "
			libpng
		")
		$(use system-libusb && echo "
			libusb
		")
		$(use system-libvpx && echo "
			libvpx
		")
		$(use system-libwebp && echo "
			libwebp
		")
		$(use system-libxml && echo "
			libxml
		")
		$(use system-libxnvctrl && echo "
			libXNVCtrl
		")
		$(use system-libxslt && echo "
			libxslt
		")
		$(use system-libyuv && echo "
			libyuv
		")
		$(use system-openh264 && echo "
			openh264
		")
		$(use system-opus && echo "
			opus
		")
		$(use system-re2 && echo "
			re2
		")
		$(use system-simdutf && echo "
			simdutf
		")
		$(use system-snappy && echo "
			snappy
		")
		$(use system-spirv-headers && echo "
			swiftshader-SPIRV-Headers
			vulkan-SPIRV-Headers
		")
		$(use system-spirv-tools && echo "
			swiftshader-SPIRV-Tools
			vulkan-SPIRV-Tools
		")
		$(use system-vulkan-memory-allocator && echo "
			vulkan_memory_allocator
		")
		$(use system-woff2 && echo "
			woff2
		")
		$(use system-zlib && echo "
			zlib
		")
		$(use system-zstd && echo "
			zstd
		")

	)

einfo "CC:  ${CC}"
einfo "CXX:  ${CXX}"

	if use official ; then
einfo "Official settings:  Y"
	else
einfo "Official settings:  N"
	fi

	# [C]
	local use_unbundler=0
	if use official ; then
einfo "DEBUG:  Skipping unbundler for USE=official"
	elif ! use system-clang && use cfi ; then
einfo "DEBUG:  Skipping unbundler for vendored C++ and CFI"
	elif ! use system-clang ; then
		if use force-unbundler ; then
	# Usually other distros will use the unbundler incorrectly and make it unconditional.
	# It may cause DoS (Denial of Service) runtime issues that manifest as crashes.
			use_unbundler=1
einfo "DEBUG:  Forcing unbundler for vendored C++, USE=force-unbundler"
		else
einfo "DEBUG:  Skipping unbundler for vendored C++, USE=-force-unbundler"
		fi
	else
		if is_generating_credits ; then
einfo "DEBUG:  Skipping unbundler when generating credits"
		else
			local is_mixed_cxx=0
			local x
			for x in "${HAS_CXX[@]/-}" ; do
				if use "${x}" ; then
					is_mixed_cxx=1
				fi
			done

			use_unbundler=1
einfo "DEBUG:  Forcing unbundler for system C++ for unofficial build"
		fi
	fi

	if (( ${use_unbundler} == 1 )) ; then
ewarn "Unbundling libs and lowering security"
		"build/linux/unbundle/replace_gn_files.py" \
			--system-libraries \
			"${gn_system_libraries[@]}" \
			|| die "Failed to replace GN files for system libraries"
	fi

	_apply_replace_gn_files_fixes

	# TODO 131: The above call clobbers `enable_freetype = true` in the freetype gni file
	# drop the last line, then append the freetype line and a new curly brace to end the block
	# oiledmachine-overlay notes:  This code block must be placed after build/linux/unbundle/replace_gn_files.py.
	local freetype_gni="build/config/freetype/freetype.gni"
	sed -i -e '$d' "${freetype_gni}" || die
	echo "  enable_freetype = true" >> "${freetype_gni}" || die
	echo "}" >> "${freetype_gni}" || die

	myconf_gn+=(
		"enable_av1_decoder=$(usex dav1d true false)"
		"enable_dav1d_decoder=$(usex dav1d true false)"
		"enable_chrome_notifications=true"					# Depends on enable_message_center?

	# 131 began laying the groundwork for replacing freetype with
	# "Rust-based Fontations set of libraries plus Skia path rendering"
	# We now need to opt-in
		"enable_freetype=true"

		"enable_hevc_parser_and_hw_decoder=$(usex patent_status_nonfree $(usex vaapi-hevc true false) false)"
		"enable_hidpi=$(usex hidpi true false)"
		"enable_libaom=$(usex libaom $(usex encode true false) false)"
		"enable_message_center=true"						# Required for Linux, but not Fucshia and Android
		"enable_ml_internal=false"						# components/optimization_guide/internal is empty.  It is default disabled for unbranded.
		"enable_openxr=false"							# https://github.com/chromium/chromium/tree/159.0.8154.112/device/vr#platform-support
		"enable_platform_hevc=$(usex patent_status_nonfree $(usex vaapi-hevc true false) false)"
		"enable_plugins=$(usex plugins true false)"

#		"enable_speech_service=false"						# It is enabled but missing backend either local service or remote service.
		"enable_vr=false"							# https://github.com/chromium/chromium/blob/159.0.8154.112/device/vr/buildflags/buildflags.gni#L32
		"enable_websockets=true"						# requires devtools/devtools_http_handler.cc which is unconditionally added.
		"enable_widevine=$(usex widevine true false)"

		"is_official_build=$(usex official true false)"

		"media_use_libvpx=$(usex vpx true false)"
		"media_use_openh264=$(usex patent_status_nonfree $(usex openh264 true false) false)"

	# Enable ozone wayland and/or headless support
		"ozone_auto_platforms=false"

		"ozone_platform_headless=true"
		"use_minikin_hyphenation=$(usex css-hyphen true false)"
		"use_mpris=$(usex mpris true false)"

	# Enable ozone wayland and/or headless support
		"use_ozone=true"

		"use_partition_alloc=$(usex partitionalloc true false)"			# See issue 40277359

		"rtc_include_opus=$(usex opus true false)"
		"rtc_use_h264=$(usex patent_status_nonfree true false)"

	# Enables building without non-free unRAR licence
		"safe_browsing_use_unrar=$(usex rar true false)"

	)

	# Since we build from tarballs, we need to set the channel here so that
	# it can be used in the build.
	export CHROME_VERSION_EXTRA="${SLOT}"

	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		myconf_gn+=(
			"enable_glic=false"
			"enable_glic2=false"
			"enable_glic3=false"
		)
	elif in_iuse "cromite" && use cromite ; then
		myconf_gn+=(
			"enable_glic=false"
			"enable_glic2=false"
			"enable_glic3=false"
		)
	else
	# Required for chromium
		myconf_gn+=(
			"enable_glic=true"						# AI assistant features, not production ready but enabled by default
			"enable_glic2=true"						# AI assistant features, not production ready but enabled by default
			"enable_glic3=true"						# AI assistant features, not production ready but enabled by default
		)
	fi

	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
	# Prevent build error
		myconf_gn+=(
			"enable_screen_ai_service=false"
		)
	else
	# Forced because of asserts.  Required by chrome/renderer:renderer
		myconf_gn+=(
			"enable_screen_ai_service=true"
		)
	fi

	# Dedupe flags
	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		:
	else
		myconf_gn+=(
	# Set up Google API keys, see http://www.chromium.org/developers/how-tos/api-keys
	# Note: these are for Gentoo use ONLY. For your own distribution,
	# please get your own set of keys. Feel free to contact chromium@gentoo.org for more info.
	# note: OAuth2 is patched in; check patchset for details.
			"google_api_key=\"AIzaSyDEAOvatFo0eTgsV_ZlEzx0ObmepsMzfAc\""

			"enable_hangout_services_extension=$(usex hangouts true false)"
			"enable_mdns=true"							# Crashes YouTube if disabled
			"enable_reporting=$(usex reporting-api true false)"
			"enable_service_discovery=true"						# Required by chrome/browser/extensions/api/BUILD.gn.  mdns may be a dependency.
		)
	fi

	if is_generating_credits ; then
		myconf_gn+=(
			"generate_about_credits=true"
		)
	fi

	if use headless ; then
		myconf_gn+=(
			"enable_extensions=false"
			"enable_pdf=false"
			"enable_remoting=false"
			"ozone_platform=\"headless\""
			"rtc_use_pipewire=false"
			"use_alsa=false"
			"use_atk=false"
			"use_cups=false"
			"use_gio=false"
			"use_glib=false"
			"use_kerberos=false"
			"use_libpci=false"
			"use_pangocairo=false"
			"use_pulseaudio=false"
			"use_qt5=false"
			"use_qt6=false"
			"use_udev=false"
			"use_vaapi=false"
			"use_xkbcommon=false"
			"toolkit_views=false"
		)
	else
		if use gtk4 ; then
			myconf_gn+=(
				"gtk_version=4"
			)
		elif use gtk3 ; then
			myconf_gn+=(
				"gtk_version=3"
			)
		fi
		myconf_gn+=(
			"enable_extensions=$(usex extensions true false)"
			"enable_pdf=true" # required by chrome/browser/ui/lens:browser_tests and toolkit_views=true

	# Link pulseaudio directly (DT_NEEDED) instead of using dlopen.
	# It helps with the automated detection of ABI mismatches and prevents silent errors.
			"link_pulseaudio=$(usex pulseaudio true false)"

			"ozone_platform=$(usex wayland \"wayland\" \"x11\")"
			"ozone_platform_x11=$(usex X true false)"
			"ozone_platform_wayland=$(usex wayland true false)"
			# Link pipewire directly instead of dynamic loading
			"rtc_link_pipewire=$(usex screencast true false)"
			"rtc_use_pipewire=$(usex screencast true false)"
			"toolkit_views=true"
			"use_atk=$(usex accessibility true false)"
			"use_cups=$(usex cups true false)"
			"use_kerberos=$(usex kerberos true false)"
			"use_pulseaudio=$(usex pulseaudio true false)"
			"use_qt5=false"
			"use_qt6=$(usex qt6 true false)"


			"use_vaapi=$(usex vaapi true false)"
			"use_xkbcommon=true"
		)
		if use qt6 ; then
			local cbuild_libdir=$(get_libdir)
			if tc-is-cross-compiler ; then
	# Hack to workaround get_libdir not being able to handle CBUILD, bug #794181
				cbuild_libdir="$($(tc-getBUILD_PKG_CONFIG) --keep-system-libs --libs-only-L libxslt)"
				cbuild_libdir="${cbuild_libdir:2}"
				cbuild_libdir="${cbuild_libdir/% }"
			fi
			myconf_gn+=(
				"moc_qt6_path=\"${EPREFIX}/usr/${cbuild_libdir}/qt6/libexec\""
				"use_qt6=true"
			)
		else
			myconf_gn+=(
				"use_qt6=false"
			)
		fi
	fi

	if use pdf || use cups ; then
		if use headless ; then
			myconf_gn+=(
				"enable_print_preview=false"
			)
		else
			local print_preview="${PRINT_PREVIEW:-1}"
			if [[ "${print_preview}" == "1" ]] ; then
				myconf_gn+=(
					"enable_print_preview=true"
				)
			else
				myconf_gn+=(
					"enable_print_preview=false"
				)
			fi
		fi
		myconf_gn+=(
			"enable_printing=true"
		)
	else
		myconf_gn+=(
			"enable_print_preview=false"
			"enable_printing=false"
		)
	fi

	# See https://github.com/chromium/chromium/blob/159.0.8154.112/media/media_options.gni#L19

	local proprietary_codecs=$(usex patent_status_nonfree "true" "false")
	local ffmpeg_branding=$(usex patent_status_nonfree "Chrome" "Chromium")

	myconf_gn+=(
		"ffmpeg_branding=\"${ffmpeg_branding}\""

	#
	# Distro maintainer notes:
	#
	# If this is set to false Chromium won't be able to load any proprietary codecs
	# even if provided with an ffmpeg capable of H.264/AAC decoding.
	#
		"proprietary_codecs=${proprietary_codecs}"
	)

	if use bindist ; then
		myconf_gn+=(
	# Build ffmpeg as an external component (libffmpeg.so) that we can remove / substitute
			"is_component_ffmpeg=true"
		)
	fi

	# Disable external code space for V8 for ppc64. It is disabled for ppc64
	# by default, but cross-compiling on amd64 enables it again.
	if tc-is-cross-compiler ; then
		if ! use amd64 && ! use arm64 ; then
			myconf_gn+=(
				"v8_enable_external_code_space=false"
			)
		fi
	fi

	# Explicitly disable ICU data file support for system-icu/headless builds.
	if use system-icu || use headless ; then
		myconf_gn+=(
			"icu_use_data_file=false"
		)
	fi

	# Moved abseil-cpp_src_configure earlier

	if use system-re2 ; then
ewarn "The system-re2 USE flag is experimental with multislot re2.  Consider disabling the system-re2 USE flag if it fails."
		re2_src_configure
	fi

	# System features
	# See also /usr/share/chromium/159.0.8154.112/sources/build/linux/unbundle/replace_gn_files.py
	myconf_gn+=(
	# Set used by distros
		"use_system_ffmpeg=$(usex system-ffmpeg true false)"			# For media
		"use_system_freetype=$(usex system-freetype true false)"		# For freetype, pdfium, skia, unbundle
		"use_system_freetype2=$(usex system-freetype true false)"		# For pdfium
		"use_system_harfbuzz=$(usex system-harfbuzz true false)"		# For freetype, harfbuzz-ng, skia, unbundle; See dependency logic in third_party/BUILD.gn
		"use_system_lcms2=$(usex system-lcms true false)"			# For pdfium
		"use_system_libdrm=false"						# For libdrm, unbundle, system-libdrm is not supported for linux
		"use_system_libffi=true"						# For libffi, use always shared since libffi_pic.a is not available on distro, build/config/linux/libffi/BUILD.gn
		"use_system_libjpeg=$(usex system-libjpeg-turbo true false)"		# For angle, libjpeg, pdfium, unbundle
		"use_system_libopenjpeg2=$(usex system-libopenjpeg true false)"		# For pdfium
		"use_system_libpng=$(usex system-libpng true false)"			# For pdfium, skia, unbundle
		"use_system_libtiff=$(usex system-libtiff true false)"			# For pdfium
#		"use_system_minigbm=$(usex system-minigbm true false)"			# For minigbm, false is production setting on linux which default in build scripts, third_party/minigbm/BUILD.gn
		"use_system_opus=$(usex system-opus true false)"			# For opus
#		"use_system_re2=$(usex system-re2 true false)"				# For media, unbundle, missing gn* reference, triggers failure build/linux/unbundle/re2.gn
		"use_system_zlib=$(usex system-zlib true false)"			# For pdfium, perfetto, skia, unbundle

	# Available options but not used across distros.
	# Build files equivalent defaults are listed below.
#		"use_system_crash_handler=false"
#		"use_system_libwayland=false"
#		"use_system_libsync=false"
#		"use_system_xcode=false"

	# Perfetto is used for tracing for both telemetry and debugging.
		#"perfetto_use_system_expat=false"					# default false, flag exists in third_party/perfetto
		#"perfetto_use_system_linenoise=false"					# default false, flag exists in third_party/perfetto
		"perfetto_use_system_protobuf=$(usex system-protobuf true false)"	# default false, flag exists in third_party/perfetto but was commented out because maybe build issue
		"perfetto_use_system_re2=$(usex system-re2 true false)"			# default false, flag exists in third_party/perfetto
		"perfetto_use_system_sqlite=$(usex system-sqlite true false)"		# default false, flag exists in third_party/perfetto
		"perfetto_use_system_zlib=$(usex system-zlib true false)"		# default false, flag exists in third_party/perfetto
		"perfetto_use_system_zstd=$(usex system-zstd true false)"		# default false, flag exists in third_party/perfetto

		"skia_use_freetype_zlib_bundled=$(usex !system-zlib true false)"

	# No vendor lib
		"skia_use_system_harfbuzz=true"
		"skia_use_system_expat=true"
		"skia_use_system_freetype2=true"
		"skia_use_system_icu=true"
		"skia_use_system_libjpeg_turbo=true"
		"skia_use_system_libpng=true"
		"skia_use_system_libwebp=true"
		"skia_use_system_zlib=true"

	# Workarounds
#		"enable_perfetto_zlib=false"
	)

	sed -i -e "s|//gn:system_zlib_config|:system_zlib_config|g" \
		"third_party/perfetto/gn/BUILD.gn" \
		|| die

	if [[ "${ARCH}" == "loong" ]] ; then
		myconf_gn+=(
			"build_tflite_with_xnnpack=false"
		)
	fi
}

_configure_env() {
	# This will remove all <PN>_PV environment variables.
	# Prevent a possible source of high memory use for gn.
	local L=(
		$(compgen -A variable \
			| grep '_PV$' \
			| sed -e '/GCC_PV/d' \
		)
	)
	unset -v ${L[@]}
}

_find_node_files() {
	(( ${FIND_NODE_FILES} == 1 )) || return

	# This is for checking if there is still more packages to unbundle.
	# It is only interesting for ebuild maintainers that are interested
	# building outside of x86-64 or want *everything* built from source.

# Equivalent to .so files.
einfo "Scanning for device dependent .node files ..."
	find "${WORKDIR}" -name "*.node"
einfo "DONE"

einfo "Scanning for device independent .wasm files ..."
	find "${WORKDIR}" -name "*.wasm"
einfo "DONE"
}

_src_configure() {
	local s
	s=$(_get_s)
	cd "${s}" || die

	local total_ram=$(free | grep "Mem:" | sed -E -e "s|[ ]+| |g" | cut -f 2 -d " ")
	local total_ram_gib=$(( ${total_ram} / (1024*1024) ))
	local total_swap=$(free | grep "Swap:" | sed -E -e "s|[ ]+| |g" | cut -f 2 -d " ")
	[[ -z "${total_swap}" ]] && total_swap=0
	local total_swap_gib=$(( ${total_swap} / (1024*1024) ))
	local total_mem=$(free -t | grep "Total:" | sed -E -e "s|[ ]+| |g" | cut -f 2 -d " ")
	local total_mem_gib=$(( ${total_mem} / (1024*1024) ))

	local jobs=$(get_makeopts_jobs)
	local nprocs=$(get_nproc) # It is the same as the number of cores.

	local minimal_gib_per_core=4
	local actual_gib_per_core=$(python -c "print(${total_mem_gib} / ${nprocs})")

	if (( ${actual_gib_per_core%.*} >= ${minimal_gib_per_core} )) ; then
einfo "Minimal GiB per core:  >= ${minimal_gib_per_core} GiB"
einfo "Actual GiB per core:  ${actual_gib_per_core} GiB"
	else
ewarn "Minimal GiB per core:  >= ${minimal_gib_per_core} GiB"
ewarn "Actual GiB per core:  ${actual_gib_per_core} GiB"
	fi

	local myconf_gn=()

	_find_node_files
	_configure_env			# After this point, all _PV environment variables will be wiped for gn.
	_configure_compiler_common
	_configure_build_system

	# Comment entire block for working build
	# Reason why it is commented out to avoid configure bug.
	_configure_linker
	_configure_optimization_level
	_configure_performance_pgo
	_configure_performance_simd
	_configure_performance_thp
	_configure_v8
	_configure_security

	_configure_debug
	_configure_features

	if in_iuse "ungoogled-chromium" && use ungoogled-chromium && in_iuse "cromite" && use cromite ; then
einfo "Configuring Cromite + ungoogled-chromium ..."
		[[ "${ABI}" == "amd64" ]] || die "Cromite only supports ARCH=${ARCH}"
		myconf_gn+=(
			"target_os =\"linux\" "$(cat "${S_CROMITE}/build/cromite.gn_args")
			""$(cat "${S_UNGOOGLED_CHROMIUM}/flags.gn")
		)
	elif in_iuse "cromite" && use cromite ; then
einfo "Configuring Cromite ..."
		[[ "${ABI}" == "amd64" ]] || die "Cromite only supports ARCH=${ARCH}"
		myconf_gn+=(
			"target_os =\"linux\" "$(cat "${S_CROMITE}/build/cromite.gn_args")
		)
	elif in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
einfo "Configuring ungoogled-chromium ..."
		myconf_gn+=(
			""$(cat "${S_UNGOOGLED_CHROMIUM}/flags.gn")
		)
	else
einfo "Configuring Chromium ..."
	fi

	local gn_worker_threads=$(lscpu 2>&1 \
		| grep "Thread(s) per core:" \
		| head -n 1 \
		| sed -r -e "s|[[:space:]]+| |g" \
		| cut -f 2 -d ":" \
		| sed -e "s| ||g")
	local gn_processes=$(get_nproc)

einfo "Verifying gn minimum requirements ..."
	local gn_pv=$(gn --version || die)
	if ver_test "${gn_pv}" "-lt" "${GN_VER}" ; then
eerror "gn >= ${GN_MIN_VER} is required"
		die
	fi

	set -- gn gen --threads=${gn_worker_threads} --args="${myconf_gn[*]}${EXTRA_GN:+ ${EXTRA_GN}}" "out/Release"

	echo "$@"
	"$@" || die "Failed to configure Chromium"
}

_eninja() {
	local ninja_into="${1}"
	local target_id="${2}"
	local pax_path="${3}"
	local file_name=$(basename "${2}")

einfo "Building ${file_name}"

	local t0=$(date "+%s")
einfo "Time start:  "$(date --date="@${t0}")

	eninja -C "${ninja_into}" "${target_id}"

	local t1=$(date "+%s")
einfo "Time end:  "$(date --date="@${t1}")

	local time_elapsed=$(dhms_get ${t0} ${t1})
einfo "Time elapsed:  ${time_elapsed}"

	if [[ -n "${pax_path}" ]] ; then
		pax-mark m "${pax_path}"
	fi
}

_get_flavor_suffix_var() {
	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		echo "_UNGOOGLED_CHROMIUM"
	elif in_iuse "cromite" && use cromite ; then
		echo "_CROMITE"
	else
		echo "_VANILLA"
	fi
}

_get_flavor_suffix_fn() {
	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		echo "-with-ungoogled-chromium"
	elif in_iuse "cromite" && use cromite ; then
		echo "-with-cromite"
	else
		echo ""
	fi
}

_update_licenses() {
	# Upstream doesn't package PATENTS files
	if \
		[[ \
			"${MAINTENANCE_MODE}" == "1" \
				&& \
			"${GEN_LICENSE_FILE}" == "1" \
		]] \
	; then
einfo "Generating license and copyright notice file"
		eninja -C "out/Release" "about_credits"
		# It should be updated when the major.minor.build.x changes
		# because of new features.
		local flavor_var=$(_get_flavor_suffix_var)
		local flavor_fn=$(_get_flavor_suffix_fn)
		local license_file_name="${PN}-"$(ver_cut 1-3 "${PV}")".x${flavor_fn}.html"
		local fp=$(sha512sum \
"${s}/out/Release/gen/components/resources/about_credits.html" \
			| cut -f 1 -d " ")
einfo
einfo "Update the license file with"
einfo
einfo "  \`cp -a ${s}/out/Release/gen/components/resources/about_credits.html ${MY_OVERLAY_DIR}/licenses/${license_file_name}\`"
einfo
einfo "Update ebuild with"
einfo
einfo "  LICENSE_FINGERPRINT${flavor_var}=\"${fp}\""
einfo
einfo "and with LICENSE variable updates.  When you are done updating, comment"
einfo "out GEN_LICENSE_FILE."
einfo
		die
	fi
}

__clean_build() {
	use pgo || return
	if [[ -f "out/Release/chromedriver" ]] ; then
		rm -f "out/Release/chromedriver" \
			|| die
	fi
	if [[ -f "out/Release/chromedriver.unstripped" ]] ; then
		rm -f "out/Release/chromedriver.unstripped" \
			|| die
	fi
	if [[ -f "out/Release/build.ninja" ]] ; then
		pushd "out/Release" >/dev/null 2>&1 || die
einfo "Cleaning out build"
			eninja -t clean
		popd >/dev/null 2>&1 || die
	fi
}

_get_s() {
	if (( ${NABIS} == 1 )) ; then
		echo "${S}"
	else
		echo "${S}-${MULTILIB_ABI_FLAG}.${ABI}"
	fi
}

# =============================================================================
# === check_mksnapshot_benefit() =============================================
# =============================================================================

check_mksnapshot_benefit() {
	# Debug override
	# return 0

	# User explicitly disabled mksnapshot
	if [[ "${ALLOW_MKSNAPSHOT}" == "0" ]]; then
		einfo "check_mksnapshot_benefit(): Disabled by ALLOW_MKSNAPSHOT=0"
		return 1
	fi

	# User explicitly forced it on
	if [[ "${ALLOW_MKSNAPSHOT_USER}" == "1" ]]; then
einfo "check_mksnapshot_benefit(): Forced enabled by ALLOW_MKSNAPSHOT_USER=1"
		return 0
	elif [[ "${ALLOW_MKSNAPSHOT_USER}" == "0" ]]; then
einfo "check_mksnapshot_benefit(): Forced disabled by ALLOW_MKSNAPSHOT_USER=0"
		return 1
	fi

	# Official builds always get full optimization
	if use official ; then
einfo "check_mksnapshot_benefit(): Enabled (official build)"
		return 0
	fi

	# === Main Policy ===
	# Only perform expensive mksnapshot when we are in full optimization mode
	if [[ ${ENABLE_FULL_OPTIMIZATION} -eq 1 ]]; then
einfo "check_mksnapshot_benefit(): Enabled (inside optimization window → full opt)"
		return 0
	else
einfo "check_mksnapshot_benefit(): Skipped (outside optimization window → fast build)"
		return 1
	fi
}

get_flavor() {
	local flavor_name="chromium"
	if in_iuse "cromite" && use cromite ; then
		flavor_name="cromite"
	fi
	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		flavor_name="ungoogled-chromium"
	fi
	echo "${flavor_name}"
}

get_browser_suffix() {
	local browser_suffix
	if [[ "${SLOT}" != "stable" ]]; then
		browser_suffix="-${SLOT}"
	else
		browser_suffix=""
	fi
	echo "${browser_suffix}"
}

get_menu_name() {
	local menu_name=""
	if [[ -n "${CHROMIUM_MENU_NAME}" ]] ; then
		menu_name="${CHROMIUM_MENU_NAME}"
	elif in_iuse "cromite" && use cromite ; then
		menu_name="Cromite"
	elif in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		menu_name="ungoogled-chromium"
	elif [[ "${SLOT}" != "stable" ]] ; then
		menu_name="Chromium (${SLOT})"
	else
		menu_name="Chromium"
	fi

	if [[ "${CHROMIUM_APPEND_ABI_TO_MENU_NAME:-1}" == "1" ]] ; then
		menu_name+="${suffix}"
	fi
	echo "${menu_name}"
}

_src_compile() {
	export s=$(_get_s)
	cd "${s}" || die

	_update_licenses
	__clean_build

	pushd "${S}/third_party/rust-toolchain/crubit/lib/third_party/crubit" >/dev/null 2>&1 || die
einfo "RUSTC:  ${RUSTC}"
		"${RUSTC}" --version || die

einfo "Building Crubit"
		local host_tuple=$("${RUSTC}" --print "host-tuple")
		local rustc_libs="/usr/lib/rustlib/${host_tuple}/lib"
		export CARGO_TARGET_DIR=target
		export RUSTC_BOOTSTRAP=1

		local base_path=""
		if use system-rust && has_version "~dev-lang/rust-${RUST_VER}" ; then
			base_path="${BROOT}/usr/lib/rust/${RUST_VER}"
		elif use system-rust && has_version "~dev-lang/rust-bin-${RUST_VER}" ; then
			base_path="${BROOT}/opt/rust-bin-${RUST_VER}"
		else
			base_path="${BROOT}/usr/share/chromium/${PV}/toolchain/rust"
		fi

		RUSTFLAGS+=" -L native=${base_path}/lib"
		RUSTFLAGS+=" -C link-arg=-Wl,-rpath,${base_path}/lib"
		RUSTFLAGS+=" -C link-args=-Wl,-z,origin"
		RUSTFLAGS+=" -C link-args=-Wl,-rpath,${rustc_libs}"
		export RUSTFLAGS
einfo "RUSTFLAGS:  ${RUSTFLAGS}"
		edo cargo build --release -p "cc_bindings_from_rs" --bin "cc_bindings_from_rs"
		edo install -Dm755 -t "${S}/third_party/rust-toolchain/crubit/bin/" "target/release/cc_bindings_from_rs"
	popd >/dev/null 2>&1 || die

	if check_mksnapshot_benefit && use v8-snapshot ; then
einfo "mksnapshot:  ON (Optimizing for load time)"
	# Build mksnapshot and pax-mark it.
		local x
		for x in "mksnapshot" "v8_context_snapshot_generator" "code_cache_generator" ; do
			if tc-is-cross-compiler ; then
				_eninja \
					"out/Release" \
					"host/${x}" \
					"out/Release/host/${x}"
			else
				_eninja \
					"out/Release" \
					"${x}" \
					"out/Release/${x}"
			fi
		done
	else
einfo "mksnapshot:  OFF (Optimizing for build speed)"
	fi

	# Even though ninja autodetects number of CPUs, we respect user's
	# options, for debugging with -j 1 or any other reason.
	_eninja "out/Release" "chrome" "out/Release/chrome"
	_eninja "out/Release" "chromedriver" ""
	_eninja "out/Release" "chrome_sandbox" ""
	if use test ; then
		_eninja "out/Release" "base_unittests" ""
	fi

	# This codepath does minimal patching, so we're at the mercy of upstream
	# CFLAGS. This is fine - we're not intending to force this on users
	# and we do a lot of flag 'management' anyway.
	if ! use system-clang ; then
		QA_FLAGS_IGNORED="
			usr/lib64/chromium-browser/chrome
			usr/lib64/chromium-browser/chrome-sandbox
			usr/lib64/chromium-browser/chromedriver
			usr/lib64/chromium-browser/chrome_crashpad_handler
			usr/lib64/chromium-browser/libEGL.so
			usr/lib64/chromium-browser/libGLESv2.so
			usr/lib64/chromium-browser/libVkICD_mock_icd.so
			usr/lib64/chromium-browser/libVkLayer_khronos_validation.so
			usr/lib64/chromium-browser/libqt6_shim.so
			usr/lib64/chromium-browser/libvk_swiftshader.so
			usr/lib64/chromium-browser/libvulkan.so.1
		"
	fi

	# It doesn't exist in the ungoogled-chromium build.
	if [[ -e "out/Release/chromedriver.unstripped" ]] ; then
		mv "out/Release/chromedriver"{".unstripped",""} || die
	fi

	rm -f "out/Release/locales/"*".pak.info" || die

	local suffix
	(( ${NABIS} > 1 )) && suffix=" (${ABI})"


	local browser_suffix=$(get_browser_suffix)
	local menu_name=$(get_menu_name)

	local browser_suffix=$(get_browser_suffix)
	export GENERATE_SUPPORT_ABI="${ABI}"
	export GENERATE_SUPPORT_MENU_NAME="${menu_name}"
	export GENERATE_SUPPORT_SYM_NAME="chromium-browser${browser_suffix}-${ABI}"

	# Generate support files (desktop file, manpage, etc.)
	# See: #684550 #706786 #968958
	local libdir=$(get_libdir)
	"${EPYTHON}" "${FILESDIR}/generate-support-files.py" \
		--installdir "/usr/${libdir}/chromium-browser" \
			|| die "Failed to generate support files"
}

_src_install() {
	local libdir=$(get_libdir)
	local browser_suffix=$(get_browser_suffix)
	local CHROMIUM_HOME="/usr/${libdir}/chromium-browser${browser_suffix}"
	exeinto "${CHROMIUM_HOME}"
	doexe "out/Release/chrome"

	newexe \
		"out/Release/chrome_sandbox" \
		"chrome-sandbox"
	fperms 4755 "${CHROMIUM_HOME}/chrome-sandbox"

	doexe "out/Release/chromedriver"
	doexe "out/Release/chrome_crashpad_handler"

	ozone_auto_session () {
		if use X && use wayland && ! use headless ; then
			echo true
		else
			echo false
		fi
	}

	cat <<- EOF > "${D}${CHROMIUM_HOME}/chromium-launcher-${ABI}.sh" || die
		#!/bin/bash
		# Wrapper to launch slotted Chromium via the chromium-common launcher script.
		export CHROME_DESKTOP="chromium-browser${browser_suffix}-${ABI}.desktop"
		export CHROME_EXEC_NAME="chromium-browser${browser_suffix}-${ABI}"
		export CHROME_VERSION_EXTRA="${SLOT}"
		export CHROME_WRAPPER=\$(readlink -f "\$0")
		export OZONE_AUTO_SESSION=$(ozone_auto_session)

		exec "/usr/libexec/chromium/chromium-launcher.sh" "\$@"
	EOF

	chmod 755 "${D}${CHROMIUM_HOME}/chromium-launcher-${ABI}.sh" || die

	if in_iuse "cromite" && use cromite ; then
		dosym \
			"${CHROMIUM_HOME}/chromium-launcher-${ABI}.sh" \
			"/usr/bin/cromite-${ABI}"
		dosym \
			"${CHROMIUM_HOME}/chromium-launcher-${ABI}.sh" \
			"/usr/bin/cromite"
	fi

	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		dosym \
			"${CHROMIUM_HOME}/chromium-launcher-${ABI}.sh" \
			"/usr/bin/ungoogled-chromium-${ABI}"
		dosym \
			"${CHROMIUM_HOME}/chromium-launcher-${ABI}.sh" \
			"/usr/bin/ungoogled-chromium"
	fi

	# It is important that we name the target "chromium-browser",
	# xdg-utils expect it; bug #355517.
	dosym \
		"${CHROMIUM_HOME}/chromium-launcher-${ABI}.sh" \
		"/usr/bin/chromium-browser${browser_suffix}"
	dosym \
		"${CHROMIUM_HOME}/chromium-launcher-${ABI}.sh" \
		"/usr/bin/chromium-browser${browser_suffix}-${ABI}"

	# Keep the old symlink around for consistency
	dosym \
		"${CHROMIUM_HOME}/chromium-launcher-${ABI}.sh" \
		"/usr/bin/chromium${browser_suffix}"
	dosym \
		"${CHROMIUM_HOME}/chromium-launcher-${ABI}.sh" \
		"/usr/bin/chromium${browser_suffix}-${ABI}"

	dosym \
		"${CHROMIUM_HOME}/chromedriver" \
		"/usr/bin/chromedriver${browser_suffix}"
	dosym \
		"${CHROMIUM_HOME}/chromedriver" \
		"/usr/bin/chromedriver${browser_suffix}-${ABI}"

	pushd "out/Release/locales" >/dev/null 2>&1 || die
		chromium_remove_language_paks
	popd >/dev/null 2>&1 || die

	insinto "${CHROMIUM_HOME}"
	doins "out/Release/"*".bin"
	doins "out/Release/"*".pak"

	if use bindist; then
	# Distro note:  We built libffmpeg as a component library, but we can't distribute it
	# with proprietary codec support. Remove it and make a symlink to the requested
	# system library.

	# oiledmachine-overlay note:  You can build it without proprietary codecs.

		rm -f "out/Release/libffmpeg.so" \
			|| die "Failed to remove bundled libffmpeg.so"
	# Symlink the libffmpeg.so from either ffmpeg-chromium or ffmpeg[chromium].
		einfo "Creating symlink to libffmpeg.so from $(usex ffmpeg-chromium ffmpeg-chromium ffmpeg[chromium]) ..."
		local ffmpeg_suffix=$(usex ffmpeg-chromium ".${PV%%\.*}" "")
		dosym \
			"../chromium/libffmpeg.so${ffmpeg_suffix}" \
			"/usr/${libdir}/chromium-browser/libffmpeg.so"
	fi

	# oiledmachine-overlay notes - dropped section.  Bindist is static or vendored.

	(
		shopt -s nullglob
		local files=(
			"out/Release/"*".so"
			"out/Release/"*".so."[0-9]
		)
		(( ${#files[@]} > 0 )) && doins "${files[@]}"
	)

	if ! use system-icu && ! use headless ; then
		doins "out/Release/icudtl.dat"
	fi

	doins -r "out/Release/locales"
	if [[ -e "out/Release/MEIPreload" ]] ; then
	# Missing in ungoogled-chromium build
		doins -r "out/Release/MEIPreload"
	fi

	# Install vk_swiftshader_icd.json; bug #827861
	doins "out/Release/vk_swiftshader_icd.json"

	if [[ -d "out/Release/swiftshader" ]] ; then
		insinto "${CHROMIUM_HOME}/swiftshader"
		doins "out/Release/swiftshader/"*".so"
	fi

	# Install icons
	local sizes=(
		16
		24
		32
		48
		64
		128
		256
	)
	local branding size
	local size
	for size in ${sizes[@]} ; do
		case ${size} in
			16|32) branding="chrome/app/theme/default_100_percent/chromium" ;;
			*)     branding="chrome/app/theme/chromium" ;;
		esac
		newicon \
			-s ${size} \
			"${branding}/product_logo_${size}.png" \
			"chromium-browser${browser_suffix}.png"
	done

	# Install desktop entry
	# TODO FIXME
	newmenu \
		"out/Release/chromium-browser${browser_suffix}-${ABI}.desktop" \
		"chromium-browser${browser_suffix}-${ABI}.desktop"

	# Install GNOME default application entry (bug #303100).
	insinto "/usr/share/gnome-control-center/default-apps"
	doins "out/Release/chromium-browser${browser_suffix}.xml"

	# Install AppStream metadata
	insinto "/usr/share/appdata"
	doins "out/Release/chromium-browser${browser_suffix}.appdata.xml"

	# Install manpage; bug #684550
	doman "out/Release/chromium-browser${browser_suffix}.1"
	dosym \
		"chromium-browser${browser_suffix}.1" \
		"/usr/share/man/man1/chromium${browser_suffix}.1"

	readme.gentoo_create_doc

	# This next pass will copy PATENTS, *ThirdParty*, NOTICE files;
	# and npm micropackages copyright notices and licenses which may not
	# have been present in the listed the the .html (about:credits) file.
	lcnr_install_files

	if in_iuse "cromite" && use cromite ; then
		insinto "/usr/share/cromite/docs"
		doins \
			"${S_CROMITE}/docs/FEATURES.md" \
			"${S_CROMITE}/docs/PRIVACY_POLICY.md" \
			"${S_CROMITE}/README.md"
		insinto "/usr/share/cromite/licenses"
		doins \
			"${S_CROMITE}/docs/PATCHES.md" \
			"${S_CROMITE}/LICENSE"
	fi

	if in_iuse "ungoogled-chromium" && use ungoogled-chromium ; then
		insinto "/usr/share/ungoogle-chromium/docs"
		doins \
			"${S_UNGOOGLED_CHROMIUM}/README.md" \
			"${S_UNGOOGLED_CHROMIUM}/docs/flags.md" \
			"${S_UNGOOGLED_CHROMIUM}/docs/default_settings.md" \
			"${S_UNGOOGLED_CHROMIUM}/docs/platforms.md"
		insinto "/usr/share/ungoogle-chromium/licenses"
		doins \
			"${S_UNGOOGLED_CHROMIUM}/LICENSE"
	fi
}

list_missing_symbols() {
	# If the symbol is in unreachable code, it is safe to ignore.
	local n_missing_symbols=$(grep -e "undefined symbol" "${T}/build.log" | sort | uniq | wc -l)
	[[ -z "${n_missing_symbols}" ]] && n_missing_symbols=0
	if (( ${n_missing_symbols} > 0 )) ; then
ewarn "QA:  Missing symbols detected.  Please review:"
		grep -e "undefined symbol" "${T}/build.log" | sort | uniq
	fi
}

src_compile() {
	compile_abi() {
		_src_configure_compiler
		_src_configure
		_src_compile
	}
	multilib_foreach_abi compile_abi

	list_missing_symbols
}

src_test() {
	# Tests may be flaky with usersandbox, and the test runner executes
	# significantly faster without.  If you seem to be excluding too many
	# tests for a particular milestone: comment them out, reboot, and run
	# the tests again. If that doesn't help, try FEATURES="-usersandbox" and
	# send it because obviously the chromium gods are not smiling upon you
	# today. Do some runtime testing, obvs.
	local skip_tests=(
	# Wildcard exclusions (if all tests in a test suite are broken)
		'AlternateTestParams/PartitionAllocDeathTest.RepeatedAllocReturnNullDirect/*'
		'AlternateTestParams/PartitionAllocDeathTest.RepeatedReallocReturnNullDirect/*'
		'AlternateTestParams/PartitionAllocTest.*' # 200+ tests, >= 1 crashes entire test runner with usersandbox.
		'CheckExitCodeAfterSignalHandlerDeathTest.*'
		'CriticalProcessAndThreadSpotChecks/HangWatcherAnyCriticalThreadTests.*'
		'ThreadControllerWithMessagePump*'
		'LazyThreadPoolTaskRunnerEnvironmentTest.*' # M142
		'SequencedTaskRunnerTest.*'
		'ToolsSanityTest.BadVirtualCall*'
		'WakeUpQueueTest.*'
	# Requires en-us locale
		"SysStrings.SysNativeMBAndWide"
		"SysStrings.SysNativeMBToWide"
		"SysStrings.SysWideToNativeMB"
	# Specific test cases
		"CancelableEventTest.BothCancelFailureAndSucceedOccurUnderContention"
		"FilePathTest.FromUTF8Unsafe_And_AsUTF8Unsafe"
		"HistogramTesterTest.PumaTestUniqueSample"
		"ImmediateCrashTest.ExpectedOpcodeSequence" # M150
		"PathServiceTest.CheckedGetFailure"
		"PlatformThreadTest.CanChangeThreadType"
		"RawPtrTest.SetLookupUsesGetForComparison" # M146 ; also broken for alpine in M144.
		"RustLogIntegrationTest.CheckAllSeverity"
		"StackCanary.ChangingStackCanaryCrashesOnReturn"
		"StackTraceDeathTest.StackDumpSignalHandlerIsMallocFree"
		"TestLauncherTools.TruncateSnippetFocusedMatchesFatalMessagesTest"
		"ThreadPoolEnvironmentConfig.CanUseBackgroundPriorityForWorker"
		"DriveInfoTest.GetFileDriveInfo"
	)

	local test_filter="-"$(IFS=:; printf "%s" "${skip_tests[*]}")
	# test-launcher-bot-mode enables parallelism and plain output.
	# Check individual tests with --gtest_filter=<test you want> --single-process-tests
	"./out/Release/base_unittests" \
		--test-launcher-bot-mode \
		--test-launcher-jobs="$(get_makeopts_jobs)" \
		--gtest_filter="${test_filter}" \
		|| die "Tests failed!"
}

src_install() {
	install_abi() {
		cd $(_get_s) || die
		_src_install
		multilib_check_headers
	}
	multilib_foreach_abi install_abi
}

pkg_postrm() {
	xdg_icon_cache_update
	xdg_desktop_database_update
}

pkg_postinst() {
	dhms_end
	xdg_icon_cache_update
	xdg_desktop_database_update
	readme.gentoo_print_elog

	if ! use headless && [[ -z "${REPLACING_VERSIONS}" ]] ; then
		if use vaapi ; then
	# It says 3 args:
	# https://github.com/chromium/chromium/blob/159.0.8154.112/docs/gpu/vaapi.md#vaapi-on-linux
einfo
einfo "Hardware-accelerated video decoding configuration:"
einfo
einfo "Chromium supports multiple backends for hardware acceleration. To enable one,"
einfo "Add to CHROMIUM_FLAGS in /etc/chromium/default:"
einfo
einfo "1. VA-API with OpenGL (recommended for most users):"
einfo
einfo "   --enable-features=AcceleratedVideoDecodeLinuxGL"
einfo "   VaapiVideoDecoder may need to be added as well, but try without first."
einfo
			if use wayland ; then
einfo "2. Enhanced Wayland/EGL performance:"
einfo
einfo "   --enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL"
einfo
			fi
			if use X ; then
einfo "$(usex wayland "3" "2"). VA-API with Vulkan:"
einfo
einfo "   --enable-features=VaapiVideoDecoder,VaapiIgnoreDriverChecks,Vulkan,DefaultANGLEVulkan,VulkanFromANGLE"
einfo
				if use wayland ; then
einfo "   NOTE: Vulkan acceleration requires X11 and will not work under Wayland sessions."
einfo "   Use OpenGL-based acceleration instead when running under Wayland."
einfo
				fi
			fi
einfo "Additional options:"
einfo
einfo "  To enable hardware-accelerated encoding (if supported)"
einfo "  add 'AcceleratedVideoEncoder' to your feature list"
einfo "  VaapiIgnoreDriverChecks bypasses driver compatibility checks"
einfo "  (may be needed for newer/unsupported hardware)"
einfo
		else
einfo
einfo "This Chromium build was compiled without VA-API support, which provides"
einfo "hardware-accelerated video decoding."
einfo
		fi
		if use screencast; then
einfo
einfo "Screencast is disabled by default at runtime. Either enable it"
einfo "by navigating to chrome://flags/#enable-webrtc-pipewire-capturer"
einfo "inside Chromium or add --enable-features=WebRTCPipeWireCapturer"
einfo "to CHROMIUM_FLAGS in /etc/chromium/default."
einfo
		fi
		if use gtk4; then
einfo
einfo "Chromium prefers GTK3 over GTK4 at runtime. To override this"
einfo "behavior you need to pass --gtk-version=4, e.g. by adding it"
einfo "to CHROMIUM_FLAGS in /etc/chromium/default."
einfo
		fi
	fi

einfo
einfo "By default, the /usr/bin/chromium and /usr/bin/chromedriver symlinks are"
einfo "set to the last ABI installed.  You must change it manually if you want"
einfo "to run on a different default ABI."
einfo
einfo "Examples:"
einfo
einfo "  ln -sf /usr/lib64/chromium-browser/chromium-launcher-${ABI}.sh /usr/bin/chromium"
einfo "  ln -sf /usr/lib/chromium-browser/chromium-launcher-${ABI}.sh /usr/bin/chromium"
einfo "  ln -sf /usr/lib32/chromium-browser/chromium-launcher-${ABI}.sh /usr/bin/chromium"
einfo "  ln -sf /usr/lib32/chromium-browser/chromedriver-${ABI} /usr/bin/chromedriver"
einfo

einfo
einfo "See metadata.xml or \`epkginfo -x =${CATEGORY}/${P}::oiledmachine-overlay\`"
einfo "for proper building with PGO+BOLT"
einfo

	if systemd_is_booted && ! [[ -f "/etc/machine-id" ]] ; then
ewarn
ewarn "The lack of an '/etc/machine-id' file on this system booted with systemd"
ewarn "indicates that the Gentoo handbook was not followed to completion."
ewarn
ewarn "Chromium is known to behave unpredictably with this system configuration;"
ewarn "please complete the configuration of this system before logging any bugs."
ewarn
	fi

	# Stable slot doesn't change profile directory, and it's vanishingly unlikely that users will downgrade from dev.
	if [[ -n "${REPLACING_VERSIONS}" ]]; then
		local replacing_non_slotted=false
		# There could be more than one PVR
		local version
		for version in ${REPLACING_VERSIONS} ; do
			if ver_test "${version}" "-le" "145.0.7632.116" ; then
				replacing_non_slotted=true
				break
			fi
		done
		if ${replacing_non_slotted} ; then
ewarn
ewarn "This version of Chromium has replaced a non-slotted ebuild."
ewarn
ewarn "Any existing Progressive Web Apps (PWAs) will need to be reinstalled,"
ewarn "or have the path in the desktop files updated to point to the new"
ewarn "wrapper script."
ewarn
		fi
	fi

einfo "Since the build is done, you may remove ${CHROMIUM_SOURCES_PREFIX} and ${CHROMIUM_TOOLCHAIN_PREFIX} folders."
ewarn
ewarn "To avoid startup error, either:"
einfo
ewarn "(1) set CHROMIUM_FLAGS=\"--user-data-dir=\${XDG_CONFIG_HOME:-\${HOME}/.config}/chromium\" in /etc/chromium/default"
ewarn "(2) remove ${HOME}/.config/chromium when switching between flavors (e.g. ungoogled-chromium, Cromite, Chromium)"
ewarn
	local browser_suffix=$(get_browser_suffix)
einfo
einfo "To make incognito default, either:"
einfo
einfo "(1) set CHROMIUM_FLAGS=\"--incognito\" in /etc/chromium/default"
einfo "(2) create a wrapper script and add CHROMIUM_FLAGS=\"--incognito\" and call chromium${browser_suffix} \$@"
einfo
}

# OILEDMACHINE-OVERLAY-META:  LEGAL-PROTECTIONS
# OILEDMACHINE-OVERLAY-META-EBUILD-CHANGES:  multiabi, build-32-bit-on-64-bit, license-completeness, license-transparency, prebuilt-pgo-access, shadowcallstack-option-access, disable-simd-on-old-microarches-with-zlib, allow-cfi-with-official-build-settings, branch-protection-access
# OILEDMACHINE-OVERLAY-META-WIP: event-based-full-pgo

#
# = Ebuild fork maintainer checklist =
#
# Update to latest stable every week
# Sync update patch section
#   Check for patch failure
#   Fix patches
# Sync update depends section
# Update license files
#   Set GEN_LICENSE_FILE=1
#   Copy license to license folder
# Update the llvm commit details
#  Update LLVM_COMPAT
# Sync update keeplibs, gn_system_libraries
# Sync update CHROMIUM_LANGS in every major version
# Bump chromium-launcher-rX.sh if changed
#
# *Sync update means to keep it updated with the distro ebuild.
#

# OILEDMACHINE-OVERLAY-EBUILD-FINISHED:  YES
# OILEDMACHINE-OVERLAY-TEST: FAILED 136.0.7103.59  (20250502) - build failure
# OILEDMACHINE-OVERLAY-TEST: FAILED 135.0.7049.114 (20250430) - build failure and segfault with running mksnapshot
# OILEDMACHINE-OVERLAY-TEST: FAILED 136.0.7103.59 (20260106) - build failure and segfault with running mksnapshot
# OILEDMACHINE-OVERLAY-TEST: PASSED (interactive) 128.0.6613.119 (20240907)
# OILEDMACHINE-OVERLAY-TEST: FAILED (interactive) 143.0.7499.192 (20260114) with mold 2.40.4 - segfault when playing yt video
# OILEDMACHINE-OVERLAY-TEST: FAILED (interactive) 144.0.7559.59 (20260118) with lld with a completion time of 2 days, 14 hrs, 36 mins, 14 secs using ninja -l4 -j4 and overlay hardening flags and -Oshit - segfault when playing yt video
# OILEDMACHINE-OVERLAY-TEST: FAILED (interactive) 144.0.7559.59 (20260119) with mold with a completion time of 1 days, 2 hrs, 57 mins, 36 secs using ninja -j4 and upstream hardening flags and -Oshit - segfault when playing yt video
# OILEDMACHINE-OVERLAY-TEST: PASSED (interactive) 144.0.7559.59 (20260129) with mold and mdns enabled
# OILEDMACHINE-OVERLAY-TEST: PASSED (interactive) 144.0.7559.132 (20260209) with mold and mdns enabled
# OILEDMACHINE-OVERLAY-TEST: PASSED (interactive) 144.0.7559.75 (20260216) with ungoogled-chromium and mold
# OILEDMACHINE-OVERLAY-TEST: PASSED (interactive) 144.0.7559.75 (20260220) with cromite and mold
# OILEDMACHINE-OVERLAY-TEST: PASSED (interactive) 144.0.7559.80 (20260317) with ungoogled-chromium (146.0.7680.75-1), system-clang 23 (7319544), system-libcxx 23 (7319544), system-rust 1.96.0 (b41f22de2), and mold 2.40.4
# OILEDMACHINE-OVERLAY-TEST: PASSED (interactive) 144.0.7559.80 (20260318) with ungoogled-chromium (146.0.7680.80-1), system-clang 23 (7319544), system-libcxx 23 (7319544), system-rust 1.96.0 (b41f22de2), and mold 2.40.4
# OILEDMACHINE-OVERLAY-TEST: PASSED (interactive) 146.0.7680.164 (20260330) with ungoogled-chromium (146.0.7680.164-1), system-clang 23 (7319544), system-libcxx 23 (7319544), system-rust 1.96.0 (b41f22de2), and mold 2.40.4

# 143.0.7499.192 test results:
# search engine:  passed
# yt:  failed
# wiki:  passed
# canvasmark: passed

# older test results:
# Oflag = -O2
# Build Completion time:  1 days, 17 hrs, 11 mins, 53 secs - fail, did not pass 24 hrs fix standard for critical vulnerabilities.  Package not built and installed within 24 hrs.
# Tests performed:
#   video playback - pass
#     opus - pass
#     av1 - pass
#     vpx - pass
#     h264 - pass
#   audio streaming - pass
#     US radio website(s) - pass
#     UK websites - pass
#     aac streams (shoutcast v1 / HTTP 0.9) - pass, expected fail, some links will work with v2
#     mp3 streams (shoutcast v1 / HTTP 0.9) - pass, expected fail, some links will work with v2
#   audio on demand - pass
#     aac - pass
#     mp3 - pass
#     vorbis - pass
#     wav - pass
#   browsing - pass
#     vertical scrolling - smooth and fast
#   WebGL Aquarium - pass, ~60 fps with default settings
#   CanvasMark 2013 (html5 canvas tests) - pass (Score: 12854)
#   GPU Shader Experiments (https://www.kevs3d.co.uk/dev/shaders/) - pass, randomly selected
#   HTML5 test - 523/555
#   sandbox - passed
#     pid - passed
#     network - passed
#     seccomp-bpf - passed
#     ptrace protection - no
# Custom patches/edits:
# v8 Custom Oflag level - pass
# Qt6 without Qt5 - pass
# Mold linking - pass (mold 2.33.0)
# Ccache with vendored clang - pass
# USE="X vendored-libcxx custom-cflags dav1d mold openh264 opus pgo
# proprietary-codecs pulseaudio qt6 vaapi vpx wayland -bindist
# -bluetooth -branch-protection -cfi -cups (-debug) -encode -ffmpeg-chromium
# -gtk4 -hangouts (-headless) -js-type-check -kerberos -libaom -official
# -pax-kernel -pic -pre-check-vaapi -proprietary-codecs-disable
# -proprietary-codecs-disable-codec-developer -proprietary-codecs-disable-end-user
# (-qt5) -screencast (-selinux) -system-dav1d -system-ffmpeg -system-flac
# -system-fontconfig -system-freetype -system-harfbuzz -system-icu
# -system-libaom -system-libdrm -system-libjpeg-turbo -system-libpng
# -system-libstdcxx -system-libwebp -system-libxml -system-libxslt
# -system-openh264 -system-opus -system-re2 (-system-clang) -system-zlib
# -system-zstd -systemd -thinlto-opt -vaapi-hevc -widevine -vorbis"
# LLVM_SLOT="(-19) -20"

# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 114.0.5735.90 (20230601)
# Tests performed:
#   video playback - pass
#     opus - pass
#     av1 - pass
#     vpx - pass
#     h264 - pass
#   audio streaming - pass
#     US radio website(s) - pass
#     UK websites - pass
#     aac streams (shoutcast v1 / HTTP 0.9) - expected fail, some links will work with v2
#     mp3 streams (shoutcast v1 / HTTP 0.9) - expected fail, some links will work with v2
#   audio on demand - pass
#     aac - pass
#     mp3 - pass
#     vorbis - pass
#     wav - pass
#   browsing - pass
#   WebGL Aquarium - pass, ~60 fps with default settings
#   CanvasMark 2013 (html5 canvas tests) - pass
#   GPU Shader Experiments (https://www.kevs3d.co.uk/dev/shaders/) - pass, randomly selected
# Test comments:  Built with clang 17.0.0, Python 3.11.  64-bit ABI only
# USE="X vendored-libcxx cfi custom-cflags dav1d openh264 opus pgo (pic)
# CFLAGS:  -O2 -pipe (after conversion)
# TODO:  Retest -Ofast in 115
# proprietary-codecs pulseaudio vpx wayland -bluetooth -branch-protection
# (-component-build) -cups (-debug) -ebolt -encode -epgo -gtk4 -hangouts
# (-headless) -js-type-check -kerberos -libaom -official -pax-kernel
# -pre-check-vaapi -proprietary-codecs-disable
# -proprietary-codecs-disable-codec-developer -proprietary-codecs-disable-end-user
# -qt5 (-qt6) -r1 -screencast (-selinux) (-suid) -system-dav1d -system-ffmpeg
# -system-flac -system-fontconfig -system-freetype -system-harfbuzz -system-icu
# -system-libaom -system-libdrm -system-libjpeg-turbo -system-libpng
# -system-libstdcxx -system-libwebp -system-libxml -system-libxslt
# -system-openh264 -system-opus -system-re2 -system-zlib -thinlto-opt -vaapi
# -vaapi-hevc -vorbis -widevine"
# OILEDMACHINE-OVERLAY-TEST:  FAILED (interactive) 115.0.5790.40 (20230601)
# C{,XX}FLAGS:  -Ofast -pipe ; TODO:  Fix -Ofast crashes
# LDFLAGS:  -fuse-ld=thin
# gl-aquarium test - stuck non-moving fishes
# tab crash when watching music videos

# OILEDMACHINE-OVERLAY-TEST:  129.0.6668.58 (build test passed)
# Tests performed:
#   browsing - pass
#   GPU Shader Experiments (https://www.kevs3d.co.uk/dev/shaders/) - pass, randomly selected
#   sandbox check - passed
#   video playback - pass
#     av1 - pass
#     h264 - pass
#     opus - pass
#     vpx - pass
#   WebGL Aquarium - pass, ~60 fps with default settings
# Oflag = -Oshit
# OSHIT_OPT_LEVEL_DAV1D="2"
# OSHIT_OPT_LEVEL_LIBAOM="1"
# OSHIT_OPT_LEVEL_LIBVPX="2"
# OSHIT_OPT_LEVEL_OPENH264="1"
# OSHIT_OPT_LEVEL_RNNOISE="1"
# OSHIT_OPT_LEVEL_RUY="1"
# OSHIT_OPT_LEVEL_TFLITE="1"
# OSHIT_OPT_LEVEL_V8="2"
# OSHIT_OPT_LEVEL_XNNPACK="1"
# USE="X async-dns vendored-libcxx custom-cflags dav1d extensions mold openh264
# opus pdf plugins pointer-compression proprietary-codecs pulseaudio qt6
# screen-capture vaapi vpx wayland -accessibility -bindist -bluetooth
# -cet -cfi -css-hyphen -cups (-debug) -drumbrake -ebuild_revision_1 -encode
# -ffmpeg-chromium -firejail -gtk4 -hangouts (-headless) -hidpi -jit
# -js-type-check -kerberos -libaom -mdns -ml -mpris -official -partitionalloc
# -pax-kernel -pgo -pic -pre-check-vaapi -proprietary-codecs-disable
# -proprietary-codecs-disable-codec-developer -proprietary-codecs-disable-end-user
# (-qt5) -reporting-api -screencast (-selinux) -spelling-service -system-dav1d
# -system-ffmpeg -system-flac -system-fontconfig -system-freetype
# -system-harfbuzz -system-icu -system-libaom -system-libdrm
# -system-libjpeg-turbo -system-libpng -system-libstdcxx -system-libwebp
# -system-libxml -system-libxslt -system-openh264 -system-opus -system-re2
# (-system-clang) -system-zlib -system-zstd -systemd -vaapi-hevc -vorbis
# -webassembly -widevine"

# OILEDMACHINE-OVERLAY-TEST: FAILED 137.0.7151.68 (20250608) - segfaults when playing videos, browsing without videos works.  distro patches only.  no oiledmachine-overlay settings or patchset.
# CFLAGS:  Same as build scripts (-O3 or -O2).
# USE="X vendored-libcxx custom-cflags dav1d extensions gwp-asan jit miracleptr mold opus
# partitionalloc pdf plugins pulseaudio qt6 vpx wayland webassembly -accessibility -bindist
# -bluetooth -cet -cfi -css-hyphen -cups (-debug) -drumbrake -encode -ffmpeg-chromium -firejail
# -gtk4 -hangouts (-headless) -hidpi -js-type-check -kerberos -libaom -mdns -mpris -official
# -openh264 -pax-kernel -pgo -pic -pre-check-vaapi -rar -reporting-api -screencast (-selinux)
# -system-dav1d -system-ffmpeg -system-flac -system-fontconfig -system-freetype -system-harfbuzz
# (-system-icu) -system-libaom -system-libjpeg-turbo -system-libpng -system-libstdcxx
# -system-libwebp -system-libxml -system-libxslt -system-openh264 -system-opus -system-re2
# -system-zlib -system-zstd -systemd -test -ungoogled-chromium -vaapi -vaapi-hevc -vorbis -widevine"
# ABI_X86="<REDACTED>"
# CPU_FLAGS_LOONG="<REDACTED>" CPU_FLAGS_MIPS="<REDACTED>" CPU_FLAGS_RISCV="<REDACTED>"
# CPU_FLAGS_S390="<REDACTED>"
# CPU_FLAGS_X86="<REDACTED>"
# EBUILD_REVISION="-18"
# L10N="-af -am -ar -bg -bn -ca -cs -da -de -el -en-GB -en-US -es -es-419 -et -fa -fi -fil -fr -gu
# -he -hi -hr -hu -id -it -ja -kn -ko -lt -lv -ml -mr -ms -nb -nl -pl -pt-BR -pt-PT -ro -ru -sk -sl
# -sr -sv -sw -ta -te -th -tr -uk -ur -vi -zh-CN -zh-TW" PATENT_STATUS="-nonfree -sponsored_ncp_nb"
# drumbrake:  off
# pointer-compression: automagic, based on build scripts
# v8-sandbox:  automagic, based on build scripts
#
# Build time for 137.0.7151.68:
# Using distro patches only without oiledmachine-overlay patches:
# * Completion time:  2 days, 7 hrs, 33 mins, 34 secs
#
# The reason why long build time is because mksnapshot should only be enabled for distcc/goma
# builds, but disabled for most users because the costs outweigh the benefits.
#
