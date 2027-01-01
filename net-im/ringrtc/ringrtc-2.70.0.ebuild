# Copyright 2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# U22, U24

# For webrtc version, see https://github.com/signalapp/ringrtc/blob/v2.70.0/config/version.properties

RUST_MAX_VER="1.91.1"
RUST_MIN_VER="1.91.1" # LLVM 21.1
RUST_PV="1.91.1"
RUSTFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"

ABSEIL_CPP_SLOT="20220623"
PROTOBUF_CPP_SLOT="3"
PROTOBUF_PYTHON_SLOT="${PROTOBUF_PYTHON_SLOT_4_WITH_PROTOBUF_CPP_4}"

# PROTOC 3.21.12-8.2

declare -A GIT_CRATES=(
# Remove ?tag=signal-curve25519-4.1.3
# Remove ?tag=v0.89.2
[curve25519-dalek-derive]="https://github.com/signalapp/curve25519-dalek;7c6d34756355a3566a704da84dce7b1c039a6572;curve25519-dalek-%commit%/curve25519-dalek-derive" # 0.1.1
[curve25519-dalek]="https://github.com/signalapp/curve25519-dalek;7c6d34756355a3566a704da84dce7b1c039a6572;curve25519-dalek-%commit%/curve25519-dalek" # 4.1.3
[libsignal-account-keys]="https://github.com/signalapp/libsignal;da00edb1ecfea026adcaebfc92782db4810d9c83;libsignal-%commit%/rust/account-keys" # 0.1.0
[libsignal-core]="https://github.com/signalapp/libsignal;da00edb1ecfea026adcaebfc92782db4810d9c83;libsignal-%commit%/rust/core" # 0.1.0
[libsignal-debug]="https://github.com/signalapp/libsignal;da00edb1ecfea026adcaebfc92782db4810d9c83;libsignal-%commit%/rust/debug" # 0.89.2
[poksho]="https://github.com/signalapp/libsignal;da00edb1ecfea026adcaebfc92782db4810d9c83;libsignal-%commit%/rust/poksho" # 0.7.0
[signal-crypto]="https://github.com/signalapp/libsignal;da00edb1ecfea026adcaebfc92782db4810d9c83;libsignal-%commit%/rust/crypto" # 0.1.0
[zkcredential]="https://github.com/signalapp/libsignal;da00edb1ecfea026adcaebfc92782db4810d9c83;libsignal-%commit%/rust/zkcredential" # 0.1.0
[zkgroup]="https://github.com/signalapp/libsignal;da00edb1ecfea026adcaebfc92782db4810d9c83;libsignal-%commit%/rust/zkgroup" # 0.9.0

)

CRATES_DISABLED="
call_sim-2.70.0
mrp-2.70.0
protobuf-2.70.0
regex-aot-0.1.0
ringrtc-2.70.0
webrtc-sys-2.70.0
webrtc-sys-build-0.1.0

"

# From "./convert-cargo-lock.sh 2.70.0 2.70.0"
CRATES="
adler2-2.0.1
aead-0.5.2
aes-0.8.4
aes-gcm-siv-0.11.1
aho-corasick-1.1.4
android_system_properties-0.1.5
anstream-1.0.0
anstyle-1.0.14
anstyle-parse-1.0.0
anstyle-query-1.1.5
anstyle-wincon-3.0.11
anyhow-1.0.104
argon2-0.5.3
async-trait-0.1.91
atomic-waker-1.1.2
autocfg-1.5.1
aws-lc-rs-1.17.3
aws-lc-sys-0.43.0
axum-0.8.9
axum-core-0.5.6
base64-0.22.1
base64ct-1.8.3
bincode-1.3.3
bitflags-1.3.2
bitflags-2.13.1
bitvec-1.1.1
blake2-0.10.6
block-buffer-0.10.4
block-padding-0.3.3
bollard-0.19.4
bollard-stubs-1.49.1-rc.28.4.0
bs58-0.5.1
bumpalo-3.20.3
byteorder-1.5.0
bytes-1.12.1
bzip2-0.6.1
cbc-0.1.2
cc-1.3.0
cfg-if-1.0.4
chacha20-0.10.1
chrono-0.4.45
cipher-0.4.4
clap-4.6.4
clap_builder-4.6.2
clap_derive-4.6.4
clap_lex-1.1.0
cmake-0.1.58
colorchoice-1.0.5
combine-4.6.7
const-str-1.1.0
core-foundation-0.10.1
core-foundation-0.9.4
core-foundation-sys-0.8.7
core-graphics-0.23.2
core-graphics-types-0.1.3
core-models-0.0.5
core-text-20.1.0
cpufeatures-0.2.17
cpufeatures-0.3.0
crc32fast-1.5.0
crossbeam-deque-0.8.7
crossbeam-epoch-0.9.20
crossbeam-utils-0.8.22
crypto-common-0.1.7
ctr-0.9.2
cubeb-0.36.0
cubeb-core-0.36.0
cubeb-sys-0.36.0
darling-0.23.0
darling_core-0.23.0
darling_macro-0.23.0
defmt-1.1.1
defmt-macros-1.1.1
defmt-parser-1.0.0
deranged-0.5.8
derive_more-2.1.1
derive_more-impl-2.1.1
derive-where-1.6.1
digest-0.10.7
dirs-6.0.0
dirs-sys-0.5.0
displaydoc-0.2.6
dlib-0.5.3
dunce-1.0.5
dwrote-0.11.5
dyn-clone-1.0.20
either-1.16.0
encoding_rs-0.8.35
env_filter-2.0.0
env_home-0.1.0
env_logger-0.11.11
equivalent-1.0.2
errno-0.3.14
fastrand-2.5.0
fern-0.7.1
fiat-crypto-0.2.9
filetime-0.2.29
find-msvc-tools-0.1.9
fixedbitset-0.5.7
flate2-1.1.9
float-ord-0.3.2
fnv-1.0.7
foldhash-0.1.5
font-kit-0.14.3
foreign-types-0.3.2
foreign-types-0.5.0
foreign-types-macros-0.2.4
foreign-types-shared-0.1.1
foreign-types-shared-0.3.1
form_urlencoded-1.2.2
freetype-sys-0.20.1
fs_extra-1.3.0
funty-2.0.0
futures-channel-0.3.33
futures-core-0.3.33
futures-io-0.3.33
futures-macro-0.3.33
futures-sink-0.3.33
futures-task-0.3.33
futures-util-0.3.33
generic-array-0.14.7
getrandom-0.2.17
getrandom-0.3.4
getrandom-0.4.3
ghash-0.5.1
h2-0.4.15
hashbrown-0.12.3
hashbrown-0.15.5
hashbrown-0.17.1
hax-lib-0.3.6
hax-lib-macros-0.3.6
hax-lib-macros-types-0.3.6
heck-0.5.0
hex-0.4.3
hex-literal-1.1.0
hkdf-0.12.4
hmac-0.12.1
home-0.5.12
hound-3.5.1
hpke-rs-0.6.1
hpke-rs-crypto-0.6.1
http-1.4.2
httparse-1.10.1
http-body-1.1.0
http-body-util-0.1.4
httpdate-1.0.3
hyper-1.11.0
hyperlocal-0.9.1
hyper-named-pipe-0.1.1
hyper-rustls-0.27.9
hyper-timeout-0.5.2
hyper-tls-0.6.0
hyper-util-0.1.20
iana-time-zone-0.1.65
iana-time-zone-haiku-0.1.2
icu_collections-2.2.0
icu_locale_core-2.2.0
icu_normalizer-2.2.0
icu_normalizer_data-2.2.0
icu_properties-2.2.0
icu_properties_data-2.2.0
icu_provider-2.2.0
ident_case-1.0.1
idna-1.1.0
idna_adapter-1.2.2
indexmap-1.9.3
indexmap-2.14.0
inout-0.1.4
ipnet-2.12.0
is_terminal_polyfill-1.70.2
itertools-0.14.0
itoa-1.0.18
java-properties-2.0.0
jiff-0.2.34
jiff-core-0.1.0
jiff-static-0.2.34
jni-0.22.4
jni-macros-0.22.4
jni-sys-0.4.1
jni-sys-macros-0.4.1
jobserver-0.1.35
js-sys-0.3.103
lazy_static-1.5.0
libbz2-rs-sys-0.2.5
libc-0.2.189
libcrux-intrinsics-0.0.6
libcrux-platform-0.0.3
libcrux-secrets-0.0.5
libcrux-sha3-0.0.8
libcrux-traits-0.0.6
libloading-0.8.9
libredox-0.1.18
linkme-0.3.37
linkme-impl-0.3.37
linux-raw-sys-0.12.1
linux-raw-sys-0.4.15
litemap-0.8.2
log-0.4.33
matchit-0.8.4
memchr-2.8.3
mime-0.3.17
miniz_oxide-0.8.9
mio-1.2.2
multimap-0.10.1
native-tls-0.2.18
neon-1.1.1
neon-macros-1.1.1
ntapi-0.4.3
num-bigint-0.4.8
num-conv-0.2.2
num_enum-0.7.6
num_enum_derive-0.7.6
num-integer-0.1.46
num-traits-0.2.19
objc2-core-foundation-0.3.2
objc2-io-kit-0.3.2
once_cell-1.21.4
once_cell_polyfill-1.70.2
opaque-debug-0.3.1
openssl-0.10.81
openssl-macros-0.1.1
openssl-probe-0.2.1
openssl-sys-0.9.117
option-ext-0.2.0
partial-default-0.1.0
partial-default-derive-0.1.0
password-hash-0.5.0
pastey-0.2.3
pathfinder_geometry-0.5.1
pathfinder_simd-0.5.6
percent-encoding-2.3.2
petgraph-0.8.3
pin-project-1.1.13
pin-project-internal-1.1.13
pin-project-lite-0.2.17
pkg-config-0.3.33
plotters-0.3.7
plotters-backend-0.3.7
plotters-svg-0.3.7
polyval-0.6.2
portable-atomic-1.14.0
portable-atomic-util-0.2.7
potential_utf-0.1.5
powerfmt-0.2.0
ppv-lite86-0.2.21
prettyplease-0.2.37
proc-macro2-1.0.107
proc-macro-crate-3.5.0
proc-macro-error2-2.0.1
proc-macro-error-attr2-2.0.0
prost-0.14.4
prost-build-0.14.4
prost-derive-0.14.4
prost-types-0.14.4
protobuf-3.7.2
protobuf-codegen-3.7.2
protobuf-parse-3.7.2
protobuf-support-3.7.2
pulldown-cmark-0.13.4
pulldown-cmark-to-cmark-22.0.0
quote-1.0.47
radium-0.7.0
rand-0.10.2
rand-0.8.7
rand-0.9.5
rand_chacha-0.3.1
rand_chacha-0.9.0
rand_core-0.10.1
rand_core-0.6.4
rand_core-0.9.5
rayon-1.12.0
rayon-core-1.13.0
redox_users-0.5.2
ref-cast-1.0.26
ref-cast-impl-1.0.26
r-efi-5.3.0
r-efi-6.0.0
regex-1.13.1
regex-automata-0.4.16
regex-syntax-0.8.11
relative-path-2.0.1
reqwest-0.12.28
ring-0.17.14
rustc_version-0.4.1
rustix-0.38.44
rustix-1.1.4
rustls-0.23.42
rustls-pki-types-1.15.1
rustls-webpki-0.103.13
rustversion-1.0.23
ryu-1.0.23
same-file-1.0.6
schannel-0.1.29
schemars-0.9.0
schemars-1.2.1
security-framework-3.7.0
security-framework-sys-2.17.0
semver-1.0.28
send_wrapper-0.6.0
serde-1.0.229
serde_core-1.0.229
serde_derive-1.0.229
serde_json-1.0.151
serde_repr-0.1.21
serde_urlencoded-0.7.1
serde_with-3.21.0
serde_with_macros-3.21.0
sha1-0.10.7
sha2-0.10.9
shlex-2.0.1
signal-hook-registry-1.4.8
simd-adler32-0.3.10
simd_cesu8-1.2.0
simdutf8-0.1.5
sketches-ddsketch-0.3.1
slab-0.4.12
smallvec-1.15.2
socket2-0.6.5
stable_deref_trait-1.2.1
static_assertions-1.1.0
strsim-0.11.1
strum-0.27.2
strum_macros-0.27.2
subtle-2.6.1
syn-2.0.119
syn-3.0.3
sync_wrapper-1.0.2
synstructure-0.13.2
sysinfo-0.37.2
system-configuration-0.7.0
system-configuration-sys-0.6.0
tap-1.0.1
tar-0.4.46
tempfile-3.27.0
thiserror-1.0.69
thiserror-2.0.19
thiserror-impl-1.0.69
thiserror-impl-2.0.19
time-0.3.54
time-core-0.1.9
time-macros-0.2.32
tinystr-0.8.3
tinyvec-1.12.0
tinyvec_macros-0.1.1
tokio-1.53.1
tokio-macros-2.7.1
tokio-native-tls-0.3.1
tokio-rustls-0.26.4
tokio-stream-0.1.19
tokio-util-0.7.19
toml_datetime-1.1.1+spec-1.1.0
toml_edit-0.25.13+spec-1.1.0
toml_parser-1.1.2+spec-1.1.0
tonic-0.14.6
tonic-build-0.14.6
tonic-prost-0.14.6
tonic-prost-build-0.14.6
tower-0.5.3
tower-http-0.6.11
tower-layer-0.3.3
tower-service-0.3.3
tracing-0.1.44
tracing-attributes-0.1.31
tracing-core-0.1.36
try-lock-0.2.5
ttf-parser-0.20.0
typenum-1.20.1
unicase-2.9.0
unicode-ident-1.0.24
universal-hash-0.5.1
untrusted-0.9.0
ureq-3.3.0
ureq-proto-0.6.0
url-2.5.8
utf8_iter-1.0.4
utf8parse-0.2.2
utf8-zero-0.8.1
uuid-1.24.0
vcpkg-0.2.15
version_check-0.9.5
walkdir-2.5.0
want-0.3.1
wasi-0.11.1+wasi-snapshot-preview1
wasip2-1.0.4+wasi-0.2.12
wasm-bindgen-0.2.126
wasm-bindgen-futures-0.4.76
wasm-bindgen-macro-0.2.126
wasm-bindgen-macro-support-0.2.126
wasm-bindgen-shared-0.2.126
webpki-roots-1.0.9
web-sys-0.3.103
which-4.4.2
which-7.0.3
winapi-0.3.9
winapi-i686-pc-windows-gnu-0.4.0
winapi-util-0.1.11
winapi-x86_64-pc-windows-gnu-0.4.0
windows-0.61.3
windows-0.62.2
windows_aarch64_gnullvm-0.52.6
windows_aarch64_msvc-0.52.6
windows-collections-0.2.0
windows-collections-0.3.2
windows-core-0.61.2
windows-core-0.62.2
windows-future-0.2.1
windows-future-0.3.2
windows_i686_gnu-0.52.6
windows_i686_gnullvm-0.52.6
windows_i686_msvc-0.52.6
windows-implement-0.60.2
windows-interface-0.59.3
windows-link-0.1.3
windows-link-0.2.1
windows-numerics-0.2.0
windows-numerics-0.3.1
windows-registry-0.6.1
windows-result-0.3.4
windows-result-0.4.1
windows-strings-0.4.2
windows-strings-0.5.1
windows-sys-0.52.0
windows-sys-0.59.0
windows-sys-0.61.2
windows-targets-0.52.6
windows-threading-0.1.0
windows-threading-0.2.1
windows_x86_64_gnu-0.52.6
windows_x86_64_gnullvm-0.52.6
windows_x86_64_msvc-0.52.6
winnow-1.0.4
winsafe-0.0.19
wio-0.2.2
wit-bindgen-0.57.1
writeable-0.6.3
wyz-0.5.1
x25519-dalek-2.0.1
xattr-1.6.1
xshell-0.2.7
xshell-macros-0.2.7
yeslogic-fontconfig-sys-6.0.1
yoke-0.8.3
yoke-derive-0.8.2
zerocopy-0.8.55
zerocopy-derive-0.8.55
zerofrom-0.1.8
zerofrom-derive-0.1.7
zeroize-1.9.0
zeroize_derive-1.5.0
zerotrie-0.2.4
zerovec-0.11.6
zerovec-derive-0.11.3
zmij-1.0.23
"

CHKL_TIMESTAMPS=(
	"media-libs/libpulse-9999"
)

inherit abseil-cpp cargo chkl edo protobuf rust rustflags-hardened sandbox-changes secure-version

if [[ "${PV}" =~ "9999" ]] ; then
	FALLBACK_COMMIT="ae5d7bddb1ea2e6f8048d7ba78f891c30e5b65be"
	EGIT_BRANCH="main"
	EGIT_CHECKOUT_DIR="${WORKDIR}/${P}"
	EGIT_REPO_URI="https://github.com/signalapp/ringrtc.git"
	FALLBACK_COMMIT="a934f413e487d6cf86dd24598a3d6f2dc3c246d5" # Jan 25, 2024
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	S="${WORKDIR}/${P}"
	inherit git-r3
else
	KEYWORDS="~amd64 ~arm64"
	S="${WORKDIR}/${PN}-${PV}"
	SRC_URI="
$(cargo_crate_uris ${CRATES})
https://github.com/signalapp/ringrtc/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
	"
fi

DESCRIPTION="A middleware library providing Signal Messenger applications with video and voice calling services built on top of WebRTC"
HOMEPAGE="
	https://github.com/signalapp/ringrtc
"
LICENSE="
	AGPL-3
"
RESTRICT="mirror"
SLOT="0/"$(ver_cut "1-2" "${PV}")
IUSE+=" dev system-webrtc"
RDEPEND+="
	>=media-libs/libpulse-${LIBPULSE_PV}:=
"
DEPEND+="
	${RDEPEND}
"
BDEPEND+="
	>=dev-build/cmake-3.22.1
	|| (
		dev-lang/rust:${RUST_PV}
		dev-lang/rust-bin:${RUST_PV}
	)
"
DOCS=( "CHANGELOG.md" "README.md" )
PATCHES=(
	"${FILESDIR}/${PN}-2.70.0-build-files-changes.patch"
)

pkg_setup() {
	rust_pkg_setup
	export ECARGO="cargo"
einfo "ECARGO:  ${ECARGO}"
	if ! use system-webrtc ; then
		sandbox-changes_no_network_sandbox "To download prebuilt webrtc"
	fi
}

src_unpack() {
	if [[ "${PV}" =~ "9999" ]] ; then
		if in_iuse fallback-commit && use fallback-commit ; then
			EGIT_COMMIT="${FALLBACK_COMMIT}"
		fi
		git-r3_fetch
		git-r3_checkout
ewarn "TODO:  finish"
	else
		#unpack ${A}
		cargo_src_unpack
		cp -aT \
			"${FILESDIR}/${PV}"* \
			"${S}" \
			|| die
	fi
	cd "${S}" || die
	if ! use system-webrtc ; then
		if [[ "${ABI}" == "amd64" ]] ; then
			edo ./bin/fetch-artifact --platform linux-x64 --release
		elif [[ "${ABI}" == "amd64" ]] ; then
			edo ./bin/fetch-artifact --platform linux-arm64 --release
		else
eerror "ARCH=${ARCH} is not supported"
			die
		fi
	fi
}

src_configure() {
	chkl_check_many_timestamps
	rustflags-hardened_append
	abseil-cpp_src_configure
	protobuf_src_configure
	export PATH="${HOME}/.cargo/bin:${PATH}"
}

src_compile() {
	cargo_src_compile
	edo ./bin/build-desktop --ringrtc-only --release
}

src_install() {
	docinto "licenses"
	dodoc "LICENSE"
	dodir "/usr/lib/signal/ringrtc"
	die "FIXME: finish"
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
