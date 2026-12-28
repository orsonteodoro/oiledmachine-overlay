# Copyright 2024-2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# U26

# This file used AI suggestions.
# Use upstream's Cargo.toml, Cargo.lock.  Do not delete Cargo.toml and update it.

MY_PN="${PN}"
MY_P="${MY_PN}-${PV}"

inherit secure-version

CARGO_LOCK_CHECKSUM="5497322e2d8679a7193f81899d9ff61db8c0dae50496992c6fa475f33c82e7c7439d2c189f85070671bdb644815a36400eca26a72f78f0fe9981d3b5654a08f9"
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
	"h264"
	"heic"
	"hevc"
	"mpeg2"
	"mpeg4"
	"prores"
)

declare -A GIT_CRATES=(
)

DISABLED_CRATES="
assistant-bench-0.9.2
cutlass-0.9.2
cutlass-aac-0.8.0
cutlass-aac-0.9.2
cutlass-ac3-0.8.0
cutlass-ac3-0.9.2
cutlass-adts-0.8.0
cutlass-adts-0.9.2
cutlass-agent-0.9.2
cutlass-agent-cloud-0.9.2
cutlass-ai-0.9.2
cutlass-aiff-0.8.0
cutlass-aiff-0.9.2
cutlass-alac-0.8.0
cutlass-alac-0.9.2
cutlass-audio-0.9.2
cutlass-audio-stream-0.9.2
cutlass-av1-0.8.0
cutlass-av1-0.9.2
cutlass-avi-0.8.0
cutlass-avi-0.9.2
cutlass-backgrounds-0.9.2
cutlass-caf-0.8.0
cutlass-caf-0.9.2
cutlass-captions-0.9.2
cutlass-codec-0.8.0
cutlass-codec-0.9.2
cutlass-color-0.9.2
cutlass-compositor-0.9.2
cutlass-container-0.8.0
cutlass-container-0.9.2
cutlass-content-0.9.2
cutlass-decode-0.8.0
cutlass-decode-0.9.2
cutlass-download-0.8.0
cutlass-download-0.9.2
cutlass-editor-0.9.2
cutlass-effects-0.8.0
cutlass-effects-0.9.2
cutlass-encode-0.8.0
cutlass-encode-0.9.2
cutlass-engine-0.9.2
cutlass-eval-0.9.2
cutlass-export-0.9.2
cutlass-ffi-0.9.2
cutlass-ffi-bindings-0.9.2
cutlass-flac-0.8.0
cutlass-flac-0.9.2
cutlass-flac-container-0.8.0
cutlass-flac-container-0.9.2
cutlass-font-0.9.2
cutlass-fonts-0.9.2
cutlass-fuzz-0.0.0
cutlass-generated-0.9.2
cutlass-gif-0.8.0
cutlass-gif-0.9.2
cutlass-gpu-0.8.0
cutlass-gpu-0.9.2
cutlass-h264-0.8.0
cutlass-h264-0.9.2
cutlass-h264-kernels-0.8.0
cutlass-h264-kernels-0.9.2
cutlass-h264-pgo-0.9.2
cutlass-heic-0.9.2
cutlass-hevc-0.8.0
cutlass-hevc-0.9.2
cutlass-icons-0.9.2
cutlass-isobmff-0.8.0
cutlass-isobmff-0.9.2
cutlass-jpeg-0.8.0
cutlass-jpeg-0.9.2
cutlass-licenses-0.9.2
cutlass-logger-0.9.2
cutlass-lottie-0.9.2
cutlass-matroska-0.8.0
cutlass-matroska-0.9.2
cutlass-mjpeg-0.8.0
cutlass-mjpeg-0.9.2
cutlass-ml-0.8.0
cutlass-ml-0.9.2
cutlass-ml-gpu-0.8.0
cutlass-ml-gpu-0.9.2
cutlass-model-0.8.0
cutlass-model-0.9.2
cutlass-motion-0.9.2
cutlass-mp3-0.8.0
cutlass-mp3-0.9.2
cutlass-mp3-container-0.8.0
cutlass-mp3-container-0.9.2
cutlass-mpeg2-0.8.0
cutlass-mpeg2-0.9.2
cutlass-mpeg4-0.8.0
cutlass-mpeg4-0.9.2
cutlass-mpegts-0.8.0
cutlass-mpegts-0.9.2
cutlass-ogg-0.8.0
cutlass-ogg-0.9.2
cutlass-opus-0.8.0
cutlass-opus-0.9.2
cutlass-pcm-0.8.0
cutlass-pcm-0.9.2
cutlass-picks-0.9.2
cutlass-picture-0.8.0
cutlass-picture-0.9.2
cutlass-platform-android-0.9.2
cutlass-platform-apple-0.9.2
cutlass-platform-linux-0.9.2
cutlass-platform-windows-0.9.2
cutlass-playback-0.9.2
cutlass-png-0.8.0
cutlass-png-0.9.2
cutlass-pool-0.8.0
cutlass-pool-0.9.2
cutlass-probe-0.9.2
cutlass-prores-0.8.0
cutlass-prores-0.9.2
cutlass-render-0.9.2
cutlass-renderer-software-0.9.2
cutlass-riff-0.8.0
cutlass-riff-0.9.2
cutlass-session-0.8.0
cutlass-session-0.9.2
cutlass-settings-0.9.2
cutlass-simd-0.8.0
cutlass-simd-0.9.2
cutlass-speech-0.9.2
cutlass-stickers-0.9.2
cutlass-still-0.8.0
cutlass-still-0.9.2
cutlass-storage-0.8.0
cutlass-storage-0.9.2
cutlass-store-0.9.2
cutlass-text-0.9.2
cutlass-theme-0.9.2
cutlass-transcription-0.8.0
cutlass-transcription-0.9.2
cutlass-update-0.9.2
cutlass-vision-0.9.2
cutlass-voice-0.9.2
cutlass-vorbis-0.8.0
cutlass-vorbis-0.9.2
cutlass-vp8-0.8.0
cutlass-vp8-0.9.2
cutlass-vp9-0.8.0
cutlass-vp9-0.9.2
cutlass-webp-0.8.0
cutlass-webp-0.9.2
editor-bench-0.9.2
icongen-0.9.2
licenses-0.9.2
media-bench-0.9.2
ml-bench-0.1.0
uniffi-bindgen-0.1.0
"

# From "./convert-cargo-lock.sh 0.9.2 0.9.2"
CRATES="
accesskit-0.25.2
accesskit_consumer-0.39.1
adler2-2.0.1
ahash-0.8.12
allocator-api2-0.2.21
android-activity-0.6.1
android-properties-0.2.2
android_system_properties-0.1.6
anstyle-1.0.14
anyhow-1.0.104
arbitrary-1.5.0
arboard-3.7.0
arrayvec-0.7.8
ash-0.38.0+1.3.281
askama-0.16.1
askama_derive-0.16.1
askama_macros-0.16.1
askama_parser-0.16.1
as-raw-xcb-connection-1.0.1
atk-sys-0.18.2
atomic-waker-1.1.2
autocfg-1.5.1
base64-0.23.1
basic-toml-0.1.10
bitflags-1.3.2
bitflags-2.13.2
bit-set-0.10.0
bit-vec-0.9.1
block2-0.5.1
block2-0.6.2
block-buffer-0.10.4
bumpalo-3.20.3
bytemuck-1.25.2
bytemuck_derive-1.12.1
byteorder-lite-0.1.0
bytes-1.12.1
cairo-sys-rs-0.18.2
calloop-0.13.0
camino-1.2.6
cargo_metadata-0.23.1
cargo-platform-0.3.3
castaway-0.2.4
cc-1.10.0
cc-1.13.0
cfg_aliases-0.2.2
cfg-expr-0.15.8
cfg-if-1.0.5
cgl-0.3.2
clap-4.6.7
clap_builder-4.6.7
clap_derive-4.6.7
clap_lex-1.1.1
clipboard-win-5.4.3
codespan-reporting-0.13.1
color-0.3.3
combine-4.6.9
compact_str-0.9.1
concurrent-queue-2.5.0
const-random-0.1.18
const-random-macro-0.1.16
core-foundation-0.9.4
core-foundation-sys-0.8.7
core-graphics-0.23.2
core-graphics-types-0.1.3
cpufeatures-0.2.17
crc32fast-1.5.3
crossbeam-channel-0.5.17
crossbeam-deque-0.8.8
crossbeam-epoch-0.9.21
crossbeam-utils-0.8.23
crunchy-0.2.4
crypto-common-0.1.7
ctrlc-3.5.2
cursor-icon-1.2.0
digest-0.10.7
dispatch-0.2.0
dispatch2-0.3.1
displaydoc-0.2.7
dlib-0.5.3
document-features-0.2.12
dpi-0.1.2
ecolor-0.37.0
eframe-0.37.0
egui-0.37.0
egui_glow-0.37.0
egui_kittest-0.37.0
egui-wgpu-0.37.0
egui-winit-0.37.0
either-1.19.0
emath-0.37.0
epaint-0.37.0
epaint_default_fonts-0.37.0
equivalent-1.0.3
errno-0.3.14
error-code-3.4.0
euclid-0.22.14
extended-0.1.0
fastrand-2.5.0
fax-0.2.7
fdeflate-0.3.7
fearless_simd-0.4.1
find-msvc-tools-0.1.15
find-msvc-tools-0.1.17
flate2-1.1.10
foldhash-0.2.0
font-types-0.12.7
foreign-types-0.5.0
foreign-types-macros-0.2.4
foreign-types-shared-0.3.1
form_urlencoded-1.2.3
fs-err-3.3.2
futures-core-0.3.34
futures-task-0.3.34
futures-util-0.3.34
gdk-pixbuf-sys-0.18.0
gdk-sys-0.18.2
generic-array-0.14.7
gethostname-1.1.0
getrandom-0.2.17
getrandom-0.4.3
getrandom-0.4.4
gio-sys-0.18.1
gl_generator-0.14.0
glib-sys-0.18.1
glifo-0.3.0
glob-0.3.4
glow-0.17.0
glutin-0.32.3
glutin_egl_sys-0.7.1
glutin_glx_sys-0.6.1
glutin_wgl_sys-0.6.1
glutin-winit-0.5.0
gobject-sys-0.18.0
goblin-0.8.2
gpu-allocator-0.28.0
gtk-sys-0.18.2
guillotiere-0.7.0
half-2.7.1
harfrust-0.12.0
hashbrown-0.16.1
hashbrown-0.17.1
heck-0.5.0
hermit-abi-0.5.3
http-1.5.0
httparse-1.10.1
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
indexmap-2.14.2
itertools-0.15.0
itoa-1.0.18
jni-0.22.4
jni-macros-0.22.4
jni-sys-0.3.1
jni-sys-0.4.1
jni-sys-macros-0.4.1
jobserver-0.1.35
js-sys-0.3.106
js-sys-0.3.107
keyboard-types-0.8.3
khronos_api-3.1.0
khronos-egl-6.0.0
kittest-0.5.0
kurbo-0.13.1
lazy_static-1.5.1
libc-0.2.191
libfuzzer-sys-0.4.13
libloading-0.8.9
libm-0.2.16
libredox-0.1.25
linebender_resource_handle-0.1.1
linux-raw-sys-0.12.1
linux-raw-sys-0.4.15
litemap-0.8.3
litrs-1.0.1
lock_api-0.4.14
log-0.4.34
log-0.4.35
memchr-2.8.3
minimal-lexical-0.2.1
miniz_oxide-0.8.9
miniz_oxide-0.9.1
moxcms-0.8.1
muda-0.21.2
naga-30.0.1
naga-types-30.0.1
ndk-0.9.0
ndk-context-0.1.1
ndk-sys-0.6.0+11769913
nix-0.31.3
nohash-hasher-0.2.0
nom-7.1.3
num-complex-0.4.6
num_enum-0.7.6
num_enum_derive-0.7.6
num-integer-0.1.47
num-traits-0.2.19
objc2-0.5.3
objc2-0.6.5
objc2-app-kit-0.2.2
objc2-app-kit-0.3.2
objc2-cloud-kit-0.2.2
objc2-contacts-0.2.2
objc2-core-data-0.2.2
objc2-core-foundation-0.3.2
objc2-core-graphics-0.3.2
objc2-core-image-0.2.2
objc2-core-location-0.2.2
objc2-core-ml-0.3.2
objc2-encode-4.1.0
objc2-foundation-0.2.2
objc2-foundation-0.3.2
objc2-io-surface-0.3.2
objc2-link-presentation-0.2.2
objc2-metal-0.2.2
objc2-metal-0.3.2
objc2-quartz-core-0.2.2
objc2-quartz-core-0.3.2
objc2-symbols-0.2.2
objc2-ui-kit-0.2.2
objc2-ui-kit-0.3.2
objc2-uniform-type-identifiers-0.2.2
objc2-user-notifications-0.2.2
objc-sys-0.3.5
once_cell-1.21.4
orbclient-0.3.55
ordered-float-5.5.1
pango-sys-0.18.0
parking_lot-0.12.5
parking_lot_core-0.9.12
peniko-0.6.1
percent-encoding-2.3.2
pin-project-1.1.13
pin-project-internal-1.1.13
pin-project-lite-0.2.17
pkg-config-0.3.34
plain-0.2.3
png-0.18.1
polling-3.11.0
pollster-1.0.1
pollster-1.0.3
polycool-0.4.0
portable-atomic-1.15.0
portable-atomic-util-0.2.8
potential_utf-0.1.6
presser-0.3.1
primal-check-0.3.4
proc-macro2-1.0.107
proc-macro-crate-3.5.0
profiling-1.0.18
pulldown-cmark-0.13.6
pxfm-0.1.30
quick-error-2.0.1
quote-1.0.47
range-alloc-0.1.5
raw-window-handle-0.6.2
raw-window-metal-1.1.0
rayon-1.12.0
rayon-core-1.13.0
read-fonts-0.41.0
redox_syscall-0.4.1
redox_syscall-0.5.18
redox_syscall-0.9.5
r-efi-6.0.0
r-efi-7.2.0
regex-lite-0.1.9
renderdoc-sys-1.1.0
rfd-0.15.4
rhai-1.27.0
rhai_codegen-3.3.0
ring-0.17.14
rustc-hash-1.1.0
rustc-hash-2.1.3
rustc_version-0.4.1
rustfft-6.4.1
rustix-0.38.44
rustix-1.1.6
rustls-0.23.46
rustls-pki-types-1.15.1
rustls-webpki-0.103.16
rustversion-1.0.23
ryu-1.0.23
safetensors-0.8.0
same-file-1.0.6
scopeguard-1.2.0
scroll-0.12.0
scroll_derive-0.12.1
self_cell-1.3.0
semver-1.0.28
send_wrapper-0.6.0
serde-1.0.229
serde_core-1.0.229
serde_derive-1.0.229
serde_json-1.0.154
serde_json-1.0.157
serde_spanned-0.6.9
serde_spanned-1.1.2
sha2-0.10.9
shlex-2.0.1
simd-adler32-0.3.10
simd_cesu8-1.2.0
simdutf8-0.1.5
siphasher-1.0.4
skrifa-0.44.0
slab-0.4.12
slotmap-1.1.1
smallvec-1.16.4
smartstring-1.0.1
smawk-0.3.3
smol_str-0.2.2
spirv-0.4.0+sdk-1.4.341.0
stable_deref_trait-1.2.1
static_assertions-1.1.0
strength_reduce-0.2.4
strsim-0.11.1
subtle-2.6.1
symphonia-0.6.1
symphonia-bundle-flac-0.6.1
symphonia-bundle-mp3-0.6.1
symphonia-codec-aac-0.6.1
symphonia-codec-alac-0.6.1
symphonia-codec-pcm-0.6.1
symphonia-codec-vorbis-0.6.1
symphonia-common-0.6.1
symphonia-core-0.6.1
symphonia-format-caf-0.6.1
symphonia-format-isomp4-0.6.1
symphonia-format-mkv-0.6.1
symphonia-format-ogg-0.6.1
symphonia-format-riff-0.6.1
symphonia-metadata-0.6.1
syn-2.0.119
syn-3.0.9
synstructure-0.14.0
system-deps-6.2.2
target-lexicon-0.12.16
tempfile-3.27.0
termcolor-1.4.1
textwrap-0.16.4
thin-vec-0.2.21
thiserror-1.0.69
thiserror-2.0.21
thiserror-impl-1.0.69
thiserror-impl-2.0.21
tiff-0.11.3
tiny-keccak-2.0.2
tinystr-0.8.5
tokio-1.54.1
toml-0.8.23
toml-1.1.8+spec-1.1.0
toml_datetime-0.6.11
toml_datetime-1.1.2+spec-1.1.0
toml_edit-0.22.27
toml_edit-0.25.17+spec-1.1.0
toml_parser-1.1.5+spec-1.1.0
toml_writer-1.1.3+spec-1.1.0
tracing-0.1.44
tracing-core-0.1.36
transpose-0.2.3
type-map-0.5.1
typenum-1.20.1
unicase-2.10.0
unicode-general-category-1.1.0
unicode-ident-1.0.27
unicode-properties-0.1.4
unicode-segmentation-1.13.3
unicode-width-0.2.3
uniffi-0.32.2
uniffi_bindgen-0.32.2
uniffi_core-0.32.2
uniffi_internal_macros-0.32.2
uniffi_macros-0.32.2
uniffi_meta-0.32.2
uniffi_pipeline-0.32.2
uniffi_udl-0.32.2
untrusted-0.9.0
ureq-3.5.0
ureq-proto-0.6.5
url-2.5.9
utf8_iter-1.1.0
utf8-zero-0.8.1
utf_types-1.0.0
uuid-1.29.0
vello_common-0.2.0
vello_cpu-0.2.0
version_check-0.9.5
version-compare-0.2.1
walkdir-2.5.0
wasi-0.11.1+wasi-snapshot-preview1
wasm-bindgen-0.2.129
wasm-bindgen-0.2.130
wasm-bindgen-futures-0.4.79
wasm-bindgen-futures-0.4.80
wasm-bindgen-macro-0.2.129
wasm-bindgen-macro-0.2.130
wasm-bindgen-macro-support-0.2.129
wasm-bindgen-macro-support-0.2.130
wasm-bindgen-shared-0.2.129
wasm-bindgen-shared-0.2.130
wayland-sys-0.31.11
webbrowser-1.2.5
webpki-roots-1.0.10
web-sys-0.3.106
web-sys-0.3.107
web-time-1.1.0
weedle2-5.0.0
weezl-0.1.12
wgpu-30.0.1
wgpu-core-30.0.1
wgpu-core-deps-apple-30.0.1
wgpu-core-deps-emscripten-30.0.1
wgpu-core-deps-wasm-30.0.1
wgpu-core-deps-windows-linux-android-30.0.1
wgpu-hal-30.0.1
wgpu-naga-bridge-30.0.1
wgpu-types-30.0.1
winapi-0.3.9
winapi-i686-pc-windows-gnu-0.4.0
winapi-util-0.1.11
winapi-x86_64-pc-windows-gnu-0.4.0
windows-0.62.2
windows_aarch64_gnullvm-0.52.6
windows_aarch64_msvc-0.52.6
windows-collections-0.3.2
windows-core-0.62.2
windows-future-0.3.2
windows_i686_gnu-0.52.6
windows_i686_gnullvm-0.52.6
windows_i686_msvc-0.52.6
windows-implement-0.60.2
windows-interface-0.59.3
windows-link-0.2.1
windows-numerics-0.3.1
windows-result-0.4.1
windows-strings-0.5.1
windows-sys-0.52.0
windows-sys-0.59.0
windows-sys-0.61.2
windows-targets-0.52.6
windows-threading-0.2.1
windows_x86_64_gnu-0.52.6
windows_x86_64_gnullvm-0.52.6
windows_x86_64_msvc-0.52.6
winit-0.30.13
winnow-0.7.15
winnow-1.0.4
writeable-0.6.4
x11-dl-2.21.0
x11rb-0.13.2
x11rb-protocol-0.13.2
xkbcommon-dl-0.4.2
xkeysym-0.2.1
xml-rs-0.8.29
yoke-0.8.4
yoke-derive-0.8.4
zerocopy-0.8.63
zerocopy-derive-0.8.63
zerofrom-0.1.8
zerofrom-derive-0.1.8
zeroize-1.9.1
zerotrie-0.2.5
zerovec-0.11.9
zerovec-derive-0.11.7
zlib-rs-0.6.8
zmij-1.0.23
zune-core-0.5.3
zune-jpeg-0.5.15
"

CHKL_TIMESTAMPS=(
	"media-libs/alsa-lib-9999"
	"sci-ml/ollama-9999"
	"x11-base/xwayland-9999"
	"x11-libs/gtk+-3.24.9999"
)

inherit cargo cflags-hardened chkl desktop edo lcnr rust rustflags-hardened xdg

if [[ "${PV}" =~ "9999" || "${PV}" =~ "2026" ]] ; then
	EGIT_BRANCH="main"
	EGIT_CHECKOUT_DIR="${WORKDIR}/${P}"
	EGIT_REPO_URI="https://github.com/1mrnewton/cutlass.git"
	FALLBACK_COMMIT="https://github.com/1mrnewton/cutlass.git"
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	inherit git-r3
	S="${WORKDIR}/${P}"
else
	#KEYWORDS="~amd64 ~arm64"		# WIP.  Start does not show UI but command line help and version work.
	S="${WORKDIR}/${MY_PN}-${PV}"
	SRC_URI+="
https://github.com/1mrnewton/cutlass/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
	"
fi
SRC_URI+="
$(cargo_crate_uris ${CRATES})
"

DESCRIPTION="A modern open-source video editor with drag-in effects, transitions and text, built in Rust, with a built-in AI agent and an MCP server"
HOMEPAGE="
	https://cutlass.sh/
	https://github.com/1mrnewton/cutlass
"
CARGO_CRATE_LICENSES="
	(
		all-rights-reserved
		MIT
	)
	(
		Unicode-3.0
		|| (
			Apache-2.0
			MIT
		)
	)
	0BSD
	Apache-2.0
	Apache-2.0-with-LLVM-exceptions
	BSD
	BSD-2
	CC-BY-3.0
	CC0-1.0
	CDLA-Permissive-2.0
	GPL-2
	icu
	ISC
	MIT
	MPL-2.0
	Unicode-3.0
	Unlicense
	ZLIB
	|| (
		0BSD
		Apache-2.0
		MIT
	)
	|| (
		Apache-2.0
		Apache-2.0-with-LLVM-exceptions
		MIT
	)
	|| (
		Apache-2.0
		Boost-1.0
	)
	|| (
		Apache-2.0
		BSD
	)
	|| (
		Apache-2.0
		BSD-2
		MIT
	)
	|| (
		Apache-2.0
		ISC
		MIT
	)
	|| (
		Apache-2.0
		GPL-2
	)
	|| (
		Apache-2.0
		LGPL-2.1+
		MIT
	)
	|| (
		Apache-2.0
		MIT
	)
	|| (
		Apache-2.0
		MIT
		ZLIB
	)
	|| (
		MIT
		Unlicense
	)
"
# all-rights-reserved MIT - cargo_home/gentoo/pulldown-cmark-0.13.6/LICENSE
# Apache-2.0, BSD, CC-BY-3.0, MIT - cargo_home/gentoo/crossbeam-channel-0.5.17/LICENSE-THIRD-PARTY
# BSD-2 - cargo_home/gentoo/zerocopy-0.8.63/LICENSE-BSD
# CDLA-Permissive-2.0 - cargo_home/gentoo/webpki-roots-1.0.10/LICENSE
# Apache-2.0 BSD CC-BY-3.0 MIT - ./cargo_home/gentoo/crossbeam-channel-0.5.17/LICENSE-THIRD-PARTY
# CC0-1.0 - cargo_home/gentoo/tiny-keccak-2.0.2/LICENSE
# icu, Unicode-3.0 - cargo_home/gentoo/zerofrom-derive-0.1.8/LICENSE
# GPL-2 - cargo_home/gentoo/self_cell-1.3.0/LICENSE-GPLv2
# MPL-2.0 - cargo_home/gentoo/symphonia-codec-alac-0.6.1/LICENSE
# Apache-2.0, OFL-1.1 - ./cutlass-0.9.2/crates/fonts/assets/NOTICE
# ( Unicode-3.0 || ( Apache-2.0 MIT ) ),
#   Apache-2.0,
#   Boost-1.0 (BSL),
#   BSD-2
#   ISC,
#   MIT,
#   Unicode-3.0,
#   ZLIB,
#   || ( 0BSD Apache-2.0 MIT )
#   || ( Apache-2.0 BSD ),
#   || ( Apache-2.0 BSD-2 MIT ),
#   || ( Apache-2.0 Boost-1.0 ),
#   || ( Apache-2.0 ISC MIT ),
#   || ( Apache-2.0 GPL-2 ),
#   || ( Apache-2.0 LGPL-2.1+ MIT ),
#   || ( Apache-2.0 MIT ),
#   || ( Apache-2.0 MIT ZLIB ),
#   || ( Apache-2.0 Apache-2.0-with-LLVM-exceptions MIT )
#   || ( MIT Unlicense ) -
#   ./cutlass-0.9.2/crates/licenses/third_party.json
# The distro's MIT license template does not have all rights reserved.
LICENSE="
	${CARGO_CRATE_LICENSES}
	Apache-2.0
	MIT
	OFL-1.1
"
RESTRICT="mirror" # Speed up downloads
SLOT="0"
IUSE+="
${NON_FREE_CODECS[@]/#/-}
${PATENT_STATUS[@]}
doc ollama wayland +X
ebuild_revision_3
"
REQUIRED_USE="
	X
	!patent_status_nonfree? (
		${NON_FREE_CODECS[@]/#/!}
	)
"
RDEPEND+="
	>=media-libs/alsa-lib-${ALSA_LIB_PV}:=
	>=x11-libs/gtk+-${GTK3_PV}:3=[wayland?,X?]
	virtual/patent-status:*[patent_status_nonfree=]
	ollama? (
		>=sci-ml/ollama-${OLLAMA_PV}:=
	)
	wayland? (
		>=x11-base/xwayland-${XWAYLAND_PV}:=
	)
"
DEPEND+="
	${RDEPEND}
"

# build-essential is equivalent to gcc[cxx], glibc, make, dpkg
BDEPEND+="
	|| (
		dev-lang/rust:${RUST_PV}
		dev-lang/rust-bin:${RUST_PV}
	)
"
DOCS=(
	"README.md"
)
PATCHES=(
	"${FILESDIR}/${PN}-0.9.2-increase-recursion-limit.patch"
	"${FILESDIR}/${PN}-0.9.2-optionalize-non-free-codecs.patch"
	"${FILESDIR}/${PN}-0.9.2-optionalize-codec-registration.patch"
	"${FILESDIR}/${PN}-0.9.2-optionalize-mpeg2.patch"
)

pkg_setup() {
ewarn "This port defaults to non GPU acceleration for codecs."
ewarn "Code quality (Linux port):  beta-equivalent maturity"
	rust_pkg_setup
}

src_unpack() {
	if [[ "${PV}" =~ "9999" || "${PV}" =~ "2026" ]] ; then
		if in_iuse fallback-commit && use fallback-commit ; then
			EGIT_COMMIT="${FALLBACK_COMMIT}"
		fi
		git-r3_src_unpack
	else
		unpack ${A}
	fi
	#die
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

src_configure() {
	chkl_check_many_timestamps
	export CARGO_TERM_VERBOSE="true"
	cflags-hardened_append							# For *-sys crates
	rustflags-hardened_append						# For CET/Retpoline, int overflow mitigation
	RUSTFLAGS+=" -Z allow-partial-mitigations=stack-protector"		# Make error non-fatal
	export RUSTFLAGS
	cargo_src_configure
}

src_compile() {
	cd "${S}" || die
	local extra_args=()

	local x
	for x in "${NON_FREE_CODECS[@]}" ; do
		if use "${x}" ; then
			extra_args+=(
				"--features" "${x}"
			)
		fi
	done

	cargo_src_compile -p "cutlass" --features "public-release" "${extra_args[@]}"
}

src_install() {
	exeinto "/usr/bin"
	newexe "target/release/cutlass" ".cutlass"
	doexe "${FILESDIR}/cutlass"

	insinto "/usr/share/icons/hicolor/512x512/apps"
	newins "apps/desktop/icons/square.png" "${PN}.png"

	keepdir "/usr/share/${PN}/models"

	make_desktop_entry \
		"--eapi9" \
		"/usr/bin/${PN}" \
		-a "%F" \
		-c "AudioVideo;Video;AudioVideoEditing" \
		-i "${PN}" \
		-n "${PN^}"

	use doc && einstalldocs
	docinto "licenses"
	dodoc "LICENSE-APACHE"
	dodoc "LICENSE-MIT"

	# Copy all the licenses, copyright notices, readmes
        LCNR_SOURCE="${WORKDIR}/cargo_home/gentoo"
        LCNR_TAG="third_party"
	lcnr_install_files
}

pkg_postinst() {
	xdg_pkg_postinst
	if use wayland ; then
ewarn
ewarn "You will need to enable XWayland support for your Wayland compositors"
ewarn "for ${PN} to display the UI."
ewarn
	fi
	if has_version "gui-wm/hyprland" ; then
ewarn "You need to gui-wm/hyprland[X] for ${PN} to display the UI."
	fi
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
# OILEDMACHINE-OVERLAY-TEST:  PASSED 0.9.2 (interactive)
# Wayland (pure):  failed, no UI
# XWayland:  passed
# X11:  passed
