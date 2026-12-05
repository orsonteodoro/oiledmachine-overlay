# Copyright 2022-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# For Election version correspondance, see
# https://releases.electronjs.org/releases.json

# To update lockfile:
# PATH=$(realpath ../../scripts)":${PATH}"
# NPM_UPDATER_VERSIONS="5.2.4" npm_updater_update_locks.sh

MY_PN="${PN^}"

export NPM_INSTALL_PATH="/opt/${PN}"
_ELECTRON_DEP_ROUTE="secure" # reproducible or secure
#ELECTRON_APP_APPIMAGE="1"
ELECTRON_APP_APPIMAGE_ARCHIVE_NAME="${MY_PN}_${PV}.AppImage"
ELECTRON_APP_MODE="npm"
NODE_ENV="development"
NODE_SLOT="24" # Same as Electron
NPM_AUDIT_FATAL=0
SECURE_VERSION_NODE_EBUILD_UPDATE=1796490437

ELECTRON_APP_AT_TYPES_NODE_PV="22.14.0"

inherit secure-version secure-version-node

ELECTRON_BUILDER_PV="${NODE_ELECTRON_BUILDER_PV}"

if [[ "${_ELECTRON_DEP_ROUTE}" == "secure" ]] ; then
	# Ebuild maintainer preference
	ELECTRON_APP_ELECTRON_PV="${NODE_24_ELECTRON_PV}"
else
	# Upstream preference
	ELECTRON_APP_ELECTRON_PV="43.4.0" # Cr 150.0.7871.224, node 24.18.1
fi

NPM_AUDIT_FIX_ARGS=(
	"--legacy-peer-deps"
)

NPM_DEDUPE_ARGS=(
	"--legacy-peer-deps"
)

NPM_INSTALL_ARGS=(
	"--legacy-peer-deps"
)

inherit desktop edo electron-app lcnr npm

KEYWORDS="~amd64"
S="${WORKDIR}/${P}"
SRC_URI="
$(electron-app_gen_electron_uris)
https://github.com/JannisX11/blockbench/archive/v${PV}.tar.gz
	-> ${PN}-${PV}.tar.gz
"

DESCRIPTION="Blockbench is a boxy 3D model editor"
HOMEPAGE="https://www.blockbench.net"
THIRD_PARTY_LICENSES="
	(
		all-rights-reserved
		MIT
	)
	Apache-2.0
	0BSD
	BSD
	BSD-2
	CC-BY-4.0
	CC0-1.0
	ISC
	MIT
	|| (
		AFL-2.1
		BSD
	)
" # ^^ (mutual exclusion) is not supported. \
# || assumes that user chooses outside of computer.
LICENSE="
	${THIRD_PARTY_LICENSES}
	(
		${ELECTRON_APP_LICENSES}
		Artistic-2
		electron-45.6.1-chromium.html
	)
	GPL-3+
"

# For ELECTRON_APP_LICENSES, see
# https://github.com/orsonteodoro/oiledmachine-overlay/blob/master/eclass/electron-app.eclass#L67

# ^^ ( BSD AFL-2.1 ) - node_modules/json-schema/LICENSE
# Apache-2.0 - node_modules/wintersky/node_modules/three/examples/fonts/droid/NOTICE
# 0BSD - node_modules/rxjs/node_modules/tslib/CopyrightNotice.txt
# BSD - node_modules/json-schema/LICENSE
# BSD-2 - node_modules/configstore/license
# CC-BY-4.0 - node_modules/caniuse-lite/LICENSE
# ISC - node_modules/webpack/node_modules/graceful-fs/LICENSE
# MIT - node_modules/p-locate/node_modules/p-limit/license
# MIT all-rights-reserved - work/blockbench-4.5.2/node_modules/minizlib/LICENSE
# MIT, CC0-1.0 - node_modules/lodash.sortby/LICENSE
# GPL-3 - LICENSE.MD

# For Electron 21.2.2: \
# custom \
#   search "with the mathematical derivations" \
# ( LGPL-2.1+ MIT BSD GPL-2+ ) \
# ( MPL2 || ( BSD LGPL ) ) \
# ( MIT SGI-Free-B SGI-copyright LGPL Mark's-copyright BSD ) \
# ( MIT all-rights-reserved ) \
# ( HPND all-rights-reserved ) \
# ( CC-BY-3.0 MIT CC-BY public-domain ) \
# ( BSD BSD-2 ) \
# android \
# AFL-2.0 \
# Apache-2.0 \
# Apache-2.0-with-LLVM-exceptions \
# APSL-2 \
# Artistic-2 \
# BitstreamVera \
# Boost-1.0 \
# BSD \
# BSD-2 \
# BSD-4 \
# BSD-Protection  \
# CC∅ Public Domain Affirmation and Waiver 1.0 United States (https://www.creativecommons.org/licenses/zero-waive/1.0/us/legalcode) \
# CPL-1.0 \
# curl \
# EPL-1.0 \
# FLEX \
# FTL \
# GPL-2 \
# GPL-2+ \
# GPL-2-with-classpath-exception \
# GPL-3 \
# GPL-3+ \
# HPND \
# icu-70.1 \
# icu-1.8.1 \
# IJG \
# ISC \
# Khronos-CLHPP \
# libpng \
# libpng2 \
# libstdc++ \
# LGPL-2.1 \
# LGPL-3 \
# MIT \
# MPL-1.1 \
# MPL-2.0 \
# Ms-PL \
# neon_2_sse \
# NEWLIB-extra \
# OFL-1.1 \
# ooura \
# openssl \
# public-domain \
# PCRE8 (BSD) \
# SunPro \
# unicode \
# Unicode-DFS-2016 \
# UoI-NCSA \
# unRAR \
# libwebm-PATENTS \
# ZLIB \
# || ( MIT public-domain ( MIT public-domain )) \
# || ( MPL-1.1 GPL-2+ LGPL-2.1+ ) \
# - node_modules/electron/dist/LICENSES.chromium.html

RESTRICT="mirror"
SLOT="0"
IUSE+=" ebuild_revision_32"
# Upstream uses:
# node:  24.21.0
# npm:  11.19.0
BDEPEND+="
	>=net-libs/nodejs-${NODEJS_24_PV}:${NODE_SLOT}[webassembly(+)]
	>=net-libs/nodejs-${NODEJS_24_PV}[npm,webassembly(+)]
	|| (
		~sys-apps/npm-${NODE_NPM_12_PV}:3
		~sys-apps/npm-${NODE_NPM_11_PV}:3
	)
"

pkg_setup() {
	secure-version-node_check_update
	npm_pkg_setup
}

src_unpack() {
	if [[ "${NPM_UPDATE_LOCK}" == "1" ]] ; then
		npm_hydrate
		unpack "${P}.tar.gz"
		cd "${S}" || die

		_npm_setup_offline_cache

		rm -vf package-lock.json
		enpm install "${NPM_INSTALL_ARGS[@]}" # Generate lockfile first

einfo "QA:  Change \"loader-utils\": \"^0.2.16\" to \"loader-utils\": \"^1.4.2\" in package-lock.json"
einfo "QA:  Remove node_modules/generic-names/node_modules/loader-utils in package-lock.json"
einfo "QA:  Remove node_modules/generic-names/node_modules/json5 in package-lock.json"
einfo "QA:  Remove node_modules/rollup-plugin-terser/node_modules/serialize-javascript in package-lock.json"
einfo "QA:  Change \"serialize-javascript\": \"^4.0.0\" to \"serialize-javascript\": \"^7.1.1\" in package-lock.json"
einfo "QA:  Remove node_modules/postcss-modules-local-by-default/node_modules/postcss in package-lock.json"
einfo "QA:  Remove node_modules/postcss-modules-scope/node_modules/postcss in package-lock.json"
einfo "QA:  Remove node_modules/postcss-modules-sync/node_modules/postcss in package-lock.json"
einfo "QA:  Remove node_modules/@vue/component-compiler-utils/node_modules/postcss in package-lock.json"
einfo "QA:  Change \"postcss\": \"^6.0.1\" and others to \"postcss\": \"^8.5.28\" in package-lock.json"
		patch_lockfile() {
			[[ -e "package-lock.json" ]] || return
			sed -i -e "s|\"decode-uri-component\": \"^0.2.0\"|\"decode-uri-component\": \"^${NODE_DECODE_URI_COMPONENT_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"electron\": \"^44.7.2\"|\"electron\": \"^${NODE_24_ELECTRON_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"electron\": \">= 13.0.0\"|\"electron\": \"^${NODE_24_ELECTRON_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"electron\": \">=1.8.1\"|\"electron\": \"^${NODE_24_ELECTRON_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"fast-uri\": \"^3.0.1\"|\"fast-uri\": \"^${NODE_FAST_URI_3_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"glob\": \"^7.1.6\"|\"glob\": \"^${NODE_GLOB_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"glob\": \"^11.0.1\"|\"glob\": \"^${NODE_GLOB_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"json5\": \"^0.5.0\"|\"json5\": \"^${NODE_JSON5_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"json5\": \"^1.0.1\"|\"json5\": \"^${NODE_JSON5_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"json5\": \"^2.2.3\"|\"json5\": \"^${NODE_JSON5_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"loader-utils\": \"^0.2.16\"|\"loader-utils\": \"^${NODE_LOADER_UTILS_1_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"markdown-it\": \"^14.3.0\"|\"markdown-it\": \"^${NODE_MARKDOWN_IT_14_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"minimatch\": \"^9.0.3\"|\"minimatch\": \"^${NODE_MINIMATCH_11_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"minimatch\": \"^10.1.1\"|\"minimatch\": \"^${NODE_MINIMATCH_11_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"minimatch\": \"^10.2.5\"|\"minimatch\": \"^${NODE_MINIMATCH_11_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"postcss\": \"^5.2.5\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"postcss\": \"^6.0.1\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"postcss\": \"^7.0.36\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"postcss\": \"^8.4.14\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"postcss\": \"^8.5.23\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"postcss\": \"^8.5.28\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"postcss-selector-parser\": \"^6.0.2\"|\"postcss-selector-parser\": \"^${NODE_POSTCSS_SELECTOR_PARSER_7_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"serialize-javascript\": \"^4.0.0\"|\"serialize-javascript\": \"^${NODE_SERIALIZE_JAVASCRIPT_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"serialize-javascript\": \"^7.0.3\"|\"serialize-javascript\": \"^${NODE_SERIALIZE_JAVASCRIPT_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"serialize-javascript\": \"^7.1.1\"|\"serialize-javascript\": \"^${NODE_SERIALIZE_JAVASCRIPT_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"serialize-javascript\": \"^7.1.2\"|\"serialize-javascript\": \"^${NODE_SERIALIZE_JAVASCRIPT_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"source-map-js\": \"^1.2.1\"|\"source-map-js\": \"^${NODE_SOURCE_MAP_JS_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"source-map-js\": \">=0.6.2 <2.0.0\"|\"source-map-js\": \"^${NODE_SOURCE_MAP_JS_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"tar\": \"^7.5.7\"|\"tar\": \"^${NODE_TAR_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"tar\": \"^7.5.4\"|\"tar\": \"^${NODE_TAR_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"undici\": \"^7.24.4\"|\"undici\": \"^${NODE_UNDICI_7_PV}\"|g" "package-lock.json" || die
			sed -i -e "s|\"undici\": \"^6.25.0\"|\"undici\": \"^${NODE_UNDICI_6_PV}\"|g" "package-lock.json" || die
		}

		patch_lockfile

	# Pinned versions
		local L
		L=(
			"electron-builder@${ELECTRON_BUILDER_PV}"
			"electron@${ELECTRON_APP_ELECTRON_PV}"
			"typescript@5.8.3"
		)
		enpm install "${L[@]}" -D "${NPM_INSTALL_ARGS[@]}"

		patch_lockfile

		enpm audit fix "${NPM_AUDIT_FIX_ARGS[@]}"

	# Fix vulnerabilities
		local L
		L=(
			"decode-uri-component@^${NODE_DECODE_URI_COMPONENT_PV}"
			"electron@^${NODE_24_ELECTRON_PV}"
			"fast-uri@^${NODE_FAST_URI_3_PV}"
			"json5@^${NODE_JSON5_PV}"
			"loader-utils@^${NODE_LOADER_UTILS_1_PV}"
			"markdown-it@^${NODE_MARKDOWN_IT_14_PV}"
			"postcss@^${NODE_POSTCSS_PV}"
			"postcss-selector-parser@^${NODE_POSTCSS_SELECTOR_PARSER_7_PV}"
			"serialize-javascript@^${NODE_SERIALIZE_JAVASCRIPT_PV}"
			"source-map-js@^${NODE_SOURCE_MAP_JS_PV}"
			"undici@^${NODE_UNDICI_7_PV}"
			"tar@^${NODE_TAR_PV}"
			"glob@^${NODE_GLOB_PV}"
		)
		enpm install "${L[@]}" -D "${NPM_INSTALL_ARGS[@]}"

		patch_lockfile

		enpm dedupe "${NPM_DEDUPE_ARGS[@]}"

		patch_lockfile

		_npm_check_errors
einfo "Updating lockfile done."
		exit 0
	else
		export ELECTRON_SKIP_BINARY_DOWNLOAD=1
		export ELECTRON_BUILDER_CACHE="${HOME}/.cache/electron-builder"
		export ELECTRON_CACHE="${HOME}/.cache/electron"
		npm_src_unpack
if false ; then
		cd "${S}" || die
		local pos
		pos=$(grep -n -e "appId" "package.json" \
			| cut -f 1 -d ":")
einfo "DEBUG: pos: ${pos}"
		[[ -z "${pos}" ]] && die
		pos=$(( ${pos} + 1 ))
		sed -i -e "${pos}a \\\t\t\"npmRebuild\": false," "package.json" || die
fi
	fi
}

src_compile() {
	npm_hydrate
	cd "${S}" || die
	export PATH="${S}/node_modules/.bin:${PATH}"

	export ELECTRON_CUSTOM_DIR="v${ELECTRON_APP_ELECTRON_PV}"

	enpm run "build-electron"

	# The zip gets wiped for some reason in src_unpack.
	electron-app_cp_electron

	edo electron-builder \
		$(electron-app_get_electron_platarch_args) \
		-l dir \
		|| die
}

src_install() {
	electron-app_gen_wrapper \
		"${PN}" \
		"${NPM_INSTALL_PATH}/${PN}"
	newicon "icon.png" "${PN}.png"
	make_desktop_entry \
		"/usr/bin/${PN}" \
		"${PN^}" \
		"${PN}.png" \
		"Graphics;3DGraphics"
	insinto "${NPM_INSTALL_PATH}"
	doins -r "dist-electron/linux-unpacked/"*
	fperms 0755 "${NPM_INSTALL_PATH}/blockbench"
	lcnr_install_files
	electron-app_set_sandbox_suid "/opt/blockbench/chrome-sandbox"
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD

# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 5.2.4 (20261205 with Electron 45.6.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 5.2.2 (20261028 with Electron 45.1.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 5.2.2 (20261027 with Electron 45.0.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 5.2.1 (20260928 with Electron 44.4.5)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 5.1.6 (20260917 with Electron 44.4.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 5.1.6 (20260714 with Electron 43.3.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 5.1.4 (20260714 with Electron 43.1.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 5.1.3 (20260528 with Electron 41.2.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 5.0.7 (20260304 with Electron 40.7.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 5.0.7 (20260225 with Electron 40.6.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 5.0.7 (20260222 with Electron 40.6.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 4.12.6 (20251002 with Electron 38.2.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 4.12.6 (20230905 with Electron 38.0.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 4.12.6 (20230807 with Electron 37.2.6)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 4.12.5 (20230629 with Electron 37.1.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 4.12.3 (20250311 with Electron 35.0.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 4.12.2 (20250211 with Electron 34.1.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 4.11.2 (20241130)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 4.7.4 (20230528)
# preview (saved screenshot):  passed (vertically stacked rotated cubes)
