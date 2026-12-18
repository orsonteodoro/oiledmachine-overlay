# Copyright 2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# U24

# We use the upstream lockfiles for both pnpm and cargo.
# Assuming frequent ebuild updates.

# This ebuild uses AI generated code and suggested fixes.

# go version:  https://github.com/vercel/vercel/blob/vercel%4057.0.0/internals/ipc-proxy/build.mjs#L15

# To update lockfile
# PATH=$(realpath "../../scripts")":${PATH}"
# PNPM_UPDATER_VERSIONS="57.0.0" pnpm_updater_update_locks.sh

MY_PN="vercel"
MY_P="${MY_PN}-${PV}"

inherit secure-version

NODE_SLOT="24" # Based on https://github.com/vercel/vercel/blob/vercel%4057.0.0/.github/workflows/release.yml
PNPM_SLOT="9"
PNPM_TARBALL="${MY_P}.tar.gz"
RUST_MAX_VER="${RUST_LLVM_LIVE_PV}"
RUST_MIN_VER="${RUST_LLVM_LIVE_PV}" # See https://github.com/vercel/vercel/blob/vercel%4057.0.0/.github/workflows/release.yml#L48
RUST_PV="${RUST_LLVM_LIVE_INTERNAL_VERSION}"
RUST_EXPECTED_TIMESTAMP=${RUST_LLVM_LIVE_UNIX_TIMESTAMP}

LLVM_SLOT=${RUST_LLVM_LIVE_SLOT}
LLVM_COMPAT=( ${LLVM_SLOT} )

PNPM_AUDIT_FIX_ARGS=(
)

PNPM_INSTALL_ARGS=(
)

inherit edo flag-o-matic pnpm rust sandbox-changes

if [[ "${PV}" =~ "9999" ]] ; then
	FALLBACK_COMMIT="fabae940acf33ca050f0767d3d5dadc61fcffe32"
	EGIT_BRANCH="main"
	EGIT_CHECKOUT_DIR="${WORKDIR}/${MY_PN}-${MY_PN}-${PV}"
	EGIT_REPO_URI="https://github.com/vercel/vercel.git"
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	inherit git-r3
else
	#KEYWORDS="~amd64 ~arm64" # Disabled temporarily for supply chain attack mitigation.  Enable after 57.0.1 point release.
	SRC_URI="
https://github.com/vercel/vercel/archive/refs/tags/vercel@${PV}.tar.gz
	-> ${MY_P}.tar.gz
	"
fi

S="${WORKDIR}/${MY_PN}-${MY_PN}-${PV}"

DESCRIPTION="Vercel CLI"
HOMEPAGE="
	https://github.com/vercel/vercel
	https://vercel.com/docs/cli
"
LICENSE="
	Apache-2.0
	Vercel-Legal
	Vercel-Privacy-Policy
"
IUSE+=" ebuild_revision_12"
SLOT="0"
DEPEND+="
"
RDEPEND+="
	${DEPEND}
"
BDEPEND+="
	>=dev-lang/go-1.23.12
	>=net-libs/nodejs-${NODEJS_24_PV}:${NODE_SLOT}
	dev-util/rustup
	dev-vcs/git
	llvm-core/clang:${LLVM_SLOT}
	llvm-core/llvm:${LLVM_SLOT}
	llvm-core/lld:${LLVM_SLOT}
	sys-apps/pnpm:${PNPM_SLOT}
	|| (
		dev-lang/rust-bin:${RUST_PV}
		dev-lang/rust:${RUST_PV}
	)
"
RESTRICT="mirror"

verify_rust() {
	if "${RUSTC}" --version | grep -q "nightly" ; then
		local actual_timestamp=$(rustc --version | cut -f 4 -d " " | sed -e "s|)||g" | sed -e "s|-||g")
		local expected_timestamp=${RUST_EXPECTED_TIMESTAMP}
		local current_timestamp=$(date --date="${actual_timestamp}" "+%s")
		if (( ${current_timestamp} < ${expected_timestamp} )) ; then
eerror "You need to re-emerge =dev-lang/rust-bin-9999 or =dev-lang/rust"
eerror "Actual timestamp:  ${actual_timestamp}"
eerror "Expected timestamp:  >= ${expected_timestamp}"
			die
		fi
	fi
}

pkg_setup() {
ewarn "Do not use this 57.0.0 release until the next the patch release(s) to mitigate against a supply chain attack."
ewarn "The ebuild release is to ensure the dependency requirements are in place."
ewarn "Please use the even number major release 56.x series instead."
ewarn "Wait for the 5 minute pause to expire to continue."
	sleep 300

	sandbox-changes_no_network_sandbox "For downloading node micropackages and missing Rust wasm32-wasip2 target"

	# Reduce downloads for frequently versioned bumped releases.
	local EDISTDIR="${PORTAGE_ACTUAL_DISTDIR:-${DISTDIR}}"
	export PNPM_CACHE_FOLDER="${EDISTDIR}/pnpm-download-cache-${PNPM_SLOT}/${CATEGORY}/${PN}-${PV%%.*}"

	export TURBO_TELEMETRY_DISABLED=1
	export DO_NOT_TRACK=1
	pnpm_pkg_setup
	rust_pkg_setup
	verify_rust
}

src_unpack() {
	rustup-init-gentoo -s || die
	export PATH="${HOME}/.cargo/bin:${PATH}"
	"${RUSTC}" --version || die

	# Required for @vercel/python-analysis:build
	# It will download so placed here.
	# It is assumed that both dev-lang/rust and dev-lang/rust-bin do not have this target.
	edo rustup override set ${RUST_PV}
	edo rustup install ${RUST_PV}
	edo rustup target add wasm32-wasip2
	export PATH=$(realpath "${HOME}/.rustup/toolchains/${RUST_PV}-"*"-unknown-linux-gnu/bin")":${PATH}"

echo # Insert new line
einfo "rustc version: "$(rustc --version || die)

	if [[ "${PV}" =~ "9999" ]] ; then
		if in_iuse fallback-commit && use fallback-commit ; then
			EGIT_COMMIT="${FALLBACK_COMMIT}"
		fi
		git-r3_fetch
		git-r3_checkout
		pnpm_src_unpack
	else
		pnpm_src_unpack
	fi
}

src_configure() {
	export TURBO_TELEMETRY_DISABLED=1
	export DO_NOT_TRACK=1

	export LD_LIBRARY_PATH=$(realpath "${HOME}/.rustup/toolchains/${RUST_PV}-"*"-unknown-linux-gnu/lib")":${LD_LIBRARY_PATH}"
	# Remove the distro Rust references and use upstream's Rust.
	export PATH=$(echo "${PATH}" | tr ':' $'\n' | sed -e "\|/opt/rust|d" -e "\|/usr/lib/rust|d" | tr $'\n' ":")

	export PATH="/usr/lib/llvm/${LLVM_SLOT}/bin:${PATH}"
# Prevent
# note: gcc: error: unrecognized command-line option '--target=wasm32-wasip2'
	export CC="${CHOST}-clang-${LLVM_SLOT}"
	export CXX="${CHOST}-clang++-${LLVM_SLOT}"
	export CPP="${CC} -E"
	unset LD
	filter-flags "-fuse-ld=*"

	append-flags "-fuse-ld=lld"

# TODO
#	if has_version "~dev-lang/rust-${RUST_PV}" ; then
#		local base_path="${BROOT}/usr/lib/rust/${RUST_PV}"
#		export PATH="${base_path}/bin:${PATH}"
#		export LD_LIBRARY_PATH="${base_path}/lib:${LD_LIBRARY_PATH}"
#	elif has_version "~dev-lang/rust-bin-${RUST_PV}" ; then
#		local base_path="${BROOT}/opt/rust-bin-${RUST_PV}"
#		export PATH="${base_path}/bin:${PATH}"
#		export LD_LIBRARY_PATH="${base_path}/lib:${LD_LIBRARY_PATH}"
#	fi

	RUSTFLAGS+=" -L "$(realpath "${HOME}/.rustup/toolchains/${RUST_PV}-"*"-unknown-linux-gnu/lib/rustlib/wasm32-wasip2/lib")

einfo "CC:  ${CC}"
einfo "CXX:  ${CXX}"
einfo "CPP:  ${CPP}"
einfo "LD:  ${LD}"
einfo "CFLAGS:  ${CFLAGS}"
einfo "CXXFLAGS:  ${CXXFLAGS}"
einfo "LDFLAGS:  ${LDFLAGS}"
einfo "RUSTFLAGS:  ${RUSTFLAGS}"
einfo "PATH:  ${PATH}"
einfo "LD_LIBRARY_PATH:  ${LD_LIBRARY_PATH}"
}

src_compile() {
	pnpm_hydrate
	epnpm --version
	epnpm "build"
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
		-name "*.rb" -o \
		-name "*.pl" -o \
		-perm -100 \) \
		-exec chmod 0755 {} + \
		|| die "chmod executables failed"
}

src_install() {
	shopt -s dotglob # Copy hidden files

	local d

	# There are a lot of dangling symlink references.
	# We just copy everything since we don't know what deep dependencies are
	# required for dependency of dependency.
	d="/opt/vercel"
	dodir "${d}"
	mv * "${ED}/${d}" || die

	cat "${FILESDIR}/vc" > "${T}/vc" || die
	sed -i -e "s|@NODE_SLOT@|${NODE_SLOT}|g" "${T}/vc"
	exeinto "/usr/bin"
	doexe "${T}/vc"
	dosym "/usr/bin/vc" "/usr/bin/vercel"

	sanitize_file_permissions
	fperms 0755 "/usr/bin/vc"

	shopt -u dotglob # Skip hidden files
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
# OILEDMACHINE-OVERLAY-TEST:  PASSED 52.2.1 (20260430)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 53.0.1 (20260430)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 56.5.0 (20260724)
