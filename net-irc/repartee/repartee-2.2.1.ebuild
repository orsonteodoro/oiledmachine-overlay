# Copyright 2024-2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# U24

# This file used AI suggestions.
# Use upstream's Cargo.toml, Cargo.lock.  Do not delete Cargo.toml and update it.

MY_PN="${PN}"
MY_P="${MY_PN}-${PV}"

inherit secure-version

CARGO_LOCK_CHECKSUM="c9b681cb34469b20a3254905a242586f7f7606826b21e8153785bb92af7769bb1f1234dd40fb611b323b9574a9bf4f2b71a3516c674522e9f66bda87278982ed"
CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"
RUST_MAX_VER="${RUST_LLVM_LIVE_PV}"
RUST_MIN_VER="${RUST_LLVM_LIVE_PV}"
RUST_PV="${RUST_MAX_VER}"
RUSTFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"

declare -A GIT_CRATES=(
)

DISABLED_CRATES="
repartee-web-0.1.0
"

# From "./convert-cargo-lock.sh 2.2.1 2.2.1"
CRATES="
addr2line-0.25.1
adler2-2.0.1
aead-0.6.1
aes-0.9.3
aes-gcm-0.11.1
aho-corasick-1.1.5
aligned-0.4.3
aligned-vec-0.6.4
allocator-api2-0.2.21
android_system_properties-0.1.6
anyhow-1.0.104
any_spawner-0.3.0
approx-0.5.1
arbitrary-1.5.0
arg_enum_proc_macro-0.3.4
arrayvec-0.7.8
asn1-rs-0.7.2
asn1-rs-derive-0.6.0
asn1-rs-impl-0.2.0
as-slice-0.2.1
async-lock-3.4.2
async-once-cell-0.5.4
async-trait-0.1.92
atomic-0.6.1
atomic-polyfill-1.0.3
atomic-waker-1.1.2
attribute-derive-0.11.0
attribute-derive-macro-0.11.0
autocfg-1.5.1
av1-grain-0.2.5
avif-serialize-0.8.9
av-scenechange-0.14.1
aws-lc-rs-1.18.2
aws-lc-sys-0.46.0
axum-0.8.9
axum-core-0.5.6
axum-extra-0.12.6
backtrace-0.3.76
base16-0.2.1
base16ct-1.0.0
base64-0.22.1
base64-0.23.1
base64ct-1.8.3
base64-simd-0.8.0
beamterm-core-1.0.0
beamterm-data-1.0.0
beamterm-renderer-1.0.0
beamterm-unicode-1.0.0
bip39-3.0.0
bitcoin_hashes-0.14.101
bit_field-0.10.3
bitflags-1.3.2
bitflags-2.13.2
bit-set-0.5.3
bitstream-io-4.10.0
bit-vec-0.6.3
bit-vec-0.9.1
bitvec-1.1.1
block-buffer-0.10.4
block-buffer-0.12.1
bstr-1.13.1
built-0.8.1
bumpalo-3.20.3
by_address-1.2.1
bytemuck-1.25.2
bytemuck_derive-1.12.1
byteorder-1.5.0
byteorder-lite-0.1.0
bytes-1.12.1
camino-1.2.6
castaway-0.2.4
cc-1.8.0
cfg_aliases-0.1.1
cfg_aliases-0.2.2
cfg-if-1.0.5
chacha20-0.10.2
chacha20poly1305-0.11.0
chrono-0.4.45
cipher-0.5.2
cmake-0.1.58
cmov-0.5.4
cobs-0.3.0
codee-0.3.5
collection_literals-1.0.3
color-eyre-0.6.5
color_quant-1.1.0
color-spantrace-0.3.0
combine-4.6.9
compact_str-0.9.1
config-0.15.27
console_error_panic_hook-0.1.7
const_format-0.2.36
const_format_proc_macros-0.2.34
const-oid-0.10.2
const-str-1.1.0
const_str_slice_concat-0.1.0
convert_case-0.10.0
convert_case-0.11.0
convert_case-0.6.0
convert_case_extras-0.2.0
cookie-0.18.2
core-foundation-0.10.1
core-foundation-sys-0.8.7
cpubits-0.1.1
cpufeatures-0.2.17
cpufeatures-0.3.1
crc32fast-1.5.2
critical-section-1.2.0
crossbeam-deque-0.8.8
crossbeam-epoch-0.9.21
crossbeam-utils-0.8.23
crossterm-0.29.0
crossterm_winapi-0.9.1
crunchy-0.2.4
crypto-bigint-0.7.5
crypto-common-0.1.7
crypto-common-0.2.2
csscolorparser-0.6.2
csv-1.4.0
csv-core-0.1.13
ctr-0.10.1
ctutils-0.4.3
curve25519-dalek-5.0.0
curve25519-dalek-derive-0.1.1
darling-0.24.1
darling_core-0.24.1
darling_macro-0.24.1
data-encoding-2.11.1
defmt-1.2.0
defmt-macros-1.2.0
defmt-parser-1.1.0
deltae-0.3.2
der-0.8.2
deranged-0.5.9
derive_more-2.1.1
derive_more-impl-2.1.1
derive-where-1.7.0
der-parser-10.0.0
digest-0.10.7
digest-0.11.3
displaydoc-0.2.7
document-features-0.2.12
downcast-rs-1.2.1
drain_filter_polyfill-0.1.3
dunce-1.0.5
ecdsa-0.17.0
ed25519-3.0.0
ed25519-dalek-3.0.0
either-1.19.0
either_of-0.1.9
elliptic-curve-0.14.1
embedded-io-0.4.0
embedded-io-0.6.1
emojis-0.9.0
encoding-0.2.33
encoding-index-japanese-1.20141219.5
encoding-index-korean-1.20141219.5
encoding-index-simpchinese-1.20141219.5
encoding-index-singlebyte-1.20141219.5
encoding_index_tests-0.1.4
encoding-index-tradchinese-1.20141219.5
equator-0.4.2
equator-macro-0.4.2
equivalent-1.0.3
erased-0.1.2
errno-0.3.14
euclid-0.22.14
event-listener-5.4.2
event-listener-strategy-0.5.4
exr-1.74.2
eyre-0.6.14
fallible-iterator-0.3.0
fallible-streaming-iterator-0.1.9
fancy-regex-0.11.0
fastrand-2.5.0
fax-0.2.7
fdeflate-0.3.7
ff-0.14.0
fiat-crypto-0.3.0
filedescriptor-0.8.3
find-msvc-tools-0.1.14
finl_unicode-1.5.0
fixedbitset-0.4.2
flate2-1.1.10
fnv-1.0.7
foldhash-0.1.5
foldhash-0.2.0
form_urlencoded-1.2.2
fs_extra-1.3.0
funty-2.0.0
futures-0.3.34
futures-channel-0.3.34
futures-core-0.3.34
futures-executor-0.3.34
futures-io-0.3.34
futures-macro-0.3.34
futures-sink-0.3.34
futures-task-0.3.34
futures-util-0.3.34
generic-array-0.14.7
getrandom-0.2.17
getrandom-0.3.4
getrandom-0.4.3
ghash-0.6.0
gif-0.14.2
gimli-0.32.3
gloo-net-0.6.0
gloo-net-0.7.0
gloo-timers-0.4.0
gloo-utils-0.2.0
gloo-utils-0.3.0
glow-0.17.0
group-0.14.0
guardian-1.3.0
h2-0.4.20
half-2.7.1
hash32-0.2.1
hashbrown-0.15.5
hashbrown-0.16.1
hashbrown-0.17.1
hashlink-0.12.2
heapless-0.7.17
heck-0.5.0
hex-0.4.3
hex-conservative-0.2.3
hkdf-0.13.0
hmac-0.12.1
hmac-0.13.0
html-escape-0.2.15
http-1.5.0
httparse-1.10.1
http-body-1.1.0
http-body-util-0.1.5
httpdate-1.0.3
hybrid-array-0.4.15
hydration_context-0.3.2
hyper-1.12.0
hyper-rustls-0.27.10
hyper-util-0.1.21
iana-time-zone-0.1.65
iana-time-zone-haiku-0.1.2
icu_collections-2.3.0
icu_locale_core-2.3.0
icu_normalizer-2.3.0
icu_normalizer_data-2.3.0
icu_properties-2.3.0
icu_properties_data-2.3.0
icu_provider-2.3.1
icy_sixel-0.5.1
ident_case-1.0.1
idna-1.1.0
idna_adapter-1.2.2
image-0.25.10
image-webp-0.2.4
imgref-1.12.3
indenter-0.3.4
indexmap-2.14.2
indoc-2.0.8
inout-0.2.3
instability-0.3.14
interpolate_name-0.2.4
interpolator-0.5.0
ipnet-2.12.2
irc-proto-repartee-1.2.2
irc-repartee-1.5.2
isolang-2.4.0
itertools-0.14.0
itoa-1.0.18
jiff-0.2.38
jiff-core-0.1.1
jiff-static-0.2.38
jni-0.22.4
jni-macros-0.22.4
jni-sys-0.4.1
jni-sys-macros-0.4.1
jobserver-0.1.35
js-sys-0.3.106
kasuari-0.4.12
konst-0.2.20
konst_macro_rules-0.2.19
lab-0.11.0
lazy_static-1.5.1
lebe-0.5.3
leptos-0.8.22
leptos_config-0.8.10
leptos_dom-0.8.8
leptos_hot_reload-0.8.7
leptos_macro-0.8.19
leptos_server-0.8.8
libc-0.2.190
libfuzzer-sys-0.4.13
libm-0.2.16
libsqlite3-sys-0.38.2
line-clipping-0.3.8
linux-raw-sys-0.12.1
linux-raw-sys-0.4.15
litemap-0.8.3
litrs-1.0.1
lock_api-0.4.14
log-0.4.34
loop9-0.1.5
lru-0.16.4
lru-0.18.5
lru-slab-0.1.3
luajit-src-210.7.4+c6ffc14
lua-src-551.0.2
mac_address-1.2.1
manyhow-0.14.1
manyhow-macros-0.14.1
matchers-0.2.0
matchit-0.8.4
maybe-rayon-0.1.1
memchr-2.8.3
memmem-0.1.1
memoffset-0.9.1
mime-0.3.17
mime_guess-2.0.5
minimal-lexical-0.2.1
miniz_oxide-0.8.9
miniz_oxide-0.9.1
mio-1.2.4
mlua-0.12.2
mlua-sys-0.13.0
moxcms-0.8.1
new_debug_unreachable-1.0.6
next_tuple-0.1.0
nix-0.28.0
nix-0.29.0
nix-0.31.3
nom-7.1.3
nom-8.0.0
noop_proc_macro-0.3.0
no_std_io2-0.9.4
nu-ansi-term-0.50.3
num-bigint-0.4.8
num-complex-0.4.6
num-conv-0.2.2
num-derive-0.4.2
num-integer-0.1.47
num-rational-0.4.2
num_threads-0.1.7
num-traits-0.2.19
object-0.37.3
oco_ref-0.2.1
oid-registry-0.8.1
once_cell-1.21.4
openssl-probe-0.2.1
ordered-float-4.6.0
ordered-float-5.5.0
or_poisoned-0.1.0
outref-0.5.2
owo-colors-4.4.0
p256-0.14.0
palette-0.7.7
palette_derive-0.7.7
palette_math-0.7.7
parking-2.2.1
parking_lot-0.12.5
parking_lot_core-0.9.12
paste-1.0.15
pastey-0.1.1
pathdiff-0.2.3
pbkdf2-0.13.0
pem-4.0.0
pem-rfc7468-1.0.0
percent-encoding-2.3.2
pest-2.9.3
pest_derive-2.9.3
pest_generator-2.9.3
pest_meta-2.9.3
phf-0.11.3
phf-0.13.1
phf_codegen-0.11.3
phf_generator-0.11.3
phf_macros-0.11.3
phf_shared-0.11.3
phf_shared-0.13.1
pin-project-1.1.13
pin-project-internal-1.1.13
pin-project-lite-0.2.17
pkcs8-0.11.0
pkg-config-0.3.34
png-0.18.1
poly1305-0.9.1
polyval-0.7.3
portable-atomic-1.15.0
portable-atomic-util-0.2.8
portable-pty-0.9.0
postcard-1.1.3
potential_utf-0.1.6
powerfmt-0.2.1
ppv-lite86-0.2.21
prettyplease-0.3.0
primefield-0.14.0
primeorder-0.14.0
proc-macro2-1.0.107
proc-macro2-diagnostics-0.11.0
proc-macro-utils-0.10.0
profiling-1.0.18
profiling-procmacros-1.0.18
psm-0.1.24
pulp-0.22.3
pulp-wasm-simd-flag-0.1.1
pxfm-0.1.30
qoi-0.4.1
quantette-0.6.0
quick-error-2.0.1
quinn-0.11.12
quinn-proto-0.11.19
quinn-udp-0.5.16
quote-1.0.47
quote-use-0.9.0
quote-use-macros-0.9.0
radium-0.7.0
rand-0.10.3
rand-0.8.8
rand-0.9.5
rand_chacha-0.3.1
rand_chacha-0.9.0
rand_core-0.10.1
rand_core-0.6.4
rand_core-0.9.5
rand_pcg-0.10.2
rand_xoshiro-0.8.1
ratatui-0.30.2
ratatui-core-0.1.2
ratatui-crossterm-0.1.2
ratatui-image-11.1.0
ratatui-macros-0.7.2
ratatui-termina-0.1.0
ratatui-termwiz-0.1.2
ratatui-widgets-0.3.2
rav1e-0.8.1
ravif-0.13.0
raw-cpuid-11.6.0
rayon-1.12.0
rayon-core-1.13.0
rcgen-0.14.10
reactive_graph-0.2.16
reactive_stores-0.4.4
reactive_stores_macro-0.4.4
reborrow-0.5.5
redox_syscall-0.5.18
ref-cast-1.0.27
ref-cast-impl-1.0.27
r-efi-5.3.0
r-efi-6.0.0
regex-1.13.1
regex-automata-0.4.18
regex-syntax-0.8.11
repartee-2.2.1
reqwest-0.13.5
rfc6979-0.6.0
rgb-0.8.53
ring-0.17.14
rsqlite-vfs-0.1.1
rstml-0.13.1
rusqlite-0.40.2
rustc-demangle-0.1.28
rustc-hash-2.1.3
rustc-std-workspace-core-1.0.1
rustc_version-0.4.1
rust-embed-8.13.0
rust-embed-impl-8.13.0
rust-embed-utils-8.13.0
rusticata-macros-4.1.0
rustix-0.38.44
rustix-1.1.5
rustls-0.23.46
rustls-native-certs-0.8.5
rustls-pki-types-1.15.1
rustls-platform-verifier-0.7.1
rustls-platform-verifier-android-0.2.0
rustls-webpki-0.103.15
rustversion-1.0.23
ryu-1.0.23
safe_arch-1.2.0
same-file-1.0.6
schannel-0.1.29
scopeguard-1.2.0
sec1-0.8.1
security-framework-3.7.0
security-framework-sys-2.17.0
self_cell-1.3.0
semver-1.0.28
send_wrapper-0.6.0
serde-1.0.229
serde_core-1.0.229
serdect-0.4.3
serde_derive-1.0.229
serde_json-1.0.154
serde_path_to_error-0.1.20
serde_qs-0.15.0
serde_spanned-1.1.2
serde_urlencoded-0.7.1
serial2-0.2.38
server_fn-0.8.13
server_fn_macro-0.8.12
server_fn_macro_default-0.8.6
sha1-0.10.7
sha1-0.11.0
sha2-0.10.9
sha2-0.11.1
sharded-slab-0.1.7
shared_library-0.1.9
shell-words-1.1.1
shlex-2.0.1
signal-hook-0.3.18
signal-hook-mio-0.2.5
signal-hook-registry-1.4.8
signature-3.0.0
simd-adler32-0.3.10
simd_cesu8-1.2.0
simd_helpers-0.1.0
simdutf8-0.1.5
siphasher-1.0.4
slab-0.4.12
slotmap-1.1.1
smallvec-1.16.3
socket2-0.6.5
spellbook-0.4.2
spin-0.9.9
spki-0.8.1
sqlite-wasm-rs-0.5.5
stable_deref_trait-1.2.1
stacker-0.1.25
static_assertions-1.1.0
stringprep-0.1.5
strsim-0.11.1
strum-0.28.0
strum_macros-0.28.0
subtle-2.6.1
syn-1.0.109
syn-2.0.119
syn-3.0.9
sync_wrapper-1.0.2
synstructure-0.13.2
synstructure-0.14.0
tachys-0.2.19
tap-1.0.1
tempfile-3.27.0
termina-0.3.3
terminfo-0.9.0
termios-0.3.3
termwiz-0.23.3
thiserror-1.0.69
thiserror-2.0.21
thiserror-impl-1.0.69
thiserror-impl-2.0.21
thread_local-1.1.10
throw_error-0.3.1
tiff-0.11.3
tikv-jemallocator-0.7.0
tikv-jemalloc-sys-0.7.1+5.3.1-0-g81034ce1f1373e37dc865038e1bc8eeecf559ce8
time-0.3.55
time-core-0.1.9
time-macros-0.2.32
tinystr-0.8.4
tinyvec-1.13.3
tokio-1.53.3
tokio-macros-2.7.2
tokio-rustls-0.26.6
tokio-stream-0.1.19
tokio-tungstenite-0.29.0
tokio-util-0.7.20
toml-1.1.8+spec-1.1.0
toml_datetime-1.1.2+spec-1.1.0
toml_parser-1.1.5+spec-1.1.0
toml_writer-1.1.3+spec-1.1.0
tower-0.5.3
tower-http-0.6.11
tower-layer-0.3.3
tower-service-0.3.3
tracing-0.1.44
tracing-attributes-0.1.31
tracing-core-0.1.36
tracing-error-0.2.1
tracing-log-0.2.0
tracing-subscriber-0.3.23
try-lock-0.2.5
tungstenite-0.29.0
typed-builder-0.23.2
typed-builder-macro-0.23.2
typenum-1.20.1
ucd-trie-0.1.7
unicase-2.10.0
unicode-bidi-0.3.18
unicode-ident-1.0.27
unicode-normalization-0.1.25
unicode-properties-0.1.4
unicode-segmentation-1.13.3
unicode-truncate-2.0.1
unicode-width-0.2.2
unicode-xid-0.2.6
universal-hash-0.6.1
untrusted-0.7.1
untrusted-0.9.0
url-2.5.8
utf8_iter-1.0.4
utf8parse-0.2.2
uuid-1.28.0
valuable-0.1.1
vcpkg-0.2.15
version_check-0.9.5
v_frame-0.3.9
vsimd-0.8.0
vt100-0.16.2
vte-0.15.0
vtparse-0.6.2
walkdir-2.5.0
want-0.3.2
wasi-0.11.1+wasi-snapshot-preview1
wasip2-1.0.4+wasi-0.2.12
wasm-bindgen-0.2.129
wasm-bindgen-futures-0.4.79
wasm-bindgen-macro-0.2.129
wasm-bindgen-macro-support-0.2.129
wasm-bindgen-shared-0.2.129
wasm_split_helpers-0.2.3
wasm_split_macros-0.2.2
wasm-streams-0.5.0
webpki-root-certs-1.0.9
webpki-roots-0.26.11
webpki-roots-1.0.9
web-sys-0.3.106
web-time-1.1.0
weezl-0.1.12
wezterm-bidi-0.2.3
wezterm-blob-leases-0.1.1
wezterm-color-types-0.3.0
wezterm-dynamic-0.2.1
wezterm-dynamic-derive-0.1.1
wezterm-input-types-0.1.0
whatlang-0.18.0
which-8.0.6
wide-1.7.1
winapi-0.3.9
winapi-i686-pc-windows-gnu-0.4.0
winapi-util-0.1.11
winapi-x86_64-pc-windows-gnu-0.4.0
windows-0.58.0
windows_aarch64_gnullvm-0.52.6
windows_aarch64_msvc-0.52.6
windows-core-0.58.0
windows-core-0.62.2
windows_i686_gnu-0.52.6
windows_i686_gnullvm-0.52.6
windows_i686_msvc-0.52.6
windows-implement-0.58.0
windows-implement-0.60.2
windows-interface-0.58.0
windows-interface-0.59.3
windows-link-0.2.1
windows-result-0.2.0
windows-result-0.4.1
windows-strings-0.1.0
windows-strings-0.5.1
windows-sys-0.52.0
windows-sys-0.59.0
windows-sys-0.61.2
windows-targets-0.52.6
windows_x86_64_gnu-0.52.6
windows_x86_64_gnullvm-0.52.6
windows_x86_64_msvc-0.52.6
winnow-1.0.4
winreg-0.10.1
wit-bindgen-0.57.1
wnaf-0.14.1
writeable-0.6.4
wyz-0.5.1
x25519-dalek-3.0.0
x509-parser-0.18.1
xxhash-rust-0.8.19
y4m-0.8.0
yasna-0.6.0
yoke-0.8.3
yoke-derive-0.8.4
zerocopy-0.8.63
zerocopy-derive-0.8.63
zerofrom-0.1.8
zerofrom-derive-0.1.8
zeroize-1.9.1
zeroize_derive-1.5.0
zerotrie-0.2.5
zerovec-0.11.8
zerovec-derive-0.11.6
zlib-rs-0.6.8
zmij-1.0.23
zune-core-0.5.3
zune-inflate-0.2.54
zune-jpeg-0.5.15
"

CHKL_TIMESTAMPS=(
	"dev-lang/rust-9999"
	"dev-lang/rust-bin-9999"
)

inherit cargo cflags-hardened chkl desktop edo lcnr rust rustflags-hardened xdg

if [[ "${PV}" =~ "9999" ]] ; then
	EGIT_BRANCH="main"
	EGIT_CHECKOUT_DIR="${WORKDIR}/${P}"
	EGIT_REPO_URI="https://github.com/outragedevs/repartee.git"
	FALLBACK_COMMIT="86048aa8b19e4d6bd1e6ae07f7a354a670a1cb1e"
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	inherit git-r3
	S="${WORKDIR}/${P}"
else
	KEYWORDS="~amd64 ~arm64"
	S="${WORKDIR}/${MY_PN}-${PV}"
	SRC_URI+="
https://github.com/outragedevs/repartee/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
	"
fi
SRC_URI+="
$(cargo_crate_uris ${CRATES})
"

DESCRIPTION="A modern terminal IRC client built with Ratatui, Tokio, and Rust"
HOMEPAGE="
	https://repart.ee
	https://github.com/outragedevs/repartee
"
CARGO_CRATE_LICENSES="
	(
		all-rights-reserved
		Apache-2.0
	)
	Apache-2.0
	Apache-2.0-with-LLVM-exceptions
	APSL-2
	Boost-1.0
	0BSD
	BSD
	BSD-1
	BSD-2
	CC0-1.0
	CDLA-Permissive-2.0
	icu
	ISC
	MIT
	MIT-0
	MPL-2.0
	Unicode-3.0
	Unicode-DFS-2016
	WTFPL-2
	ZLIB
	|| (
		MPL-1.1
		GPL-2+
		LGPL-2.1+
	)
"
# 0BSD - cargo_home/gentoo/adler2-2.0.1/LICENSE-0BSD
# ( all-rights-reserved Apache-2.0 ), Apache-2.0, BSD, CC0-1.0, ISC, MIT, MIT-0, || ( Apache-2.0 ISC ), || ( Apache-2.0 ISC MIT ), || ( Apache-2.0 ISC MIT-0 )
# APSL-2 - cargo_home/gentoo/security-framework-3.7.0/THIRD_PARTY
# Boost-1.0 - cargo_home/gentoo/xxhash-rust-0.8.19/LICENSE
# BSD-1 - cargo_home/gentoo/fiat-crypto-0.3.0/LICENSE-BSD-1
# BSD-2 - cargo_home/gentoo/rav1e-0.8.1/LICENSE
# CDLA-Permissive-2.0 - cargo_home/gentoo/webpki-root-certs-1.0.9/LICENSE
# icu, Unicode-3.0 - cargo_home/gentoo/zerofrom-derive-0.1.8/LICENSE
# MPL-2.0 - cargo_home/gentoo/spellbook-0.4.2/LICENSE
# Unicode-DFS-2016 - cargo_home/gentoo/regex-syntax-0.8.11/src/unicode_tables/LICENSE-UNICODE
# WTFPL-2 - cargo_home/gentoo/terminfo-0.9.0/LICENSE
# || ( MPL-1.1 GPL-2+ LGPL-2.1+ ) cargo_home/gentoo/spellbook-0.4.2/tests/legacy/license.hunspell
# The distro's Apache-2.0 license template does not have all rights reserved.
LICENSE="
	${CARGO_CRATE_LICENSES}
	MIT
"
RESTRICT="mirror" # Speed up downloads
SLOT="0"
IUSE+="
doc
ebuild_revision_3
"
RDEPEND+="
"
DEPEND+="
	${RDEPEND}
"

BDEPEND+="
	|| (
		dev-lang/rust:${RUST_PV}
		dev-lang/rust-bin:${RUST_PV}
	)
"
DOCS=(
	"CHANGELOG.md"
	"README.md"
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
#	die
}

src_configure() {
	chkl_check_many_timestamps
	export CARGO_TERM_VERBOSE="true"
	cflags-hardened_append							# For *-sys crates
	rustflags-hardened_append						# For CET/Retpoline, int overflow mitigation
	#RUSTFLAGS+=" -Z allow-partial-mitigations=stack-protector"		# Make error non-fatal
	export RUSTFLAGS
	cargo_src_configure
}

src_compile() {
	cd "${S}" || die
	cargo_src_compile -p "repartee"
}

src_install() {
	exeinto "/usr/bin"
	doexe "target/release/repartee"

	make_desktop_entry \
		"--eapi9" \
		"/usr/bin/${PN}" \
		-c "Network;IRCClient" \
		-i "${PN}" \
		-n "${PN}"

	newicon -s "scalable" "${FILESDIR}/icons/repartee-icon-white-256x256.svg" "${PN}.svg"

	local sizes=(
		256
		128
		64
		48
		32
	)
	local
	for size in ${sizes[@]} ; do
		newicon -s "${size}" "${FILESDIR}/icons/repartee-icon-white-${size}x${size}.png" "${PN}.png"
	done

	use doc && einstalldocs
	docinto "licenses"
	dodoc "LICENSE"

	# Copy all the licenses, copyright notices, readmes
        LCNR_SOURCE="${WORKDIR}/cargo_home/gentoo"
        LCNR_TAG="third_party"
	lcnr_install_files
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.2.1 (interactive, 20261226)
