# Copyright 2024-2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# U26

# This file used AI suggestions.
# Use upstream's Cargo.toml, Cargo.lock.  Do not delete Cargo.toml and update it.

MY_PN="Arke"
MY_P="${MY_PN}-${PV}"

inherit secure-version

CARGO_LOCK_CHECKSUM="2b6d38056567f86e56693f8aecdce3e4f8dd28bf871baa56090af4c74b7ddb41e23b5fec410b21ce6415a1b52098a60425540d6d09fc4bae001e56c558a580f6"
CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"
RUST_MAX_VER="${RUST_LLVM_LIVE_PV}"
RUST_MIN_VER="${RUST_LLVM_LIVE_PV}"
RUST_PV="${RUST_MAX_VER}"
RUSTFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"

declare -A GIT_CRATES=(
)

DISABLED_CRATES="
arke-app-0.15.0
arke-core-0.0.0
arke-formats-0.0.0
arke-indexd-0.15.0
arke-lang-0.0.0
arke-notes-0.0.0
arke-platform-0.0.0
arke-remote-0.0.0
arke-ui-0.0.0
arke-video-0.0.0
arke-video-host-0.0.0
genfiles-0.0.0
genicon-0.0.0
xtask-0.0.0
"

# From "./convert-cargo-lock.sh 0.15.0 0.15.0"
CRATES="
accesskit-0.24.1
accesskit_atspi_common-0.19.1
accesskit_consumer-0.38.0
accesskit_macos-0.26.3
accesskit_unix-0.22.1
accesskit_windows-0.34.0
addr2line-0.27.1
adler2-2.0.1
aead-0.6.1
aes-0.8.4
aes-0.9.4
aes-gcm-0.11.1
ahash-0.8.12
aho-corasick-1.1.5
aligned-0.4.3
aligned-vec-0.6.4
alloca-0.4.0
allocator-api2-0.2.21
alloc-no-stdlib-2.0.4
alloc-stdlib-0.2.4
android_system_properties-0.1.6
anes-0.1.6
annotate-snippets-0.12.17
anstream-1.0.0
anstyle-1.0.14
anstyle-parse-1.0.0
anstyle-query-1.1.5
anstyle-wincon-3.0.11
anyhow-1.0.104
arbitrary-1.5.0
arc-swap-1.9.4
arg_enum_proc_macro-0.3.4
argon2-0.6.0
arraydeque-0.5.1
arrayref-0.3.9
arrayvec-0.7.8
ash-0.38.0+1.3.281
ashpd-0.13.13
as-raw-xcb-connection-1.0.1
as-slice-0.2.1
async-broadcast-0.7.2
async-channel-2.5.0
async-executor-1.14.1
async-fs-2.2.0
async-io-2.6.0
async-lock-3.5.0
async-net-2.0.0
async-process-2.5.0
async-recursion-1.2.0
async-signal-0.2.14
async-task-4.7.1
async-trait-0.1.92
atomic-0.5.3
atomic_refcell-0.1.14
atomic-waker-1.1.2
atspi-0.29.0
atspi-common-0.13.0
atspi-proxies-0.13.0
autocfg-1.5.1
av1-grain-0.2.5
avif-serialize-0.8.9
av-scenechange-0.14.1
backtrace-0.3.77
base16ct-1.0.0
base62-2.2.6
base64-0.22.1
base64-0.23.1
base64ct-1.8.3
bcrypt-pbkdf-0.11.0
bit_field-0.10.3
bitflags-1.3.2
bitflags-2.13.2
bit-set-0.10.0
bit-set-0.11.1
bitstream-io-4.10.0
bit-vec-0.10.1
bit-vec-0.9.1
blake2-0.11.0
block-0.1.6
block2-0.5.1
block2-0.6.2
block-buffer-0.10.4
block-buffer-0.12.1
blocking-1.7.0
block-padding-0.3.3
block-padding-0.4.2
blowfish-0.10.0
borsh-1.8.1
borsh-derive-1.8.1
brotli-decompressor-5.0.3
bstr-1.13.1
built-0.8.1
bumpalo-3.20.3
bytemuck-1.25.2
bytemuck_derive-1.12.1
byteorder-1.5.0
byteorder-lite-0.1.0
bytes-1.12.1
bzip2-0.6.1
calloop-0.14.5
calloop-wayland-source-0.4.1
cast-0.3.0
cbc-0.1.2
cbc-0.2.1
cbindgen-0.28.0
cc-1.11.1
c-enum-0.2.3
cfg_aliases-0.2.2
cfg-expr-0.20.11
cfg-if-1.0.5
chacha20-0.10.2
chrono-0.4.45
ciborium-0.2.2
ciborium-io-0.2.2
ciborium-ll-0.2.2
cipher-0.4.4
cipher-0.5.2
clap-4.6.7
clap_builder-4.6.7
clap_lex-1.1.1
cmov-0.5.4
cocoa-0.25.0
cocoa-foundation-0.1.2
codespan-reporting-0.13.1
colorchoice-1.0.5
color_quant-1.1.0
combine-4.6.9
concurrent-queue-2.5.0
console_error_panic_hook-0.1.7
constant_time_eq-0.6.1
const-oid-0.10.3
const-random-0.1.18
const-random-macro-0.1.16
convert_case-0.10.0
convert_case-0.11.0
core_detect-1.0.0
core-foundation-0.10.1
core-foundation-0.9.4
core-foundation-sys-0.8.7
core-graphics-0.23.2
core-graphics-0.24.0
core-graphics-helmer-fork-0.24.0
core-graphics-types-0.1.3
core-graphics-types-0.2.0
core_maths-0.1.1
core-text-21.0.0
cosmic-text-0.19.0
cpubits-0.1.1
cpufeatures-0.2.17
cpufeatures-0.3.1
crc32fast-1.5.5
criterion-0.8.2
criterion-plot-0.8.2
crossbeam-deque-0.8.8
crossbeam-epoch-0.9.21
crossbeam-queue-0.3.14
crossbeam-utils-0.8.23
crunchy-0.2.4
crypto-bigint-0.7.11
crypto-common-0.1.7
crypto-common-0.2.2
crypto-primes-0.7.2
ct-codecs-1.1.8
ctor-1.0.13
ctr-0.10.1
ctutils-0.4.8
curve25519-dalek-5.1.0
curve25519-dalek-derive-0.1.1
dashmap-6.2.1
data-encoding-2.11.1
data-url-0.3.2
deflate64-0.1.12
defmt-1.2.0
defmt-macros-1.2.0
defmt-parser-1.1.0
delegate-0.13.5
der-0.8.3
deranged-0.5.9
derive_more-2.1.1
derive_more-impl-2.1.1
des-0.9.0
digest-0.10.7
digest-0.11.3
dirs-5.0.1
dirs-sys-0.4.1
dispatch-0.2.0
dispatch2-0.3.1
displaydoc-0.2.7
dlib-0.5.3
document-features-0.2.12
downcast-rs-1.2.1
dunce-1.0.5
dwrote-0.11.5
dyn-clone-1.0.20
ecb-0.2.1
ecdsa-0.17.1
ed25519-3.0.0
ed25519-dalek-3.0.0
either-1.19.0
elliptic-curve-0.14.3
embed-resource-3.0.12
encoding_rs-0.8.44
encoding_rs_io-0.1.8
endi-1.1.1
enum_dispatch-0.3.13
enumflags2-0.7.12
enumflags2_derive-0.7.12
enumn-0.1.14
env_filter-2.0.0
env_logger-0.11.11
equator-0.4.2
equator-macro-0.4.2
equivalent-1.0.3
errno-0.3.14
etagere-0.2.15
euclid-0.22.14
event-listener-5.4.2
event-listener-strategy-0.5.4
exr-1.74.2
fastrand-2.5.0
fax-0.2.7
fdeflate-0.3.7
ff-0.14.0
fiat-crypto-0.3.0
filedescriptor-0.8.3
filetime-0.2.29
find-msvc-tools-0.1.15
fixedbitset-0.5.7
flate2-1.1.11
float-cmp-0.9.0
float-ord-0.3.2
flume-0.12.0
fnv-1.0.7
foldhash-0.2.0
fontconfig-parser-0.5.8
fontdb-0.23.0
font-types-0.11.3
font-types-0.12.7
foreign-types-0.5.0
foreign-types-macros-0.2.4
foreign-types-shared-0.3.1
form_urlencoded-1.2.3
freetype-sys-0.20.1
futures-0.3.34
futures-channel-0.3.34
futures-concurrency-7.7.1
futures-core-0.3.34
futures-executor-0.3.34
futures-io-0.3.34
futures-lite-2.6.1
futures-macro-0.3.34
futures-sink-0.3.34
futures-task-0.3.34
futures-util-0.3.34
generic-array-0.14.7
generic-array-1.4.5
gethostname-1.1.0
getrandom-0.2.17
getrandom-0.3.4
getrandom-0.4.3
ghash-0.6.0
gif-0.14.2
gimli-0.34.0
gio-sys-0.22.11
gl_generator-0.14.0
glib-0.22.11
glib-macros-0.22.11
glib-sys-0.22.11
glob-0.3.4
globset-0.4.21
globwalk-0.8.1
gloo-timers-0.4.0
glow-0.17.0
glutin_wgl_sys-0.6.1
gobject-sys-0.22.9
gpu-allocator-0.28.0
gpui-pre-0.3.14
gpui-pre-apple-0.3.14
gpui-pre-bench-metrics-0.3.14
gpui-pre-collections-0.3.14
gpui-pre-derive-refineable-0.3.14
gpui-pre-http-client-0.3.14
gpui-pre-ios-0.3.14
gpui-pre-linux-0.3.14
gpui-pre-macos-0.3.14
gpui-pre-macros-0.3.14
gpui-pre-platform-0.3.14
gpui-pre-refineable-0.3.14
gpui-pre-scheduler-0.3.14
gpui-pre-shared-string-0.3.14
gpui-pre-sum-tree-0.3.14
gpui-pre-util-0.3.14
gpui-pre-web-0.3.14
gpui-pre-wgpu-0.3.14
gpui-pre-windows-0.3.14
gpui-pre-ztracing-0.3.14
gpui-pre-ztracing-macro-0.3.14
granit-parser-1.3.0
group-0.14.0
gstreamer-0.25.4
gstreamer-app-0.25.2
gstreamer-app-sys-0.25.4
gstreamer-audio-0.25.4
gstreamer-audio-sys-0.25.4
gstreamer-base-0.25.4
gstreamer-base-sys-0.25.4
gstreamer-pbutils-0.25.4
gstreamer-pbutils-sys-0.25.4
gstreamer-sys-0.25.4
gstreamer-video-0.25.4
gstreamer-video-sys-0.25.4
half-2.7.1
harfrust-0.5.2
hash32-0.3.1
hashbrown-0.14.5
hashbrown-0.16.1
hashbrown-0.17.1
heapless-0.9.3
heck-0.4.1
heck-0.5.0
hermit-abi-0.5.3
hex-0.4.3
hex-literal-1.1.0
hkdf-0.12.4
hkdf-0.13.0
hmac-0.12.1
hmac-0.13.0
http-1.5.0
httparse-1.10.1
http-body-1.1.0
hybrid-array-0.4.15
iana-time-zone-0.1.65
iana-time-zone-haiku-0.1.2
ico-0.6.0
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
ignore-0.4.34
image-0.25.10
imagesize-0.14.0
imagesize-0.15.0
image-webp-0.2.4
imgref-1.12.3
indexmap-2.14.2
inotify-0.11.5
inotify-sys-0.1.8
inout-0.1.4
inout-0.2.6
interpolate_name-0.2.4
inventory-0.3.25
is-docker-0.2.0
is_terminal_polyfill-1.70.2
is-wsl-0.4.0
itertools-0.11.0
itertools-0.13.0
itertools-0.14.0
itertools-0.15.0
itoa-1.0.18
jiff-0.2.39
jiff-core-0.1.2
jiff-static-0.2.39
jni-0.22.4
jni-macros-0.22.4
jni-sys-0.3.1
jni-sys-0.4.1
jni-sys-macros-0.4.1
jobserver-0.1.35
jpeg-decoder-0.3.2
js-sys-0.3.107
keccak-0.2.2
kem-0.3.0
khronos_api-3.1.0
khronos-egl-6.0.0
kqueue-1.2.1
kqueue-sys-1.1.2
ksni-0.3.8
kstring-2.0.5
kurbo-0.13.1
lazy_static-1.5.1
lebe-0.5.3
libbz2-rs-sys-0.2.6
libc-0.2.191
libfuzzer-sys-0.4.13
libloading-0.8.9
libm-0.2.16
libredox-0.1.25
linebender_resource_handle-0.1.1
link-section-0.19.3
linktime-proc-macro-0.2.3
linux-raw-sys-0.12.1
litemap-0.8.3
litrs-1.0.1
lock_api-0.4.14
log-0.4.35
loop9-0.1.5
lopdf-0.47.0
lyon_geom-1.0.20
lyon_path-1.0.19
lzma-rust2-0.25.0
mach2-0.6.0
mac-notification-sys-0.6.15
malloc_buf-0.0.6
maybe-rayon-0.1.1
md-5-0.10.6
md-5-0.11.0
md5-0.8.1
memchr-2.8.3
memmap2-0.9.12
memoffset-0.9.1
minisign-0.7.9
minisign-verify-0.2.5
miniz_oxide-0.8.9
miniz_oxide-0.9.1
mio-1.2.4
ml-kem-0.3.4
module-lattice-0.2.4
moxcms-0.8.1
muldiv-1.0.1
multiversion_no_op-1.0.0
naga-30.0.1
naga-types-30.0.1
ndk-sys-0.6.0+11769913
new_debug_unreachable-1.0.6
nix-0.31.3
nix-0.32.0
nohash-hasher-0.2.0
nom-8.0.0
noop_proc_macro-0.3.0
normpath-1.5.2
no_std_io2-0.9.4
notify-8.2.2
notify-rust-4.18.2
notify-types-2.2.0
ntapi-0.4.3
nucleo-0.5.0
nucleo-matcher-0.3.1
num-0.4.3
num-bigint-0.4.8
num-bigint-0.5.1
num-bigint-dig-0.9.1
num-complex-0.4.6
num-conv-0.2.2
num_cpus-1.17.0
num-derive-0.4.2
num-integer-0.1.47
num-iter-0.1.46
num-rational-0.4.2
num-traits-0.2.19
objc-0.2.7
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
objc_exception-0.1.2
objc-foundation-0.1.1
objc_id-0.1.1
objc-sys-0.3.5
object-0.40.0
once_cell-1.21.4
once_cell_polyfill-1.70.2
oo7-0.6.0
oorandom-11.1.5
open-5.4.1
openssl-probe-0.2.2
option-ext-0.2.0
option-operations-0.6.1
ordered-float-5.5.1
ordered-stream-0.2.0
p256-0.14.0
p384-0.14.0
p521-0.14.1
pageant-0.2.5
page_size-0.6.0
parking-2.2.1
parking_lot-0.12.5
parking_lot_core-0.9.12
password-hash-0.6.1
paste-1.0.15
pastey-0.1.1
pastey-0.2.3
pathfinder_geometry-0.5.1
pathfinder_simd-0.5.6
pbkdf2-0.12.2
pbkdf2-0.13.0
pem-rfc7468-1.0.0
percent-encoding-2.3.2
perf-event2-0.7.4
perf-event-data-0.1.8
perf-event-open-sys2-5.0.6
phc-0.6.1
phf-0.13.1
phf_generator-0.13.1
phf_macros-0.13.1
phf_shared-0.13.1
pico-args-0.5.0
pin-project-1.1.13
pin-project-internal-1.1.13
pin-project-lite-0.2.17
piper-0.2.5
pkcs1-0.8.0
pkcs5-0.8.1
pkcs8-0.11.0
pkg-config-0.3.34
plotters-0.3.7
plotters-backend-0.3.7
plotters-svg-0.3.7
png-0.17.16
png-0.18.1
polling-3.11.0
pollster-0.2.5
pollster-0.4.0
poly1305-0.9.1
polycool-0.4.0
polyval-0.7.3
portable-atomic-1.15.0
portable-atomic-util-0.2.8
postage-0.5.0
potential_utf-0.1.6
powerfmt-0.2.1
ppmd-rust-1.5.2
ppv-lite86-0.2.21
presser-0.3.1
primefield-0.14.0
primeorder-0.14.0
proc-macro2-1.0.107
proc-macro-crate-3.5.0
profiling-1.0.18
profiling-procmacros-1.0.18
proptest-1.12.0
proptest-macro-0.6.0
pulldown-cmark-0.13.6
pulp-0.22.3
pulp-wasm-simd-flag-0.1.1
pxfm-0.1.30
qoi-0.4.1
quick-error-1.2.3
quick-error-2.0.1
quick-xml-0.41.0
quick-xml-0.42.0
quote-1.0.47
rand-0.10.3
rand-0.8.8
rand-0.9.5
rand_chacha-0.3.1
rand_chacha-0.9.0
rand_core-0.10.1
rand_core-0.6.4
rand_core-0.9.5
rand_xorshift-0.5.0
range-alloc-0.1.5
rangemap-1.8.0
rav1e-0.8.1
ravif-0.13.0
raw-cpuid-11.6.0
raw-window-handle-0.6.2
raw-window-metal-1.1.0
rayon-1.12.0
rayon-core-1.13.0
read-fonts-0.37.0
read-fonts-0.41.0
reborrow-0.5.5
redox_syscall-0.5.18
redox_users-0.4.6
ref-cast-1.0.27
ref-cast-impl-1.0.27
r-efi-5.3.0
r-efi-6.0.0
regex-1.13.1
regex-automata-0.4.18
regex-syntax-0.8.11
renderdoc-sys-1.1.0
resvg-0.46.0
resvg-0.49.0
rfc6979-0.6.0
rgb-0.8.53
ring-0.17.14
roxmltree-0.20.0
roxmltree-0.21.2
rpassword-7.5.5
rsa-0.10.0
rtoolbox-0.0.6
russh-0.65.2
russh-cryptovec-0.62.0
russh-sftp-3.0.1
russh-util-0.52.0
rustc-demangle-0.1.28
rustc-hash-1.1.0
rustc-hash-2.1.3
rustc_version-0.4.1
rust-i18n-4.2.4
rust-i18n-macro-4.2.4
rust-i18n-support-4.2.4
rustix-1.1.6
rustls-0.23.47
rustls-native-certs-0.8.5
rustls-pki-types-1.16.0
rustls-platform-verifier-0.7.1
rustls-platform-verifier-android-0.2.0
rustls-webpki-0.103.17
rustversion-1.0.23
rustybuzz-0.20.1
rusty-fork-0.3.1
ruzstd-0.9.1
ryu-1.0.23
salsa20-0.10.2
salsa20-0.11.0
same-file-1.0.6
schannel-0.1.30
schemars-1.2.3
schemars_derive-1.2.3
scoped-tls-1.0.1
scopeguard-1.2.0
screencapturekit-0.2.8
screencapturekit-sys-0.2.8
scrypt-0.11.0
scrypt-0.12.0
seahash-4.1.0
sec1-0.8.1
security-framework-3.7.0
security-framework-sys-2.17.0
self_cell-1.3.0
semver-1.0.28
serde-1.0.229
serde_bytes-0.11.19
serde_core-1.0.229
serdect-0.4.3
serde_derive-1.0.229
serde_derive_internals-0.30.0
serde_json-1.0.157
serde_repr-0.1.21
serde-saphyr-1.3.0
serde_spanned-0.6.9
serde_spanned-1.1.3
serde_urlencoded-0.7.1
sevenz-rust2-0.25.0
sha1-0.11.0
sha1_smol-1.0.1
sha2-0.10.9
sha2-0.11.1
sha3-0.12.0
shake-0.1.0
shlex-2.0.1
signal-hook-registry-1.4.8
signature-3.0.0
simd-adler32-0.3.10
simd_cesu8-1.2.0
simd_helpers-0.1.0
simdutf8-0.1.5
simplecss-0.2.2
siphasher-1.0.4
skrifa-0.40.0
skrifa-0.44.0
slab-0.4.12
slotmap-1.1.1
smallvec-1.16.5
smol-2.0.2
smol_str-0.3.7
socket2-0.6.5
spin-0.10.1
spin-0.9.9
spirv-0.4.0+sdk-1.4.341.0
spki-0.8.1
sponge-cursor-0.1.0
ssh-cipher-0.3.0
ssh-encoding-0.3.0
ssh-key-0.7.0-rc.12
stable_deref_trait-1.2.1
static_assertions-1.1.0
strict-num-0.1.1
stringprep-0.1.5
strum-0.28.0
strum_macros-0.28.0
subtle-2.6.1
svg_fmt-0.4.5
svgtypes-0.16.2
swash-0.2.10
syn-2.0.119
syn-3.0.9
synstructure-0.14.0
sysinfo-0.31.4
sys-locale-0.3.2
system-deps-9.0.1
taffy-0.15.1
tao-core-video-sys-0.2.0
tar-0.4.46
target-lexicon-0.13.5
task-local-0.1.1
tauri-winrt-notification-0.8.1
tempfile-3.27.0
termcolor-1.4.1
thiserror-1.0.69
thiserror-2.0.21
thiserror-impl-1.0.69
thiserror-impl-2.0.21
tiff-0.11.3
time-0.3.55
time-core-0.1.9
tiny-keccak-2.0.2
tiny-skia-0.11.4
tiny-skia-0.12.0
tiny-skia-path-0.11.4
tiny-skia-path-0.12.0
tinystr-0.8.5
tinytemplate-1.2.1
tinyvec-1.13.3
tokio-1.54.1
tokio-macros-2.7.2
tokio-util-0.7.20
toml-0.8.23
toml-1.2.1+spec-1.1.0
toml_datetime-0.6.11
toml_datetime-1.1.3+spec-1.1.0
toml_edit-0.22.27
toml_edit-0.25.19+spec-1.1.0
toml_parser-1.1.5+spec-1.1.0
toml_write-0.1.2
toml_writer-1.2.0+spec-1.1.0
tracing-0.1.44
tracing-attributes-0.1.31
tracing-core-0.1.36
triomphe-0.1.17
ttf-parser-0.25.1
twox-hash-2.1.5
typed-path-0.13.0
typenum-1.20.1
uds_windows-1.2.1
unarray-0.1.4
unicase-2.10.0
unicode-bidi-0.3.18
unicode-bidi-mirroring-0.4.0
unicode-ccc-0.4.0
unicode-ident-1.0.27
unicode-linebreak-0.1.5
unicode-normalization-0.1.26
unicode-properties-0.1.5
unicode-script-0.5.9
unicode-segmentation-1.13.3
unicode-vo-0.1.0
unicode-width-0.2.3
universal-hash-0.6.1
untrusted-0.9.0
ureq-3.5.2
ureq-proto-0.7.1
url-2.5.9
usvg-0.46.0
usvg-0.49.0
utf8_iter-1.1.0
utf8parse-0.2.2
utf8-zero-0.8.1
utf_types-1.0.0
uuid-1.29.1
version_check-0.9.5
version-compare-0.2.1
v_frame-0.3.9
vswhom-0.1.0
vswhom-sys-0.1.3
wait-timeout-0.2.1
waker-fn-1.2.0
walkdir-2.5.0
wasi-0.11.1+wasi-snapshot-preview1
wasip2-1.0.4+wasi-0.2.12
wasm-bindgen-0.2.130
wasm-bindgen-futures-0.4.80
wasm-bindgen-macro-0.2.130
wasm-bindgen-macro-support-0.2.130
wasm-bindgen-shared-0.2.130
wasm_thread-0.3.3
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
web-sys-0.3.107
web-time-1.1.0
weezl-0.1.12
weezl-0.2.1
wgpu-30.0.1
wgpu-core-30.0.1
wgpu-core-deps-apple-30.0.1
wgpu-core-deps-emscripten-30.0.1
wgpu-core-deps-wasm-30.0.1
wgpu-core-deps-windows-linux-android-30.0.1
wgpu-hal-30.0.1
wgpu-naga-bridge-30.0.1
wgpu-types-30.0.1
which-8.0.6
winapi-0.3.9
winapi-i686-pc-windows-gnu-0.4.0
winapi-util-0.1.11
winapi-x86_64-pc-windows-gnu-0.4.0
windows-0.57.0
windows-0.61.3
windows-0.62.2
windows_aarch64_gnullvm-0.48.5
windows_aarch64_gnullvm-0.52.6
windows_aarch64_msvc-0.48.5
windows_aarch64_msvc-0.52.6
windows-capture-1.5.0
windows-collections-0.2.0
windows-collections-0.3.2
windows-core-0.57.0
windows-core-0.61.2
windows-core-0.62.2
windows-future-0.2.1
windows-future-0.3.2
windows_i686_gnu-0.48.5
windows_i686_gnu-0.52.6
windows_i686_gnullvm-0.52.6
windows_i686_msvc-0.48.5
windows_i686_msvc-0.52.6
windows-implement-0.57.0
windows-implement-0.60.2
windows-interface-0.57.0
windows-interface-0.59.3
windows-link-0.1.3
windows-link-0.2.1
windows-numerics-0.2.0
windows-numerics-0.3.1
windows-registry-0.6.1
windows-result-0.1.2
windows-result-0.3.4
windows-result-0.4.1
windows-strings-0.4.2
windows-strings-0.5.1
windows-sys-0.48.0
windows-sys-0.52.0
windows-sys-0.61.2
windows-targets-0.48.5
windows-targets-0.52.6
windows-threading-0.1.0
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
x11-2.21.0
x11rb-0.13.2
x11rb-protocol-0.13.2
xattr-1.7.0
xcb-1.7.1
xcursor-0.3.11
xim-ctext-0.3.0
xim-parser-0.2.2
xkbcommon-0.8.0
xkeysym-0.2.1
xml-rs-0.8.29
xmlwriter-0.1.0
y4m-0.8.0
yazi-0.2.2
yeslogic-fontconfig-sys-6.0.1
yoke-0.8.4
yoke-derive-0.8.4
zbus-5.19.0
zbus-lockstep-0.5.2
zbus-lockstep-macros-0.5.2
zbus_macros-5.19.0
zbus_names-4.3.5
zbus_xml-5.2.1
zcheapstr-1.2.0
zed-font-kit-0.14.1-zed
zed-scap-0.0.8-zed
zed-xim-0.4.0-zed
zeno-0.3.3
zerocopy-0.8.63
zerocopy-derive-0.8.63
zerofrom-0.1.8
zerofrom-derive-0.1.8
zeroize-1.9.1
zeroize_derive-1.5.0
zerotrie-0.2.5
zerovec-0.11.9
zerovec-derive-0.11.7
zip-9.6.1
zlib-rs-0.6.8
zmij-1.0.23
zune-core-0.5.3
zune-inflate-0.2.54
zune-jpeg-0.5.15
zvariant-5.15.1
zvariant_derive-5.15.1
zvariant_utils-4.2.0
"

CHKL_TIMESTAMPS=(
	"app-arch/xz-utils-9999"
	"app-arch/zstd-9999"
	"dev-lang/rust-9999"
	"dev-lang/rust-bin-9999"
	"dev-libs/wayland-9999"
	"dev-util/vulkan-headers-9999"
	"dev-vcs/git-9999"		# maint
	"dev-vcs/git-9999-r1"		# master
	"dev-vcs/git-9999-r2"		# next
	"dev-vcs/git-9999-r3"		# seen
	"media-libs/alsa-lib-9999"
	"media-libs/fontconfig-9999"
	"media-libs/freetype-9999"
	"media-libs/vulkan-loader-9999"
	"net-misc/curl-9999"
	"x11-libs/libxcb-9999"
	"x11-libs/libxkbcommon-9999"
)

inherit cargo cflags-hardened chkl edo lcnr rust rustflags-hardened xdg

if [[ "${PV}" =~ "9999" || "${PV}" =~ "2026" ]] ; then
	EGIT_BRANCH="main"
	EGIT_CHECKOUT_DIR="${WORKDIR}/${P}"
	EGIT_REPO_URI="https://github.com/Koimsurai/Arke.git"
	FALLBACK_COMMIT="b5cf70eb8de11f808218fb048af3ad75736f0d2c"
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	inherit git-r3
	S="${WORKDIR}/${P}"
else
	#KEYWORDS="~amd64 ~arm64" # Not final yet
	S="${WORKDIR}/${MY_PN}-${PV}"
	SRC_URI+="
https://github.com/Koimsurai/Arke/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
	"
fi
SRC_URI+="
$(cargo_crate_uris ${CRATES})
"

DESCRIPTION="A fast, beautiful file explorer that never makes you wait."
HOMEPAGE="
	https://github.com/Koimsurai/Arke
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
	icu
	ISC
	FTL
	GPL-2
	LGPL-2.1+
	MIT
	MIT-0
	MPL-2.0
	public-domain
	Unicode-3.0
	Unicode-DFS-2016
	ZLIB
	|| (
		MIT
		Unlicense
	)
	|| (
		GPL-2+
		LGPL-2.1+
		MPL-1.1
	)
"
# all-rights-reserved MIT - cargo_home/gentoo/deflate64-0.1.12/LICENSE
# all-rights-reserved MIT - cargo_home/gentoo/uds_windows-1.2.1/LICENSE
# APSL-2 - cargo_home/gentoo/security-framework-3.7.0/THIRD_PARTY
# BSD - cargo_home/gentoo/tiny-skia-path-0.12.0/LICENSE
# BSD-1 - cargo_home/gentoo/fiat-crypto-0.3.0/LICENSE-BSD-1
# BSD-2 - cargo_home/gentoo/arrayref-0.3.9/LICENSE
# BZIP2 - cargo_home/gentoo/libbz2-rs-sys-0.2.6/LICENSE
# CC0-1.0 - cargo_home/gentoo/tiny-keccak-2.0.2/LICENSE
# CDLA-Permissive-2.0 - cargo_home/gentoo/webpki-roots-1.0.12/LICENSE
# custom - cargo_home/gentoo/wayland-protocols-plasma-0.3.12/plasma-wayland-protocols/LICENSES/MIT-CMU.txt
# ISC, MIT - cargo_home/gentoo/minisign-0.7.9/LICENSE
# icu, Unicode-3.0 - cargo_home/gentoo/zerofrom-derive-0.1.8/LICENSE
# FTL - cargo_home/gentoo/freetype-sys-0.20.1/freetype2/docs/FTL.TXT
# GPL-2 - cargo_home/gentoo/freetype-sys-0.20.1/freetype2/docs/GPLv2.TXT
# GPL-2 - cargo_home/gentoo/spellbook-0.4.2/vendor/en_US/license.txt
# LGPL-2.1+ - cargo_home/gentoo/wayland-protocols-plasma-0.3.12/plasma-wayland-protocols/LICENSES/LGPL-2.1-or-later.txt
# MPL-2.0 - cargo_home/gentoo/nucleo-0.5.0/LICENSE
# || ( MIT Unlicense ) - ./cargo_home/gentoo/jiff-0.2.38/COPYING
# || ( GPL-2+ LGPL-2.1+ MPL-1.1 ) - cargo_home/gentoo/spellbook-0.4.2/tests/legacy/license.hunspell
# public-domain - cargo_home/gentoo/tiff-0.11.3/tests/benches/README.md
# The distro's MIT license template does not have all rights reserved.
LICENSE="
	${CARGO_CRATE_LICENSES}
	AGPL-3
"
RESTRICT="mirror" # Speed up downloads
SLOT="0"
IUSE+="
doc wayland X
ebuild_revision_2
"
# We are tracking the Deb deps set from https://github.com/Koimsurai/Arke/blob/v0.15.0/packaging/linux/build-deps.sh
RDEPEND+="
	>=app-misc/ca-certificates-${CA_CERTIFICATES_PV}:=
	>=media-libs/fontconfig-${FONTCONFIG_PV}:=
	>=media-libs/freetype-${FREETYPE_PV}:=
	>=sys-libs/glibc-${GLIBC_PV}:=
	>=x11-libs/libxcb-${LIBXCB_PV}:=
	>=x11-libs/libxkbcommon-${LIBXKBCOMMON_PV}:=[wayland?,X?]
	>=app-arch/xz-utils-${XZ_UTILS_PV}:=
	>=app-arch/zstd-${ZSTD_PV}:=
	>=dev-libs/wayland-${WAYLAND_PV}:=
	>=media-libs/alsa-lib-${ALSA_LIB_PV}:=
	>=media-libs/gstreamer-${GSTREAMER_PV}:=
	>=media-libs/gst-plugins-base-${GSTREAMER_PV}:=
	>=media-libs/vulkan-loader-${VULKAN_PV}:=
	>=x11-libs/libX11-${LIBX11_PV}:=
"
DEPEND+="
	${RDEPEND}
	>=dev-util/vulkan-headers-${VULKAN_PV}:=
"

# build-essential is equivalent to gcc[cxx], glibc, make, dpkg
BDEPEND+="
	>=dev-vcs/git-${GIT_PV}
	>=net-misc/curl-${CURL_PV}
	dev-build/make
	sys-devel/gcc:=[cxx]
	virtual/pkgconfig
	|| (
		dev-lang/rust:${RUST_PV}
		dev-lang/rust-bin:${RUST_PV}
	)
"
DOCS=(
	"CHANGELOG.md"
	"CHANGELOG.zh-CN.md"
	"CHANGELOG.zh-TW.md"
	"README.de.md"
	"README.es.md"
	"README.fr.md"
	"README.ja.md"
	"README.ko.md"
	"README.md"
	"README.pt-BR.md"
	"README.ru.md"
	"README.zh-CN.md"
	"README.zh-TW.md"
)

pkg_setup() {
ewarn "Code quality (Linux port):  experimental (beta / preview)"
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

src_configure() {
	chkl_check_many_timestamps
	export CARGO_TERM_VERBOSE="true"
	cflags-hardened_append							# For *-sys crates
	rustflags-hardened_append						# For CET/Retpoline, int overflow mitigation
	RUSTFLAGS+=" -Z allow-partial-mitigations=stack-protector"		# Make error non-fatal
	export RUSTFLAGS
	cargo_src_configure
}

get_build_arch() {
	if use amd64 ; then
		echo "x86_64-unknown-linux-gnu"
	elif use arm64 ; then
		echo "aarch64-unknown-linux-gnu"
	else
eerror "ARCH is not supported."
eerror "ARCH:  ${ARCH}"
		die
	fi
}

src_compile() {
	local arch=$(get_build_arch)
	cd "${S}" || die
	export ARKE_UNPORTED=1
einfo "Building arke"
	cargo_src_compile -p "arke-app" --bin "arke" --target "${arch}"
einfo "Building arke-video-host"
	cargo_src_compile -p "arke-video-host" --bin "arke-video-host" --target "${arch}"
}

get_install_arch() {
	if use amd64 ; then
		echo "x86_64"
	elif use arm64 ; then
		echo "aarch64"
	else
eerror "ARCH is not supported."
eerror "ARCH:  ${ARCH}"
		die
	fi
}

src_install() {
	local app_id="io.github.koimsurai.Arke"

	local arch=$(get_install_arch)
	local program="target/${arch}-unknown-linux-gnu/release/arke"

	exeinto "/usr/bin"
	doexe "${program}"

	exeinto "/usr/bin"
	doexe "target/${arch}-unknown-linux-gnu/release/arke-video-host"

	"${program}" --desktop-entry > "${T}/entry.desktop"
	insinto "/usr/share/applications"
	newins "${T}/entry.desktop" "${app_id}.desktop"

	"${program}" --polkit-policy > "${T}/arke.policy"
	insinto "/usr/share/polkit-1/actions"
	newins "${T}/arke.policy" "${app_id}.policy"

	local version="${PV}"
	local epoch=$(date +%s)
	local release_date=$(date -u -d "@${epoch}" "+%Y-%m-%d")
	sed -e "s/@VERSION@/${version}/" -e "s/@DATE@/${release_date}/" \
		"packaging/linux/${app_id}.metainfo.xml" \
			> \
		"${T}/${app_id}.metainfo.xml"

	insinto "/usr/share/metainfo"
	doins "${T}/${app_id}.metainfo.xml"

	local sizes=(
		48
		128
		256
	)
	for size in ${sizes[@]} ; do
		insinto "/usr/share/icons/hicolor/${size}x${size}/apps"
		newins "packaging/linux/icons/arke-${size}.png" "${app_id}.png"
	done

	insinto "/usr/share/icons/hicolor/scalable/apps"
	newins "crates/app/assets/brand/arke.svg" "${app_id}.svg"

	use doc && einstalldocs
	docinto "licenses"
	dodoc "LICENSE"
	dodoc "NOTICE"
	dodoc "THIRD_PARTY_LICENSES.md"
	dodoc "THIRD_PARTY_NOTICES.md"
	dodoc "TRADEMARK.md"

	# Copy all the licenses, copyright notices, readmes
        LCNR_SOURCE="${WORKDIR}/cargo_home/gentoo"
        LCNR_TAG="third_party"
	lcnr_install_files
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
# OILEDMACHINE-OVERLAY-TEST:  PASSED 1.15.0 (interactive, 20261225)
