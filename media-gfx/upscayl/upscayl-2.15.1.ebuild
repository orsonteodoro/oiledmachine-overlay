# Copyright 2023-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# FIXME:
# ⨯ Invalid configuration object. electron-builder 26.16.1 has been initialized using a configuration object that does not match the API schema.
# - configuration.win should be one of these:
#   null

# Upstream uses U 18.04.6 for CI

# For Cr version correspondance, see https://releases.electronjs.org/releases.json for version details.

# To update:
# PATH=$(realpath ../../scripts)":${PATH}"
# NPM_UPDATER_VERSIONS="2.15.1" npm_updater_update_locks.sh

_ELECTRON_DEP_ROUTE="secure" # reproducible or secure
NPM_AUDIT_FATAL=0
NPM_INSTALL_PATH="/opt/${PN}"
#ELECTRON_APP_APPIMAGE="1"
ELECTRON_APP_APPIMAGE_ARCHIVE_NAME="${PN}-${PV}-linux.AppImage"
ELECTRON_APP_LOCKFILE_EXACT_VERSIONS_ONLY=1
ELECTRON_APP_MODE="npm"
#ELECTRON_APP_REACT_PV="18.3.1"
ELECTRON_APP_REACT_PV="ignore"
NODE_ENV="development"
NODE_SLOT="24" # Same as Electron 42.4.1
SECURE_VERSION_NODE_EBUILD_UPDATE=1796509571

AT_TYPES_NODE_24_PV="24.19.0"

inherit secure-version secure-version-node

ELECTRON_BUILDER_PV="${NODE_ELECTRON_BUILDER_PV}"

if [[ "${_ELECTRON_DEP_ROUTE}" == "secure" ]] ; then
	# Ebuild maintainer preference
	# Tested working for Electron 39.8.10, Node 22.22.1, Chromium 142.0.7444.265
	# Breaks with Electron 44.4.3, Node 24.21.0, Chromium 152.0.7977.130
	# The Electron 44 will show the UI but break when loading requested image to upscale.
	ELECTRON_APP_ELECTRON_PV="${NODE_24_ELECTRON_PV}"
else
	# Upstream preference
	ELECTRON_APP_ELECTRON_PV="27.3.10" # Cr 118.0.5993.159, node 18.17.1
fi

NPM_AUDIT_FIX_ARGS=(
	"--legacy-peer-deps"
)

NPM_INSTALL_ARGS=(
	"--legacy-peer-deps"
)

NPM_DEDUPE_ARGS=(
	"--legacy-peer-deps"
)

inherit desktop electron-app git-r3 lcnr npm secure-version-node

if [[ "${PV}" =~ "9999" ]] ; then
	inherit git-r3
	IUSE+=" fallback-commit"
else
	KEYWORDS="~amd64"
	S="${WORKDIR}/${P}"
	SRC_URI="
$(electron-app_gen_electron_uris)
https://github.com/upscayl/upscayl/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
	"
fi

DESCRIPTION="Upscayl is an AI based image upscaler"
HOMEPAGE="https://upscayl.github.io/"
# Same sha1sum hash for electron-28.2.10-chromium.html and electron-28.3.2-chromium.html
THIRD_PARTY_LICENSES="
	(
		all-rights-reserved
		Apache-2.0
	)
	(
		all-rights-reserved
		MIT
	)
	(
		CC-BY-4.0
		custom
		MIT
		Unicode-DFS-2016
		W3C-Community-Final-Specification-Agreement
		W3C-Software-and-Document-Notice-and-License-2015
	)
	(
		CC0-1.0
		MIT
	)
	(
		0BSD
		Apache-2.0
		BSD
		BSD-2
		ISC
		MIT
		(
			all-rights-reserved
			MIT
		)
	)
	(
		ISC
		WTFPL-2
	)
	0BSD
	Apache-2.0
	BSD
	BSD-2
	CC-BY-4.0
	CC-BY-SA-4.0
	ISC
	GPL-3
	MIT
	PSF-2.4
	|| (
		GPL-2
		MIT
	)
	|| (
		CC0-1.0
		MIT
	)
"
if [[ "${_ELECTRON_DEP_ROUTE}" == "secure" ]] ; then
	THIRD_PARTY_LICENSES+="
		electron-45.6.1-chromium.html
	"
else
	THIRD_PARTY_LICENSES+="
		electron-27.3.10-chromium.html
	"
fi
LICENSE="
	${ELECTRON_APP_LICENSES}
	${THIRD_PARTY_LICENSES}
	AGPL-3
"
RESTRICT="mirror"
SLOT="0"
IUSE+="
	custom-models firejail
	ebuild_revision_40
"
RDEPEND+="
	>=media-libs/vulkan-loader-${VULKAN_PV}:=
	gnome-extra/zenity:=
	sys-apps/xdg-desktop-portal:=
	sys-apps/xdg-desktop-portal-gtk:=
	virtual/vulkan:=
	custom-models? (
		media-gfx/upscayl-custom-models
	)
"
DEPEND+="
	${RDEPEND}
"
BDEPEND+="
	>=net-libs/nodejs-${NODEJS_24_PV}:${NODE_SLOT}=[npm]
	|| (
		~sys-apps/npm-${NODE_NPM_12_PV}:3
		~sys-apps/npm-${NODE_NPM_11_PV}:3
	)
	virtual/pkgconfig
"
PDEPEND+="
	firejail? (
		>=sys-apps/firejail-${FIREJAIL_PV}
	)
"

pkg_setup() {
	export NEXT_TELEMETRY_DISABLED=1
	secure-version-node_check_update
	npm_pkg_setup
}

npm_unpack_post() {
	if [[ "${NPM_UPDATE_LOCK}" == "1" ]] ; then
		eapply "${FILESDIR}/${PN}-2.15.1-electron-builder-config.patch"
	fi
	eapply "${FILESDIR}/${PN}-2.15.1-change-to-ia32.patch"
	eapply "${FILESDIR}/${PN}-2.15.1-fix-file-loading-for-electron-44.patch"
}

npm_update_lock_audit_post() {
	patch_lockfile() {
		sed -i -e "s|\"@grpc/grpc-js\": \"~1.9.0\"|\"@grpc/grpc-js\": \"^${NODE_AT_GRPC_GRPC_JS_1_13_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"@types/node\": \"^24.9.0\"|\"@types/node\": \"^${AT_TYPES_NODE_24_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"@types/node\": \"^18.15.12\"|\"@types/node\": \"^${AT_TYPES_NODE_24_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"cross-spawn\": \"^7.0.1\"|\"cross-spawn\": \"^${NODE_CROSS_SPAWN_7_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"cross-spawn\": \"^7.0.6\"|\"cross-spawn\": \"^${NODE_CROSS_SPAWN_7_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"dompurify\": \"^3.3.2\"|\"dompurify\": \"^${NODE_DOMPURIFY_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"electron\": \"^39.8.10\"|\"electron\": \"^${ELECTRON_APP_ELECTRON_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"fast-uri\": \"^3.0.1\"|\"fast-uri\": \"^${NODE_FAST_URI_3_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"glob\": \"^7.1.6\"|\"glob\": \"^${NODE_GLOB_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"glob\": \"10.3.10\"|\"glob\": \"^${NODE_GLOB_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"glob\": \"10.5.0\"|\"glob\": \"^${NODE_GLOB_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"minimatch\": \"^9.0.3\"|\"minimatch\": \"^${NODE_MINIMATCH_11_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"minimatch\": \"^9.0.4\"|\"minimatch\": \"^${NODE_MINIMATCH_11_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"minimatch\": \"^10.2.5\"|\"minimatch\": \"^${NODE_MINIMATCH_11_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"minimatch\": \"^11.0.5\"|\"minimatch\": \"^${NODE_MINIMATCH_11_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"minimatch\": \"^11.0.10\"|\"minimatch\": \"^${NODE_MINIMATCH_11_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"postcss\": \"^8.0.0\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"postcss\": \"^8.1.0\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"postcss\": \"^8.2.14\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"postcss\": \"^8.4.21\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"postcss\": \"8.4.31\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"postcss\": \"^8.4.47\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"postcss\": \"^8.5.28\"|\"postcss\": \"^${NODE_POSTCSS_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"postcss-selector-parser\": \"6.0.10\"|\"postcss-selector-parser\": \"${NODE_POSTCSS_SELECTOR_PARSER_7_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"postcss-selector-parser\": \"^6.1.1\"|\"postcss-selector-parser\": \"${NODE_POSTCSS_SELECTOR_PARSER_7_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"postcss-selector-parser\": \"^6.1.2\"|\"postcss-selector-parser\": \"${NODE_POSTCSS_SELECTOR_PARSER_7_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"source-map-js\": \"^1.2.1\"|\"source-map-js\": \"^${NODE_SOURCE_MAP_JS_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"tar\": \"^8.1.3\"|\"tar\": \"^${NODE_TAR_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"tar\": \"^7.5.7\"|\"tar\": \"^${NODE_TAR_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"tar\": \"^7.5.4\"|\"tar\": \"^${NODE_TAR_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"undici\": \"6.19.7\"|\"undici\": \"^${NODE_UNDICI_6_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"undici\": \"^6.25.0\"|\"undici\": \"^${NODE_UNDICI_6_PV}\"|g" "package-lock.json" || die
		sed -i -e "s|\"websocket-driver\": \">=0.5.1\"|\"websocket-driver\": \"^${NODE_WEBSOCKET_DRIVER_PV}\"|g" "package-lock.json" || die
	}
	patch_lockfile

	# --prefer-offline is broken
	enpm install -D "electron@${ELECTRON_APP_ELECTRON_PV}"

	# Audit already performed
einfo "QA:  Manually remove node_modules/next/node_modules/postcss from package-lock.json"
einfo "QA:  Remove node_modules/app-builder-lib/node_modules/tar from package-lock.json"
einfo "QA:  Remove node_modules/@electron/universal/node_modules/minimatch from package-lock.json"
einfo "QA:  Remove node_modules/app-builder-lib/node_modules/minimatch from package-lock.json"

	# Required pinned versions
	local pkgs
	pkgs=(
		"electron-builder@^${ELECTRON_BUILDER_PV}"
		"next@^${NODE_NEXT_15_PV}"
	)
	enpm install -D "${pkgs[@]}" "${NPM_INSTALL_ARGS[@]}"

	patch_lockfile

	# Vulnerability fixes
	# The stuff that audit fix --force missed.
	pkgs=(
		"dompurify@^${NODE_DOMPURIFY_PV}"
		"glob@^${NODE_GLOB_PV}"
		"undici@^${NODE_UNDICI_6_PV}"
		"@grpc/grpc-js@^${NODE_AT_GRPC_GRPC_JS_1_13_PV}"
		"cross-spawn@^${NODE_CROSS_SPAWN_7_PV}"
		"websocket-driver@^${NODE_WEBSOCKET_DRIVER_PV}"
	)
	enpm install -P "${pkgs[@]}" "${NPM_INSTALL_ARGS[@]}"

	patch_lockfile

	pkgs=(
		"@types/node@^${AT_TYPES_NODE_24_PV}"
		"electron@^${ELECTRON_APP_ELECTRON_PV}"
		"fast-uri@^${NODE_FAST_URI_3_PV}"
		"postcss@^${NODE_POSTCSS_PV}"
		"postcss-selector-parser@^${NODE_POSTCSS_SELECTOR_PARSER_7_PV}"
		"source-map-js@^${NODE_SOURCE_MAP_JS_PV}"
		"tar@^${NODE_TAR_PV}"
	)
	enpm install -D "${pkgs[@]}" "${NPM_INSTALL_ARGS[@]}"

	patch_lockfile

	enpm dedupe "${NPM_DEDUPE_ARGS[@]}"

	patch_lockfile
}

src_compile() {
ewarn "Using pgo with x11-libs/cairo with an old pgo profile may produce artifacts or missing tiles."
	export NEXT_TELEMETRY_DISABLED=1
	export PATH="${S}/node_modules/.bin:${PATH}"
	cd "${S}" || die
	npm_hydrate
	electron-app_cp_electron
	enpm run build
	electron-builder build --linux dir
	cd "${S}" || die
}

src_install() {
	insinto "${NPM_INSTALL_PATH}"
	doins -r "dist/linux-unpacked/"*
	exeinto "/usr/bin"
	doexe "${FILESDIR}/${PN}"
	sed -i \
		-e "s|@INSTALL_DIR@|${NPM_INSTALL_PATH}|g" \
		-e "s|@PN@|${PN}|g" \
		"${ED}/usr/bin/${PN}" || die
        newicon "build/icon.png" "${PN}.png"
        make_desktop_entry \
		"/usr/bin/${PN}" \
		"${MY_PN}" \
		"${PN}.png" \
		 "Graphics"
	# Generated from:
	# find "${S}/dist" -executable -type f | cut -f 11- -d "/" | sort
	local L=(
		"libffmpeg.so"
		"libvk_swiftshader.so"
		"libvulkan.so.1"
		"resources/bin/upscayl-bin"
		"chrome-sandbox"
		"chrome_crashpad_handler"
		"upscayl"
	)
	local f
	for f in "${L[@]}" ; do
		fperms 0755 "${NPM_INSTALL_PATH}/${f}"
	done
	#lcnr_install_files

	electron-app_set_sandbox_suid "/opt/upscayl/chrome-sandbox"
}

pkg_postinst() {
ewarn "You need vulkan drivers to use ${PN}."
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 2.5.5 (20230608)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 2.9.1 (20231107)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 2.9.5 (20231209) load test, switch color theme test, digital filter test
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 2.9.8 (20230203) load test, switch color theme test, digital filter test
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 2.10.9 (20230203) load test only
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 2.11.0 (20230203) load test only
# USE="X unpacked wayland -r2"
# X:  passed
# wayland:  passed
# digital art:  passed
# real-esrgan:  passed
# fast real-esrgan:  passed
# ultramix balanced:  passed
# color theme (randomly chosen):  passed
# preview:  passed (with PNG), fail (with JPG)
# notes:  the jpg with preview is broken for 2.9.1

# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 2.7.5 with runtime black empty preview bug.
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.8.6 (20240211)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.9.9 (20240211)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20250115, Electron 34.0.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20250312, Electron 34.3.2)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20250630, Electron 37.1.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20250806, Electron 37.2.6)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20250905, Electron 38.0.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20260228, Electron 40.6.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20260419, Electron 41.2.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20260419, Electron 42.5.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20260715, Electron 43.1.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20260727, Electron 43.2.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20260809, Electron 43.3.0) but the Firejail profile needs to be fixed.
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20260917, Electron 44.4.1) without Firejail test
# OILEDMACHINE-OVERLAY-TEST:  FAIL 2.15.1 (20260920, Electron 44.4.3) with upscale test
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20260920, Electron 39.8.10) with upscayl button test
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20261003, Electron 44.5.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20261028, Electron 45.1.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 2.15.1 (20261205, Electron 45.6.1)
