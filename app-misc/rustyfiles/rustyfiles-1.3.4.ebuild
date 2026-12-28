# Copyright 2024-2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# U26

# This file contains AI generated code.
# Use upstream's Cargo.toml, Cargo.lock.  Do not delete Cargo.toml and update it.

inherit secure-version

CARGO_LOCK_CHECKSUM="7ef52bc72edc50f4fb4e822264fee1e274778100eced37822c482cecbeb10edb246b20151b14b00b8f47f67cd5ae1b33dd0d10ee07828dbcdc8eff8de6cc79fa"
CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"
RUST_MAX_VER="${RUST_LLVM_LIVE_PV}"
RUST_MIN_VER="${RUST_LLVM_LIVE_PV}"
RUST_PV="${RUST_MAX_VER}"
RUSTFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"

RF_GPUI_COMMIT="53f1ec86814bedabd8a926401a0db8a3b95e85cd"
FILMCRAFT_COMMIT="c2f65871e998cca4700a74dbcf9348cab51fb06b"
FONT_KIT_COMMIT="94b0f28166665e8fd2f53ff6d268a14955c82269"
XIM_RS_COMMIT="16f35a2c881b815a2b6cdfd6687988e84f8447d8"

declare -A GIT_CRATES=(
[accesskit_windows]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/compat/accesskit_windows" # 0.35.3
[filmcraft-aac]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/aac" # 0.8.0
[filmcraft-ac3]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/ac3" # 0.8.0
[filmcraft-apv]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/apv" # 0.8.0
[filmcraft-av1]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/av1" # 0.8.0
[filmcraft-avi]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/avi" # 0.8.0
[filmcraft-bitstream]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/bitstream" # 0.8.0
[filmcraft-codecs]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/codecs" # 0.8.0
[filmcraft-color]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/color" # 0.8.0
[filmcraft-dng]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/dng" # 0.8.0
[filmcraft-dnx]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/dnx" # 0.8.0
[filmcraft-frame]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/frame" # 0.8.0
[filmcraft-h264]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/h264" # 0.8.0
[filmcraft-hevc]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/hevc" # 0.8.0
[filmcraft-isobmff]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/isobmff" # 0.8.0
[filmcraft-matroska]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/matroska" # 0.8.0
[filmcraft-media]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/media" # 0.8.0
[filmcraft-mpa]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/mpa" # 0.8.0
[filmcraft-mpeg2v]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/mpeg2v" # 0.8.0
[filmcraft-mpegts]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/mpegts" # 0.8.0
[filmcraft-mxf]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/mxf" # 0.8.0
[filmcraft-ogg]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/ogg" # 0.8.0
[filmcraft-opus]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/opus" # 0.8.0
[filmcraft-prores]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/prores" # 0.8.0
[filmcraft-time]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/time" # 0.8.0
[filmcraft-vp8]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/vp8" # 0.8.0
[filmcraft-vp9]="https://github.com/storytold/filmcraft;c2f65871e998cca4700a74dbcf9348cab51fb06b;filmcraft-%commit%/crates/vp9" # 0.8.0
[gpui]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui" # 0.3.0
[gpui_bench_metrics]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/bench_metrics" # 0.3.0
[gpui_derive_refineable]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/refineable/derive_refineable" # 0.3.0
[gpui_http_client]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/http_client" # 0.3.0
[gpui-macros]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_macros" # 0.3.0
[gpui_platform]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_platform" # 0.3.0
[gpui_platform_apple]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_platform_apple" # 0.3.0
[gpui_platform_ios]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_platform_ios" # 0.3.0
[gpui_platform_linux]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_platform_linux" # 0.3.0
[gpui_platform_macos]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_platform_macos" # 0.3.0
[gpui_platform_web]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_platform_web" # 0.3.0
[gpui_platform_windows]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_platform_windows" # 0.3.0
[gpui_refineable]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/refineable" # 0.3.0
[gpui_renderer_d3d11]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_renderer_d3d11" # 0.3.0
[gpui_renderer_metal]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_renderer_metal" # 0.3.0
[gpui_renderer_wgpu]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_renderer_wgpu" # 0.3.0
[gpui_scheduler]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_scheduler" # 0.3.0
[gpui_shared_string]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_shared_string" # 0.3.0
[gpui_sum_tree]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/sum_tree" # 0.3.0
[gpui_util]="https://github.com/gelenmedya/rf-gpui;53f1ec86814bedabd8a926401a0db8a3b95e85cd;rf-gpui-%commit%/crates/gpui_util" # 0.3.0
[xim-ctext]="https://github.com/zed-industries/xim-rs;16f35a2c881b815a2b6cdfd6687988e84f8447d8;xim-rs-%commit%/xim-ctext" # 0.3.0
[xim-parser]="https://github.com/zed-industries/xim-rs;16f35a2c881b815a2b6cdfd6687988e84f8447d8;xim-rs-%commit%/xim-parser" # 0.2.1
[zed-font-kit]="https://github.com/zed-industries/font-kit;94b0f28166665e8fd2f53ff6d268a14955c82269;font-kit-%commit%" # 0.14.1-zed
[zed-xim]="https://github.com/zed-industries/xim-rs;16f35a2c881b815a2b6cdfd6687988e84f8447d8;xim-rs-%commit%" # 0.4.0-zed
)

DISABLED_CRATES="
gpustress-1.3.4
rf-app-1.3.4
rf-archive-1.3.1
rf-archive-1.3.4
rf-convert-1.3.4
rf-core-1.3.1
rf-core-1.3.4
rf-dialog-1.3.4
rf-elevate-1.3.4
rf-glass-1.3.4
rf-i18n-1.3.4
rf-jxl-1.3.4
rf-launcher-1.3.4
rf-linux-1.3.4
rf-mac-0.8.9
rf-nearby-1.3.4
rf-player-1.3.4
rf-settings-1.3.4
rf-shellguard-1.3.4
rf-startup-1.3.4
rf-ui-1.3.4
rf-win-1.3.4
rustdecoder-1.3.4
rustyfiles-fuzz-0.0.0
"

# From "./convert-cargo-lock.sh 1.3.4 1.3.4"
CRATES="
accesskit-0.25.2
accesskit_atspi_common-0.21.2
accesskit_consumer-0.39.3
accesskit_macos-0.27.3
accesskit_unix-0.24.2
addr2line-0.27.1
adler2-2.0.1
aead-0.6.1
aes-0.8.4
aes-0.9.4
aes-gcm-0.11.1
ahash-0.8.17
aho-corasick-1.1.5
aligned-0.4.3
aligned-vec-0.6.4
allocator-api2-0.2.22
alloc-no-stdlib-2.0.4
alloc-stdlib-0.2.4
android_system_properties-0.1.6
android_system_properties-0.1.7
anstream-1.0.1
anstyle-1.0.14
anstyle-1.0.15
anstyle-parse-1.0.1
anstyle-query-1.1.6
anstyle-wincon-3.0.12
anyhow-1.0.104
anyhow-1.0.105
arbitrary-1.5.0
arg_enum_proc_macro-0.3.4
argon2-0.6.0
array-init-2.1.0
arrayref-0.3.9
arrayvec-0.7.8
arrayvec-0.7.9
ash-0.38.0+1.3.281
ashpd-0.14.3
askama-0.16.1
askama_derive-0.16.1
askama_macros-0.16.1
askama_parser-0.16.1
asn1-rs-0.7.2
asn1-rs-derive-0.6.0
asn1-rs-impl-0.2.0
as-raw-xcb-connection-1.0.1
as-slice-0.2.1
async-broadcast-0.7.2
async-channel-2.5.0
async-executor-1.14.1
async-fs-2.3.0
async-io-2.6.0
async-lock-3.5.0
async-process-2.6.0
async-recursion-1.2.0
async-signal-0.2.15
async-task-4.8.0
async-trait-0.1.92
atoi_simd-0.18.1
atomic-waker-1.1.2
atspi-0.29.0
atspi-common-0.13.0
atspi-proxies-0.13.0
autocfg-1.5.1
av1-grain-0.2.5
av-data-0.4.4
avif-serialize-0.8.9
av-scenechange-0.14.1
backtrace-0.3.77
base16ct-1.0.0
base64-0.22.1
base64-0.23.1
base64ct-1.8.3
basic-toml-0.1.10
bcrypt-pbkdf-0.11.0
bincode-1.3.3
bit_field-0.10.4
bitflags-1.3.2
bitflags-2.13.2
bit-set-0.11.1
bit-set-0.8.0
bitstream-io-4.10.0
bit-vec-0.10.2
bit-vec-0.8.0
bit-vec-0.9.1
blake2-0.11.0
blake3-1.8.7
blake3-1.8.9
block2-0.5.1
block2-0.6.2
block-buffer-0.10.4
block-buffer-0.12.1
block-buffer-0.12.2
blocking-1.7.0
block-padding-0.4.2
blowfish-0.10.0
brotli-decompressor-5.0.3
built-0.7.7
built-0.8.1
bumpalo-3.20.4
bytemuck-1.25.2
bytemuck_derive-1.12.1
byteorder-1.5.1
byteorder-lite-0.1.0
bytes-1.12.2
byte-slice-cast-1.2.3
bzip2-0.6.1
calamine-0.40.0
calloop-0.14.5
calloop-wayland-source-0.4.2
camino-1.2.6
cargo_metadata-0.23.1
cargo-platform-0.3.3
cbc-0.2.1
cbindgen-0.29.4
cc-1.11.2
cc-1.14.0
cfb-0.14.0
cfb-0.17.0
cfg_aliases-0.2.2
cfg-if-1.0.5
chacha20-0.10.2
chardetng-0.1.17
chrono-0.4.45
chrono-0.4.46
cipher-0.4.4
cipher-0.5.2
clap-4.6.8
clap_builder-4.6.7
clap_derive-4.6.8
clap_lex-1.1.2
cmov-0.5.4
codepage-0.1.3
codespan-reporting-0.13.1
colorchoice-1.0.6
color_quant-1.1.0
combine-4.6.10
combine-4.6.9
concurrent-queue-2.5.0
console_error_panic_hook-0.1.7
constant_time_eq-0.4.2
constant_time_eq-0.6.1
constant_time_eq-0.6.2
const-oid-0.10.3
const-random-0.1.20
const-random-macro-0.1.18
convert_case-0.10.0
core_detect-1.0.0
core-foundation-0.10.1
core-foundation-sys-0.8.7
core-graphics-0.24.0
core-graphics-types-0.2.0
core_maths-0.1.1
core-text-21.0.0
cosmic-text-0.19.0
cpubits-0.1.1
cpufeatures-0.2.17
cpufeatures-0.3.1
cpufeatures-0.3.2
crc32fast-1.5.5
crc32fast-1.5.6
crc-3.4.0
crc-catalog-2.5.0
crossbeam-channel-0.5.17
crossbeam-deque-0.8.8
crossbeam-epoch-0.9.21
crossbeam-utils-0.8.23
crunchy-0.2.4
crypto-bigint-0.7.12
crypto-common-0.1.7
crypto-common-0.2.2
crypto-primes-0.7.2
ctor-1.0.14
ctr-0.10.1
ctutils-0.4.8
ctutils-0.4.9
curve25519-dalek-5.1.0
curve25519-dalek-derive-0.1.1
dashmap-6.2.1
data-encoding-2.11.1
data-url-0.3.2
debug_unsafe-0.1.4
deflate64-0.1.12
delegate-0.13.5
der-0.8.3
deranged-0.5.9
derivative-2.2.0
derive_more-2.1.1
derive_more-impl-2.1.1
der-parser-10.0.0
des-0.9.0
digest-0.10.7
digest-0.11.3
dirs-6.0.0
dirs-sys-0.5.0
dispatch2-0.3.1
displaydoc-0.2.7
dlib-0.5.3
document-features-0.2.12
downcast-rs-1.2.1
dunce-1.0.5
dwrote-0.11.5
dyn-clone-1.0.20
ecdsa-0.17.1
ed25519-3.0.0
ed25519-dalek-3.0.0
either-1.19.0
elliptic-curve-0.14.3
embedded-io-0.7.1
embedded-io-async-0.7.0
embed-resource-3.0.12
encodify-1.0.3
encoding_rs-0.8.44
endi-1.1.1
enum_dispatch-0.3.13
enumflags2-0.7.12
enumflags2_derive-0.7.12
enumn-0.1.14
env_filter-2.1.0
env_logger-0.11.13
equator-0.4.2
equator-macro-0.4.2
equivalent-1.0.3
errno-0.3.15
etagere-0.3.1
euclid-0.22.14
event-listener-5.4.2
event-listener-strategy-0.5.4
exr-1.74.3
extended-0.1.0
fancy-regex-0.16.2
fast-float2-0.2.4
fast_image_resize-6.2.0
fastrand-2.5.0
fax-0.2.7
fdeflate-0.3.7
fearless_simd-1.3.0
ff-0.14.0
fiat-crypto-0.3.0
filedescriptor-0.8.3
filetime-0.2.30
filtra-0.1.1
filtra_core-0.1.1
filtra_kernels-0.1.1
filtra_types-0.1.1
find-msvc-tools-0.1.15
find-msvc-tools-0.1.18
flacenc-0.5.1
flate2-1.1.11
float-cmp-0.9.0
float-ord-0.3.2
flume-0.11.1
flume-0.12.0
fnv-1.0.7
foldhash-0.2.0
fontconfig-parser-0.5.9
fontdb-0.23.0
font-types-0.11.3
font-types-0.12.7
foreign-types-0.5.0
foreign-types-macros-0.2.4
foreign-types-shared-0.3.1
form_urlencoded-1.2.3
freetype-sys-0.20.1
fs-err-3.3.2
futures-0.3.34
futures-channel-0.3.34
futures-core-0.3.34
futures-executor-0.3.34
futures-io-0.3.34
futures-lite-2.7.0
futures-macro-0.3.34
futures-sink-0.3.34
futures-task-0.3.34
futures-util-0.3.34
generic-array-0.14.7
gethostname-1.1.0
getrandom-0.2.17
getrandom-0.3.4
getrandom-0.4.3
getrandom-0.4.4
ghash-0.6.0
gif-0.14.2
gimli-0.34.1
gl_generator-0.14.0
glob-0.3.4
gloo-timers-0.4.1
glow-0.18.0
glutin_wgl_sys-0.6.1
goblin-0.8.2
gpu-allocator-0.28.0
group-0.14.0
hadris-fs-3.0.0-rc.3
hadris-fs-3.0.0-rc.4
hadris-io-3.0.0-rc.3
hadris-io-3.0.0-rc.4
hadris-iso-3.0.0-rc.3
hadris-iso-3.0.0-rc.4
hadris-iso-raw-0.2.0
hadris-macros-3.0.0-rc.2
hadris-part-3.0.0-rc.3
hadris-part-3.0.0-rc.4
hadris-storage-3.0.0-rc.3
hadris-storage-3.0.0-rc.4
hadris-udf-3.0.0-rc.3
hadris-udf-3.0.0-rc.4
hadris-udf-raw-0.1.1
half-2.7.1
harfrust-0.16.2
harfrust-0.5.2
hash32-0.3.1
hashbrown-0.14.5
hashbrown-0.16.1
hashbrown-0.17.1
hashbrown-0.17.2
hashify-0.3.2
hashlink-0.12.3
heapless-0.8.0
heapless-0.9.4
heck-0.5.0
hermit-abi-0.5.3
hex-0.4.3
hex-literal-1.1.0
hkdf-0.13.0
hmac-0.12.1
hmac-0.13.0
http-1.5.0
http-1.6.0
httparse-1.10.1
http-body-1.1.0
hybrid-array-0.4.15
hybrid-array-0.4.16
iana-time-zone-0.1.65
iana-time-zone-haiku-0.1.2
icu_collections-2.4.0
icu_locale_core-2.4.0
icu_locale_fallback-2.4.0
icu_locale_fallback_data-2.4.0
icu_normalizer-2.4.0
icu_normalizer_data-2.4.0
icu_properties-2.4.0
icu_properties_data-2.4.0
icu_provider-2.4.0
icu_segmenter-2.4.0
icu_segmenter_data-2.4.0
idna-1.1.0
idna_adapter-1.2.2
if-addrs-0.13.4
image-0.25.10
imagesize-0.14.0
imagesize-0.15.0
image-webp-0.2.5
imgref-1.12.3
indexmap-2.14.2
indexmap-2.15.0
inotify-0.11.5
inotify-sys-0.1.8
inout-0.1.4
inout-0.2.6
interpolate_name-0.2.4
inventory-0.3.25
is-docker-0.2.0
is_terminal_polyfill-1.70.2
is-wsl-0.4.0
itertools-0.14.0
itoa-1.0.19
jiff-1.1.1
jiff-core-1.1.1
jiff-static-1.1.1
jiff-tzdb-1.0.0
jiff-tzdb-platform-1.0.0
jni-0.22.4
jni-macros-0.22.4
jni-sys-0.3.1
jni-sys-0.4.1
jni-sys-macros-0.4.1
jobserver-0.1.35
js-sys-0.3.107
jxl-0.8.0
jxl-bitstream-1.1.0
jxl-coding-1.0.1
jxl-color-0.11.0
jxl-frame-0.13.3
jxl-grid-0.6.2
jxl-image-0.13.0
jxl-image-rs-integration-0.8.0
jxl-jbr-0.2.1
jxl_macros-0.8.0
jxl-modular-0.11.3
jxl-oxide-0.12.6
jxl-oxide-common-1.0.0
jxl-render-0.12.4
jxl_simd-0.8.0
jxl-threadpool-1.0.0
jxl_transforms-0.8.0
jxl-vardct-0.11.1
kamadak-exif-0.6.2
keccak-0.2.3
kem-0.3.0
khronos_api-3.1.0
khronos-egl-6.0.0
kqueue-1.2.1
kqueue-sys-1.1.2
kurbo-0.13.1
lazy_static-1.5.1
lebe-0.5.3
libbz2-rs-sys-0.2.6
libbz2-rs-sys-0.2.7
libc-0.2.191
libfuzzer-sys-0.4.13
libloading-0.8.9
libm-0.2.16
libredox-0.1.25
linebender_resource_handle-0.1.1
linked-hash-map-0.5.6
link-section-0.19.4
linktime-proc-macro-0.2.3
linux-raw-sys-0.12.1
litemap-0.8.3
litrs-1.1.0
lock_api-0.4.14
lock_api-0.5.0
lofty-0.26.0
lofty_attr-0.14.0
log-0.4.35
loop9-0.1.5
lru-slab-0.1.3
lyon_geom-1.0.20
lyon_path-1.0.19
lzma-rust2-0.23.0
lzma-rust2-0.25.0
mach2-0.8.1
mac-notification-sys-0.6.16
macro_rules_attribute-0.2.3
macro_rules_attribute-proc_macro-0.2.3
mail-parser-1.0.4
markdown-1.0.0
maybe-rayon-0.1.1
md-5-0.10.6
md-5-0.11.0
md5-0.8.1
mdns-sd-0.13.11
memchr-2.8.3
memchr-2.8.4
memmap2-0.9.12
memoffset-0.9.1
minimal-lexical-0.2.1
miniz_oxide-0.8.9
miniz_oxide-0.9.1
mio-1.2.5
mio-1.2.6
ml-dsa-0.1.3
ml-kem-0.3.8
module-lattice-0.2.7
moxcms-0.8.2
multiversion-0.8.1
multiversion-macros-0.8.1
multiversion_no_op-1.0.0
mutate_once-0.1.2
naga-31.0.1
naga-types-31.0.1
ndk-sys-0.6.0+11769913
new_debug_unreachable-1.0.6
nix-0.31.4
nix-0.32.0
nom-7.1.3
nom-8.0.0
noop_proc_macro-0.3.0
normpath-1.5.2
no_std_io2-0.9.4
notify-8.2.2
notify-rust-4.19.0
notify-types-2.3.1
num-0.4.3
num-bigint-0.4.8
num-bigint-dig-0.9.1
num-complex-0.4.6
num-conv-0.2.2
num_cpus-1.17.0
num-derive-0.4.2
num-integer-0.1.47
num-iter-0.1.46
num-rational-0.4.2
num-traits-0.2.19
objc2-0.5.3
objc2-0.6.5
objc2-app-kit-0.2.2
objc2-app-kit-0.3.2
objc2-core-data-0.2.2
objc2-core-foundation-0.3.2
objc2-core-graphics-0.3.2
objc2-core-image-0.2.2
objc2-core-services-0.3.2
objc2-core-text-0.3.2
objc2-core-video-0.3.2
objc2-encode-4.1.0
objc2-foundation-0.2.2
objc2-foundation-0.3.2
objc2-io-surface-0.3.2
objc2-metal-0.2.2
objc2-metal-0.3.2
objc2-quartz-core-0.2.2
objc2-quartz-core-0.3.2
objc2-security-0.3.2
objc2-ui-kit-0.3.2
objc2-uniform-type-identifiers-0.3.2
objc2-user-notifications-0.3.2
objc-sys-0.3.5
object-0.40.0
oem_cp-2.1.2
ogg_pager-0.8.0
oid-registry-0.8.1
once_cell-1.21.4
once_cell_polyfill-1.70.2
oo7-0.7.3
open-5.4.5
openssl-probe-0.2.2
option-ext-0.2.0
ordered-float-5.5.1
ordered-stream-0.2.0
p256-0.14.0
p384-0.14.0
p521-0.14.1
pageant-0.2.5
parking-2.2.1
parking_lot-0.12.5
parking_lot-0.13.0
parking_lot_core-0.10.0
parking_lot_core-0.9.12
password-hash-0.6.1
paste-1.0.15
pastey-0.1.1
pastey-0.2.3
pathfinder_geometry-0.5.1
pathfinder_simd-0.5.7
pbkdf2-0.13.0
pem-4.0.0
pem-rfc7468-1.0.0
percent-encoding-2.3.2
phc-0.6.1
phf-0.11.3
phf-0.14.0
phf_generator-0.14.0
phf_macros-0.14.0
phf_shared-0.11.3
phf_shared-0.14.0
pico-args-0.5.0
pin-project-1.2.0
pin-project-internal-1.2.0
pin-project-lite-0.2.17
pin-project-lite-0.2.19
piper-0.2.5
pkcs1-0.8.0
pkcs5-0.8.1
pkcs8-0.11.0
pkg-config-0.3.34
plain-0.2.3
plist-1.10.5
png-0.17.16
png-0.18.1
polling-3.12.0
pollster-1.0.3
poly1305-0.9.1
polycool-0.4.0
polyval-0.7.3
portable-atomic-1.15.0
portable-atomic-util-0.2.8
potential_utf-0.1.6
powerfmt-0.2.1
ppmd-rust-1.5.2
ppmd-rust-1.6.0
ppv-lite86-0.2.21
presser-0.3.1
primefield-0.14.0
primeorder-0.14.0
proc-macro2-1.0.107
proc-macro-crate-3.5.0
profiling-1.0.18
profiling-procmacros-1.0.18
proptest-1.12.0
psd-0.3.5
pxfm-0.2.1
qoi-0.4.1
quick-error-2.0.1
quick-xml-0.41.0
quick-xml-0.42.0
quinn-0.11.12
quinn-proto-0.11.19
quinn-udp-0.5.16
quote-1.0.47
rand-0.10.4
rand-0.10.5
rand-0.9.5
rand_chacha-0.9.0
rand_core-0.10.1
rand_core-0.9.5
rand_pcg-0.10.2
rand_pcg-0.10.3
rand_xorshift-0.5.0
range-alloc-0.1.5
rangemap-1.9.0
rarchive-0.1.1
rarchive-0.1.2
rav1e-0.8.1
ravif-0.13.0
raw-window-handle-0.6.2
raw-window-metal-1.1.0
rayon-1.12.0
rayon-core-1.13.0
rcgen-0.14.10
rcgen-0.14.12
read-fonts-0.37.0
read-fonts-0.41.0
read-fonts-0.47.0
redox_syscall-0.5.18
redox_syscall-0.9.5
redox_users-0.5.3
ref-cast-1.0.27
ref-cast-impl-1.0.27
r-efi-5.3.0
r-efi-6.0.0
r-efi-7.2.0
regex-1.13.2
regex-automata-0.4.19
regex-syntax-0.8.12
renderdoc-sys-1.1.0
resvg-0.46.0
resvg-0.51.0
rfc6979-0.6.0
rgb-0.8.53
ring-0.17.14
roxmltree-0.20.0
roxmltree-0.21.3
rsa-0.10.0
russh-0.66.1
russh-cryptovec-0.66.0
russh-sftp-4.0.0
russh-util-0.66.0
rustc-demangle-0.1.28
rustc-hash-1.1.0
rustc-hash-2.1.3
rustc-hash-2.1.4
rustc_version-0.4.1
rusticata-macros-4.1.0
rustix-1.1.6
rustls-0.23.46
rustls-0.23.49
rustls-native-certs-0.8.5
rustls-pki-types-1.16.0
rustls-platform-verifier-0.7.1
rustls-platform-verifier-android-0.2.0
rustls-webpki-0.103.17
rustversion-1.0.23
rust_xlsxwriter-0.105.0
rustybuzz-0.20.1
salsa20-0.11.0
same-file-1.0.6
schannel-0.1.30
schannel-0.1.31
schemars-1.2.3
schemars_derive-1.2.3
scoped-tls-1.0.1
scopeguard-1.2.0
scroll-0.12.0
scroll_derive-0.12.1
scrypt-0.12.0
seahash-4.1.0
sec1-0.8.1
security-framework-3.7.0
security-framework-sys-2.17.0
self_cell-1.3.0
semver-1.0.28
seq-macro-0.3.6
serde-1.0.229
serde-1.0.230
serde_bytes-0.11.19
serde_core-1.0.229
serde_core-1.0.230
serdect-0.4.3
serde_derive-1.0.229
serde_derive-1.0.230
serde_derive_internals-0.30.0
serde_json-1.0.154
serde_json-1.0.157
serde_repr-0.1.21
serde_spanned-1.1.3
sevenz-rust2-0.24.2
sha1-0.10.7
sha1-0.11.0
sha1_smol-1.0.1
sha2-0.10.9
sha2-0.11.1
sha2-0.11.3
sha3-0.12.0
shake-0.1.0
shlex-2.0.1
signal-hook-registry-1.4.9
signature-3.0.0
simd-adler32-0.3.10
simd_cesu8-1.2.0
simd_cesu8-1.2.1
simd_helpers-0.1.1
simdutf8-0.1.5
simplecss-0.2.2
siphasher-1.0.4
siphasher-1.0.5
skrifa-0.40.0
skrifa-0.44.0
skrifa-0.50.0
slab-0.4.12
slotmap-1.1.1
smallvec-1.16.5
smallvec-1.16.6
smawk-0.3.3
smol_str-0.3.7
socket2-0.5.10
socket2-0.6.5
socket2-0.6.7
spin-0.10.1
spin-0.12.3
spin-0.9.9
spirv-0.4.0+sdk-1.4.341.0
spki-0.8.1
sponge-cursor-0.1.0
ssh-cipher-0.4.0-rc.0
ssh-encoding-0.4.0-rc.2
ssh-key-0.7.0-rc.13
ssimulacra2-0.5.1
stable_deref_trait-1.2.1
static_assertions-1.1.0
strict-num-0.1.1
strsim-0.11.1
strum-0.28.0
strum_macros-0.28.0
subtle-2.6.1
svgtypes-0.16.2
swash-0.2.10
symphonia-0.5.5
symphonia-bundle-flac-0.5.5
symphonia-bundle-mp3-0.5.5
symphonia-codec-aac-0.5.5
symphonia-codec-alac-0.5.5
symphonia-codec-pcm-0.5.5
symphonia-codec-vorbis-0.5.5
symphonia-core-0.5.5
symphonia-format-isomp4-0.5.5
symphonia-format-ogg-0.5.5
symphonia-format-riff-0.5.5
symphonia-metadata-0.5.5
symphonia-utils-xiph-0.5.5
syn-1.0.109
syn-2.0.119
syn-3.0.10
synstructure-0.13.2
synstructure-0.14.0
syntect-5.3.0
sys-locale-0.3.2
taffy-0.16.1
tar-0.4.46
target-features-0.1.6
tauri-winrt-notification-0.8.1
tempfile-3.27.0
termcolor-1.4.1
textwrap-0.16.4
thiserror-1.0.69
thiserror-2.0.21
thiserror-impl-1.0.69
thiserror-impl-2.0.21
tiff-0.11.3
time-0.3.55
time-core-0.1.9
time-macros-0.2.32
tiny-keccak-2.0.2
tiny-skia-0.11.4
tiny-skia-0.12.0
tiny-skia-path-0.11.4
tiny-skia-path-0.12.0
tinystr-0.8.5
tinyvec-1.13.3
tokio-1.54.1
tokio-1.54.2
tokio-macros-2.7.2
tokio-util-0.7.20
toml-0.9.12+spec-1.1.0
toml-1.2.1+spec-1.1.0
toml-1.2.3+spec-1.1.0
toml_datetime-0.7.5+spec-1.1.0
toml_datetime-1.1.3+spec-1.1.0
toml_edit-0.25.21+spec-1.1.0
toml_parser-1.1.5+spec-1.1.0
toml_parser-1.1.7+spec-1.1.0
toml_writer-1.2.0+spec-1.1.0
tracing-0.1.44
tracing-attributes-0.1.31
tracing-attributes-0.1.32
tracing-core-0.1.36
tracing-core-0.1.37
ttf-parser-0.25.1
typed-path-0.13.0
typenum-1.20.1
uds_windows-1.2.1
unarray-0.1.4
unicode-bidi-0.3.18
unicode-bidi-mirroring-0.4.0
unicode-ccc-0.4.0
unicode-id-0.3.7
unicode-ident-1.0.27
unicode-linebreak-0.1.5
unicode-normalization-0.1.26
unicode-properties-0.1.5
unicode-script-0.5.9
unicode-segmentation-1.14.0
unicode-vo-0.1.0
unicode-width-0.2.3
uniffi-0.32.2
uniffi_bindgen-0.32.2
uniffi_core-0.32.2
uniffi_internal_macros-0.32.2
uniffi_macros-0.32.2
uniffi_meta-0.32.2
uniffi_pipeline-0.32.2
uniffi_udl-0.32.2
universal-hash-0.6.1
untrusted-0.9.0
ureq-3.5.1
ureq-3.5.2
ureq-proto-0.7.1
ureq-proto-0.7.2
url-2.5.9
usvg-0.46.0
usvg-0.51.0
utf8_iter-1.1.0
utf8parse-0.2.2
utf8-zero-0.8.1
utf_types-1.0.0
uuid-1.29.3
velopack-1.2.161
version_check-0.9.5
v_frame-0.3.9
vswhom-0.1.0
vswhom-sys-0.1.3
waitpid-any-0.3.1
wait-timeout-0.2.1
waker-fn-1.2.0
walkdir-2.5.1
wasi-0.11.1+wasi-snapshot-preview1
wasip2-1.0.4+wasi-0.2.12
wasm-bindgen-0.2.130
wasm-bindgen-futures-0.4.80
wasm-bindgen-macro-0.2.130
wasm-bindgen-macro-support-0.2.130
wasm-bindgen-shared-0.2.130
wayland-backend-0.3.17
wayland-client-0.31.15
wayland-cursor-0.31.14
wayland-protocols-0.32.13
wayland-protocols-plasma-0.3.12
wayland-protocols-wlr-0.3.12
wayland-scanner-0.31.11
wayland-sys-0.31.11
webpki-root-certs-1.0.12
webpki-roots-1.0.12
webp-lossy-0.2.0
web-sys-0.3.107
web-time-1.1.0
weedle2-5.0.0
weezl-0.1.12
wgpu-31.0.1
wgpu-core-31.0.1
wgpu-core-deps-apple-31.0.1
wgpu-core-deps-emscripten-31.0.1
wgpu-core-deps-linux-android-bsd-31.0.1
wgpu-core-deps-wasm-31.0.1
wgpu-core-deps-windows-31.0.1
wgpu-hal-31.0.1
wgpu-naga-bridge-31.0.1
wgpu-sync-31.0.1
wgpu-types-31.0.1
which-8.0.7
winapi-0.3.9
winapi-i686-pc-windows-gnu-0.4.0
winapi-util-0.1.11
winapi-x86_64-pc-windows-gnu-0.4.0
windows-0.62.2
windows_aarch64_gnullvm-0.48.5
windows_aarch64_gnullvm-0.52.6
windows_aarch64_msvc-0.48.5
windows_aarch64_msvc-0.52.6
windows-collections-0.3.2
windows-core-0.62.2
windows-future-0.3.2
windows_i686_gnu-0.48.5
windows_i686_gnu-0.52.6
windows_i686_gnullvm-0.52.6
windows_i686_msvc-0.48.5
windows_i686_msvc-0.52.6
windows-implement-0.60.2
windows-interface-0.59.3
windows-link-0.101.0
windows-link-0.2.1
windows-numerics-0.3.1
windows-registry-0.6.1
windows-result-0.4.1
windows-strings-0.5.1
windows-sys-0.101.0
windows-sys-0.48.0
windows-sys-0.52.0
windows-sys-0.59.0
windows-sys-0.61.2
windows-targets-0.48.5
windows-targets-0.52.6
windows-threading-0.2.1
windows-version-0.1.7
windows_x86_64_gnu-0.48.5
windows_x86_64_gnu-0.52.6
windows_x86_64_gnullvm-0.48.5
windows_x86_64_gnullvm-0.52.6
windows_x86_64_msvc-0.48.5
windows_x86_64_msvc-0.52.6
winnow-0.7.15
winnow-1.0.5
winreg-0.56.0
wio-0.2.2
wit-bindgen-0.57.1
wnaf-0.14.1
writeable-0.6.4
x11rb-0.13.2
x11rb-protocol-0.13.2
x509-parser-0.18.1
xcursor-0.3.12
xkbcommon-0.9.0
xkeysym-0.2.1
xml-1.4.0
xml-rs-0.8.29
xmlwriter-0.1.0
y4m-0.8.0
yaml-rust-0.4.5
yasna-0.6.0
yazi-0.2.2
yeslogic-fontconfig-sys-6.0.2
yoke-0.8.4
yoke-derive-0.8.4
yuvxyb-0.4.2
yuvxyb-math-0.1.1
zbus-5.19.0
zbus-6.6.0
zbus-lockstep-0.5.2
zbus-lockstep-macros-0.5.2
zbus_macros-5.19.0
zbus_macros-6.6.0
zbus_names-4.3.5
zbus_utils-6.2.0
zbus_xml-5.2.1
zcheapstr-1.4.0
zeno-0.3.3
zerocopy-0.8.66
zerocopy-derive-0.8.66
zerofrom-0.1.8
zerofrom-derive-0.1.8
zeroize-1.9.2
zeroize_derive-1.5.0
zerotrie-0.2.5
zerovec-0.11.9
zerovec-derive-0.11.7
zgvariant-2.0.0
zgvariant_derive-2.0.0
zip-9.9.0
zlib-rs-0.6.8
zlib-rs-0.6.9
zmij-1.0.23
zocket-0.2.1
zopfli-0.8.4
zruntime-0.2.5
zstd-0.14.4
zstd-0.14.5
zstd-safe-8.3.0
zstd-safe-8.4.0
zstd-sys-2.1.3+zstd.1.5.7
zstd-sys-2.2.0+zstd.1.6.0
zune-core-0.5.4
zune-inflate-0.2.54
zune-jpeg-0.5.15
zvariant-5.15.1
zvariant_derive-5.15.1
zvariant_utils-4.2.0
"

CHKL_TIMESTAMPS=(
	"dev-lang/rust-9999"
	"dev-lang/rust-bin-9999"
	"dev-vcs/git-9999"		# maint
	"dev-vcs/git-9999-r1"		# master
	"dev-vcs/git-9999-r2"		# next
	"dev-vcs/git-9999-r3"		# seen
	"media-libs/fontconfig-9999"
	"media-libs/freetype-9999"
	"net-misc/curl-9999"
	"x11-libs/libxcb-9999"
	"x11-libs/libxkbcommon-9999"
)

inherit cargo cflags-hardened chkl edo lcnr rust rustflags-hardened xdg

if [[ "${PV}" =~ "9999" || "${PV}" =~ "2026" ]] ; then
	EGIT_BRANCH="main"
	EGIT_CHECKOUT_DIR="${WORKDIR}/${P}"
	EGIT_REPO_URI="https://github.com/gelenmedya/rustyfiles.git"
	FALLBACK_COMMIT="0effca718acb71a37cefbaf34d26326af00ad56b"
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" +fallback-commit" # Updates are too fast.  Within the same day.
	fi
	inherit git-r3
	S="${WORKDIR}/${P}"
else
	#KEYWORDS="~amd64 ~arm64"		# It is still experimental.
	S="${WORKDIR}/${PN}-${PV}"
	SRC_URI+="
https://github.com/gelenmedya/rustyfiles/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
	"
fi
SRC_URI+="
$(cargo_crate_uris ${CRATES})
"

DESCRIPTION="A File Explorer and Finder alternative written in Rust"
HOMEPAGE="
	https://rustyfiles.com/
	https://github.com/gelenmedya/rustyfiles
"
CARGO_CRATE_LICENSES="
	(
		all-rights-reserved
		MIT
	)
	0BSD
	Apache-2.0
	Apache-2.0-with-LLVM-exceptions
	APSL-2
	BSD
	BSD-1
	BSD-2
	CC0-1.0
	CDLA-Permissive-2.0
	custom
	FTL
	GPL-2
	icu
	ISC
	LGPL-2.1+
	public-domain
	MIT
	Unicode-3.0
	Unicode-DFS-2016
	ZLIB
	|| (
		MIT
		Unlicense
	)
"
# Apache-2.0, BSD, CC-BY-3.0, MIT - cargo_home/gentoo/crossbeam-channel-0.5.17/LICENSE-THIRD-PARTY
# all-rights-reserved MIT - cargo_home/gentoo/deflate64-0.1.12/LICENSE
# all-rights-reserved MIT - cargo_home/gentoo/uds_windows-1.2.1/LICENSE
# APSL-2 - cargo_home/gentoo/security-framework-3.7.0/THIRD_PARTY
# bzip2 - cargo_home/gentoo/libbz2-rs-sys-0.2.6/LICENSE
# BSD-1 - cargo_home/gentoo/fiat-crypto-0.3.0/LICENSE-BSD-1
# BSD-2 - cargo_home/gentoo/rav1e-0.8.1/LICENSE
# CC0-1.0, OFL-1.1, public-domain, || ( Apache-2.0 MIT ) ./filmcraft-c2f65871e998cca4700a74dbcf9348cab51fb06b/NOTICE
# CDLA-Permissive-2.0 - cargo_home/gentoo/webpki-roots-1.0.12/LICENSE
# custom - cargo_home/gentoo/wayland-protocols-plasma-0.3.12/plasma-wayland-protocols/LICENSES/MIT-CMU.txt
# FTL - cargo_home/gentoo/freetype-sys-0.20.1/freetype2/docs/FTL.TXT
# GPL-2 - cargo_home/gentoo/self_cell-1.3.0/LICENSE-GPLv2
# icu, Unicode-3.0 - cargo_home/gentoo/icu_segmenter-2.4.0/LICENSE
# LGPL-2.1+ - cargo_home/gentoo/wayland-protocols-plasma-0.3.12/plasma-wayland-protocols/LICENSES/LGPL-2.1-or-later.txt
# MPL-2.0 - cargo_home/gentoo/cbindgen-0.29.4/LICENSE
# public-domain - cargo_home/gentoo/tiff-0.11.3/tests/benches/README.md
# Unicode-3.0 - cargo_home/gentoo/zerofrom-derive-0.1.8/LICENSE
# || ( MIT Unlicense ) - cargo_home/gentoo/byteorder-1.5.1/COPYING
# The distro's MIT license template does not have all rights reserved.
FONT_LICENSES="
	ISC
	MIT
	OFL-1.1
"
LICENSE="
	${CARGO_CRATE_LICENSES}
	${FONT_LICENSES}
	MIT
"
RESTRICT="mirror" # Speed up downloads
SLOT="0"
IUSE+="
doc wayland X
ebuild_revision_1
"
RDEPEND+="
	>=app-misc/ca-certificates-${CA_CERTIFICATES_PV}:=
	>=media-libs/fontconfig-${FONTCONFIG_PV}:=
	>=media-libs/freetype-${FREETYPE_PV}:=
	>=x11-libs/libxcb-${LIBXCB_PV}:=
	>=x11-libs/libxkbcommon-${LIBXKBCOMMON_PV}:=[wayland?,X?]
	>=sys-libs/glibc-${GLIBC_PV}:=
"
DEPEND+="
	${RDEPEND}
"

# build-essential is equivalent to gcc[cxx], glibc, make, dpkg
BDEPEND+="
	>=dev-vcs/git-${GIT_PV}
	>=net-misc/curl-${CURL_PV}
	dev-build/make
	virtual/pkgconfig
	|| (
		dev-lang/rust:${RUST_PV}
		dev-lang/rust-bin:${RUST_PV}
	)
"
DISABLED_RPM_BDEPEND="
	>=sys-apps/file-${FILE_PV}:=
	app-arch/rpm
"
DOCS=(
	"PRIVACY.md"
	"README.ar.md"
	"README.de.md"
	"README.es.md"
	"README.fr.md"
	"README.gu.md"
	"README.hi.md"
	"README.ja.md"
	"README.md"
	"README.ml.md"
	"README.pt-BR.md"
	"README.ru.md"
	"README.tr.md"
	"README.zh-CN.md"
	"README.zh-TW.md"
)

pkg_setup() {
ewarn "Code quality (Linux port):  experimental (pre-alpha / early-alpha)"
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

# This function is AI generated
src_prepare() {
	default

	local RF="${WORKDIR}/rf-gpui-${RF_GPUI_COMMIT}"
	local FC="${WORKDIR}/filmcraft-${FILMCRAFT_COMMIT}"
	local FK="${WORKDIR}/font-kit-${FONT_KIT_COMMIT}"
	local XIM="${WORKDIR}/xim-rs-${XIM_RS_COMMIT}"

	# Point every rf-gpui git patch at the unpacked tree (package → subdir).
	# Keys must match [patch.crates-io] names.
	local -A RF_PATHS=(
		[gpui]="${RF}/crates/gpui"
		[gpui-macros]="${RF}/crates/gpui_macros"
		[gpui_bench_metrics]="${RF}/crates/bench_metrics"
		[gpui_derive_refineable]="${RF}/crates/refineable/derive_refineable"
		[gpui_http_client]="${RF}/crates/http_client"
		[gpui_platform]="${RF}/crates/gpui_platform"
		[gpui_platform_apple]="${RF}/crates/gpui_platform_apple"
		[gpui_platform_ios]="${RF}/crates/gpui_platform_ios"
		[gpui_platform_linux]="${RF}/crates/gpui_platform_linux"
		[gpui_platform_macos]="${RF}/crates/gpui_platform_macos"
		[gpui_platform_web]="${RF}/crates/gpui_platform_web"
		[gpui_platform_windows]="${RF}/crates/gpui_platform_windows"
		[gpui_refineable]="${RF}/crates/refineable"
		[gpui_renderer_d3d11]="${RF}/crates/gpui_renderer_d3d11"
		[gpui_renderer_metal]="${RF}/crates/gpui_renderer_metal"
		[gpui_renderer_wgpu]="${RF}/crates/gpui_renderer_wgpu"
		[gpui_scheduler]="${RF}/crates/gpui_scheduler"
		[gpui_shared_string]="${RF}/crates/gpui_shared_string"
		[gpui_sum_tree]="${RF}/crates/sum_tree"
		[gpui_util]="${RF}/crates/gpui_util"
		[accesskit_windows]="${RF}/compat/accesskit_windows"
	)

	local pkg
	for pkg in "${!RF_PATHS[@]}"; do
		[[ -f ${RF_PATHS[${pkg}]}/Cargo.toml ]] || die "missing ${RF_PATHS[${pkg}]}"
		# Match the git form used in Cargo.toml (with or without trailing #rev).
		sed -i -e "s|^${pkg} = { git = \"https://github.com/gelenmedya/rf-gpui\".*$|${pkg} = { path = \"${RF_PATHS[${pkg}]}\" }|" \
			"${S}/Cargo.toml" || die
	done

	# Optional: same idea for other git sources if Cargo.lock / deps still try to fetch them.
	# e.g. filmcraft, zed-font-kit, wasm_thread, zed-xim — only if they appear as git= in
	# this tree’s Cargo.toml files and still fail offline.

	einfo "patch.crates-io after rewrite:"
	sed -n '/^\[patch\.crates-io\]/,/^\[/{p}' "${S}/Cargo.toml" || true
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
	# See also
	# https://github.com/gelenmedya/rustyfiles/blob/v1.3.4/packaging/linux/build-deb.sh
	# https://github.com/gelenmedya/rustyfiles/blob/v1.3.4/packaging/linux/build-rpm.sh#L16
	local args=(
		#--locked		 # Disabled to allow lockfile update
		-p "rf-app"
		--bin "rustyfiles"
	)
	cargo_src_compile "${args[@]}"
}

src_install() {
	exeinto "/usr/bin"
	doexe "target/release/rustyfiles"

	insinto "/usr/share/applications"
	doins "${S}/packaging/linux/rustyfiles.desktop"

	insinto "/usr/share/icons/hicolor/256x256/apps"
	doins "crates/rf-app/assets/rustyfiles.png"

	insinto "/usr/share/icons/hicolor/scalable/apps"
	doins "crates/rf-app/assets/rustyfiles.svg"

	insinto "/usr/share/doc/${P}"
	doins "packaging/linux/copyright"

	use doc && einstalldocs
	docinto "licenses"
	dodoc "LICENSE"
	dodoc "THIRD-PARTY-NOTICES.md"

	# Copy all the licenses, copyright notices, readmes
        LCNR_SOURCE="${WORKDIR}/cargo_home/gentoo"
        LCNR_TAG="third_party"
	lcnr_install_files
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
# OILEDMACHINE-OVERLAY-TEST:  PASSED 1.3.4 (interactive, 20261224)
