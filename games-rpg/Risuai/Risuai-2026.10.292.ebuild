# Copyright 2023-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# U24

# TODO fixme:  build without signing

# Ebuild contains AI generated code.

# TODO package
# llama-cpp-python

# U24, Rust 1.75.0, llvm 17.0
# @swc/core, Rust 1.77.1, llvm 18.0

# To generate lockfile
# PATH=$(realpath "../../scripts")":${PATH}"
# PNPM_UPDATER_VERSIONS="2026.10.292" pnpm_updater_update_locks.sh

# pnpm required because lockfile deps.  DO NOT CHANGE!

MY_PN="RisuAI"

inherit secure-version

CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"
NODE_SHARP_USE="exif jpeg lcms png svg"
NODE_SLOT="24"
PNPM_SLOT="9"
PNPM_TARBALL="${TARBALL}"
PYTHON_COMPAT=( "python3_12" )
# CI uses Rust 1.94.1
# Lockfile deps require 1.88.0
RUSTFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"
RUST_MAX_VER="${RUST_LLVM_ROLLING_PV}"
RUST_MIN_VER="${RUST_LLVM_ROLLING_PV}"
RUST_PV="${RUST_MIN_VER}"
SECURE_VERSION_NODE_EBUILD_UPDATE=1793303487
TARBALL="${P}.tar.gz"

CPU_FLAGS_X86=(
	"cpu_flags_x86_sse4_2"
)

DISABLED_CRATES="
risuai-0.0.0
"

CRATES="
adler2-2.0.1
aes-0.9.3
aho-corasick-1.1.5
alloc-no-stdlib-3.0.0
alloc-stdlib-0.3.0
android_system_properties-0.1.6
anyhow-1.0.104
async-broadcast-0.7.2
async-channel-2.5.0
async-executor-1.14.0
async-io-2.6.0
async-lock-3.4.2
async-process-2.5.0
async-recursion-1.2.0
async-signal-0.2.14
async-task-4.7.1
async-trait-0.1.92
atk-0.18.2
atk-sys-0.18.2
atomic-waker-1.1.2
autocfg-1.5.1
aws-lc-rs-1.19.0
aws-lc-sys-0.47.0
base64-0.21.7
base64-0.22.1
base64-0.23.1
bitflags-1.3.2
bitflags-2.13.2
bit-set-0.5.3
bit-set-0.8.0
bit-vec-0.6.3
bit-vec-0.8.0
block2-0.6.2
block-buffer-0.10.4
block-buffer-0.12.1
blocking-1.7.0
brotli-9.1.1
brotli-decompressor-6.2.0
bs58-0.5.1
bstr-1.13.1
bumpalo-3.20.3
bytemuck-1.25.2
byteorder-1.5.0
bytes-1.12.1
bzip2-0.6.1
cairo-rs-0.18.5
cairo-sys-rs-0.18.2
camino-1.2.6
cargo_metadata-0.19.2
cargo-platform-0.1.9
cargo_toml-1.0.1
cc-1.10.0
cesu8-1.1.0
cfb-0.14.0
cfg_aliases-0.2.2
cfg-expr-0.15.8
cfg-if-1.0.5
chacha20-0.10.2
chrono-0.4.45
cidr-0.3.2
cipher-0.5.2
cmake-0.1.58
cmov-0.5.4
combine-4.6.9
concurrent-queue-2.5.0
constant_time_eq-0.6.1
const-oid-0.10.2
const-random-0.1.18
const-random-macro-0.1.16
cookie-0.18.2
cookie_store-0.22.1
core_detect-1.0.0
core-foundation-0.10.1
core-foundation-0.9.4
core-foundation-sys-0.8.7
core-graphics-0.25.0
core-graphics-types-0.2.0
cpubits-0.1.1
cpufeatures-0.2.17
cpufeatures-0.3.1
crc32fast-1.5.3
crossbeam-channel-0.5.17
crossbeam-utils-0.8.23
crunchy-0.2.4
crypto-common-0.1.7
crypto-common-0.2.2
cssparser-0.37.0
cssparser-macros-0.7.1
ctor-1.0.13
ctutils-0.4.7
darling-0.20.11
darling-0.24.1
darling_core-0.20.11
darling_core-0.24.1
darling_macro-0.20.11
darling_macro-0.24.1
data-url-0.3.2
dbus-0.9.12
deflate64-0.1.12
defmt-1.2.0
defmt-macros-1.2.0
defmt-parser-1.1.0
deranged-0.5.9
derive_more-2.1.1
derive_more-impl-2.1.1
digest-0.10.7
digest-0.11.3
dirs-7.0.0
dirs-sys-0.5.0
dispatch2-0.3.1
displaydoc-0.2.7
dlopen2-0.8.2
dlopen2_derive-0.4.3
dlv-list-0.5.2
document-features-0.2.12
dom_query-0.28.0
dpi-0.1.2
dtoa-1.0.11
dtoa-short-0.3.5
dunce-1.0.5
dyn-clone-1.0.20
embed_plist-1.2.2
embed-resource-3.0.12
encoding_rs-0.8.44
endi-1.1.1
enumflags2-0.7.12
enumflags2_derive-0.7.12
equivalent-1.0.3
erased-serde-0.4.11
errno-0.3.14
event-listener-5.4.2
event-listener-strategy-0.5.4
eventsource-client-0.18.1
fancy-regex-0.11.0
fastrand-2.5.0
fdeflate-0.3.7
field-offset-0.3.6
filetime-0.2.29
find-msvc-tools-0.1.15
flate2-1.1.10
fnv-1.0.7
foldhash-0.2.0
foreign-types-0.5.0
foreign-types-macros-0.2.4
foreign-types-shared-0.3.1
form_urlencoded-1.2.2
fs_extra-1.3.0
futures-0.3.34
futures-channel-0.3.34
futures-core-0.3.34
futures-executor-0.3.34
futures-io-0.3.34
futures-lite-2.6.1
futures-macro-0.3.34
futures-sink-0.3.34
futures-task-0.3.34
futures-util-0.3.34
gdk-0.18.2
gdk-pixbuf-0.18.5
gdk-pixbuf-sys-0.18.0
gdk-sys-0.18.2
gdkwayland-sys-0.18.2
gdkx11-0.18.2
gdkx11-sys-0.18.2
generic-array-0.14.7
gethostname-1.1.0
getrandom-0.2.17
getrandom-0.3.4
getrandom-0.4.3
gio-0.18.4
gio-sys-0.18.1
glib-0.18.5
glib-macros-0.18.5
glib-sys-0.18.1
glob-0.3.4
gobject-sys-0.18.0
gtk-0.18.2
gtk3-macros-0.18.2
gtk-sys-0.18.2
h2-0.4.20
hashbrown-0.12.3
hashbrown-0.14.5
hashbrown-0.17.1
headers-0.4.2
headers-core-0.3.0
heck-0.4.1
heck-0.5.0
hermit-abi-0.5.3
hex-0.4.3
hmac-0.13.0
html5ever-0.39.0
http-1.5.0
httparse-1.10.1
http-body-1.1.0
http-body-util-0.1.5
httpdate-1.0.3
http-range-0.1.6
hybrid-array-0.4.15
hyper-1.12.0
hyper-http-proxy-1.2.0
hyper-rustls-0.27.10
hyper-timeout-0.5.2
hyper-util-0.1.21
iana-time-zone-0.1.65
iana-time-zone-haiku-0.1.2
ico-0.6.0
icu_collections-2.4.0
icu_locale_core-2.4.0
icu_normalizer-2.4.0
icu_normalizer_data-2.4.0
icu_properties-2.4.0
icu_properties_data-2.4.0
icu_provider-2.4.0
ident_case-1.0.1
idna-1.1.0
idna_adapter-1.2.2
indexmap-1.9.3
indexmap-2.14.2
infer-0.22.0
inout-0.2.5
ipnet-2.12.2
is-docker-0.2.0
is-wsl-0.4.0
itoa-1.0.18
javascriptcore-rs-1.1.2
javascriptcore-rs-sys-1.1.1
jiff-0.2.38
jiff-core-0.1.1
jiff-static-0.2.38
jiff-tzdb-0.1.9
jiff-tzdb-platform-0.1.3
jni-0.21.1
jni-0.22.4
jni-macros-0.22.4
jni-sys-0.3.1
jni-sys-0.4.1
jni-sys-macros-0.4.1
jobserver-0.1.35
json-patch-4.2.0
jsonptr-0.7.1
js-sys-0.3.107
keyboard-types-0.8.3
launchdarkly-sdk-transport-0.1.4
lazy_static-1.5.1
libappindicator-0.9.0
libappindicator-sys-0.9.0
libbz2-rs-sys-0.2.6
libc-0.2.191
libdbus-sys-0.2.7
libloading-0.7.4
libredox-0.1.25
linux-raw-sys-0.12.1
litemap-0.8.3
litrs-1.0.1
lock_api-0.4.14
log-0.4.34
lru-slab-0.1.3
lzma-rust2-0.23.0
markup5ever-0.39.0
memchr-2.8.3
memoffset-0.9.1
mime-0.3.17
minisign-verify-0.3.0
miniz_oxide-0.8.9
miniz_oxide-0.9.1
mio-1.2.4
muda-0.20.0
multiversion_no_op-1.0.0
ndk-0.9.0
ndk-context-0.1.1
ndk-sys-0.6.0+11769913
new_debug_unreachable-1.0.6
nix-0.31.3
no-proxy-0.3.7
num-conv-0.2.2
num_enum-0.7.6
num_enum_derive-0.7.6
num-traits-0.2.19
oauth2-5.0.0
objc2-0.6.5
objc2-app-kit-0.3.2
objc2-cloud-kit-0.3.2
objc2-core-data-0.3.2
objc2-core-foundation-0.3.2
objc2-core-graphics-0.3.2
objc2-core-image-0.3.2
objc2-core-location-0.3.2
objc2-core-text-0.3.2
objc2-encode-4.1.0
objc2-exception-helper-0.1.1
objc2-foundation-0.3.2
objc2-io-surface-0.3.2
objc2-osa-kit-0.3.2
objc2-quartz-core-0.3.2
objc2-ui-kit-0.3.2
objc2-user-notifications-0.3.2
objc2-web-kit-0.3.2
once_cell-1.21.4
open-5.4.5
openssl-probe-0.2.2
option-ext-0.2.0
ordered-multimap-0.7.3
ordered-stream-0.2.0
osakit-0.3.1
os_info-3.15.0
os_pipe-1.2.3
pango-0.18.3
pango-sys-0.18.0
parking-2.2.1
parking_lot-0.12.5
parking_lot_core-0.9.12
pbkdf2-0.13.0
percent-encoding-2.3.2
phf-0.13.1
phf_codegen-0.13.1
phf_generator-0.13.1
phf_macros-0.13.1
phf_shared-0.13.1
pin-project-1.1.13
pin-project-internal-1.1.13
pin-project-lite-0.2.17
piper-0.2.5
pkg-config-0.3.34
plist-1.10.3
png-0.18.1
polling-3.11.0
portable-atomic-1.15.0
portable-atomic-util-0.2.8
potential_utf-0.1.6
powerfmt-0.2.1
ppmd-rust-1.5.2
ppv-lite86-0.2.21
precomputed-hash-0.1.1
proc-macro2-1.0.107
proc-macro-crate-1.3.1
proc-macro-crate-2.0.2
proc-macro-crate-3.5.0
proc-macro-error-1.0.4
proc-macro-error-attr-1.0.4
psl-types-2.0.11
publicsuffix-2.3.0
quick-xml-0.42.0
quinn-0.11.12
quinn-proto-0.11.19
quinn-udp-0.5.16
quote-1.0.47
rand-0.10.3
rand-0.8.8
rand_chacha-0.3.1
rand_core-0.10.1
rand_core-0.6.4
rand_pcg-0.10.2
raw-window-handle-0.6.2
redox_syscall-0.5.18
redox_users-0.5.3
ref-cast-1.0.27
ref-cast-impl-1.0.27
r-efi-5.3.0
r-efi-6.0.0
regex-1.13.1
regex-automata-0.4.18
regex-syntax-0.8.11
reqwest-0.12.28
reqwest-0.13.5
rfd-0.17.2
ring-0.17.14
rustc-hash-1.1.0
rustc-hash-2.1.3
rustc_version-0.4.1
rust-ini-0.21.3
rustix-1.1.6
rustls-0.23.46
rustls-native-certs-0.8.5
rustls-pki-types-1.15.1
rustls-platform-verifier-0.7.1
rustls-platform-verifier-android-0.2.0
rustls-webpki-0.103.16
rustversion-1.0.23
ryu-1.0.23
same-file-1.0.6
schannel-0.1.30
schemars-0.8.22
schemars-0.9.0
schemars-1.2.3
schemars_derive-0.8.22
scopeguard-1.2.0
security-framework-3.7.0
security-framework-sys-2.17.0
selectors-0.38.0
semver-1.0.28
serde-1.0.229
serde_core-1.0.229
serde_derive-1.0.229
serde_derive_internals-0.29.1
serde_json-1.0.154
serde_path_to_error-0.1.20
serde_repr-0.1.21
serde_spanned-0.6.9
serde_spanned-1.1.2
serde-untagged-0.1.9
serde_urlencoded-0.7.1
serde_with-3.24.0
serde_with_macros-3.24.0
serialize-to-javascript-0.1.2
serialize-to-javascript-impl-0.1.2
servo_arc-0.4.3
sha1-0.10.7
sha1-0.11.0
sha2-0.10.9
sha2-0.11.1
shared_child-1.1.2
shlex-2.0.1
signal-hook-registry-1.4.8
simd-adler32-0.3.10
simd_cesu8-1.2.0
simdutf8-0.1.5
siphasher-1.0.4
slab-0.4.12
smallvec-1.16.4
socket2-0.6.5
softbuffer-0.4.8
soup3-0.5.0
soup3-sys-0.5.0
stable_deref_trait-1.2.1
static_vcruntime-3.0.0
string_cache-0.9.0
string_cache_codegen-0.6.1
strsim-0.11.1
subtle-2.6.1
swift-rs-1.0.9
syn-1.0.109
syn-2.0.119
syn-3.0.9
sync_wrapper-1.0.2
synstructure-0.14.0
sys-locale-0.3.2
system-configuration-0.7.0
system-configuration-sys-0.6.0
system-deps-6.2.2
tao-0.37.2
tao-macros-0.1.4
tar-0.4.46
target-lexicon-0.12.16
tauri-2.12.5
tauri-build-2.7.4
tauri-codegen-2.7.4
tauri-macros-2.7.4
tauri-plugin-2.7.2
tauri-plugin-deep-link-2.6.3
tauri-plugin-dialog-2.8.4
tauri-plugin-fs-2.7.1
tauri-plugin-http-2.8.3
tauri-plugin-os-2.4.0
tauri-plugin-process-2.4.0
tauri-plugin-shell-2.6.0
tauri-plugin-single-instance-2.5.5
tauri-plugin-updater-2.14.1
tauri-runtime-2.12.2
tauri-runtime-wry-2.12.3
tauri-utils-2.10.2
tauri-winres-0.3.7
tempfile-3.27.0
tendril-0.5.1
thiserror-1.0.69
thiserror-2.0.21
thiserror-impl-1.0.69
thiserror-impl-2.0.21
tiktoken-rs-0.4.5
time-0.3.55
time-core-0.1.9
time-macros-0.2.32
tiny-keccak-2.0.2
tinystr-0.8.5
tinyvec-1.13.3
tokio-1.54.1
tokio-macros-2.7.2
tokio-rustls-0.26.6
tokio-util-0.7.20
toml-0.8.2
toml-1.1.8+spec-1.1.0
toml_datetime-0.6.3
toml_datetime-1.1.2+spec-1.1.0
toml_edit-0.19.15
toml_edit-0.20.2
toml_edit-0.25.17+spec-1.1.0
toml_parser-1.1.5+spec-1.1.0
toml_writer-1.1.3+spec-1.1.0
tower-0.4.13
tower-0.5.3
tower-http-0.6.11
tower-layer-0.3.3
tower-service-0.3.3
tracing-0.1.44
tracing-attributes-0.1.31
tracing-core-0.1.36
tray-icon-0.25.1
try-lock-0.2.5
typed-path-0.13.0
typeid-1.0.3
typenum-1.20.1
uds_windows-1.2.1
unicode-ident-1.0.27
unicode-segmentation-1.13.3
untrusted-0.9.0
url-2.5.8
urlpattern-0.6.0
utf8_iter-1.1.0
utf_types-1.0.0
uuid-1.29.0
version_check-0.9.5
version-compare-0.2.1
vswhom-0.1.0
vswhom-sys-0.1.3
walkdir-2.5.0
want-0.3.2
wasi-0.11.1+wasi-snapshot-preview1
wasip2-1.0.4+wasi-0.2.12
wasm-bindgen-0.2.130
wasm-bindgen-futures-0.4.80
wasm-bindgen-macro-0.2.130
wasm-bindgen-macro-support-0.2.130
wasm-bindgen-shared-0.2.130
wasm-streams-0.5.0
web_atoms-0.2.6
webkit2gtk-2.0.2
webkit2gtk-sys-2.0.2
webpki-root-certs-1.0.11
webpki-roots-1.0.11
web-sys-0.3.107
web-time-1.1.0
webview2-com-0.39.1
webview2-com-macros-0.8.1
webview2-com-sys-0.39.1
winapi-0.3.9
winapi-i686-pc-windows-gnu-0.4.0
winapi-util-0.1.11
winapi-x86_64-pc-windows-gnu-0.4.0
windows-0.62.2
windows_aarch64_gnullvm-0.42.2
windows_aarch64_gnullvm-0.52.6
windows_aarch64_gnullvm-0.53.1
windows_aarch64_msvc-0.42.2
windows_aarch64_msvc-0.52.6
windows_aarch64_msvc-0.53.1
windows-collections-0.3.2
windows-core-0.62.2
windows-future-0.3.2
windows_i686_gnu-0.42.2
windows_i686_gnu-0.52.6
windows_i686_gnu-0.53.1
windows_i686_gnullvm-0.52.6
windows_i686_gnullvm-0.53.1
windows_i686_msvc-0.42.2
windows_i686_msvc-0.52.6
windows_i686_msvc-0.53.1
windows-implement-0.60.2
windows-interface-0.59.3
windows-link-0.2.1
windows-numerics-0.3.1
windows-registry-0.6.1
windows-result-0.4.1
windows-strings-0.5.1
windows-sys-0.45.0
windows-sys-0.52.0
windows-sys-0.60.2
windows-sys-0.61.2
windows-targets-0.42.2
windows-targets-0.52.6
windows-targets-0.53.5
windows-threading-0.2.1
windows-version-0.1.7
windows_x86_64_gnu-0.42.2
windows_x86_64_gnu-0.52.6
windows_x86_64_gnu-0.53.1
windows_x86_64_gnullvm-0.42.2
windows_x86_64_gnullvm-0.52.6
windows_x86_64_gnullvm-0.53.1
windows_x86_64_msvc-0.42.2
windows_x86_64_msvc-0.52.6
windows_x86_64_msvc-0.53.1
window-vibrancy-0.8.1
winnow-0.5.40
winnow-1.0.4
winreg-0.56.0
wit-bindgen-0.57.1
writeable-0.6.4
wry-0.57.1
x11-2.21.0
x11-dl-2.21.0
xattr-1.7.0
yoke-0.8.4
yoke-derive-0.8.4
zbus-5.19.0
zbus_macros-5.19.0
zbus_names-4.3.5
zcheapstr-1.2.0
zerocopy-0.8.63
zerocopy-derive-0.8.63
zerofrom-0.1.8
zerofrom-derive-0.1.8
zeroize-1.9.1
zerotrie-0.2.5
zerovec-0.11.9
zerovec-derive-0.11.7
zip-9.1.3
zlib-rs-0.6.8
zmij-1.0.23
zopfli-0.8.4
zstd-0.14.3
zstd-safe-8.2.0
zstd-sys-2.1.2+zstd.1.5.7
zvariant-5.15.1
zvariant_derive-5.15.1
zvariant_utils-4.2.0
"

NODE_SHARP_PATCHES=(
	"${FILESDIR}/sharp-0.35.3-remove-sover-suffix.patch"
)

PNPM_AUDIT_FIX_ARGS=(
)

PNPM_DEDUPE_ARGS=(
)

PNPM_INSTALL_ARGS=(
)

CHKL_TIMESTAMPS=(
	"app-accessibility/at-spi2-core-9999"
	"dev-libs/glib-2.91.9999"
	"dev-libs/openssl-4.1.9999"
	"dev-libs/openssl-4.0.9999"
	"dev-libs/openssl-3.5.9999"
	"net-libs/libsoup-3.9999"
	"x11-libs/cairo-9999"
	"x11-libs/gdk-pixbuf-9999"
	"x11-libs/gtk+-3.24.9999"
	"x11-libs/pango-9999"
)

inherit cargo cflags-hardened chkl desktop edo flag-o-matic-om lcnr node-sharp pnpm python-r1 rustflags-hardened secure-version-node xdg

#KEYWORDS="~amd64" # Still debugging issues
S="${WORKDIR}/${P}"
S_PROJECT="${WORKDIR}/${P}"
SRC_URI="
$(cargo_crate_uris ${CRATES})
https://github.com/kwaroran/Risuai/archive/refs/tags/v${PV}.tar.gz
	-> ${TARBALL}
"

DESCRIPTION="Make your own story. User-friendly software for LLM roleplaying"
LICENSE="
	GPL-3
	Risuai-Privacy-Policy
	Risuai-Terms-of-Service
"
SLOT="0/"$(ver_cut "1-2" "${PV}")
IUSE+="
${CPU_FLAGS_X86[@]}
ollama server tray libappindicator libayatana-appindicator wayland X
ebuild_revision_38
"
RESTRICT="mirror" # Speed up downloads
REQUIRED_USE="
	tray? (
		|| (
			libappindicator
			libayatana-appindicator
		)
	)
	|| (
		X
		wayland
	)
"
RUST_BINDINGS_DEPEND="
	>=app-accessibility/at-spi2-core-${AT_SPI2_CORE_PV}:=[introspection]
	>=dev-libs/glib-${GLIB_PV}:=
	>=dev-libs/gobject-introspection-${GOBJECT_INTROSPECTION_PV}:=
	>=net-libs/libsoup-${LIBSOUP3_PV}:3.0=[introspection]
	>=x11-libs/cairo-${CAIRO_PV}:=
	>=x11-libs/gdk-pixbuf-${GDK_PIXBUF_PV}:=[introspection]
	>=x11-libs/gtk+-${GTK3_PV}:3=[introspection,wayland?,X?]
	>=x11-libs/pango-${PANGO_PV}:=[introspection]
	~net-libs/webkit-gtk-${WEBKIT_GTK_STABLE_PV}:4.1=[javascript,jit,introspection,wayland?,webassembly,X?,webgl]
	elibc_glibc? (
		>=sys-libs/glibc-${GLIBC_PV}:=
	)
	elibc_musl? (
		>=sys-libs/musl-${MUSL_PV}:=
	)
	tray? (
		libappindicator? (
			>=dev-libs/libappindicator-12.10.1_p20200408:3=
		)
		libayatana-appindicator? (
			>=dev-libs/libayatana-appindicator-0.5.4:=
		)
	)
"
RUST_BINDINGS_BDEPEND="
	virtual/pkgconfig
"
TAURI_RDEPEND="
	${RUST_BINDINGS_DEPEND}
	|| (
		dev-lang/rust-bin:${RUST_PV}
		dev-lang/rust:${RUST_PV}[wasm]
	)
"
RDEPEND+="
	${TAURI_RDEPEND}
	!games-rpg/RisuAI
	ollama? (
		>=sci-ml/ollama-${OLLAMA_PV}:=
	)
	server? (
		acct-group/risuai:*
		acct-user/risuai:*
		$(python_gen_cond_dep '
			dev-python/fastapi[${PYTHON_USEDEP}]
			dev-python/llama-cpp-python[${PYTHON_USEDEP}]
			dev-python/pydantic[${PYTHON_USEDEP}]
			dev-python/uvicorn[${PYTHON_USEDEP},standard]
		')
	)
"
DEPEND+="
	${RDEPEND}
"
# Upstream uses pnpm 10.34.1
BDEPEND+="
	${RUST_BINDINGS_BDEPEND}
	$(secure-version_gen_openssl_depends)
	>=net-libs/nodejs-${NODEJS_24_PV}:${NODE_SLOT}
	|| (
		~sys-apps/pnpm-${NODE_PNPM_12_PV}:${PNPM_SLOT}
		~sys-apps/pnpm-${NODE_PNPM_11_PV}:${PNPM_SLOT}
		~sys-apps/pnpm-${NODE_PNPM_10_PV}:${PNPM_SLOT}
	)
"

_PATCHES=(
	"${FILESDIR}/${PN}-2026.4.181-replace-with-js-tiktoken.patch"

	# Disable signing which makes it a fatal error.
	# We don't use auto update because of supply chain attacks and to have
	# the distro package manager have more control.
	"${FILESDIR}/${PN}-2026.4.181-disable-updater.patch"

	"${FILESDIR}/${PN}-2026.4.181-hardcoded-paths.patch"
)

_WORKDIR_PATCHES=(
	"${FILESDIR}/${PN}-2026.8.250-fix-tauri-plugin-deep-link-2.6.2.patch"
)

DOCS=( "README.md" )

pkg_setup() {
	secure-version-node_check_update
	use server && ewarn "The server USE flag is in development/testing"
	pnpm_pkg_setup
	node-sharp_pkg_setup
	rust_pkg_setup
	if has_version "dev-lang/rust-bin:${RUST_PV}" ; then
		rust_prepend_path "${RUST_PV}" "binary"
	elif has_version "dev-lang/rust:${RUST_PV}" ; then
		rust_prepend_path "${RUST_PV}" "source"
	fi
	if use server ; then
		python_setup
	fi
}

pnpm_unpack_post() {
	eapply "${FILESDIR}/${PN}-2026.8.250-add-pnpm-workspace.patch"

	sed -i \
		-e "s|@NODE_DOMPURIFY_PV@|${NODE_DOMPURIFY_PV}|g" \
		-e "s|@NODE_IP_ADDRESS_PV@|${NODE_IP_ADDRESS_PV}|g" \
		-e "s|@NODE_LODASH_PV@|${NODE_LODASH_PV}|g" \
		-e "s|@NODE_POSTCSS_SELECTOR_PARSER_7_PV@|${NODE_POSTCSS_SELECTOR_PARSER_7_PV}|g" \
		-e "s|@NODE_QS_PV@|${NODE_QS_PV}|g" \
		-e "s|@NODE_UUID_11_PV@|${NODE_UUID_11_PV}|g" \
		"pnpm-workspace.yaml" \
		|| die

	sed -i \
		-e "\|@rollup/rollup-win32-arm64-msvc|d" \
		-e "\|@tauri-apps/cli-win32-arm64-msvc|d" \
		"package.json" \
		|| die
	if [[ "${PNPM_UPDATE_LOCK}" == "1" ]] ; then
		local L=(
			"node-addon-api@8.9.0"		# For node sharp
			"node-gyp@12.4.0"		# For node sharp
		)
		epnpm add -D "${L[@]}" "${PNPM_INSTALL_ARGS[@]}"
	fi
}

pnpm_install_post() {
	if [[ "${PNPM_UPDATE_LOCK}" == "1" ]] ; then
		local L
		L=(
			"vite@${NODE_VITE_8_PV}" # 8.0.16 works

			"vite-plugin-top-level-await@1.6.0" # For tiktoken
			"rollup@4.60.2" # For vite-plugin-top-level-await
		)
		epnpm add -D "${L[@]}" "${PNPM_INSTALL_ARGS[@]}"

	# Use a more robust implementation to avoid WASM error
		pnpm remove "@dqbd/tiktoken" "${PNPM_INSTALL_ARGS[@]}"
		pnpm add "js-tiktoken@1.0.21" "${PNPM_INSTALL_ARGS[@]}"
	fi
}

pnpm_audit_post() {
	if [[ "${PNPM_UPDATE_LOCK}" == "1" ]] ; then
		node-sharp_pnpm_lockfile_add_sharp

		epnpm dedupe "${PNPM_DEDUPE_ARGS[@]}"

		patch_lockfile() {
			sed -i -e "s|baseline-browser-mapping: 2.9.11|baseline-browser-mapping: ${NODE_BASELINE_BROWSER_MAPPING_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|body-parser: 1.20.4|body-parser: ${NODE_BODY_PARSER_1_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|browserslist: 4.28.1|browserslist: ${NODE_BROWSERSLIST_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|colord: 2.9.3|colord: ${NODE_COLORD_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|devalue: 5.6.4|devalue: ${NODE_DEVALUE_PV}|g" "pnpm-lock.yaml" || die # Possible version bump causes breaking change
			sed -i -e "s|dompurify: 3.2.7|dompurify: ${NODE_DOMPURIFY_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|fflate: 0.6.10|fflate: ${NODE_FFLATE_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|fflate: 0.8.2|fflate: ${NODE_FFLATE_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|protobufjs: 7.5.4|protobufjs: ${NODE_PROTOBUFJS_7_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|qs: 6.14.0|qs: ${NODE_QS_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|happy-dom: 20.1.0|happy-dom: ${NODE_HAPPY_DOM_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|ip-address: 10.1.0|ip-address: ${NODE_IP_ADDRESS_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|linkify-it: 5.0.0|linkify-it: ${NODE_LINKIFY_IT_5_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|path-to-regexp: 0.1.12|path-to-regexp: ${NODE_PATH_TO_REGEXP_0_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|postcss-selector-parser: 6.0.10|postcss-selector-parser: ${NODE_POSTCSS_SELECTOR_PARSER_6_PV}|g" "pnpm-lock.yaml" || die # 6 -> 7 may cause a breaking change
			sed -i -e "s|proxy-addr: 2.0.7|proxy-addr: ${NODE_PROXY_ADDR_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|sharp: 0.35.4(@types/node@22.19.3)|sharp: ${NODE_SHARP_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|source-map-js: 1.2.1|source-map-js: ${NODE_SOURCE_MAP_JS_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|svelte: 5.55.1|svelte: ${NODE_SVELTE_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|uuid: 10.0.0|uuid: ${NODE_UUID_11_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|ws: 8.18.3|ws: ${NODE_WS_8_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|yaml: 2.8.2|yaml: ${NODE_YAML_2_PV}|g" "pnpm-lock.yaml" || die
			sed -i -e "s|yaml: ^2.4.2|yaml: ${NODE_YAML_2_PV}|g" "pnpm-lock.yaml" || die
		}

		patch_lockfile

		L=(
			"@huggingface/transformers@${NODE_AT_HUGGINGFACE_TRANSFORMERS_PV}"
			"body-parser@${NODE_BODY_PARSER_1_PV}"
			"colord@${NODE_COLORD_PV}"
			"devalue@${NODE_DEVALUE_PV}"
			"diff@${NODE_DIFF_8_PV}" # # Possible version bump causes breaking change
			"fflate@${NODE_FFLATE_PV}"
			"katex@${NODE_KATEX_PV}"
			"linkify-it@${NODE_LINKIFY_IT_5_PV}"
			"lodash@${NODE_LODASH_PV}"
			"markdown-it@${NODE_MARKDOWN_IT_14_PV}"
			"path-to-regexp@${NODE_PATH_TO_REGEXP_0_PV}"
			"proxy-addr@${NODE_PROXY_ADDR_PV}"
			"sharp@${NODE_SHARP_PV}"
			"source-map-js@${NODE_SOURCE_MAP_JS_PV}"
			"svelte@${NODE_SVELTE_PV}"
			"ws@${NODE_WS_8_PV}"
			"yaml@${NODE_YAML_2_PV}"
		)
		epnpm add -P "${L[@]}" "${PNPM_INSTALL_ARGS[@]}"

		patch_lockfile

		# Dependency of dependency
		L=(
			"postcss-selector-parser@${NODE_POSTCSS_SELECTOR_PARSER_7_PV}"
			"protobufjs@${NODE_PROTOBUFJS_7_PV}"
		)
		epnpm add -P "${L[@]}" "${PNPM_INSTALL_ARGS[@]}"

		patch_lockfile

		L=(
			"baseline-browser-mapping@${NODE_BASELINE_BROWSER_MAPPING_PV}"
			"browserslist@${NODE_BROWSERSLIST_PV}"
			"happy-dom@${NODE_HAPPY_DOM_PV}"
			"vitest@${NODE_VITEST_4_PV}"
		)
		epnpm add -D "${L[@]}" "${PNPM_INSTALL_ARGS[@]}"

		patch_lockfile

		# Reinstalls because of the possibility of clobbered install or more dependencies of dependencies
		L=(
			"dompurify@${NODE_DOMPURIFY_PV}"
			"ip-address@${NODE_IP_ADDRESS_PV}"
			"qs@${NODE_QS_PV}"
		)
		epnpm add -P "${L[@]}" "${PNPM_INSTALL_ARGS[@]}"

		patch_lockfile

		L=(
			"uuid@${NODE_UUID_11_PV}"
		)
		epnpm add -D "${L[@]}" "${PNPM_INSTALL_ARGS[@]}"

		patch_lockfile
	fi
}

# @FUNCTION: cargo_src_unpack
# @DESCRIPTION:
# Unpacks the package and the cargo registry.
# From cargo.eclass
_cargo_src_unpack() {
	debug-print-function ${FUNCNAME} "$@"

	mkdir -p "${ECARGO_VENDOR}" || die
	mkdir -p "${S}" || die

einfo "Copying patched cargo files"
	cp -a \
		"${FILESDIR}/${PV}/Cargo."{"lock","toml"} \
		"${WORKDIR}/${P}/src-tauri" \
		|| die

	local archive shasum pkg
	for archive in ${A} ; do
		case "${archive}" in
			*.crate)
				ebegin "Loading ${archive} into Cargo registry"
				tar -xf "${DISTDIR}"/${archive} -C "${ECARGO_VENDOR}/" || die
				# generate sha256sum of the crate itself as cargo needs this
				shasum=$(sha256sum "${DISTDIR}"/${archive} | cut -d ' ' -f 1)
				pkg=$(basename ${archive} .crate)
				cat <<- EOF > ${ECARGO_VENDOR}/${pkg}/.cargo-checksum.json
				{
					"package": "${shasum}",
					"files": {}
				}
				EOF
				# if this is our target package we need it in ${WORKDIR} too
				# to make ${S} (and handle any revisions too)
				if [[ ${P} == ${pkg}* ]]; then
					tar -xf "${DISTDIR}"/${archive} -C "${WORKDIR}" || die
				fi
				eend $?
				;;
			*)
				#unpack ${archive} # don't unpack npm tarballs yet
				;;
		esac
	done

	cargo_gen_config
}

_production_unpack() {
	if [[ -e "${FILESDIR}/${PV}/Cargo.lock" ]] ; then
einfo "Adding Cargo.lock"
		cp -a \
			"${FILESDIR}/${PV}/Cargo."{"lock","toml"} \
			"${WORKDIR}/${P}/src-tauri" \
			|| die
	fi
	_cargo_src_unpack
}

src_unpack() {
einfo "Unpacking pnpm packages"
einfo "PATH: ${PATH}"
	rustc --version
	local rust_pv=$(rustc --version \
		| cut -f 2 -d " ")

	if ver_test "${rust_pv}" -ne "${RUST_PV}" ; then
eerror
eerror "Switch Rust to ${RUST_PV} via \`eselect rust\`"
eerror
eerror "Current Rust version: ${rust_pv}"
eerror "Expected Rust version: ${RUST_PV}"
eerror
		die
	fi

	# For manual lockfile creation
ewarn "QA:  Manually bump eventsource-client from 0.12.2 to 0.18.1 in Cargo.toml"
ewarn "QA:  Manually bump reqwest from 0.11.16 to 0.13.5 in Cargo.toml"
ewarn "QA:  Manually bump zip from 0.6.6 to 9.1.3 in Cargo.toml"
ewarn "QA:  Manually \`cargo add \"hyper-tls@0.6.0\"\` for the cargo lockfile."
	unpack ${A}
#	die

	pnpm_src_unpack

	local configuration="Debug"
	local nconfiguration="Release"
	if [[ "${NODE_SHARP_DEBUG}" != "1" ]] ; then
		configuration="Release"
		nconfiguration="Debug"
	fi
	local sharp_platform=$(node-sharp_get_platform)

        pushd "${S}" >/dev/null 2>&1 || die
		node-sharp_pnpm_rebuild_sharp

	# The prebuilt sharp node binary builds are x86-64-v2 which are not
	# compatible with older CPUs.

		local fn="sharp-${sharp_platform}-${NODE_SHARP_PV}.node"
	# Copy sharp binary to expected location and replace other copies.
		mkdir -p "node_modules/sharp/build/${configuration}" \
			|| die "Failed to create node_modules/sharp/build/${configuration}"
		cp \
			"node_modules/sharp/src/build/${configuration}/${fn}" \
			"node_modules/sharp/build/${configuration}/${fn}" \
			|| die "Failed to copy ${fn} (1)"

	# Remove the illegal instruction prebuilt.
		rm -rf "node_modules/.pnpm/@img+sharp-"*"-"*"@"*

	# Allow only the source based sharp node build to pass to avoid illegal instruction crash.
		node-sharp_verify_dedupe
        popd >/dev/null 2>&1 || die

einfo "Unpacking cargo packages"
	if [[ "${GENERATE_LOCKFILE}" == "1" ]] ; then
		S="${S_PROJECT}/src-tauri" \
		_lockfile_gen_unpack
	else
		S="${S_PROJECT}/src-tauri" \
		_production_unpack
	fi
}

src_prepare() {
	default
	eapply "${_PATCHES[@]}"
	# Patch cargo packages
	pushd "${WORKDIR}" >/dev/null 2>&1 || die
		if (( ${#_WORKDIR_PATCHES[@]} > 0 )) ; then
			eapply "${_WORKDIR_PATCHES[@]}"
		fi
	popd >/dev/null 2>&1 || die

}

src_configure() {
	chkl_check_many_timestamps

	fix_mb_len_max			# For Clang built aws-lc-sys
	cflags-hardened_append		# For aws-lc-sys, *-sys crates
	rustflags-hardened_append

	export PKG_CONFIG_PATH="/usr/$(get_libdir)/pkgconfig:${PKG_CONFIG_PATH}"
	cargo_src_configure

	export VITE_RISU_LEGAL_CONFIGURED=TRUE

	sed -i -e "s|@EPYTHON@|${EPYTHON}|g" "src-tauri/src/main.rs" || die
}

get_rustc_target() {
	if [[ "${ABI}" == "amd64" ]] && use elibc_musl ; then
		echo "x86_64-unknown-linux-musl"
	elif [[ "${ABI}" == "amd64" ]] ; then
		echo "x86_64-unknown-linux-gnu"
	elif [[ "${ABI}" == "arm64" ]] && use elibc_musl ; then
		echo "aarch64-unknown-linux-musl"
	elif [[ "${ABI}" == "arm64" ]] ; then
		echo "aarch64-unknown-linux-gnu"
	elif [[ "${CHOST}" =~ "armv7a".*"hf" ]] && use elibc_musl ; then
		echo "armv7-unknown-linux-musleabihf"
	elif [[ "${CHOST}" =~ "armv7a".*"hf" ]] ; then
		echo "armv7-unknown-linux-gnueabihf"
	elif [[ "${CHOST}" =~ "armv7a" ]] && use elibc_musl ; then
		echo "armv7-unknown-linux-musleabi"
	elif [[ "${CHOST}" =~ "armv7a" ]] ; then
		echo "armv7-unknown-linux-gnueabi"
	elif [[ "${ARCH}" == "arm" && "${CHOST}" =~ "arm-" ]] && use elibc_musl ; then
		echo "arm-unknown-linux-musleabi"
	elif [[ "${ARCH}" == "arm" && "${CHOST}" =~ "arm-" ]] ; then
		echo "arm-unknown-linux-gnueabi"
	# Missing mips64el n32
	elif [[ "${ARCH}" == "mips" && "${CHOST}" =~ "mips64el" && "${ABI}" == "n64" ]] && use elibc_musl ; then
		echo "mips64el-unknown-linux-muslabi64"
	elif [[ "${ARCH}" == "mips" && "${CHOST}" =~ "mips64el" && "${ABI}" == "n64" ]] ; then
		echo "mips64el-unknown-linux-gnuabi64"
	elif [[ "${ARCH}" == "mips" && "${CHOST}" =~ "mips64el" && "${ABI}" == "o32" ]] && use elibc_musl ; then
		echo "mipsel-unknown-linux-musl"
	elif [[ "${ARCH}" == "mips" && "${CHOST}" =~ "mips64el" && "${ABI}" == "o32" ]] ; then
		echo "mipsel-unknown-linux-gnu"
	elif [[ "${ARCH}" == "loong" && "${ABI}" == "lp64d" ]] ; then
		echo "loongarch64-unknown-linux-gnu"
	elif [[ "${ABI}" == "ppc64" ]] && use elibc_musl ; then
		echo "powerpc64-unknown-linux-musl"
	elif [[ "${ABI}" == "ppc64" ]] ; then
		echo "powerpc64-unknown-linux-gnu"
	elif [[ "${ABI}" == "ppc64" && "${CHOST}" =~ "powerpc64le" ]] && use elibc_musl ; then
		echo "powerpc64le-unknown-linux-musl"
	elif [[ "${ABI}" == "ppc64" && "${CHOST}" =~ "powerpc64le" ]] ; then
		echo "powerpc64le-unknown-linux-gnu"
	elif [[ "${ABI}" == "ppc" ]] && use elibc_musl ; then
		echo "powerpc-unknown-linux-musl"
	elif [[ "${ABI}" == "ppc" ]] ; then
		echo "powerpc-unknown-linux-gnu"
	# Missing riscv lp64d, ilp32d, ilp32
	elif [[ "${ARCH}" == "riscv" && "${ABI}" == "lp64" ]] && use elibc_musl ; then
		echo "riscv64gc-unknown-linux-musl"
	elif [[ "${ARCH}" == "riscv" && "${ABI}" == "lp64" ]] ; then
		echo "riscv64gc-unknown-linux-gnu"
	elif [[ "${ABI}" == "s390x" ]] && use elibc_musl ; then
		echo "s390x-unknown-linux-musl"
	elif [[ "${ABI}" == "s390x" ]] ; then
		echo "s390x-unknown-linux-gnu"
	elif [[ "${ABI}" == "sparc32" ]] ; then
		echo "sparc-unknown-linux-gnu"
	elif [[ "${ABI}" == "sparc64" ]] ; then
		echo "sparc64-unknown-linux-gnu"
	elif [[ "${ABI}" == "x86" ]] && use elibc_musl ; then
		echo "i686-unknown-linux-musl"
	elif [[ "${ABI}" == "x86" ]] ; then
		echo "i686-unknown-linux-gnu"
	else
eerror "Unsupported ARCH=${ARCH} ABI=${ABI}"
		die
	fi
}

src_compile() {
	rm -f "${S}/Cargo."{"toml","lock"}
	pnpm_hydrate
	epnpm --version

# Use 8192 to prevent the following error:
#
# <--- Last few GCs --->
#
# [605:0x556141339000]   178657 ms: Mark-Compact (reduce) 2025.1 (2074.1) -> 2025.0 (2078.1) MB, pooled: 0 MB, 1003.94 / 0.00 ms  (+ 434.0 ms in 0 steps since start of marking, biggest step 0.0 ms, walltime since start of marking 1488 ms) (average mu = 0.20[605:0x556141339000]   181680 ms: Mark-Compact 2032.0 (2082.1) -> 2031.6 (2096.1) MB, pooled: 0 MB, 2647.09 / 0.00 ms  (average mu = 0.154, current mu = 0.124) allocation failure; GC in old space requested
#
#
# <--- JS stacktrace --->
#
# FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
# ----- Native stack trace -----
#
#  1: 0x55613a125a83 node::DumpNativeBacktrace(_IO_FILE*) [/usr/bin/node22]
#  2: 0x55613a2114cb node::OOMErrorHandler(char const*, v8::OOMDetails const&) [/usr/bin/node22]
#  3: 0x55613a5226d8 v8::Utils::ReportOOMFailure(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [/usr/bin/node22]
#  4: 0x55613a522969 v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, v8::OOMDetails const&) [/usr/bin/node22]
#  5: 0x55613a896393  [/usr/bin/node22]
#  6: 0x55613a8abd3c v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags) [/usr/bin/node22]
#  7: 0x55613a87e2b2 v8::internal::HeapAllocator::AllocateRawWithLightRetrySlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/usr/bin/node22]
#  8: 0x55613a87e6ff v8::internal::HeapAllocator::AllocateRawWithRetryOrFailSlowPath(int, v8::internal::AllocationType, v8::internal::AllocationOrigin, v8::internal::AllocationAlignment) [/usr/bin/node22]
#  9: 0x55613a85be99 v8::internal::Factory::NewFillerObject(int, v8::internal::AllocationAlignment, v8::internal::AllocationType, v8::internal::AllocationOrigin) [/usr/bin/node22]
# 10: 0x55613ae52da6 v8::internal::Runtime_AllocateInOldGeneration(int, unsigned long*, v8::internal::Isolate*) [/usr/bin/node22]
# 11: 0x5560db4ac576
#
	export NODE_OPTIONS=" --max-old-space-size=8192"
einfo "NODE_OPTIONS:  ${NODE_OPTIONS}"

	epnpm run "build"
	local chost=$(get_rustc_target) # Paths used in 166.3.0
	local args=()
	if ver_test "${PV}" -le "166.3.0" ; then
		args+=(
			--target "${chost}"
		)
	fi
	if (( ${#args[@]} > 0 )) ; then
		epnpm run tauri build -- "${args[@]}"
	else
		epnpm run tauri build
	fi

	grep -e "Failed to build app" "${T}/build.log" && die "Detected error"
}

sanitize_file_permissions() {
	einfo "Sanitizing file/folder permissions in ${ED}"

	# 1. Set ownership once (very fast)
	find "${ED}" ! -type l -exec chown root:root {} + || die "chown failed"

	# 2. All directories get 0755
	find "${ED}" -type d -exec chmod 0755 {} + || die "chmod directories failed"

	# 3. All regular files start as 0644 (this is the safe default)
	find "${ED}" -type f -exec chmod 0644 {} + || die "chmod files to 0644 failed"

	# 4. Make executables 0755 - Fast + targeted for node_modules/.bin
	find "${ED}" -type f \( \
		-path "*/.bin/*" -o \
		-name "*.sh" -o \
		-name "*.bash" -o \
		-name "*.node" -o \
		-name "*.so" -o \
		-regex '.*/*.so\.[0-9.]+' -o \
		-name "*.py" -o \
		-name "*.js" -o \
		-name "*.mjs" -o \
		-name "*.cjs" -o \
		-name "*.wasm" -o \
		-perm -100 \) \
		-exec chmod 0755 {} + \
		|| die "chmod executables failed"
}

src_install() {
	local chost=$(get_rustc_target) # Paths used in 166.3.0
	exeinto "/usr/bin"
	if ver_test "${PV}" -le "166.3.0" ; then
		doexe "src-tauri/target/${chost}/release/RisuAI"
	else
		doexe "src-tauri/target/release/RisuAI"
	fi
	dosym "/usr/bin/RisuAI" "/usr/bin/Risuai"
	dosym "/usr/bin/RisuAI" "/usr/bin/risuai"

	newicon -s 48 "resources/icon-only.png" "${PN}.png"
	make_desktop_entry \
		"/usr/bin/${PN}" \
		"${PN^}" \
		"${PN}.png" \
		"Game;RolePlaying"
	docinto "licenses"
	dodoc "LICENSE"

	LCNR_SOURCE="${WORKDIR}/cargo_home/gentoo"
	LCNR_TAG="third_party_cargo"
	lcnr_install_files

	LCNR_SOURCE="${S_PROJECT}/node_modules"
	LCNR_TAG="third_party_pnpm"
	lcnr_install_files

	# For the server but it needs path changes modificaiton and a key.txt (32 digit hex)
	insinto "/opt/${PN}"

	# Include hidden files
	shopt -s dotglob

	if use server ; then
		mv "dist" "${ED}/opt/${PN}" || die
		mv "node_modules" "${ED}/opt/${PN}" || die
		mv "server" "${ED}/opt/${PN}" || die

		doins "package.json"
		doins "pnpm-lock.yaml"
		exeinto "/usr/bin"
		echo "${FILESDIR}/start-risuai-server" > "${T}/start-risuai-server" || die
		sed -i \
			-e "s|@NODE_SLOT@|${NODE_SLOT}|g" \
			-e "s|@PNPM_SLOT@|${PNPM_SLOT}|g" \
			"${T}/start-risuai-server" \
			|| die
		doexe "${T}/start-risuai-server"
		dosym "/opt/start-risuai-server" "/usr/bin/start-risuai-server"
	fi

	insinto "/etc/${PN}"
	dodir "/etc/${PN}"
	echo $(openssl rand -hex 32) > "${ED}/opt/${PN}/key.txt"

	# Exclude hidden files
	shopt -u dotglob

	einstalldocs

	# Installed unconditionally
	insinto "/usr/lib/RisuAI"
	doins -r "src-tauri/target/release/src-python"

	sanitize_file_permissions

	fperms 0755 "/usr/bin/RisuAI"
	fowners "root:root" "/usr/bin/RisuAI"

	fperms 0600 "/opt/${PN}/key.txt"
	fowners "risuai:risuai" "/opt/${PN}/key.txt"
}

pkg_postinst() {
	xdg_pkg_postinst
	if use ollama ; then
einfo
einfo "The Ollama settings found at (Settings > Chat Bot > Model > Model >"
einfo "Show Unrecommended Settings checked) must be manually changed.  The"
einfo "default URI is http://localhost:11434"
einfo
einfo "Example waifu models:  lixi, luminaid, stheno"
einfo
	fi
ewarn
ewarn "The text in the chat may be difficult to read."
ewarn
ewarn "Use these settings to fix:"
ewarn "Theme:  Waifulike or Standard Risu"
ewarn "Color scheme:  Default"
ewarn "Text color:  High contrast"
ewarn
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
# OILEDMACHINE-OVERLAY-TEST:  PASSED (139.2.0, 20241125)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (146.1.0, 20250120)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (149.1.0, 20250209)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (154.1.0, 20250209) with Rust 1.81.0
# OILEDMACHINE-OVERLAY-TEST:  PASSED (155.0.0, 20250318) with Rust 1.81.0
# OILEDMACHINE-OVERLAY-TEST:  PASSED (155.0.0, 20250630) with Rust 1.85.1
# OILEDMACHINE-OVERLAY-TEST:  PASSED (166.1.0, 20250810) with Rust 1.85.1
# OILEDMACHINE-OVERLAY-TEST:  PASSED (166.3.0, 20251004) with Rust 1.85.1
# OILEDMACHINE-OVERLAY-TEST:  FAILED (2026.4.181, 20260428) with Rust 1.88.0.  tiktoken wasm errors and ollama/app freezes
# OILEDMACHINE-OVERLAY-TEST:  PASSED (2026.4.181, 20260522) with Rust 1.88.0, js-tiktoken
# OILEDMACHINE-OVERLAY-TEST:  PASSED (2026.6.214, 20260726) with Rust 1.93.1, js-tiktoken
# OILEDMACHINE-OVERLAY-TEST:  PASSED (2026.8.250, 20260917) with Rust 1.93.1, js-tiktoken
# OILEDMACHINE-OVERLAY-TEST:  PASSED (2026.8.250, 20260929) with Rust 1.93.1, js-tiktoken
# OILEDMACHINE-OVERLAY-TEST:  PASSED (2026.8.250, 20261007) with Rust 1.98.1, js-tiktoken
# OILEDMACHINE-OVERLAY-TEST:  PASSED (2026.10.220, 20261026) with Rust 1.98.1, js-tiktoken
# ollama support - passed
