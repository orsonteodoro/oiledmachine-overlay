# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit secure-version

CARGO_LOCK_CHECKSUM="a4e89345de952f8d3d30cd88b2c228d0eaab1fa53e4333364ad6ba114b4205528adf0ab10122b39b9728a13c1764da831750c36d727ff6b029d7f9d462225e8d"
CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"
RUSTFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"

declare -A GIT_CRATES=(
# QA:  Rename finl_unicode_std to finl_unicode

[finl_unicode]="https://github.com/wez/finl_unicode;a1892f26245529f2ef3877a9ebd610c96cec07a6;finl_unicode-%commit%/" # 1.3.0
[harfruzz]="https://github.com/harfbuzz/harfruzz;e48881dd3315c1c6c1663fb4fc54dbd7136fbfec;harfrust-%commit%/" # 0.1.0
[xcb-imdkit]="https://github.com/wezterm/xcb-imdkit-rs;212330f7c6c37794d78061a773e8f4f9e4785bbb;xcb-imdkit-rs-%commit%/" # 0.3.0

)
XCB_IMDKIT_RS_COMMIT="212330f7c6c37794d78061a773e8f4f9e4785bbb" # Same as above
XCB_IMDKIT_COMMIT="44f5c8219bcae9e6afc2391dc50486efcf0bdf06"

DISABLED_CRATES="
async_ossl-0.1.0
codec-0.1.0
color-funcs-0.1.0
env-bootstrap-0.1.0
fontconfig-0.1.0
frecency-0.1.0
generate-bidi-0.1.0
harfbuzz_rust-0.0.0
lfucache-0.1.0
luahelper-0.1.0
mux-lua-0.1.0
procinfo-0.1.0
procinfo-funcs-0.1.0
promise-0.2.0
serde-funcs-0.1.0
share-data-0.1.0
spawn-funcs-0.1.0
ssh-funcs-0.1.0
sync-color-schemes-0.1.0
termwiz-0.24.0
termwiz-funcs-0.1.0
time-funcs-0.1.0
url-funcs-0.1.0
wezterm-0.1.0
wezterm-cell-0.1.0
wezterm-char-props-0.1.3
wezterm-client-0.1.0
wezterm-config-derive-0.1.0
wezterm-escape-parser-0.1.0
wezterm-font-0.1.0
wezterm-gui-0.1.0
wezterm-gui-subcommands-0.1.0
wezterm-mux-server-0.1.0
wezterm-mux-server-impl-0.1.0
wezterm-open-url-0.1.0
wezterm-surface-0.1.0
wezterm-term-0.1.0
wezterm-toast-notification-0.1.0
wezterm-uds-0.1.0
wezterm-version-0.1.0
window-funcs-0.1.0
"

CRATES="

addr2line-0.27.1
adler-1.0.2
adler2-2.0.1
adler32-1.2.0
ahash-0.8.17
aho-corasick-1.1.5
aligned-0.4.3
aligned-vec-0.6.4
allocator-api2-0.2.22
android_system_properties-0.1.7
anes-0.1.6
anstream-1.0.1
anstyle-1.0.15
anstyle-parse-1.0.1
anstyle-query-1.1.6
anstyle-wincon-3.0.12
anyhow-1.0.105
ar_archive_writer-0.5.5
arbitrary-1.5.0
arg_enum_proc_macro-0.3.4
arrayref-0.3.9
arrayvec-0.7.9
ash-0.38.0+1.3.281
as-raw-xcb-connection-1.0.1
assert_fs-1.1.4
as-slice-0.2.1
async-broadcast-0.7.2
async-channel-2.5.0
async-executor-1.14.1
async-fs-2.3.0
async-io-2.7.0
async-lock-3.5.0
async-net-2.0.0
async-process-2.6.0
async-recursion-1.2.0
async-signal-0.2.15
async-task-4.8.0
async-trait-0.1.92
atomic-waker-1.1.2
autocfg-1.5.2
av1-grain-0.2.5
avif-serialize-0.8.9
av-scenechange-0.14.1
az-1.3.0
backtrace-0.3.77
base64-0.22.1
base64-0.23.1
base91-0.1.0
battery-0.1.0
benchmarking-0.4.15
bintree-0.1.0
bit_field-0.10.4
bitflags-1.3.2
bitflags-2.13.2
bitflags-2.9.0
bit-set-0.8.0
bitstream-io-4.10.0
bit-vec-0.8.0
block-0.1.6
block2-0.6.2
block-buffer-0.10.4
blocking-1.7.0
bs58-0.5.1
bstr-1.14.0
built-0.8.1
bumpalo-3.20.4
bytemuck-1.23.0
bytemuck-1.25.2
bytemuck_derive-1.12.1
bytemuck_derive-1.9.3
byteorder-1.5.1
byteorder-lite-0.1.0
bytes-1.12.2
cairo-rs-0.18.5
cairo-sys-rs-0.18.0
camino-1.2.6
cassowary-0.3.0
cast-0.3.0
cc-1.15.0
cfg_aliases-0.2.2
cfg-if-1.0.5
cgl-0.3.2
chacha20-0.10.2
chrono-0.4.46
ciborium-0.2.2
ciborium-io-0.2.2
ciborium-ll-0.2.2
clap-4.6.10
clap_builder-4.6.10
clap_complete-4.6.12
clap_complete_fig-4.5.2
clap_derive-4.6.9
clap_lex-1.1.2
clipboard-win-5.5.0
cocoa-0.25.0
cocoa-foundation-0.1.2
codespan-reporting-0.12.0
colorchoice-1.0.6
colored-2.2.0
colorgrad-0.6.2
color_quant-1.1.0
concurrent-queue-2.5.0
config-0.1.0
core_detect-1.0.0
core-foundation-0.10.0
core-foundation-0.9.4
core-foundation-sys-0.8.7
core-graphics-0.23.2
core-graphics-0.24.0
core-graphics-types-0.1.3
core-graphics-types-0.2.0
core_maths-0.1.1
core-text-21.0.0
cpufeatures-0.2.17
cpufeatures-0.3.2
crc32fast-1.5.6
criterion-0.5.1
criterion-plot-0.5.0
crossbeam-0.8.5
crossbeam-channel-0.5.17
crossbeam-deque-0.8.8
crossbeam-epoch-0.9.21
crossbeam-queue-0.3.14
crossbeam-utils-0.8.23
crunchy-0.2.4
crypto-common-0.1.7
csscolorparser-0.6.2
cursor-icon-1.2.0
darling-0.24.1
darling_core-0.24.1
darling_macro-0.24.1
dary_heap-0.3.9
data-encoding-2.11.1
deltae-0.3.2
deranged-0.5.9
dhat-0.3.3
diff-0.1.13
difflib-0.4.0
digest-0.10.7
dirs-next-2.0.0
dirs-sys-next-0.1.2
dispatch2-0.3.1
displaydoc-0.2.7
dlib-0.5.3
dns-lookup-2.1.1
document-features-0.2.12
downcast-rs-1.2.1
dwrote-0.11.5
dyn-clone-1.0.20
either-1.19.0
embed-resource-1.8.0
emojis-0.6.4
encoding_rs-0.8.44
endi-1.1.1
enum-display-derive-0.1.1
enumflags2-0.7.12
enumflags2_derive-0.7.12
env_filter-2.1.0
env_home-0.1.0
env_logger-0.10.2
env_logger-0.11.13
equator-0.4.2
equator-macro-0.4.2
equivalent-1.0.3
erased-serde-0.4.12
errno-0.3.15
error-code-3.4.0
euclid-0.22.14
event-listener-5.4.2
event-listener-strategy-0.5.4
exr-1.74.3
fallible-iterator-0.3.0
fallible-streaming-iterator-0.1.9
fancy-regex-0.14.0
fastrand-2.5.0
fax-0.2.7
fdeflate-0.3.7
filedescriptor-0.8.3
filenamegen-0.2.8
filesystem-0.1.0
filetime-0.2.30
find-msvc-tools-0.1.18
fixed-1.31.0
fixedbitset-0.4.2
flate2-1.1.11
float-cmp-0.10.0
flume-0.11.1
fnv-1.0.7
foldhash-0.1.5
foldhash-0.2.0
font-types-0.9.0
foreign-types-0.3.2
foreign-types-0.5.0
foreign-types-macros-0.2.4
foreign-types-shared-0.1.1
foreign-types-shared-0.3.1
form_urlencoded-1.2.3
freetype-0.1.0
fsevent-sys-4.1.0
futures-0.3.34
futures-channel-0.3.34
futures-core-0.3.34
futures-executor-0.3.34
futures-io-0.3.34
futures-lite-2.7.0
futures-macro-0.3.34
futures-sink-0.3.34
futures-task-0.3.34
futures-timer-3.0.4
futures-util-0.3.34
generic-array-0.14.7
gethostname-0.5.0
getrandom-0.2.17
getrandom-0.3.4
getrandom-0.4.4
gif-0.14.2
gimli-0.34.1
git2-0.20.4
gl_generator-0.14.0
glium-0.35.0
glob-0.3.4
globset-0.4.22
globwalk-0.9.1
glow-0.16.0
glutin_wgl_sys-0.6.1
governor-0.5.1
gpu-alloc-0.6.2
gpu-allocator-0.27.0
gpu-alloc-types-0.3.1
gpu-descriptor-0.3.2
gpu-descriptor-types-0.2.0
guillotiere-0.6.2
h2-0.4.21
half-2.7.1
harfbuzz-0.1.0
hash32-0.3.1
hashbrown-0.12.3
hashbrown-0.14.5
hashbrown-0.15.5
hashbrown-0.16.1
hashbrown-0.17.2
hashlink-0.9.1
hdrhistogram-7.6.0
heapless-0.8.0
heck-0.5.0
hermit-abi-0.3.9
hermit-abi-0.5.3
hex-0.4.3
hexf-parse-0.2.1
hostname-0.4.2
http-1.6.0
httparse-1.10.1
http-body-1.1.0
http-body-util-0.1.5
http_req-0.11.1
humansize-2.1.3
humantime-2.4.0
hyper-1.13.1
hyper-rustls-0.27.11
hyper-tls-0.6.0
hyper-util-0.1.22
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
ident_case-1.0.1
idna-1.1.0
idna_adapter-1.2.2
ignore-0.4.35
image-0.25.10
image-webp-0.2.5
imgref-1.12.3
indexmap-1.9.3
indexmap-2.15.0
inotify-0.9.6
inotify-sys-0.1.8
interpolate_name-0.2.4
intrusive-collections-0.9.7
io-lifetimes-1.0.11
ipnet-2.12.3
is-terminal-0.4.17
is_terminal_polyfill-1.70.2
itertools-0.10.5
itertools-0.14.0
itoa-1.0.19
jiff-0.2.46
jiff-1.1.1
jiff-core-0.1.8
jiff-core-1.1.1
jiff-static-0.2.46
jiff-static-1.1.1
jiff-tzdb-0.1.10
jiff-tzdb-1.0.0
jiff-tzdb-platform-0.1.3
jiff-tzdb-platform-1.0.0
jni-sys-0.3.1
jni-sys-0.4.1
jni-sys-macros-0.4.1
jobserver-0.1.36
js-sys-0.3.107
k9-0.12.0
khronos_api-3.1.0
khronos-egl-6.0.0
kqueue-1.2.1
kqueue-sys-1.1.2
lab-0.11.0
lazycell-1.3.0
lazy_static-1.5.1
leb128-0.2.7
lebe-0.5.3
libc-0.2.191
libflate-2.3.3
libflate_lz77-2.3.0
libfuzzer-sys-0.4.13
libgit2-sys-0.18.9+1.9.8
libloading-0.8.9
libm-0.2.15
libm-0.2.16
libredox-0.1.25
libsqlite3-sys-0.30.1
libssh2-sys-0.3.4
libssh-rs-0.3.8
libssh-rs-sys-0.2.8
libz-sys-1.1.33
line_drawing-0.8.1
linux-raw-sys-0.12.1
linux-raw-sys-0.3.8
linux-raw-sys-0.4.15
litemap-0.8.3
litrs-1.1.0
lock_api-0.4.14
log-0.4.27
log-0.4.35
logging-0.1.0
loop9-0.1.5
lru-0.16.4
luajit-src-210.5.12+a4f56a4
lua-src-547.0.0
mach2-0.4.3
malloc_buf-0.0.6
maplit-1.0.2
maybe-rayon-0.1.1
memchr-2.8.4
memmap2-0.8.0
memmap2-0.9.12
memmem-0.1.1
memoffset-0.9.1
metal-0.31.0
metrics-0.23.1
mime-0.3.18
minimal-lexical-0.2.1
miniz_oxide-0.7.4
miniz_oxide-0.8.9
miniz_oxide-0.9.1
mintex-0.1.4
mio-0.8.11
mio-1.2.6
mlua-0.9.9
mlua-sys-0.6.8
moxcms-0.8.2
multiversion-0.8.1
multiversion-macros-0.8.1
multiversion_no_op-1.0.0
mux-0.1.0
naga-25.0.1
names-0.12.0
nanorand-0.7.0
native-tls-0.2.18
ndk-sys-0.5.0+25.2.9519653
new_debug_unreachable-1.0.6
nix-0.29.0
nom-7.1.3
nom-8.0.0
nonzero_ext-0.3.0
noop_proc_macro-0.3.0
normalize-line-endings-0.3.0
no-std-compat-0.4.1
no_std_io2-0.9.4
notify-5.2.0
ntapi-0.4.3
nucleo-matcher-0.3.1
num-0.4.3
num-bigint-0.4.8
num-complex-0.4.6
num-conv-0.2.2
num-derive-0.4.2
num-integer-0.1.47
num-iter-0.1.46
num-rational-0.4.2
num-traits-0.2.19
objc-0.2.7
objc2-0.6.5
objc2-core-foundation-0.3.2
objc2-core-graphics-0.3.2
objc2-core-location-0.3.2
objc2-encode-4.1.0
objc2-foundation-0.3.2
objc2-io-surface-0.3.2
objc2-metal-0.3.2
objc2-user-notifications-0.3.2
object-0.39.1
object-0.40.0
once_cell-1.21.4
once_cell_polyfill-1.70.2
oorandom-11.1.5
openssl-0.10.82
openssl-macros-0.1.2
openssl-probe-0.1.6
openssl-probe-0.2.2
openssl-src-300.6.1+3.6.3
openssl-sys-0.9.118
ordered-float-2.10.1
ordered-float-4.6.0
ordered-stream-0.2.0
parking-2.2.1
parking_lot-0.12.5
parking_lot_core-0.9.12
passfd-0.1.6
paste-1.0.15
pastey-0.1.1
pem-3.0.6
percent-encoding-2.3.2
pest-2.9.7
pest_derive-2.9.7
pest_generator-2.9.7
pest_meta-2.9.7
pest_stack_guard-1.0.1
phf-0.11.3
phf_codegen-0.11.3
phf_generator-0.11.3
phf_macros-0.11.3
phf_shared-0.11.3
pin-project-lite-0.2.19
piper-0.2.5
pkg-config-0.3.34
plain-0.2.3
plist-1.7.4
plotters-0.3.7
plotters-backend-0.3.7
plotters-svg-0.3.7
plugin-0.1.0
png-0.17.16
png-0.18.1
polling-3.12.0
portable-atomic-1.15.0
portable-atomic-util-0.2.8
portable-pty-0.9.0
potential_utf-0.1.6
powerfmt-0.2.1
ppv-lite86-0.2.21
predicates-3.1.4
predicates-core-1.0.10
predicates-tree-1.0.13
presser-0.3.1
proc-macro2-1.0.107
proc-macro2-1.0.95
proc-macro-crate-3.5.0
profiling-1.0.18
profiling-procmacros-1.0.18
psm-0.1.32
pure-rust-locales-0.8.2
pxfm-0.2.2
qoi-0.4.1
quick-error-2.0.1
quick-xml-0.38.4
quick-xml-0.41.0
quote-1.0.40
quote-1.0.47
rand-0.10.5
rand-0.8.8
rand-0.9.5
rand_chacha-0.3.1
rand_chacha-0.9.0
rand_core-0.10.1
rand_core-0.6.4
rand_core-0.9.5
range-alloc-0.1.5
rangeset-0.1.0
ratelim-0.1.0
rav1e-0.8.1
ravif-0.13.0
raw-window-handle-0.6.2
rayon-1.12.0
rayon-core-1.13.0
rcgen-0.12.1
read-fonts-0.29.0
redox_syscall-0.5.18
redox_syscall-0.9.5
redox_users-0.4.6
ref-cast-1.0.27
ref-cast-impl-1.0.27
r-efi-5.3.0
r-efi-7.2.0
regex-1.13.2
regex-automata-0.4.19
regex-syntax-0.8.12
relative-path-1.9.3
renderdoc-sys-1.1.0
reqwest-0.12.28
resize-0.5.5
rgb-0.8.53
ring-0.17.14
rle-decode-fast-1.0.3
rstest-0.21.0
rstest_macros-0.21.0
rusqlite-0.32.1
rustc-demangle-0.1.28
rustc-hash-1.1.0
rustc-hash-2.1.5
rustc_version-0.4.1
rustix-0.37.28
rustix-0.38.44
rustix-1.1.6
rustls-0.23.49
rustls-pki-types-1.16.0
rustls-webpki-0.103.17
rustversion-1.0.23
ryu-1.0.23
same-file-1.0.6
schannel-0.1.31
schemars-0.9.0
schemars-1.2.3
scoped-tls-1.0.1
scopeguard-1.2.0
security-framework-3.7.0
security-framework-sys-2.17.0
semver-1.0.28
serde-1.0.230
serde_core-1.0.230
serde_derive-1.0.230
serde_json-1.0.157
serde_repr-0.1.21
serde_spanned-0.6.9
serde_urlencoded-0.7.1
serde-value-0.7.0
serde_with-3.25.0
serde_with_macros-3.25.0
serde_yaml-0.9.34+deprecated
serial2-0.2.41
sha1-0.10.7
sha2-0.10.9
shared_library-0.1.9
shell-words-1.1.1
shlex-1.3.0
shlex-2.0.1
signal-hook-0.3.18
signal-hook-registry-1.4.9
simd-adler32-0.3.10
simd_helpers-0.1.1
simdutf8-0.1.5
siphasher-1.0.5
skrifa-0.31.0
slab-0.4.12
slotmap-1.1.1
smallvec-1.15.0
smallvec-1.16.6
smawk-0.3.3
smithay-client-toolkit-0.19.2
smol-2.0.2
socket2-0.5.10
socket2-0.6.7
spa-0.3.1
spin-0.9.9
spirv-0.3.0+sdk-1.3.268.0
sqlite-cache-0.1.4
ssh2-0.9.7
stable_deref_trait-1.2.1
stacker-0.1.25
starship-battery-0.10.1
static_assertions-1.1.0
strict-num-0.1.1
strip-ansi-escapes-0.1.0
strsim-0.11.1
strum-0.26.3
strum_macros-0.26.4
subtle-2.6.1
svg_fmt-0.4.5
syn-1.0.109
syn-2.0.101
syn-2.0.119
syn-3.0.10
sync_wrapper-1.0.3
synstructure-0.14.0
system-configuration-0.8.0
system-configuration-sys-0.6.0
tabout-0.3.0
tar-0.4.47
target-features-0.1.6
tempfile-3.27.0
termcolor-1.4.1
terminal_size-0.2.6
terminfo-0.9.0
termios-0.3.3
termtree-0.5.1
textwrap-0.16.4
thiserror-1.0.69
thiserror-2.0.21
thiserror-impl-1.0.69
thiserror-impl-2.0.21
thousands-0.2.0
tiff-0.11.3
time-0.3.55
time-core-0.1.9
time-macros-0.2.32
tiny-skia-0.11.4
tiny-skia-path-0.11.4
tinystr-0.8.5
tinytemplate-1.2.1
tinyvec-1.13.3
tokio-1.54.2
tokio-macros-2.7.2
tokio-native-tls-0.3.1
tokio-rustls-0.26.6
tokio-util-0.7.20
toml-0.5.11
toml-0.8.23
toml_datetime-0.6.11
toml_datetime-1.1.3+spec-1.1.0
toml_edit-0.22.27
toml_edit-0.25.22+spec-1.1.0
toml_parser-1.1.7+spec-1.1.0
toml_write-0.1.2
tower-0.5.3
tower-http-0.6.11
tower-layer-0.3.3
tower-service-0.3.3
tracing-0.1.45
tracing-attributes-0.1.32
tracing-core-0.1.37
try-lock-0.2.5
ttf-parser-0.25.1
typeid-1.0.3
typenum-1.20.1
ucd-trie-0.1.8
uds_windows-1.2.1
umask-0.1.0
unicase-2.10.0
unicode-bidi-mirroring-0.4.0
unicode-ccc-0.4.0
unicode-ident-1.0.18
unicode-ident-1.0.27
unicode-normalization-0.1.26
unicode-properties-0.1.3
unicode-script-0.5.7
unicode-segmentation-1.14.0
unicode-width-0.2.3
unsafe-libyaml-0.2.11
untrusted-0.9.0
uom-0.36.0
url-2.5.9
utf8_iter-1.1.0
utf8parse-0.2.2
utf_types-1.0.0
uuid-1.29.3
varbincode-0.1.0
vcpkg-0.2.15
version_check-0.9.5
v_frame-0.3.9
vswhom-0.1.0
vswhom-sys-0.1.3
vtparse-0.7.0
walkdir-2.5.1
want-0.3.2
wasi-0.11.1+wasi-snapshot-preview1
wasip2-1.0.4+wasi-0.2.12
wasite-0.1.0
wasm-bindgen-0.2.130
wasm-bindgen-futures-0.4.80
wasm-bindgen-macro-0.2.130
wasm-bindgen-macro-support-0.2.130
wasm-bindgen-shared-0.2.130
wayland-backend-0.3.17
wayland-client-0.31.15
wayland-csd-frame-0.3.0
wayland-cursor-0.31.14
wayland-egl-0.32.11
wayland-protocols-0.32.13
wayland-protocols-plasma-0.3.12
wayland-protocols-wlr-0.3.12
wayland-scanner-0.31.11
wayland-sys-0.31.11
web-sys-0.3.107
weezl-0.1.12
wezterm-bidi-0.2.3
wezterm-blob-leases-0.1.1
wezterm-color-types-0.3.0
wezterm-dynamic-0.2.1
wezterm-dynamic-derive-0.1.1
wezterm-input-types-0.1.0
wezterm-ssh-0.4.0
wgpu-25.0.2
wgpu-core-25.0.2
wgpu-core-deps-apple-25.0.0
wgpu-core-deps-emscripten-25.0.0
wgpu-core-deps-windows-linux-android-25.0.0
wgpu-hal-25.0.2
wgpu-types-25.0.0
which-7.0.3
whoami-1.6.1
winapi-0.3.9
winapi-i686-pc-windows-gnu-0.4.0
winapi-util-0.1.11
winapi-x86_64-pc-windows-gnu-0.4.0
window-0.1.0
windows-0.33.0
windows-0.58.0
windows_aarch64_gnullvm-0.42.2
windows_aarch64_gnullvm-0.48.5
windows_aarch64_gnullvm-0.52.6
windows_aarch64_gnullvm-0.53.1
windows_aarch64_msvc-0.33.0
windows_aarch64_msvc-0.42.2
windows_aarch64_msvc-0.48.5
windows_aarch64_msvc-0.52.6
windows_aarch64_msvc-0.53.1
windows-core-0.58.0
windows-core-0.62.2
windows_i686_gnu-0.33.0
windows_i686_gnu-0.42.2
windows_i686_gnu-0.48.5
windows_i686_gnu-0.52.6
windows_i686_gnu-0.53.1
windows_i686_gnullvm-0.52.6
windows_i686_gnullvm-0.53.1
windows_i686_msvc-0.33.0
windows_i686_msvc-0.42.2
windows_i686_msvc-0.48.5
windows_i686_msvc-0.52.6
windows_i686_msvc-0.53.1
windows-implement-0.58.0
windows-implement-0.60.2
windows-interface-0.58.0
windows-interface-0.59.3
windows-link-0.101.0
windows-link-0.2.1
windows-registry-0.101.0
windows-result-0.101.0
windows-result-0.2.0
windows-result-0.4.1
windows-strings-0.1.0
windows-strings-0.101.0
windows-strings-0.5.1
windows-sys-0.101.0
windows-sys-0.45.0
windows-sys-0.48.0
windows-sys-0.52.0
windows-sys-0.59.0
windows-sys-0.60.2
windows-sys-0.61.2
windows-targets-0.42.2
windows-targets-0.48.5
windows-targets-0.52.6
windows-targets-0.53.5
windows_x86_64_gnu-0.33.0
windows_x86_64_gnu-0.42.2
windows_x86_64_gnu-0.48.5
windows_x86_64_gnu-0.52.6
windows_x86_64_gnu-0.53.1
windows_x86_64_gnullvm-0.42.2
windows_x86_64_gnullvm-0.48.5
windows_x86_64_gnullvm-0.52.6
windows_x86_64_gnullvm-0.53.1
windows_x86_64_msvc-0.33.0
windows_x86_64_msvc-0.42.2
windows_x86_64_msvc-0.48.5
windows_x86_64_msvc-0.52.6
windows_x86_64_msvc-0.53.1
winnow-0.7.15
winnow-1.0.5
winreg-0.10.1
winsafe-0.0.19
wio-0.2.2
wit-bindgen-0.57.1
writeable-0.6.4
x11-2.21.0
xattr-1.7.0
xcb-1.7.1
xcursor-0.3.12
xdg-home-1.3.0
xkbcommon-0.7.0
xkeysym-0.2.1
xml-rs-0.8.29
y4m-0.8.0
yasna-0.5.2
yoke-0.8.4
yoke-derive-0.8.4
zbus-4.4.0
zbus_macros-4.4.0
zbus_names-3.0.0
zerocopy-0.8.66
zerocopy-derive-0.8.66
zerofrom-0.1.8
zerofrom-derive-0.1.8
zeroize-1.9.2
zerotrie-0.2.5
zerovec-0.11.9
zerovec-derive-0.11.7
zlib-rs-0.6.10
zmij-1.0.23
zstd-0.11.2+zstd.1.5.2
zstd-safe-5.0.2+zstd.1.5.2
zstd-sys-2.2.0+zstd.1.6.0
zune-core-0.5.5
zune-inflate-0.2.55
zune-jpeg-0.5.17
zvariant-4.2.0
zvariant_derive-4.2.0
zvariant_utils-2.1.0
"

RUST_MAX_VER="${RUST_LLVM_LIVE_PV}"
RUST_MIN_VER="${RUST_LLVM_LIVE_PV}"
RUST_PV="${RUST_MAX_VER}"

CHKL_TIMESTAMPS=(
	"media-libs/fontconfig-9999"
	"media-libs/mesa-9999"
	"media-libs/libpng-9999"
	"sys-apps/dbus-9999"
	"x11-libs/cairo-9999"
	"x11-libs/libX11-9999"
	"x11-libs/libxkbcommon-9999"
)

inherit cargo cflags-hardened chkl dep-prepare desktop lcnr optfeature rustflags-hardened shell-completion xdg-utils

submodule_uris() {
	for line in "${SUBMODULES[@]}"; do
		read -rd '' name hoster dep url commit < <(printf %s "${line}")

		if [ ${hoster} == "github" ];
		then
			SRC_URI+=" ${url}/archive/${commit}.tar.gz -> ${url##*/}-${commit}.tar.gz"
		elif [ ${hoster} == "gitlab" ];
		then
			SRC_URI+=" ${url}/-/archive/${commit}/${url##*/}-${commit}.tar.gz"
		else
			die
		fi
	done
}

if [[ "${PV}" =~ "9999" ]] ; then
	EGIT_BRANCH="main"
	EGIT_REPO_URI="https://github.com/wezterm/wezterm.git"
	FALLBACK_COMMIT="e832d45d26b047f17f607a567294bc98e1cbcf2e"
	if [[ "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	inherit git-r3
	S="${WORKDIR}/${P}"
	SRC_URI+="
		$(cargo_crate_uris ${CRATES})
		https://github.com/fcitx/xcb-imdkit/archive/${XCB_IMDKIT_COMMIT}.tar.gz -> xcb-imdkit-${XCB_IMDKIT_COMMIT}.tar.gz
	"
else
	# ebuild name PV from upstream is based on the UTC-2 timestamp of the commit
	# TZ=UTC-2 git log -1 --format="%cd" --date=format-local:"%Y%m%d-%H%M%S"
	MY_PV="$(ver_rs 1 -)-cab2516"
	MY_P="${PN}-${MY_PV}"

	SUBMODULES=(
		"freetype2 github freetype https://github.com/freetype/freetype 42608f77f20749dd6ddc9e0536788eaad70ea4b5"
		"libpng github freetype https://github.com/glennrp/libpng f5e92d76973a7a53f517579bc95d61483bf108c0"
		"zlib github freetype https://github.com/madler/zlib 51b7f2abdade71cd9bb0e7a373ef2610ec6f9daf"
		"harfbuzz github harfbuzz https://github.com/harfbuzz/harfbuzz 33a3f8de60dcad7535f14f07d6710144548853ac"
		"finl_unicode github . https://github.com/dahosek/finl_unicode 09feefabe28777095de9db2c7b776dc6b6a10475"
		"xcb-imdkit github . https://github.com/wezterm/xcb-imdkit-rs 212330f7c6c37794d78061a773e8f4f9e4785bbb"
	)

	submodule_uris
	COMMIT="FIXME"

	SRC_URI+="
		${CARGO_CRATE_URIS}
		https://github.com/wez/${PN}/archive/${COMMIT}.tar.gz -> ${MY_P}-src.tar.gz
	"
	S="${WORKDIR}/${PN}-${COMMIT}"
fi

DESCRIPTION="A GPU-accelerated cross-platform terminal emulator and multiplexer"
HOMEPAGE="https://wezfurlong.org/wezterm/"


CARGO_CRATE_LICENSES="
	Apache-2.0
	BSD
	BSD-2
	CC0-1.0
	ISC
	LGPL-2.1
	MIT
	MPL-2.0
	UoI-NCSA
	Unicode-3.0
	Unicode-DFS-2016
	WTFPL-2
	ZLIB
"
LICENSE="
	${CARGO_CRATE_LICENSES}
	MIT
	OFL-1.1
"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE+=" wayland"
RESTRICT="test mirror" # tests require network, speed up downloads

PATCHES=(
#	"${FILESDIR}/${PN}-20260610.150805-finl_unicode.patch"
#	"${FILESDIR}/${PN}-20260610.150805-xcb-imdkit.patch"
)

DEPEND="
	$(secure-version_gen_openssl_depends)
	>=media-libs/fontconfig-${FONTCONFIG_PV}:=
	>=media-libs/libpng-${LIBPNG_PV}:=
	>=media-libs/mesa-${MESA_PV}:=
	>=sys-apps/dbus-${DBUS_PV}:=
	>=x11-libs/cairo-${CAIRO_PV}:=[X]
	>=x11-libs/libX11-${LIBX11_PV}:=
	>=x11-libs/libxkbcommon-${LIBXKBCOMMON_PV}:=[X,wayland?]
	>=virtual/zlib-${ZLIB_PV}:=
	dev-libs/libgit2:=
	media-fonts/jetbrains-mono:=
	media-fonts/noto:=
	media-fonts/noto-emoji:=
	media-fonts/roboto:=
	x11-libs/xcb-imdkit:=
	x11-libs/xcb-util:=
	x11-libs/xcb-util-image:=
	x11-libs/xcb-util-keysyms:=
	x11-libs/xcb-util-wm:=
	x11-themes/hicolor-icon-theme:=
	x11-themes/xcursor-themes:=
	wayland? ( >=dev-libs/wayland-${WAYLAND_PV}:= )
"
RDEPEND="
	${DEPEND}
"
BDEPEND="
	>=dev-vcs/git-${GIT_PV}
	dev-build/cmake
	virtual/pkgconfig
"

QA_FLAGS_IGNORED="
	usr/bin/.*
"

src_unpack() {
	if [[ "${PV}" =~ "9999" ]] ; then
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
eerror
eerror "QA:  Update GIT_CRATES, CRATES, Cargo.toml"
eerror
eerror "The lockfile has changed."
eerror
eerror "Actual checksum:  ${actual_checksum}"
eerror "Expected checksum:  ${expected_checksum}"
eerror
eerror "Use the fallback-commit USE flag to continue or request repo maintainer for a lockfile update."
eerror
		die
	fi

	cargo_src_unpack
	cp -aT \
		"${FILESDIR}/${PV}"* \
		"${S}" \
		|| die

	dep_prepare_mv "${WORKDIR}/xcb-imdkit-${XCB_IMDKIT_COMMIT}" "${WORKDIR}/xcb-imdkit-rs-${XCB_IMDKIT_RS_COMMIT}/deps/xcb-imdkit"
}

tagged_prepare() {
	for line in "${SUBMODULES[@]}"; do
		read -r name hoster dep url commit <<< "${line}" || die

		mkdir -p "${S}/deps/${dep}/${name}" || die
		cp -r "${WORKDIR}"/${url##*/}-${commit}/* "${S}/deps/${dep}/${name}" || die
	done

	pushd "${S}"/deps/finl_unicode || die
	eapply "${FILESDIR}"/finl_unicode-1.3.0-no_std.patch
	popd || die

	echo "${MY_PV}-gentoo" > .tag || die

	default
}

gen_git_tag() {
	local path="${1}"
	local tag_name="${2}"
einfo "Generating tag start for ${path}"
	pushd "${path}" >/dev/null 2>&1 || die
		git init || die
		git config user.email "name@example.com" || die
		git config user.name "John Doe" || die
		git add * || die
		git commit -m "Dummy" || die
		git tag "${tag_name}" || die
	popd >/dev/null 2>&1 || die
einfo "Generating tag done"
}

src_prepare() {
	if [[ "${PV}" =~ "9999" ]] ; then
		default
		gen_git_tag "${WORKDIR}/xcb-imdkit-rs-${XCB_IMDKIT_RS_COMMIT}" "Dummy"
	else
		tagged_prepare
	fi
}

src_configure() {
	chkl_check_many_timestamps

	cflags-hardened_append		# For *-sys crates
	rustflags-hardened_append	# For Retpoline/CET, int overflow mitigation

	export CARGO_TERM_VERBOSE="true"

	local myfeatures=(
		distro-defaults
		vendor-nerd-font-symbols-font
		$(usev wayland)
	)
	cargo_src_configure --no-default-features
}

src_compile() {
	cargo_src_compile
}

src_install() {
	exeinto /usr/bin
	doexe "$(cargo_target_dir)/wezterm"
	doexe "$(cargo_target_dir)/wezterm-gui"
	doexe "$(cargo_target_dir)/wezterm-mux-server"
	doexe "$(cargo_target_dir)/strip-ansi-escapes"

	insinto /usr/share/icons/hicolor/128x128/apps
	newins assets/icon/terminal.png org.wezfurlong.wezterm.png

	newmenu assets/wezterm.desktop org.wezfurlong.wezterm.desktop

	insinto /usr/share/metainfo
	newins assets/wezterm.appdata.xml org.wezfurlong.wezterm.appdata.xml

	newbashcomp assets/shell-completion/bash ${PN}
	newzshcomp assets/shell-completion/zsh _${PN}
	newfishcomp assets/shell-completion/fish ${PN}.fish

	# Copy all the licenses, copyright notices, readmes
        LCNR_SOURCE="${WORKDIR}/cargo_home/gentoo"
        LCNR_TAG="third_party"
	lcnr_install_files
}

pkg_postinst() {
	xdg_pkg_postinst
einfo
einfo "It may be necessary to configure wezterm to use a cursor theme, see:"
einfo
einfo "  https://wezfurlong.org/wezterm/faq.html?highlight=xcursor_theme#i-use-x11-or-wayland-and-my-mouse-cursor-theme-doesnt-seem-to-work"
einfo
einfo
einfo "It may be necessary to set the environment variable XCURSOR_PATH to the directory containing"
einfo "the cursor icons, for example do"
einfo
einfo '  export XCURSOR_PATH="/usr/share/icons"'
einfo
einfo "before starting the wayland or X11 window compositor to avoid this the following error:"
einfo
einfo "  ERROR  window::os::wayland::frame > Unable to set cursor to left_ptr: cursor not found"
einfo
einfo
einfo "To change the cursor theme, edit ~/.config/wezterm/wezterm.lua as follows:"
einfo
einfo "local wezterm = require 'wezterm'"
einfo 'local config = wezterm.config_builder()'
einfo '-- Replace with the exact folder name of your cursor theme'
einfo "config.xcursor_theme = 'Bibata-Modern-Classic'"
einfo 'config.xcursor_size = 24'
einfo 'return config'
einfo
einfo
einfo "To change the font size, edit ~/.config/wezterm/wezterm.lua as follows:"
einfo
einfo "local wezterm = require 'wezterm'"
einfo 'local config = wezterm.config_builder()'
einfo 'config.font_size = 10'
einfo 'return config'
einfo
einfo
einfo "To disable Copy Mode (Ctrl+Shift+X) which may interfere with GNU Nano,"
einfo "edit ~/.config/wezterm/wezterm.lua as follows:"
einfo
einfo "local wezterm = require 'wezterm'"
einfo "local config = wezterm.config_builder()"
einfo "config.keys = {"
einfo "  -- Pass Ctrl+X directly to terminal apps like nano"
einfo "  {"
einfo "    key = 'x',"
einfo "    mods = 'CTRL',"
einfo "    action = wezterm.action.DisableDefaultAssignment,"
einfo "  },"
einfo "  -- Optional: Also disable Ctrl+Shift+X if you accidentally trigger Copy Mode"
einfo "  {"
einfo "    key = 'X',"
einfo "    mods = 'CTRL|SHIFT',"
einfo "    action = wezterm.action.DisableDefaultAssignment,"
einfo "  },"
einfo "}"
einfo "return config"
einfo
	optfeature_header "Install optional packages:"
	optfeature "additional color schemes" "x11-themes/tinty"
einfo
einfo "The original Tinty configuration details can be found at https://github.com/tinted-theming/tinted-terminal#wezterm."
einfo
einfo
einfo 'Verified working tinty config for ~/.config/tinted-theming/tinty/config.toml:'
einfo
einfo 'default-scheme = "base16-moonlight"'
einfo
einfo '[[items]]'
einfo 'path = "https://github.com/tinted-theming/tinted-terminal"'
einfo 'name = "tinted-wezterm"'
einfo 'themes-dir = "themes/wezterm"'
einfo 'supported-systems = ["base16", "base24"]'
einfo '# Touch wezterm.lua to trigger config auto-reload.'
einfo 'hook = """'
einfo 'SRC=$HOME/.local/share/tinted-theming/tinty/repos/tinted-wezterm/themes/wezterm'
einfo 'WEZTERM_DIR="$HOME/.config/wezterm"'
einfo 'if [ -d "$SRC" ]; then'
einfo '    mkdir -p "$WEZTERM_DIR"'
einfo '    ln -sfn "$SRC" "$WEZTERM_DIR/colors"'
einfo '    touch -c "$WEZTERM_DIR/wezterm.lua"'
einfo 'fi'
einfo '"""'
einfo
einfo
einfo 'Verified working tinty config for ~/.config/wezterm/wezterm.lua:'
einfo
einfo "local wezterm = require 'wezterm'"
einfo 'local config = wezterm.config_builder()'
einfo
einfo 'local function read_file(path)'
einfo '  local f = io.open(path, "r")'
einfo '  if not f then return nil end'
einfo '  local s = f:read("*l")'
einfo '  f:close()'
einfo '  return s'
einfo 'end'
einfo
einfo 'local scheme = read_file(os.getenv("HOME") .. "/.local/share/tinted-theming/tinty/artifacts/current_scheme")'
einfo '-- The config for wezterm'
einfo 'config.color_scheme = scheme or "base16-moonlight"'
einfo
einfo 'return config'
einfo
einfo
einfo "After configuring, in the terminal, do:"
einfo
einfo 'tinty install'
einfo 'tinty update'
einfo 'tinty sync'
einfo
}

pkg_postrm() {
	xdg_pkg_postrm
}

# OILEMACHINE-OVERLAY-TEST:  PASSED e832d45 (Dec 18, 2026)
