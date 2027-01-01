# Copyright 2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# This ebuild is just a rebrand of the 4gray/iptvnator project.
# See https://github.com/4gray/iptvnator/blob/v0.24.0/TRADEMARK.md

# To update use:
# PATH=$(realpath "../../scripts")":${PATH}"
# pnpm_updater_update_locks.sh

MY_PN="LinTV"
PN_UPSTREAM_STYLIZED="IPTVnator"
PN_UPSTREAM_LC="${PN_UPSTREAM_STYLIZED,,}"

inherit secure-version secure-version-node

_ELECTRON_DEP_ROUTE="secure" # reproducible or secure
NODE_SLOT="24"
ELECTRON_BUILDER_PV="26.15.7"

if [[ "${_ELECTRON_DEP_ROUTE}" == "secure" ]] ; then
	# Ebuild maintainer's choice
	ELECTRON_APP_ELECTRON_PV="${NODE_24_ELECTRON_PV}"
else
	# Upstream's choice
	ELECTRON_APP_ELECTRON_PV="43.3.0" # Cr 150.0.7871.212, node 24.18.1
fi

inherit edo electron-app lcnr pnpm npm xdg

KEYWORDS="~amd64"
S="${WORKDIR}/${PN_UPSTREAM_LC}-${PV}"
SRC_URI="
$(electron-app_gen_electron_uris)
https://github.com/4gray/iptvnator/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
"

DESCRIPTION="LinTV is an Electron based IPTV client"
HOMEPAGE="
	https://github.com/orsonteodoro/oiledmachine-overlay
"
LICENSE="
	MIT
"
RESTRICT="mirror"
SLOT="0"
IUSE+=" "
RDEPEND+="
"
DEPEND+="
	${RDEPEND}
"
BDEPEND+="
	>=net-libs/nodejs-${NODEJS_24_PV}:${NODE_SLOT}=
	media-gfx/imagemagick
	sys-apps/pnpm:9
"
DOCS=( "CHANGELOG.md" "README.md" "TRADEMARK.md" )

pkg_setup() {
	pnpm_pkg_setup
	npm_pkg_setup
}

_apply_patches() {
	[[ "${ALREADY_PATCHED}" == "1" ]] && return

	if [[ "${PNPM_UPDATE_LOCK}" == "1" ]] ; then
		eapply "${FILESDIR}/lintv-0.24.0-change-pnpm-workspace.patch"

		sed -i -e "s|@NODE_24_ELECTRON_PV@|${NODE_24_ELECTRON_PV}|g" "${S}/pnpm-workspace.yaml" || die
	fi

	if [[ "${PNPM_UPDATE_LOCK}" != "1" ]] ; then
		eapply "${FILESDIR}/lintv-0.24.0-rebrand-symbols.patch"
		sed -i \
			-e "s|@MAINTAINER_NAME_NAMESPACE@|orsonteodoro|g" \
			-e "s|@MAINTAINER_NAME_STYLIZED@|orsonteodoro|g" \
			-e "s|@MAINTAINER_EMAIL@|orsonteodoro@hotmail.com|g" \
			-e "s|@MY_PN_LC@|${PN}|g" \
			-e "s|@MY_PN_STYLIZED@|${MY_PN}|g" \
			-e "s|@PROJECT_URI@|https://github.com/orsonteodoro/oiledmachine-overlay|g" \
			"${S}/electron-builder.json" \
			"${S}/package.json" \
			|| die

		size=192 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/android-chrome-${size}x${size}.png"
		size=512 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/android-chrome-${size}x${size}.png"
		size=192 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/android-chrome-maskable-${size}x${size}.png"
		size=512 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/android-chrome-maskable-${size}x${size}.png"
		size=180 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/apple-touch-icon.png"
		size=256 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/favicon.${size}x${size}.png"
		size=512 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/favicon.${size}x${size}.png"
		size=32 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/favicon.ico"
		size=256 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/favicon.png"

		local L=(
			1024
			128
			16
			32
			48
			64
		)

		local size
		for size in ${L[@]} ; do
			edo magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/icon-${size}.png"
		done

		size=256 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/icon-tv-${size}.png"
		size=256 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/web/src/assets/icons/icon.png"

		size=192 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/website/public/android-chrome-${size}x${size}.png"
		size=512 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/website/public/android-chrome-${size}x${size}.png"
		size=512 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/website/public/apple-touch-icon.png"
		size=512 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/website/public/apple-touch-icon.png"
		size=16 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/website/public/favicon-${size}x${size}.png"
		size=256 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/website/public/favicon-${size}x${size}.png"
		size=32 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/website/public/favicon-${size}x${size}.png"
		size=32 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/website/public/favicon.ico"

		size=256 magick "${FILESDIR}/lintv.jpeg" -resize ${size}x${size}! "${S}/apps/website/src/assets/logo.png"
	fi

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

		local EDISTDIR="${PORTAGE_ACTUAL_DISTDIR:-${DISTDIR}}"
		export PNPM_ENABLE_OFFLINE_MODE=1
		export PNPM_CACHE_FOLDER="${EDISTDIR}/npm-download-cache-${PNPM_SLOT}/${CATEGORY}/${P}"
		einfo "DEBUG:  Default cache folder:  ${HOME}/.npm/_cacache"
		einfo "PNPM_ENABLE_OFFLINE_MODE:  ${YARN_ENABLE_OFFLINE_MODE}"
		einfo "PNPM_CACHE_FOLDER:  ${PNPM_CACHE_FOLDER}"

		epnpm audit --fix=${PNPM_AUDIT_FIX_ARG}

		epnpm dedupe

einfo "Copying lockfiles"
		mkdir -p "${WORKDIR}/lockfile-image" || die
		local LOCKFILES_PNPM=(
			"libs/shared/host-health/package.json"
			"libs/shared/interfaces/package.json"
			"libs/shared/logging/package.json"
			"libs/shared/marketing-fixtures/package.json"
			"libs/shared/m3u-utils/package.json"
			"apps/website/package.json"
			"package.json"

			"pnpm-lock.yaml"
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
	fi
}

pnpm_audit_post() {
	if [[ "${PNPM_AUDIT_FIX}" == "1" ]] ; then
einfo "DEBUG:  Fixing audit changes"
einfo "DEBUG:  Deleting old electron changes suggested by pnpm audit --fix"
		sed -i -e "\|43.4.1|d" "${S}/pnpm-workspace.yaml" || die
		sed -i -e "\|43.5.0|d" "${S}/pnpm-workspace.yaml" || die
	fi
}

src_compile() {
	pnpm_hydrate

	export ELECTRON_USE_REMOTE_CHECKSUMS=0
	# The zip gets wiped for some reason in src_unpack.
	electron-app_cp_electron

	epnpm run "build:backend"

	edo electron-builder \
		$(electron-app_get_electron_platarch_args) \
		-l "dir" \
		--publish=never
}

src_install() {
	einstalldocs

	insinto "/opt/${PN}"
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
		fperms 0755 "/opt/${PN}/${x}"
	done

	electron-app_gen_wrapper "${PN}" "/opt/${PN}/signal-desktop"
	electron-app_set_sandbox_suid "/opt/${PN}/chrome-sandbox"
	pax-mark m "opt/${PN}/electron" "opt/${PN}/chrome-sandbox" "opt/${PN}/chrome_crashpad_handler"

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
		newicon -s ${x} "build/icons/png/${x}x${x}.png" "${MY_PN}.png"
	done

	make_desktop_entry \
		"${PN}" \
		"${MY_PN}" \
		"${MY_PN}.png" \
		"AudioVideo;Video;TV"

	lcnr_install_files
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
