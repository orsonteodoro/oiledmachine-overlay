# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# This ebuild uses AI for synthetic data or estimations.
# This ebuild uses suggestions from AI to build on Linux.

# TODO:
# For 8.30.0 or later ebuild release:
# Add ebuild @signalapp/libsignal-client (Rust/TS) for custom hardening
# Add ebuild @signalapp/sqlcipher (C++) for custom hardening
# Add ebuild @signalapp/ringrtc (C++) for custom hardening
# Install @signalapp/libsignal-client to /usr/lib/signal/libsignal-client
# Install @signalapp/sqlcipher to /usr/lib/signal/sqlcipher
# Install @signalapp/ringrtc to /usr/lib/signal/ringrtc

# @signalapp/libsignal-client ebuild configure phase:
#rustflags-hardened_append
# @signalapp/libsignal-client ebuild compile phase:
#cargo build --release

# @signalapp/sqlcipher ebuild configure phase:
#cflags-hardened_append
#./configure --prefix=/usr --enable-tempstore=yes
# @signalapp/sqlcipher ebuild compile phase:
#make

# Change package.json for signal-desktop ebuild:
#"dependencies": {
#  "@signalapp/libsignal-client": "file:/usr/lib/signal/libsignal-client",
#  "@signalapp/sqlcipher": "file:/usr/lib/signal/sqlcipher"
#  "@signalapp/ringrtc": "file:/usr/lib/signal/ringrtc"
#}

# To update use:
# PATH=$(realpath "../../scripts")":${PATH}"
# PNPM_UPDATER_PROJECT_ROOT="Signal-Desktop-8.38.0" pnpm_updater_update_locks.sh

# Ignore if error:
# Could not detect abi for version ' + target + ' and runtime ' + runtime + '.  Updating "node-abi" might help solve this issue if it is a new release of ' + runtime)
# https://github.com/signalapp/Signal-Desktop/blob/v8.30.0/CONTRIBUTING.md#known-issues

# Do the following in ${S} if you get:
# [WARN] Issues with peer dependencies found. Run "pnpm peers check" to list them.
#PATH="/usr/lib/node/24/bin:/var/tmp/portage/net-im/signal-desktop-8.30.0/homedir/.cache/node/corepack/v1/pnpm/11.10.0/bin:${PATH}" pnpm peers check

MY_PN="Signal-Desktop"
MY_PN2="Signal"

inherit secure-version secure-version-node

# See
# https://releases.electronjs.org/releases.json
# https://github.com/electron/node-abi/blob/v3.71.0/abi_registry.json
# prebuilt-install depends on node-abi
# Use the newer Electron to increase mitigation with vendor static libs.
_ELECTRON_DEP_ROUTE="secure" # reproducible or secure
NPM_SLOT="3" # Upstream CI/CD uses npm 10.9.9:3
PNPM_AUDIT_FIX=1
PNPM_AUDIT_FIX_ARG="override" # Avoid [ELIFECYCLE] Command failed.
PNPM_SLOT="9" # Upstream CI/CD uses pnpm 11.24.0:9
NODE_SLOT="24" # Upstream uses 24.14.0 from .nvmrc
NODE_ENV="development"
RUST_MAX_VER="${RUST_LLVM_LIVE_PV}" # Inclusive
RUST_MIN_VER="${RUST_LLVM_LIVE_PV}" # llvm-23.1.  Rust is required to build @swc/core@1.16.22 from source but not required to build signal-desktop.
# https://github.com/rust-lang/rust/commits/main/src/version		# nightly-2026-04-10
# https://github.com/swc-project/swc/blob/v1.16.22/rust-toolchain	# Find committer-date:2026-04-10 or committer-date:<=2026-04-10 in rust repo
SECURE_VERSION_NODE_EBUILD_UPDATE=1797310727
VIRTUALX_REQUIRED="manual"

RUST_PV="${RUST_MIN_VER}"
#export CI="true" # Avoid error during `pnpm install -P`

PNPM_INSTALL_ARGS=(
)

ELECTRON_BUILDER_PV="${NODE_ELECTRON_BUILDER_PV}" # Same as upstream.
NODE_ZOD_PV="4.6.6" # Same as upstream

if [[ "${_ELECTRON_DEP_ROUTE}" == "secure" ]] ; then
	# Ebuild maintainer's choice
	ELECTRON_APP_ELECTRON_PV="${NODE_24_ELECTRON_PV}"
else
	# Upstream's choice
	ELECTRON_APP_ELECTRON_PV="45.4.1" # Chromium 156.0.8078.100, Node 24.22.3
fi

NPM_INSTALL_ARGS=(
	"--prefer-offline"
)

NPM_AUDIT_FIX_ARGS=(
	"--prefer-offline"
)

NPM_DEDUPE_ARGS=(
)

#if [[ "${PNPM_UPDATE_LOCK}" != "1" ]] ; then
#	PNPM_INSTALL_ARGS+=( "--force" )
#fi

QA_PREBUILT="
	opt/Signal/libvk_swiftshader.so
	opt/Signal/libffmpeg.so
	opt/Signal/resources/app.asar.unpacked/node_modules/*
	opt/Signal/chrome_crashpad_handler
	opt/Signal/chrome-sandbox
	opt/Signal/libvulkan.so.1
	opt/Signal/signal-desktop
"

CHKL_TIMESTAMPS=(
	"net-misc/curl-9999"
	"sys-apps/firejail-9999"
)

inherit chkl edo electron-app lcnr pax-utils pnpm npm rust unpacker virtualx xdg

S="${WORKDIR}/${MY_PN}-${PV}"
SRC_URI="
$(electron-app_gen_electron_uris)
https://github.com/signalapp/Signal-Desktop/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
"

DESCRIPTION="Allows you to send and receive messages of Signal Messenger on your computer"
HOMEPAGE="
	https://signal.org/
	https://github.com/signalapp/Signal-Desktop
"

LICENSE="
	${ELECTRON_APP_LICENSES}
	AGPL-3
"
if [[ "${_ELECTRON_DEP_ROUTE}" == "secure" ]] ; then
	LICENSE+="
		electron-45.7.0-chromium.html
	"
else
	LICENSE+="
		electron-45.4.1-chromium.html
	"
fi
SLOT="0"
KEYWORDS="-* amd64"
RESTRICT="splitdebug binchecks strip mirror" # Prevent slow down and snooping
IUSE+="
firejail wayland +X
ebuild_revision_118
"
REQUIRED_USE+="
	|| (
		X
		wayland
	)
"
# RRDEPEND already added from electron-app
RDEPEND+="
	!net-im/signal-desktop-bin
	>=media-fonts/noto-emoji-20231130:=
	>=media-libs/libpulse-${LIBPULSE_PV}:=
"
# Both pnpm/npm are strict versioning because of vulnerability history and lockfile compatibility.
BDEPEND+="
	>=app-arch/unzip-${UNZIP_PV}
	>=net-libs/nodejs-${NODEJS_24_PV}:${NODE_SLOT}=[webassembly(+)]
	>=net-misc/curl-${CURL_PV}
	|| (
		~sys-apps/pnpm-${NODE_PNPM_12_PV}:9
		~sys-apps/pnpm-${NODE_PNPM_11_PV}:9
	)
	|| (
		~sys-apps/npm-${NODE_NPM_12_PV}:3
		~sys-apps/npm-${NODE_NPM_11_PV}:3
	)
	|| (
		dev-lang/rust:${RUST_PV}
		dev-lang/rust-bin:${RUST_PV}
	)
	X? (
		${VIRTUALX_DEPEND}
	)
	wayland? (
		gui-wm/tinywl
	)
"
PDEPEND+="
	firejail? (
		>=sys-apps/firejail-${FIREJAIL_PV}
	)
"

gen_git_tag() {
	local path="${1}"
	local tag_name="${2}"
einfo "Generating tag start for ${path}"
	pushd "${path}" >/dev/null 2>&1 || die
		git init || die
		git config user.email "name@example.com" || die
		git config user.name "John Doe" || die
		touch dummy || die
		git add dummy || die
		git commit -m "Dummy" || die
		git tag "${tag_name}" || die
	popd >/dev/null 2>&1 || die
einfo "Generating tag done"
}

get_deps() {
	cd "${S}" || die
	[[ -d "${S}/node_modules/.bin" ]] || die
	export PATH="${S}/node_modules/.bin:${PATH}"
	epnpm run build:acknowledgments
	epnpm run electron:install-app-deps
}

pkg_setup() {
	secure-version-node_check_update
	pnpm_pkg_setup
	npm_pkg_setup
	rust_pkg_setup
	if has_version "dev-lang/rust-bin:${RUST_PV}" ; then
		rust_prepend_path "${RUST_PV}" "binary"
	elif has_version "dev-lang/rust:${RUST_PV}" ; then
		rust_prepend_path "${RUST_PV}" "source"
	else
eerror "Rust ${RUST_PV} required for @swc/core"
		die
	fi
	electron-app_pkg_setup

	# Prevent error when doing `pnpm audit --fix=update`
	# FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
	export NODE_OPTIONS="--max-old-space-size=4096"

	# Do not remove these two.  It is required to build to avoid during pnpm install:
	# [ELIFECYCLE] Command failed with exit code 1.
	export NPM_CONFIG_LOGLEVEL="verbose"
	export NPM_CONFIG_NODE_GYP="echo"

#└─ Failed in 16.1s at /var/tmp/portage/net-im/signal-desktop-8.38.0/work/Signal-Desktop-8.38.0/packages/types
#[ELIFECYCLE] Command failed with exit code 132.
	if [[ "${ARCH}" == "amd64" && ! "${CFLAGS}" =~ "-march" ]] ; then
ewarn "Adding -march=x86-64 to CFLAGS/CXXFLAGS"
		export CFLAGS="-march=x86-64 ${CFLAGS}"
		export CXXFLAGS="-march=x86-64 ${CXXFLAGS}"
	fi
}

pnpm_audit_post() {
# Required to prevent:
# [ERR_PNPM_NO_MATCHING_VERSION] No matching version found for electron@^23.3.14 while fetching it
	if [[ "${PNPM_AUDIT_FIX}" == "1" ]] ; then
	# The `pnpm audit --fix` gets it wrong sometimes.

einfo "DEBUG:  Fixing audit changes"
einfo "DEBUG:  Deleting old electron changes suggested by pnpm audit --fix"
		sed -i -e "\|23.3.14|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|28.3.2|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|35.7.5|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|38.8.6|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|39.8.5|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|39.8.10|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|39.8.9|d" "${S}/pnpm-workspace.yaml" || die

einfo "DEBUG:  Allowing only the pinned fabric versions and rejected non-pinned suggested by pnpm audit --fix"
		sed -i -e "\|fabric.*7.2.0|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|fabric.*7.4.0|d" "${S}/pnpm-workspace.yaml" || die

einfo "DEBUG:  Deleting non-existing extract-zip version suggested by pnpm audit --fix"
		sed -i -e "\|extract-zip.*2.0.2|d" "${S}/pnpm-workspace.yaml" || die

einfo "DEBUG:  Deleting newer app-builder-lib version suggested by pnpm audit --fix"
		sed -i -e "\|26.15.0|d" "${S}/pnpm-workspace.yaml" || die

einfo "DEBUG:  Deleting newer zod version suggested by pnpm audit --fix"
		sed -i -e "\|zod@<4.6.6|d" "${S}/pnpm-workspace.yaml" || die

	# Only webpack-dev-middleware 6.x is allowed for @storybook/builder-webpack5
#einfo "DEBUG:  Deleting newer webpack-dev-middleware version suggested by pnpm audit --fix"
#		sed -i -e "\|webpack-dev-middleware|d" "${S}/pnpm-workspace.yaml" || die

einfo "DEBUG:  Deleting newer tar version suggested by pnpm audit --fix"
		sed -i -e "\|tar@<8.0.0.*8.0.0|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|tar@<8.0.2.*8.0.2|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|tar@>=7.0.0 <8.0.0.*8.0.0|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|tar@>=7.5.0 <8.0.0.*8.0.0|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|tar@>=7.5.22 <8.0.0.*8.0.0|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|tar@>=7.5.5 <8.0.0.*8.0.0|d" "${S}/pnpm-workspace.yaml" || die
	fi
}

_apply_patches() {
	[[ "${ALREADY_PATCHED}" == "1" ]] && return

	if [[ "${PNPM_UPDATE_LOCK}" == "1" ]] ; then
		export PATH="/usr/lib/node/${NODE_SLOT}/bin:${PATH}"
		NODE_PV=$(node --version | sed -e "s|^v||g")
		PNPM_PV=$("${HOME}/.cache/node/corepack/v1/pnpm/"*"/bin/pnpm" --version)
		[[ -z "${NODE_PV}" ]] && die "QA:  NODE_PV is undefined"
		[[ -z "${PNPM_PV}" ]] && die "QA:  PNPM_PV is undefined"
einfo "NODE_PV:  ${NODE_PV}"
einfo "PNPM_PV:  ${PNPM_PV}"
		eapply "${FILESDIR}/${PN}-8.38.0-project-files-changes.patch"

		sed -i -e "s|@NODE_PV@|${NODE_PV}|g" "${S}/package.json" || die
		sed -i -e "s|@PNPM_PV@|${PNPM_PV}|g" "${S}/package.json" || die

	# Must be pinned
		sed -i -e "s|@ELECTRON_BUILDER_PV@|${ELECTRON_BUILDER_PV}|g" "${S}/pnpm-workspace.yaml" || die

		sed -i -e "s|@NODE_24_ELECTRON_PV@|${NODE_24_ELECTRON_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_AJV_PV@|${NODE_AJV_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_AT_REMIX_RUN_ROUTER_PV@|${NODE_AT_REMIX_RUN_ROUTER_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_AT_SWC_CORE_PV@|${NODE_AT_SWC_CORE_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_AT_XMLDOM_XMLDOM_PV@|${NODE_AT_XMLDOM_XMLDOM_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_BABEL_CORE_7_PV@|${NODE_BABEL_CORE_7_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_BABEL_RUNTIME_7_PV@|${NODE_BABEL_RUNTIME_7_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_CSV_PARSE_PV@|${NODE_CSV_PARSE_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_ESBUILD_PV@|${NODE_ESBUILD_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_FLATTED_PV@|${NODE_FLATTED_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_IMMUTABLE_4_PV@|${NODE_IMMUTABLE_4_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_JS_YAML_4_PV@|${NODE_JS_YAML_4_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_JWS_3_PV@|${NODE_JWS_3_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_LINKIFY_IT_5_PV@|${NODE_LINKIFY_IT_5_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_MINIMATCH_11_PV@|${NODE_MINIMATCH_11_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_MOMENT_PV@|${NODE_MOMENT_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_NODE_ABI_4_PV@|${NODE_NODE_ABI_4_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_PICOMATCH_2_PV@|${NODE_PICOMATCH_2_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_POSTCSS_PV@|${NODE_POSTCSS_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_REACT_ROUTER_8_PV@|${NODE_REACT_ROUTER_8_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_ROLLUP_3_PV@|${NODE_ROLLUP_3_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_SAX_PV@|${NODE_SAX_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_SERIALIZE_JAVASCRIPT_PV@|${NODE_SERIALIZE_JAVASCRIPT_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_SHELL_QUOTE_PV@|${NODE_SHELL_QUOTE_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_STORYBOOK_8_PV@|${NODE_STORYBOOK_8_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_SVGO_4_PV@|${NODE_SVGO_4_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_TAR_PV@|${NODE_TAR_7_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_QS_PV@|${NODE_QS_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_UNDICI_6_PV@|${NODE_UNDICI_6_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_UUID_13_PV@|${NODE_UUID_13_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_VITE_8_PV@|${NODE_VITE_8_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_WEBPACK_5_PV@|${NODE_WEBPACK_5_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_ZOD_PV@|${NODE_ZOD_PV}|g" "${S}/pnpm-workspace.yaml" || die

	# Prevent:
	# [WARN] Issues with peer dependencies found. Run "pnpm peers check" to list them.
		sed -i -e "s|@NODE_APP_BUILDER_LIB_PV@|${NODE_APP_BUILDER_LIB_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_DMG_BUILDER_PV@|${NODE_DMG_BUILDER_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_ELECTRON_BUILDER_SQUIRREL_WINDOWS_PV@|${NODE_ELECTRON_BUILDER_SQUIRREL_WINDOWS_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_REACT_19_PV@|${NODE_REACT_19_PV}|g" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "s|@NODE_REACT_DOM_19_PV@|${NODE_REACT_DOM_19_PV}|g" "${S}/pnpm-workspace.yaml" || die

	# Prevent:
	# configuration.mac has an unknown property 'signInstaller'
		sed -i -e "\|signInstaller|d" "${S}/package.json" || die
	fi

einfo "Increasing verbosity to debug"
	ALREADY_PATCHED=1
}

pnpm_unpack_post() {
einfo "DEBUG:  Called pnpm_unpack_post()"
	_apply_patches
}

src_unpack() {
	pnpm_hydrate

	# Prevent fatal [ELIFECYCLE] Command failed with windows-ucv preinstall
	npm_hydrate

	if [[ "${PNPM_UPDATE_LOCK}" == "1" ]] ; then
		unpack "${P}.tar.gz"
		#die
		cd "${S}" || die

		_apply_patches

	# The package contains multiple pnpm-lock.yaml.
		local EDISTDIR="${PORTAGE_ACTUAL_DISTDIR:-${DISTDIR}}"
		export PNPM_ENABLE_OFFLINE_MODE=1
		export PNPM_CACHE_FOLDER="${EDISTDIR}/npm-download-cache-${PNPM_SLOT}/${CATEGORY}/${P}"
		einfo "DEBUG:  Default cache folder:  ${HOME}/.npm/_cacache"
		einfo "PNPM_ENABLE_OFFLINE_MODE:  ${YARN_ENABLE_OFFLINE_MODE}"
		einfo "PNPM_CACHE_FOLDER:  ${PNPM_CACHE_FOLDER}"
		rm -rf "${HOME}/.npm/_cacache"
		mkdir -p "${HOME}/.npm" || die
		ln -s "${PNPM_CACHE_FOLDER}" "${HOME}/.npm/_cacache" # npm likes to remove the ${HOME}/.npm folder
		addwrite "${EDISTDIR}"
		addwrite "${PNPM_CACHE_FOLDER}"
		mkdir -p "${PNPM_CACHE_FOLDER}"

		# Fix the lockfiles after pnpm-workspace.yaml overrides changed.
		find "${S}" -name "pnpm-lock.yaml" -type f -delete || die

		# Generate the required lockfile first for `pnpm audit`.
		epnpm install "${PNPM_INSTALL_ARGS[@]}" --recursive

		# DoS = Denial of Service
		# DT = Data Tampering
		# ID = Information Disclosure
		# SS = Subsequent System (Indirect attack)
		# VS = Vulnerable System (Direct attack)
		# ZC = Zero Click Attack (AV:N, PR:N, UI:N)
		# RCE = Remote Code Execution

	# The brace-expansion version changes breaks build.
	# The pinned version of fabric is required.
	# The pinned version of minimatch is required.

		epnpm audit --fix=${PNPM_AUDIT_FIX_ARG}
		pnpm_audit_post

	#############################
	# Custom version bumps
	#############################
		deps=(
	# Required for custom version bump
			"electron@${ELECTRON_APP_ELECTRON_PV}"
		)
		epnpm install "${deps[@]}" -D -w "${PNPM_INSTALL_ARGS[@]}"

		epnpm dedupe

	#############################################################
	# Pinned dependencies or add dependency as production section
	#############################################################
		deps=(
			"fabric@4.6.0"					# Pinned version required
			"electron-builder@${ELECTRON_BUILDER_PV}"	# Pinned version required
		)
		epnpm install "${deps[@]}" -D -w "${PNPM_INSTALL_ARGS[@]}"

		deps=(
			"file-uri-to-path@1.0.0"			# Set as production dependency required
		)
		epnpm install "${deps[@]}" -P -w "${PNPM_INSTALL_ARGS[@]}"

		sed -i -e "s|disabled_postinstall|postinstall|g" "package.json" || die

	#############################################################
	# Final fixes
	#############################################################
	#
	# pnpm is sloppy/inconsistent.  It is fixed in pnpm-lock.yaml but missed
	# some spots in package.json that offends Dependabot that it is strict
	# about.
	#
		patch_build_files() {
			sed -i -e "s|\"@babel/core\": \"7.29.0\"|\"@babel/core\": \"${NODE_BABEL_CORE_7_PV}\"|g" "${S}/package.json" || die
			sed -i -e "s|\"csv-parse\": \"6.2.1\"|\"csv-parse\": \"${NODE_CSV_PARSE_PV}\"|g" "${S}/package.json" || die
			sed -i -e "s|\"js-yaml\": \"4.1.1\"|\"js-yaml\": \"${NODE_JS_YAML_4_PV}\"|g" "${S}/package.json" || die
			sed -i -e "s|\"js-yaml\": \"4.1.1\"|\"js-yaml\": \"${NODE_JS_YAML_4_PV}\"|g" "${S}/danger/package.json" || die
			sed -i -e "s|\"linkify-it\": \"5.0.1\"|\"linkify-it\": \"${NODE_LINKIFY_IT_PV}\"|g" "${S}/package.json" || die
			sed -i -e "s|\"moment\": \"2.30.1\"|\"moment\": \"${NODE_MOMENT_PV}\"|g" "${S}/package.json" || die
			sed -i -e "s|\"svgo\": \"4.0.1\"|\"svgo\": \"${NODE_SVGO_4_PV}\"|g" "${S}/package.json" || die
			sed -i -e "s|\"storybook\": \"8.6.18\"|\"storybook\": \"${NODE_STORYBOOK_8_PV}\"|g" "${S}/package.json" || die
			sed -i -e "s|\"uuid\": \"13.0.0\"|\"uuid\": \"${NODE_UUID_13_PV}\"|g" "${S}/package.json" || die
			sed -i -e "s|\"webpack\": \"5.96.1\"|\"webpack\": \"${NODE_WEBPACK_5_PV}\"|g" "${S}/package.json" || die
			sed -i -e "s|\"vite\": \"8.0.16\"|\"vite\": \"${NODE_VITE_8_PV}\"|g" "${S}/sticker-creator/package.json" || die
		}
einfo "QA:  Remove react-router@<8.3.0 from pnpm-lock.yaml"

		patch_build_files

einfo "Copying lockfiles"
		mkdir -p "${WORKDIR}/lockfile-image" || die
		local LOCKFILES_NPM=(
			"danger/package-lock.json"
			"sticker-creator/package-lock.json"
			"package-lock.json"
		)
		local LOCKFILES_PNPM=(
			"danger/pnpm-lock.yaml"
			"pnpm-lock.yaml"
			"sticker-creator/pnpm-lock.yaml"
		)
		local x
		for x in "${LOCKFILES_PNPM[@]}" ; do
			local d=$(dirname "${x}")
			mkdir -p "${WORKDIR}/lockfile-image/${d}" || die
			if [[ -e "${d}/package.json" ]] ; then
				cp -av "${d}/package.json" "${WORKDIR}/lockfile-image/${d}" || die
			fi
			if [[ -e "${d}/pnpm-lock.yaml" ]] ; then
				cp -av "${d}/pnpm-lock.yaml" "${WORKDIR}/lockfile-image/${d}" || die
			fi
		done
		cp -av "pnpm-workspace.yaml" "${WORKDIR}/lockfile-image" || die

		grep -e "TypeError:" "${T}/build.log" && die "Detected error.  Retry."
		#_pnpm_check_errors
einfo "Updating lockfile done."
		exit 0
	else
		export ELECTRON_BUILDER_CACHE="${HOME}/.cache/electron-builder"
		export ELECTRON_CACHE="${HOME}/.cache/electron"
		export ELECTRON_CUSTOM_DIR="v${ELECTRON_APP_ELECTRON_PV}"
		unpack "${P}.tar.gz"
		#die
		pnpm_src_unpack
		get_deps
	fi
}

src_prepare() {
	default
}

src_configure() {
	chkl_check_many_timestamps
	export SIGNAL_ENV="production"
}

virtwl() {
	debug-print-function "${FUNCNAME}" "$@"

	(( ${#} < 1 )) && die "${FUNCNAME} needs at least one argument"
	if [[ -n "${XDG_RUNTIME_DIR}" ]] ; then
eerror "${FUNCNAME} needs XDG_RUNTIME_DIR to be set; try xdg_environment_reset"
		die
	fi
	tinywl -h >/dev/null || die 'tinywl -h failed'

	local VIRTWL
	local VIRTWL_PID
	coproc VIRTWL { \
		WLR_BACKENDS="headless" \
		exec tinywl -s 'echo $WAYLAND_DISPLAY; read _; kill $PPID'; \
	}
	local -x WAYLAND_DISPLAY
	read WAYLAND_DISPLAY <&${VIRTWL[0]}

	debug-print "${FUNCNAME}: $@"
	"$@"
	local r=${?}

	[[ -n "${VIRTWL_PID}" ]] || die "tinywl exited unexpectedly"
	exec {VIRTWL[0]}<&- {VIRTWL[1]}>&-
	return ${r}
}

get_arch() {
	if use amd64 ; then
		echo "x64"
	elif use arm64 ; then
		echo "arm64"
	else
eerror "ARCH=${ARCH} is not supported"
		die
	fi
}

_get_electron() {
einfo "Downloading Electron ${electron_pv} ..."
	local electron_pv="${NODE_24_ELECTRON_PV}"
	mkdir -p "${T}/electron-${electron_pv}-dist"
	local arch=$(get_arch)
	curl \
		-L \
		-o "${T}/electron.zip" \
		"https://github.com/electron/electron/releases/download/v${electron_pv}/electron-v${electron_pv}-linux-${arch}.zip" \
		|| die
	unzip -q "${T}/electron.zip" -d "${T}/electron-${electron_pv}-dist" || die
	chmod +x "${T}/electron-${electron_pv}-dist/electron"
einfo "Testing Electron for CPU instruction check ..."
	"${T}/electron-${electron_pv}-dist/electron" --version --no-sandbox || die

	export ELECTRON_OVERRIDE_DIST_PATH="${T}/electron-${electron_pv}-dist"
	export ELECTRON_SKIP_BINARY_DOWNLOAD=1
	# Portage runs as an unprivileged user / sandbox — Electron's
	# sandbox often fails there, so disable it for the build step:
	export ELECTRON_DISABLE_SANDBOX=1
}

src_compile() {
	pnpm_hydrate

	export ELECTRON_USE_REMOTE_CHECKSUMS=0
	# The zip gets wiped for some reason in src_unpack.
	electron-app_cp_electron
	_get_electron

	# Prevent:
	# fatal: not a git repository (or any of the parent directories): .git
	gen_git_tag "${S}" "v${PV}"

	epnpm run "build:emoji-data"

einfo "Prepare beta build"
	epnpm run prepare-beta-build

einfo "Building TypeScript"
	epnpm run "generate"
	[[ -e "${S}/bundles/config.js" ]] || die "Generate failed"

	# This is required to avoid load time issue.
	addpredict "/dev/dri"
	addpredict "/dev/nvidia0"
	addpredict "/dev/nvidiactl"
	addpredict "/dev/nvidia-uvm"
	addpredict "/dev/nvidia-uvm-tools"
	addpredict "/dev/nvidia-caps"
	addpredict "/dev/ati/card"
	addpredict "/dev/dri/card"
	addpredict "/dev/dri/card0"
	addpredict "/dev/dri/renderD128"
	addpredict "/var/lib/portage/home/.cache/dconf"
	addpredict "/var/lib/portage/home/.config"

	if use X ; then
ewarn "Generating preload-cache using xvfb."
		virtx epnpm run "build:preload-cache"
	elif use wayland ; then
ewarn "Generating preload-cache is EXPERIMENTAL."
ewarn "If preload-cache generation fails, enable the X USE flag."
		virtwl epnpm run "build:preload-cache"
	fi

einfo "Setting build architecture"
	epnpm run "prepare-linux-build" "deb" $(get_arch)

	# Same as `epnpm run "build-linux"`
	run-s build:policy-files generate build:rolldown:prod
	export NODE_OPTIONS="--import=tsx"
	export SIGNAL_ENV="production"
	edo electron-builder \
		$(electron-app_get_electron_platarch_args) \
		-l "dir" \
		--config.extraMetadata.environment=${SIGNAL_ENV} \
		--publish=never

	# All the node package managers make errors non-fatal.
	# This is why we do these custom checks below.
#	grep -q -e "⨯" "${T}/build.log" && die "Detected error"
	[[ -e "dist/linux-unpacked/signal-desktop" ]] || die "Build failed"
	grep -q -e "ENOENT" "${T}/build.log" && die "Build failed"
	grep -q -e "Error: No native build was found" "${T}/build.log" && die "Build failed"
}

src_install() {
	insinto "/opt/${MY_PN2}"
	doins -r "dist/linux-unpacked/"*

	local L=(
		"libffmpeg.so"
		"libvk_swiftshader.so"
		"libvulkan.so.1"
		"signal-desktop"
		"chrome_crashpad_handler"
		"chrome-sandbox"
	)

	local x
	for x in "${L[@]}" ; do
		fperms 0755 "/opt/${MY_PN2}/${x}"
	done

	electron-app_gen_wrapper "${PN}" "/opt/${MY_PN2}/signal-desktop"
	electron-app_set_sandbox_suid "/opt/${MY_PN2}/chrome-sandbox"
	pax-mark m "opt/${MY_PN2}/electron" "opt/${MY_PN2}/chrome-sandbox" "opt/${MY_PN2}/chrome_crashpad_handler"

	local sizes=(
		1024
		128
		16
		24
		256
		32
		48
		512
		64
	)

	local x
	for x in ${sizes[@]} ; do
		newicon -s ${x} "build/icons/png/${x}x${x}.png" "${MY_PN2}.png"
	done

	make_desktop_entry \
		"${PN}" \
		"${MY_PN2}" \
		"${MY_PN2}.png" \
		"Network;InstantMessaging;Chat"

	lcnr_install_files
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "For using the tray icon on compatible desktop environments, start Signal with"
	elog " '--start-in-tray' or '--use-tray-icon'."
}
# OILEDMACHINE-OVERLAY-TEST:  passed but buggy (8.38.0, 20261214, Electron 45.7.0)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.32.0, 20261028, Electron 45.1.0, @signalapp/ringrtc 2.72.1)
# OILEDMACHINE-OVERLAY-TEST:  failed (8.32.0, 20261025, Electron 46.0.0-alpha.1, @signalapp/ringrtc 2.72.1)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.32.0, 20261024, Electron 45.0.0, @signalapp/ringrtc 2.72.1) CVE-2026-113380 - already remediated, firejail profile with xephyr - passed
# OILEDMACHINE-OVERLAY-TEST:  passed (8.30.0, 20261007, Electron 44.6.0)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.28.0, 20260930, Electron 44.5.1)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.28.0, 20260920, Electron 44.4.5)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.27.0, 20260920, Electron 44.4.3)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.20.0, 20260729, Electron 43.2.0)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.19.0, 20260718, Electron 43.1.1 with Firejail and GPU acceleration off hardening)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.14.0, 20260610, Electron 42.4.0 with Firejail and GPU acceleration off hardening)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.11.0, 20260525, Electron 42.2.0, Node (build-time): 24.16.0)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.8.0, 20250504, Electron 41.5.0)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.8.0, 20250501, Electron 41.4.0)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.7.0, 20250422, Electron 41.2.2) with updated lockfile to reduce the attack surface
# OILEDMACHINE-OVERLAY-TEST:  passed (8.7.0, 20250421, Electron 41.2.2)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.7.0, 20250419, Electron 41.2.1)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.4.1, 20260331, Electorn 41.1.0)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.2.1, 20260318, Electron 41.0.3)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.0.0, 20260304, Electron 40.7.0)
# OILEDMACHINE-OVERLAY-TEST:  passed (8.0.0, 20260226, Electron 40.6.1)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.90.0, 20260225, Electron 40.6.0)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.73.0, 20251003, Electron 38.2.1)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.64.0, 20250807, Electron 37.2.6)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.60.0, 20250704, Electron 37.2.0)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.59.0, 20250701, Electron 37.1.0)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.46.0, 20250313, Electron 35.0.1)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.45.1, 20250311, Electron 35.0.1)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.44.0, 20250227, Electron 35.0.0-beta.11)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.42.0, 20250214, Electron 35.0.0-beta.6)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.41.0, 20250116, Electron 34.1.1)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.41.0, 20250207, Electron 35.0.0-beta.3)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.40.1, 20250205, Electron 35.0.0-beta.2)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.36.1, 20250105, Electron 34.0.0-beta.5)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.36.1, 20250105, Electron 34.0.0-beta.14)
# OILEDMACHINE-OVERLAY-TEST:  passed (7.38.0, 20250116, Electron 34.0.0)
# UI load - pass
