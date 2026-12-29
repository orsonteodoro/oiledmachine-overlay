# Copyright 2024-2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# D12, F36, U22

# This file used AI suggestions.
# Use upstream's Cargo.toml, Cargo.lock.  Do not delete Cargo.toml and update it.

MY_PN="${PN}"
MY_P="${MY_PN}-${PV}"

inherit secure-version

CARGO_LOCK_CHECKSUM="db3f76b8e1dda860fd4bf5e9030296e854cc6a3b2e4d1729ae31e169eb32dba4c0e6a248ba1d074cc7e45b8fd5e072b866002556e87d8caf248d65c0f276c6ca"
CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"
RUST_MAX_VER="${RUST_LLVM_LIVE_PV}"
RUST_MIN_VER="${RUST_LLVM_LIVE_PV}"
RUST_PV="${RUST_MAX_VER}"
RUSTFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"

PATENT_STATUS=(
	"-patent_status_nonfree"
)

NON_FREE_CODECS=(
	"aac"
	"ac3"
	"amr"
	"dnxhd"
	"dsd"
	"dts"
	"h264"
	"hevc"
	"mpeg2"
	"mpeg4"
	"prores"
	"truehd"
	"vc1"
	"wma"
)

ASH_COMMIT="8844f6b4eefb16d08cd73c8f3d340e1ac12deb16"

declare -A GIT_CRATES=(
[ash]="https://github.com/ash/ash;8844f6b4eefb16d08cd73c8f3d340e1ac12deb16;ash-%commit%/ash" # 0.38.0+1.4.352
)

DISABLED_CRATES="
rpv-0.1.0
rpv-aac-0.1.0
rpv-ac3-0.1.0
rpv-adpcm-0.1.0
rpv-alac-0.1.0
rpv-amr-0.1.0
rpv-ape-0.1.0
rpv-asf-0.1.0
rpv-ass-0.1.0
rpv-assrender-0.1.0
rpv-av1-0.1.0
rpv-av1sw-0.1.0
rpv-avi-0.1.0
rpv-bridge-0.1.0
rpv-core-0.1.0
rpv-dnxhd-0.1.0
rpv-dsd-0.1.0
rpv-dsp-0.1.0
rpv-dts-0.1.0
rpv-dvbsub-0.1.0
rpv-flac-0.1.0
rpv-flv-0.1.0
rpv-h264-0.1.0
rpv-h264sw-0.1.0
rpv-hevc-0.1.0
rpv-hevcsw-0.1.0
rpv-image-0.1.0
rpv-image-vk-0.1.0
rpv-mkv-0.1.0
rpv-mp3-0.1.0
rpv-mp4-0.1.0
rpv-mpeg2v-0.1.0
rpv-mpeg4v-0.1.0
rpv-nn-0.1.0
rpv-ogg-0.1.0
rpv-opus-0.1.0
rpv-pcm-0.1.0
rpv-pgs-0.1.0
rpv-probe-0.1.0
rpv-prores-0.1.0
rpv-ps-0.1.0
rpv-resample-0.1.0
rpv-setup-0.1.0
rpv-speex-0.1.0
rpv-still-0.1.0
rpv-text-0.1.0
rpv-theora-0.1.0
rpv-truehd-0.1.0
rpv-ts-0.1.0
rpv-tta-0.1.0
rpv-vc1-0.1.0
rpv-vkvideo-0.1.0
rpv-vobsub-0.1.0
rpv-vorbis-0.1.0
rpv-vp8-0.1.0
rpv-vp9-0.1.0
rpv-vp9sw-0.1.0
rpv-wavpack-0.1.0
rpv-webvtt-0.1.0
rpv-wma-0.1.0
"

# From "./convert-cargo-lock.sh 1.0.0 1.0.0"
CRATES="
ab_glyph-0.2.28
ab_glyph-0.2.32
ab_glyph_rasterizer-0.1.10
ab_glyph_rasterizer-0.1.8
adler-1.0.2
adler2-2.0.1
ahash-0.8.11
ahash-0.8.12
aho-corasick-1.1.3
aho-corasick-1.1.5
alsa-0.11.0
alsa-sys-0.4.0
android-activity-0.6.0
android-activity-0.6.1
android-properties-0.2.2
arrayref-0.3.8
arrayref-0.3.9
arrayvec-0.7.4
arrayvec-0.7.8
as-raw-xcb-connection-1.0.1
atomic-waker-1.1.2
audio_thread_priority-0.35.1
autocfg-1.3.0
autocfg-1.5.1
bindgen-0.72.1
bitflags-1.3.2
bitflags-2.13.2
bitflags-2.6.0
bit-set-0.9.1
bit-vec-0.9.1
block2-0.5.1
block2-0.6.2
bumpalo-3.16.0
bumpalo-3.20.3
bytemuck-1.16.1
bytemuck-1.25.2
bytemuck_derive-1.12.1
byteorder-lite-0.1.0
bytes-1.12.1
bytes-1.6.1
calloop-0.13.0
calloop-wayland-source-0.3.0
cc-1.11.0
cc-1.1.6
cesu8-1.1.0
cexpr-0.6.0
cfg_aliases-0.2.1
cfg_aliases-0.2.2
cfg-if-1.0.0
cfg-if-1.0.5
clang-sys-1.9.1
codespan-reporting-0.13.1
combine-4.6.7
combine-4.6.9
concurrent-queue-2.5.0
console_error_panic_hook-0.1.7
coreaudio-rs-0.14.2
core-foundation-0.10.0
core-foundation-0.9.4
core-foundation-sys-0.8.7
core-graphics-0.23.2
core-graphics-0.24.0
core-graphics-types-0.1.3
core-graphics-types-0.2.0
core-text-20.1.0
cpal-0.18.2
crc32fast-1.4.2
crossbeam-utils-0.8.20
crossbeam-utils-0.8.23
crossfont-0.8.1
crunchy-0.2.4
cstr-0.2.12
ctor-lite-0.1.0
cty-0.2.2
cursor-icon-1.2.0
dasp_sample-0.11.0
dispatch-0.2.0
dispatch2-0.3.1
dlib-0.5.2
dlib-0.5.3
downcast-rs-1.2.1
dpi-0.1.2
dwrote-0.11.0
either-1.19.0
equivalent-1.0.1
equivalent-1.0.3
errno-0.3.11
errno-0.3.14
fastrand-2.1.0
fdeflate-0.3.4
ffmpeg-sys-next-8.1.0
find-msvc-tools-0.1.15
flate2-1.0.30
foldhash-0.2.0
font-types-0.12.7
foreign-types-0.5.0
foreign-types-macros-0.2.3
foreign-types-macros-0.2.4
foreign-types-shared-0.3.1
freetype-rs-0.36.0
freetype-sys-0.20.1
futures-core-0.3.34
futures-task-0.3.34
futures-util-0.3.34
gethostname-0.4.3
gethostname-1.1.0
getrandom-0.2.15
getrandom-0.3.4
getrandom-0.4.3
glob-0.3.4
half-2.7.1
harfrust-0.12.0
hashbrown-0.14.5
hashbrown-0.16.1
hashbrown-0.17.1
hermit-abi-0.4.0
hermit-abi-0.5.3
hexf-parse-0.2.1
image-0.25.2
indexmap-2.14.2
indexmap-2.2.6
itertools-0.13.0
itoa-1.0.18
jni-0.21.1
jni-0.22.4
jni-macros-0.22.4
jni-sys-0.3.0
jni-sys-0.3.1
jni-sys-0.4.1
jni-sys-macros-0.4.1
jobserver-0.1.32
jobserver-0.1.35
js-sys-0.3.107
js-sys-0.3.76
lazy_static-1.5.0
libc-0.2.172
libc-0.2.191
libloading-0.8.5
libloading-0.8.9
libm-0.2.16
libredox-0.0.2
libredox-0.1.25
linux-raw-sys-0.12.1
linux-raw-sys-0.4.14
linux-raw-sys-0.4.15
linux-raw-sys-0.9.4
log-0.4.22
log-0.4.35
mach2-0.4.3
mach2-0.6.0
matchers-0.1.0
memchr-2.7.4
memchr-2.8.3
memmap2-0.9.12
memmap2-0.9.4
minimal-lexical-0.2.1
miniz_oxide-0.7.4
miniz_oxide-0.8.9
mint-0.5.9
naga-29.0.4
ndk-0.9.0
ndk-context-0.1.1
ndk-sys-0.6.0+11769913
nom-7.1.3
nu-ansi-term-0.46.0
num_cpus-1.17.0
num-derive-0.4.2
num_enum-0.7.2
num_enum-0.7.6
num_enum_derive-0.7.2
num_enum_derive-0.7.6
num-traits-0.2.19
objc2-0.5.2
objc2-0.5.3
objc2-0.6.5
objc2-app-kit-0.2.2
objc2-audio-toolbox-0.3.2
objc2-avf-audio-0.3.2
objc2-cloud-kit-0.2.2
objc2-contacts-0.2.2
objc2-core-audio-0.3.2
objc2-core-audio-types-0.3.2
objc2-core-data-0.2.2
objc2-core-foundation-0.3.2
objc2-core-image-0.2.2
objc2-core-location-0.2.2
objc2-encode-4.1.0
objc2-foundation-0.2.2
objc2-foundation-0.3.2
objc2-link-presentation-0.2.2
objc2-metal-0.2.2
objc2-quartz-core-0.2.2
objc2-symbols-0.2.2
objc2-ui-kit-0.2.2
objc2-uniform-type-identifiers-0.2.2
objc2-user-notifications-0.2.2
objc-sys-0.3.5
once_cell-1.19.0
once_cell-1.21.4
orbclient-0.3.47
orbclient-0.3.55
overload-0.1.1
owned_ttf_parser-0.24.0
owned_ttf_parser-0.25.1
percent-encoding-2.3.1
percent-encoding-2.3.2
pin-project-1.1.13
pin-project-1.1.5
pin-project-internal-1.1.13
pin-project-internal-1.1.5
pin-project-lite-0.2.14
pin-project-lite-0.2.17
pkg-config-0.3.30
pkg-config-0.3.34
plain-0.2.3
png-0.17.13
polling-3.11.0
polling-3.7.2
proc-macro2-1.0.101
proc-macro2-1.0.107
proc-macro-crate-3.1.0
proc-macro-crate-3.5.0
quick-xml-0.37.5
quick-xml-0.41.0
quote-1.0.36
quote-1.0.47
raw-window-handle-0.4.3
raw-window-handle-0.5.2
raw-window-handle-0.6.2
read-fonts-0.41.0
read-fonts-0.46.0
redox_syscall-0.4.1
redox_syscall-0.5.8
redox_syscall-0.9.5
r-efi-5.3.0
r-efi-6.0.0
regex-1.10.5
regex-1.13.1
regex-automata-0.1.10
regex-automata-0.4.18
regex-automata-0.4.7
regex-syntax-0.6.29
regex-syntax-0.8.11
regex-syntax-0.8.4
rustc-hash-1.1.0
rustc-hash-2.1.3
rustc_version-0.4.1
rustix-0.38.44
rustix-1.0.8
rustix-1.1.6
rustversion-1.0.23
same-file-1.0.6
scoped-tls-1.0.1
sctk-adwaita-0.10.1
semver-1.0.28
serde-1.0.228
serde-1.0.229
serde_core-1.0.228
serde_core-1.0.229
serde_derive-1.0.228
serde_derive-1.0.229
serde_json-1.0.154
sharded-slab-0.1.7
shlex-1.3.0
shlex-2.0.1
simd-adler32-0.3.7
simd_cesu8-1.2.0
simdutf8-0.1.5
skrifa-0.49.0
slab-0.4.12
slab-0.4.9
smallvec-1.13.2
smallvec-1.16.4
smithay-client-toolkit-0.19.2
smol_str-0.2.2
softbuffer-0.4.6
spirv-0.4.0+sdk-1.4.341.0
stable_deref_trait-1.2.1
strict-num-0.1.1
syn-2.0.106
syn-2.0.119
syn-3.0.9
synstructure-0.14.0
thiserror-1.0.63
thiserror-1.0.69
thiserror-2.0.21
thiserror-impl-1.0.63
thiserror-impl-1.0.69
thiserror-impl-2.0.21
thread_local-1.1.8
tiny-skia-0.11.4
tiny-skia-path-0.11.4
tiny-xlib-0.2.3
tokio-1.54.1
toml_datetime-0.6.6
toml_datetime-1.1.2+spec-1.1.0
toml_edit-0.21.1
toml_edit-0.25.18+spec-1.1.0
toml_parser-1.1.5+spec-1.1.0
tracing-0.1.40
tracing-0.1.44
tracing-core-0.1.32
tracing-core-0.1.36
tracing-log-0.2.0
tracing-subscriber-0.3.18
tracing-web-0.1.3
ttf-parser-0.24.0
ttf-parser-0.25.1
unicode-ident-1.0.12
unicode-ident-1.0.27
unicode-segmentation-1.11.0
unicode-segmentation-1.13.3
unicode-width-0.2.3
valuable-0.1.0
vcpkg-0.2.15
version_check-0.9.4
version_check-0.9.5
walkdir-2.5.0
wasi-0.11.0+wasi-snapshot-preview1
wasip2-1.0.4+wasi-0.2.12
wasm-bindgen-0.2.130
wasm-bindgen-0.2.99
wasm-bindgen-backend-0.2.99
wasm-bindgen-futures-0.4.49
wasm-bindgen-futures-0.4.80
wasm-bindgen-macro-0.2.130
wasm-bindgen-macro-0.2.99
wasm-bindgen-macro-support-0.2.130
wasm-bindgen-macro-support-0.2.99
wasm-bindgen-shared-0.2.130
wasm-bindgen-shared-0.2.99
wayland-backend-0.3.11
wayland-backend-0.3.17
wayland-client-0.31.11
wayland-client-0.31.15
wayland-csd-frame-0.3.0
wayland-cursor-0.31.14
wayland-cursor-0.31.5
wayland-protocols-0.32.13
wayland-protocols-0.32.9
wayland-protocols-plasma-0.3.12
wayland-protocols-plasma-0.3.8
wayland-protocols-wlr-0.3.12
wayland-protocols-wlr-0.3.3
wayland-scanner-0.31.11
wayland-scanner-0.31.7
wayland-server-0.31.14
wayland-sys-0.31.11
wayland-sys-0.31.7
web-sys-0.3.107
web-sys-0.3.76
web-time-1.1.0
winapi-0.3.9
winapi-i686-pc-windows-gnu-0.4.0
winapi-util-0.1.11
winapi-util-0.1.8
winapi-x86_64-pc-windows-gnu-0.4.0
windows-0.62.2
windows_aarch64_gnullvm-0.42.2
windows_aarch64_gnullvm-0.48.5
windows_aarch64_gnullvm-0.52.6
windows_aarch64_msvc-0.42.2
windows_aarch64_msvc-0.48.5
windows_aarch64_msvc-0.52.6
windows-collections-0.3.2
windows-core-0.62.2
windows-future-0.3.2
windows_i686_gnu-0.42.2
windows_i686_gnu-0.48.5
windows_i686_gnu-0.52.6
windows_i686_gnullvm-0.52.6
windows_i686_msvc-0.42.2
windows_i686_msvc-0.48.5
windows_i686_msvc-0.52.6
windows-implement-0.60.2
windows-interface-0.59.3
windows-link-0.2.1
windows-numerics-0.3.1
windows-result-0.4.1
windows-strings-0.5.1
windows-sys-0.45.0
windows-sys-0.52.0
windows-sys-0.59.0
windows-sys-0.61.2
windows-targets-0.42.2
windows-targets-0.48.5
windows-targets-0.52.6
windows-threading-0.2.1
windows_x86_64_gnu-0.42.2
windows_x86_64_gnu-0.48.5
windows_x86_64_gnu-0.52.6
windows_x86_64_gnullvm-0.42.2
windows_x86_64_gnullvm-0.48.5
windows_x86_64_gnullvm-0.52.6
windows_x86_64_msvc-0.42.2
windows_x86_64_msvc-0.48.5
windows_x86_64_msvc-0.52.6
winit-0.30.13
winnow-0.5.40
winnow-1.0.5
wio-0.2.2
wit-bindgen-0.57.1
x11-dl-2.21.0
x11rb-0.13.1
x11rb-0.13.2
x11rb-protocol-0.13.1
x11rb-protocol-0.13.2
xcursor-0.3.11
xcursor-0.3.6
xkbcommon-dl-0.4.2
xkeysym-0.2.1
yeslogic-fontconfig-sys-5.0.0
yoke-0.8.4
yoke-derive-0.8.4
zerocopy-0.7.35
zerocopy-0.8.63
zerocopy-derive-0.7.35
zerocopy-derive-0.8.63
zerofrom-0.1.8
zerofrom-derive-0.1.8
zmij-1.0.23
"

CHKL_TIMESTAMPS=(
	"media-libs/alsa-lib-9999"
	"media-libs/vulkan-loader-9999"
	"x11-libs/libxcb-9999"
	"x11-libs/libXcursor-9999"
	"x11-libs/libxkbcommon-9999"
)

inherit cargo cflags-hardened chkl edo lcnr rust rustflags-hardened xdg

if [[ "${PV}" =~ "9999" ]] ; then
	EGIT_BRANCH="main"
	EGIT_CHECKOUT_DIR="${WORKDIR}/${P}"
	EGIT_REPO_URI="https://github.com/pedronalis/rpv.git"
	FALLBACK_COMMIT="475a0850efe36d647867ab8359cc658946797030"
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	inherit git-r3
	S="${WORKDIR}/${P}"
else
	KEYWORDS="~amd64"
	S="${WORKDIR}/${MY_PN}-${PV}"
	SRC_URI+="
https://github.com/pedronalis/rpv/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
https://github.com/pedronalis/rpv/releases/download/v${PV}/rpv-windows-x86_64.zip
	"
fi
SRC_URI+="
$(cargo_crate_uris ${CRATES})
"

DESCRIPTION="A video player for movies, series and anime with GPU upscaler and frame interpolation"
HOMEPAGE="
	https://pedronalis.github.io/rpv/
	https://github.com/pedronalis/rpv
"
CARGO_CRATE_LICENSES="
	(
		GPL-2+
		GPL-2-with-font-exception
	)
	0BSD
	Apache-2.0
	Apache-2.0-with-LLVM-exceptions
	BSD
	BSD-2
	CC-BY-NC-SA-4.0
	CC0-1.0
	custom
	FTL
	GPL-2
	GPL-3+
	LGPL-2.1
	LGPL-2.1+
	MIT
	MPL-2.0
	Unicode-3.0
	Unicode-DFS-2016
	Unlicense
	ZLIB
"
# BSD, CC-BY-NC-SA-4.0, GPL-3+, MIT - ./rpv-1.0.0/THIRD_PARTY_NOTICES.md
# BSD-2 - ./cargo_home/gentoo/arrayref-0.3.9/LICENSE
# CC0-1.0 - ./cargo_home/gentoo/wayland-protocols-plasma-0.3.8/plasma-wayland-protocols/LICENSES/CC0-1.0.txt
# custom - ./cargo_home/gentoo/harfrust-0.12.0/src/hb/unicode_emoji_table.rs, https://www.unicode.org/terms_of_use.html
# custom - ./cargo_home/gentoo/wayland-protocols-plasma-0.3.8/plasma-wayland-protocols/LICENSES/MIT-CMU.txt
# FTL - ./cargo_home/gentoo/freetype-sys-0.20.1/freetype2/docs/FTL.TXT
# GPL-2 - ./cargo_home/gentoo/freetype-sys-0.20.1/freetype2/docs/GPLv2.TXT
# GPL-2+ GPL-2-with-font-exception - ./cargo_home/gentoo/orbclient-0.3.55/res/unifont-license.txt
# LGPL-2.1 - ./cargo_home/gentoo/wayland-protocols-plasma-0.3.8/plasma-wayland-protocols/COPYING.LIB
# LGPL-2.1+ - ./cargo_home/gentoo/wayland-protocols-plasma-0.3.8/plasma-wayland-protocols/LICENSES/LGPL-2.1-or-later.txt
# MPL-2.0 - ./cargo_home/gentoo/audio_thread_priority-0.35.1/LICENSE
# Unicode-3.0 - ./cargo_home/gentoo/unicode-ident-1.0.27/LICENSE-UNICODE
# Unicode-DFS-2016 - ./cargo_home/gentoo/unicode-ident-1.0.12/LICENSE-UNICODE
# Unlicense - ./cargo_home/gentoo/aho-corasick-1.1.3/UNLICENSE
THIRD_PARTY_COMPONENTS_LICENSES="
	BSD
	CC-BY-NC-SA-4.0
	MIT
	OFL-1.1
"
LICENSE="
	${CARGO_CRATE_LICENSES}
	${THIRD_PARTY_COMPONENTS_LICENSES}
	GPL-3+
"
RESTRICT="mirror" # Speed up downloads
SLOT="0"
IUSE+="
${NON_FREE_CODECS[@]/#/-}
${PATENT_STATUS[@]}
doc wayland X
ebuild_revision_2
"
REQUIRED_USE="
	!patent_status_nonfree? (
		${NON_FREE_CODECS[@]/#/!}
	)
"
RDEPEND+="
	>=sys-libs/glibc-${GLIBC_PV}:=
	>=media-libs/alsa-lib-${ALSA_LIB_PV}:=
	>=media-libs/vulkan-loader-${VULKAN_PV}:=
	>=virtual/zlib-${ZLIB_PV}:=
	>=x11-libs/libxcb-${LIBXCB_PV}:=[xkb]
	>=x11-libs/libXcursor-${LIBXCURSOR_PV}:=
	>=x11-libs/libxkbcommon-${LIBXKBCOMMON_PV}:=[wayland?,X?]
	virtual/patent-status:*[patent_status_nonfree=]
	virtual/vulkan
"
DEPEND+="
	${RDEPEND}
"
BDEPEND+="
	virtual/pkg-config:*
	|| (
		dev-lang/rust:${RUST_PV}
		dev-lang/rust-bin:${RUST_PV}
	)
"
DOCS=(
	"README.md"
	"README.ja.md"
	"README.pt-BR.md"
	"README.zh-CN.md"
)
PATCHES=(
	"${FILESDIR}/${PN}-1.0.0-optionalize-codecs.patch"
	"${FILESDIR}/${PN}-1.0.0-optionalize-codecs-probes.patch"
	"${FILESDIR}/${PN}-1.0.0-optionalize-codecs-vkvideo.patch"
	"${FILESDIR}/${PN}-1.0.0-optionalize-codecs-ts.patch"
	"${FILESDIR}/${PN}-1.0.0-optionalize-codecs-playback.patch"
	"${FILESDIR}/${PN}-1.0.0-optionalize-codecs-grain_scan.patch"
)

pkg_setup() {
	rust_pkg_setup
}

src_unpack() {
	if [[ "${PV}" =~ "9999" ]] ; then
		if in_iuse fallback-commit && use fallback-commit ; then
			EGIT_COMMIT="${FALLBACK_COMMIT}"
		fi
		git-r3_src_unpack
	else
		unpack ${A}
	fi
#	die
	local actual_checksum=$(sha512sum "${S}/Cargo.lock" | cut -f 1 -d " ")
	local expected_checksum="${CARGO_LOCK_CHECKSUM}"
	if [[ "${actual_checksum}" != "${expected_checksum}" ]] ; then
eerror "Update CRATES, GIT_CRATES, CARGO_LOCK_CHECKSUM"
eerror "Actual Cargo.lock checksum:  ${actual_checksum}"
eerror "Expected Cargo.lock checksum:  ${expected_checksum}"
		die
	fi
	cargo_src_unpack
	cp -aT \
		"${FILESDIR}/${PV}"* \
		"${S}" \
		|| die
}

# This function is partially AI generated.
_cargo_replace_git_with_path() {
	local ASH="${WORKDIR}/ash-${ASH_COMMIT}"

	# Point every iced git patch at the unpacked tree (package → subdir).
	# Keys must match [patch.crates-io] or [workspace.dependencies] names.
	local -A _PATHS=(
		[ash]="${ASH}/ash"
	)

	local pkg
	for pkg in "${!_PATHS[@]}"; do
		[[ -f ${_PATHS[${pkg}]}/Cargo.toml ]] || die "missing ${_PATHS[${pkg}]}"
		# Match the git form used in Cargo.toml (with or without trailing #rev).
		sed -i \
			-e "s|^${pkg} = { git = \"https://github.com/ash-rs/ash\".*$|${pkg} = { path = \"${_PATHS[${pkg}]}\" }|" \
			"${S}/Cargo.toml" \
			|| die
	done
}

src_prepare() {
	default
	_cargo_replace_git_with_path
}

src_configure() {
	chkl_check_many_timestamps
	export CARGO_TERM_VERBOSE="true"

	cflags-hardened_append							# For *-sys crates
	rustflags-hardened_append						# For CET/Retpoline, int overflow mitigation

	export RUSTFLAGS

	local myfeatures=()

	local x
	for x in "${NON_FREE_CODECS[@]}" ; do
		if use "${x}" ; then
			myfeatures+=(
				$(usev "${x}")
			)
		fi
	done

	cargo_src_configure --no-default-features
}

src_compile() {
	cd "${S}" || die
	local extra_args=()
	cargo_src_compile -p "rpv" --bin "rpv"
}

src_install() {
	exeinto "/usr/bin"
	doexe "target/release/rpv"

	insinto "/usr/share/applications"
	doins "packaging/linux/rpv.desktop"

	insinto "/usr/share/metainfo"
	doins "packaging/linux/rpv.appdata.xml"

	local sizes=(
		16
		24
		32
		48
		64
		128
		256
		512
	)
	for size in ${sizes[@]} ; do
		insinto "/usr/share/icons/hicolor/${size}x${size}/apps/"
		doins "assets/icon/rpv-${size}.png"
	done

	insinto "/usr/share/icons/hicolor/scalable/apps/"
	doins -r "assets/icon/rpv.svg"

	insinto "/usr/share/rpv"
	doins -r "packaging/models"

	use doc && einstalldocs
	docinto "licenses"
	dodoc "LICENSE"
	dodoc "THIRD_PARTY_NOTICES.md"

	# Copy all the licenses, copyright notices, readmes
        LCNR_SOURCE="${WORKDIR}/cargo_home/gentoo"
        LCNR_TAG="third_party"
	lcnr_install_files
}

# OILEDMACHINE-OVERLAY-META:  INDEPENDENTLY-CREATED-EBUILD
# OILEDMACHINE-OVERLAY-TEST:  PASSED (1.0.0, 20261228), film filter missing
# UI load - passed
# Upscaling - passed (subtile difference in A/B comparison because it designed for real time.  The upscale filter is not as strong as the other apps.)
