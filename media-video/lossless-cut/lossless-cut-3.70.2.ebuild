# Copyright 2024-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# The ebuild and patches contains AI generated code.

# Using npm breaks
# Avoid "npm error code EUNSUPPORTEDPROTOCOL" when "patch:file-type@npm%3A19.4.1#~/.yarn/patches/file-type-npm-19.4.1-d18086444c.patch" encountered

# For Cr version correspondance, see https://releases.electronjs.org/releases.json

# To update:
# PATH=$(realpath "../../scripts")":${PATH}"
# YARN_UPDATER_VERSIONS="3.70.2" yarn_updater_update_locks.sh

MY_PN="${PN/-/}"

_ELECTRON_DEP_ROUTE="secure" # reproducible or secure.  Working with reproducible but not secure.
NPM_AUDIT_FIX=0 # Breaks build
#export NODE_SHARP_DEBUG=1
NODE_SHARP_USE="png svg"
NODE_SLOT="24"
SECURE_VERSION_NODE_EBUILD_UPDATE=1796509571
YARN_AUDIT_FIX=0
YARN_INSTALL_PATH="/opt/${MY_PN}"
YARN_LOCKFILE_SOURCE="ebuild"
YARN_SLOT=10

inherit secure-version secure-version-node

ELECTRON_BUILDER_PV="${NODE_ELECTRON_BUILDER_PV}" # 26.15.7 works, 26.16.1 works, 26.17.0 works

NODE_GYP_PV="12.3.0"

if [[ "${_ELECTRON_DEP_ROUTE}" == "secure" ]] ; then
	ELECTRON_APP_ELECTRON_PV="${NODE_24_ELECTRON_PV}"
else
	# Upstream preference
	ELECTRON_APP_ELECTRON_PV="42.11.15" # Cr 148.0.7778.280, node 24.19.0
fi

NODE_SHARP_PATCHES=(
	"${FILESDIR}/sharp-0.35.3-remove-sover-suffix.patch"
)

NPM_INSTALL_ARGS=(
	"--legacy-peer-deps"
)

NPM_AUDIT_FIX_ARGS=(
	"--legacy-peer-deps"
)

PATENT_STATUS=(
	"patent_status_nonfree"
)

inherit edo electron-app ffmpeg flag-o-matic lcnr node-sharp optfeature sandbox-changes xdg yarn

FFMPEG_COMPAT_SLOTS=(
	"${FFMPEG_COMPAT_SLOTS_8[@]}"
	"${FFMPEG_COMPAT_SLOTS_7[@]}"
)

if [[ "${PV}" =~ "9999" ]] ; then
	EGIT_BRANCH="master"
	EGIT_CHECKOUT_DIR="${WORKDIR}/${P}"
	EGIT_REPO_URI="https://github.com/mifi/lossless-cut.git"
	FALLBACK_COMMIT="a934f413e487d6cf86dd24598a3d6f2dc3c246d5" # Jan 25, 2024
	IUSE+=" fallback-commit"
	S="${WORKDIR}/${P}"
	inherit git-r3
else
	KEYWORDS="~amd64"
	S="${WORKDIR}/${PN}-${PV}"
	SRC_URI="
$(electron-app_gen_electron_uris)
https://github.com/mifi/lossless-cut/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
	"
fi

DESCRIPTION="The swiss army knife of lossless video/audio editing"
HOMEPAGE="
	https://github.com/mifi/lossless-cut
"
LICENSE="
	${ELECTRON_APP_LICENSES}
	CC0-1.0
	GPL-2
"
if [[ "${_ELECTRON_DEP_ROUTE}" == "secure" ]] ; then
	LICENSE+="
		electron-45.6.1-chromium.html
	"
else
	LICENSE+="
		electron-42.11.15-chromium.html
	"
fi
RESTRICT="mirror"
SLOT="0/"$(ver_cut "1-2" "${PV}")
IUSE+="
${PATENT_STATUS[@]}
lame opus svt-av1 theora vorbis vpx x264
ebuild_revision_55
"
REQUIRED_USE="
	!patent_status_nonfree? (
		!x264
	)
	x264? (
		patent_status_nonfree
	)
"
PATENT_STATUS_RDEPEND="
	virtual/patent-status:*[patent_status_nonfree=]
	!patent_status_nonfree? (
		$(secure-version_gen_ffmpeg_depends '7.0-8.1' '[encode,lame?,opus?,-patent_status_nonfree,svt-av1?,theora?,vorbis?,vpx?,-x264]')
	)
	patent_status_nonfree? (
		$(secure-version_gen_ffmpeg_depends '7.0-8.1' '[encode,lame?,opus?,patent_status_nonfree,svt-av1?,theora?,vorbis?,vpx?,x264?]')
	)
"
RDEPEND+="
	${PATENT_STATUS_RDEPEND}
	gnome-extra/zenity:=
	sys-apps/xdg-desktop-portal:=
	sys-apps/xdg-desktop-portal-gtk:=
"
DEPEND+="
	${RDEPEND}
"
BDEPEND+="
	>=app-misc/jq-${JQ_PV}:=
	>=net-libs/nodejs-${NODEJS_22_PV}:${NODE_SLOT}=
	|| (
		~sys-apps/yarn-${NODE_YARN_L8_PV}:8
	)
	|| (
		~sys-apps/npm-${NODE_NPM_12_PV}:3
		~sys-apps/npm-${NODE_NPM_11_PV}:3
	)
	sys-apps/yarn:${YARN_SLOT}=
	virtual/pkgconfig
"
DOCS=( "README.md" )

pkg_setup() {
	secure-version-node_check_update
	yarn_pkg_setup
	node-sharp_pkg_setup
	sandbox-changes_no_network_sandbox "To download prebuilt ffmpeg for electron-builder"
}

yarn_unpack_post() {
	#die
	if [[ "${YARN_UPDATE_LOCK}" == "1" ]] ; then
# We remove patch temporarily so we can bump version and audit the lockfile
einfo "Temporarily disabling package.json patches"
		sed -i -e "s|\"mitt\": \"patch:mitt@npm%3A3.0.1#~/.yarn/patches/mitt-npm-3.0.1-ce290ffa77.patch\"|\"mitt\": \"3.0.1\"|g" "package.json" || die
	fi
	eapply "${FILESDIR}/${PN}-3.64.0-sharp-type.patch"
	eapply "${FILESDIR}/${PN}-3.69.0-quiet-processing-leak.patch"
	eapply "${FILESDIR}/${PN}-3.69.0-electron-44-compat.patch"
	sed -i -e "/npmMinimalAgeGate:/d" "${S}/.yarnrc.yml" || die
}

yarn_update_lock_install_pre() {
einfo "DEBUG:  Called yarn_update_lock_install_pre()"
	node-sharp_use_system_vips 1

	yarn_hydrate

	if npm list --depth=0 | grep -q "node-gyp" ; then
einfo "DEBUG:  Removing node-gyp (1)"
		enpm uninstall "node-gyp"
	fi

	local L=(
		"node-gyp@^${NODE_GYP_PV}"
	)
	eyarn add "${L[@]}" -D
}

yarn_update_lock_install_post() {
	if [[ "${YARN_UPDATE_LOCK}" == "1" ]] ; then
		:
	fi
}

yarn_update_lock_yarn_import_post() {
einfo "DEBUG:  Called yarn_update_lock_yarn_import_post()"
	if [[ "${YARN_UPDATE_LOCK}" == "1" ]] ; then
ewarn "QA:  Manually remove sharp 0.33.5 and associated @img direct dependencies (1.0.4, 1.0.5) from yarn.lock"
		patch_lockfile() {
einfo "Called patch_lockfile"
			sed -i -e "s|body-parser: \"npm:^2.2.1\"|body-parser: \"npm:^${NODE_BODY_PARSER_2_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|body-parser: \"npm:^2.3.0\"|body-parser: \"npm:^${NODE_BODY_PARSER_2_PV}\"|g" "yarn.lock" || die

			sed -i -e "s|cross-spawn: \"npm:^7.0.1\"|cross-spawn: \"npm:^${NODE_CROSS_SPAWN_7_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|cross-spawn: \"npm:^7.0.2\"|cross-spawn: \"npm:^${NODE_CROSS_SPAWN_7_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|cross-spawn: \"npm:^7.0.6\"|cross-spawn: \"npm:^${NODE_CROSS_SPAWN_7_PV}\"|g" "yarn.lock" || die

			sed -i -e "s|csv-parse: \"npm:^6.2.1\"|csv-parse: \"npm:^${NODE_CSV_PARSE_PV}\"|g" "yarn.lock" || die

			sed -i -e "s#esbuild: ^0.27.0 || ^0.28.0#esbuild: ^${NODE_ESBUILD_PV}#g" "yarn.lock" || die
			sed -i -e "s|esbuild: \"npm:^0.25.11\"|esbuild: \"npm:^${NODE_ESBUILD_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|esbuild: \"npm:0.28.1\"|esbuild: \"npm:^${NODE_ESBUILD_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|esbuild: \"npm:^0.27.0\"|esbuild: \"npm:^${NODE_ESBUILD_PV}\"|g" "yarn.lock" || die

			sed -i -e "s|electron-builder: \"npm:26.16.1\"|electron-builder: \"npm:^${ELECTRON_BUILDER_PV}\"|g" "yarn.lock" || die

			sed -i -e "s|fast-uri: \"npm:^3.0.1\"|fast-uri: \"npm:^${NODE_FAST_URI_3_PV}\"|g" "yarn.lock" || die

			sed -i -e "s|fast-xml-parser: \"npm:^5.5.9\"|fast-xml-parser: \"npm:^${NODE_FAST_XML_PARSER_5_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|fast-xml-parser: \"npm:^5.8.0\"|fast-xml-parser: \"npm:^${NODE_FAST_XML_PARSER_5_PV}\"|g" "yarn.lock" || die

			sed -i -e "s|glob: \"npm:^7.1.3\"|glob: \"npm:^${NODE_GLOB_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|glob: \"npm:^7.1.6\"|glob: \"npm:^${NODE_GLOB_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|glob: \"npm:^10.0.0\"|glob: \"npm:^${NODE_GLOB_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|glob: \"npm:^13.0.6\"|glob: \"npm:^${NODE_GLOB_PV}\"|g" "yarn.lock" || die

			sed -i -e "s|\"icon-gen/sharp\": \"^0.34.5\"|\"icon-gen/sharp\": \"${NODE_SHARP_PV}\"|g" "package.json" || die

			sed -i -e "s|minimatch: \"npm:^9.0.3\"|minimatch: \"npm:${NODE_MINIMATCH_11_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|minimatch: \"npm:^9.0.4\"|minimatch: \"npm:${NODE_MINIMATCH_11_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|minimatch: \"npm:^10.0.1\"|minimatch: \"npm:${NODE_MINIMATCH_11_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|minimatch: \"npm:^10.2.2\"|minimatch: \"npm:${NODE_MINIMATCH_11_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|minimatch: \"npm:^10.2.5\"|minimatch: \"npm:${NODE_MINIMATCH_11_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|minimatch: \"npm:^10.2.6\"|minimatch: \"npm:${NODE_MINIMATCH_11_PV}\"|g" "yarn.lock" || die

			sed -i -e "s|sharp: \"npm:^0.33.4\"|sharp: \"npm:${NODE_SHARP_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|sharp: \"npm:0.35.4\"|sharp: \"npm:${NODE_SHARP_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|sharp: \"npm:^0.34.5\"|sharp: \"npm:${NODE_SHARP_PV}\"|g" "yarn.lock" || die

	# Breaks node-sharp_yarn_rebuild_sharp
#			sed -i -e "s|tar: \"npm:^7.5.4\"|tar: \"npm:${NODE_TAR_PV}\"|g" "yarn.lock" || die
#			sed -i -e "s|tar: \"npm:^7.5.7\"|tar: \"npm:${NODE_TAR_PV}\"|g" "yarn.lock" || die

			sed -i -e "s|undici: \"npm:^6.23.0\"|undici: \"npm:^${NODE_UNDICI_6_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|undici: \"npm:^6.25.0\"|undici: \"npm:^${NODE_UNDICI_6_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|undici: \"npm:^7.24.4\"|undici: \"npm:^${NODE_UNDICI_7_PV}\"|g" "yarn.lock" || die
			sed -i -e "s|undici: \"npm:^8.4.1\"|undici: \"npm:^${NODE_UNDICI_8_PV}\"|g" "yarn.lock" || die

			sed -i -e "s#vite: ^4.2.0 || ^5.0.0 || ^6.0.0 || ^7.0.0 || ^8.0.0\"#vite: ^${NODE_VITE_7_PV}#g" "yarn.lock" || die
			sed -i -e "s#vite: ^5.0.0 || ^6.0.0 || ^7.0.0\"#vite: ^${NODE_VITE_7_PV}#g" "yarn.lock" || die
			sed -i -e "s#vite: ^6.0.0 || ^7.0.0 || ^8.0.0\"#vite: ^${NODE_VITE_7_PV}#g" "yarn.lock" || die
			sed -i -e "s#vite: \"npm:^6.0.0 || ^7.0.0 || ^8.0.0\"#vite: \"npm:^${NODE_VITE_7_PV}\"#g" "yarn.lock" || die
			sed -i -e "s|vite: \"npm:7.3.5\"|vite: \"npm:^${NODE_VITE_7_PV}\"|g" "yarn.lock" || die

			sed -i -e "s|\"@vitest/mocker\": \"npm:4.1.11\"|\"@vitest/mocker\": \"npm:^${NODE_AT_VITEST_MOCKER_4_PV}\"|g" "yarn.lock" || die
		}
		patch_lockfile

einfo "Fixing vulnerabilities"

		local L

		L=(
			"sharp"
		)
		eyarn remove "${L[@]}"

		L=(
			"body-parser@^${NODE_BODY_PARSER_2_PV}"
			"cross-spawn@^${NODE_CROSS_SPAWN_7_PV}"
		)
		eyarn add "${L[@]}"

		L=(
			"csv-parse@^${NODE_CSV_PARSE_PV}"
			"electron-builder@^${ELECTRON_BUILDER_PV}"
			"electron@^${ELECTRON_APP_ELECTRON_PV}"
			"fast-uri@^${NODE_FAST_URI_3_PV}"
			"sharp@${NODE_SHARP_PV}"
			"vite@^${NODE_VITE_7_PV}"
			"@vitest/mocker@^${NODE_AT_VITEST_MOCKER_4_PV}"
#			"tar@^${NODE_TAR_PV}"
			"glob@^${NODE_GLOB_PV}"
			"fast-xml-parser@^${NODE_FAST_XML_PARSER_5_PV}"
		)
		eyarn add "${L[@]}" -D

		patch_lockfile

	# Dependency of dependency
		L=(
			"esbuild@^${NODE_ESBUILD_PV}"
		)
		eyarn add "${L[@]}" -D

		patch_lockfile

einfo "Fixing vulnerabilities done"

		NODE_GYP_INSTALL_ARGS=( "-D" )
		node-sharp_yarn_lockfile_add_sharp

		L=(
			"icon-gen@5.0.0" # Must go before node-sharp_yarn_rebuild_sharp
		)
		eyarn add "${L[@]}" -D

		patch_lockfile

einfo "Adding package.json patches"
	# To update the lockfile, the patch need to be disabled temporarily then
	# restored after lockfile update.
		sed -i -e "s|\"mitt\": \"3.0.1\"|\"mitt\": \"patch:mitt@npm%3A3.0.1#~/.yarn/patches/mitt-npm-3.0.1-ce290ffa77.patch\"|g" "package.json" || die

	fi
}

gen_icon() {
einfo "DEBUG:  Called gen_icon()"
	mkdir -p "icon-build" "build-resources/appx" || die
	edo node "script/generateIcon.ts"

	ls "icon-build/app-512.png" || die "Missing generated icon"
}

src_unpack() {
	if [[ "${YARN_UPDATE_LOCK}" != "1" ]] ; then
		node-sharp_use_system_vips 1
	fi

	export ELECTRON_CUSTOM_DIR="v${ELECTRON_APP_ELECTRON_PV}" # For electron-builder@26.15.7

	export ELECTRON_SKIP_BINARY_DOWNLOAD=1
	export ELECTRON_BUILDER_CACHE="${HOME}/.cache/electron-builder"
	export ELECTRON_CACHE="${HOME}/.cache/electron"
	if [[ "${PV}" =~ "9999" ]] ; then
		use fallback-commit && EGIT_COMMIT="${FALLBACK_COMMIT}"
		git-r3_fetch
		git-r3_checkout
	else
		yarn_src_unpack
	fi

	if [[ "${NODE_SHARP_DEBUG}" == "1" ]] ; then
		export NODE_ENV="development"
	else
		export NODE_ENV="Release"
	fi
einfo "NODE_ENV:  ${NODE_ENV}"

        # Clear yarn and npm caches first
        yarn cache clean || die "Failed to clear yarn cache"
        npm cache clean --force || die "Failed to clear npm cache"

	local L=()
	if ver_test "${NODE_SHARP_PV%.*}" "-le" "0.32" ; then
		L+=(
			"@types/sharp" # Must go before node-sharp_yarn_rebuild_sharp
		)
	fi
	L+=(
		"sharp@${NODE_SHARP_PV}"
		#"@types/icon-gen"
	)
	eyarn add "${L[@]}" -D

#	jq ".dependencies.sharp = \"^${NODE_SHARP_PV}\"" \
#		"node_modules/icon-gen/package.json" \
#			> \
#		"temp.json" \
#			&& \
#		mv "temp.json" "node_modules/icon-gen/package.json" \
#		|| die "Failed to update icon-gen package.json"
#
#	L+=(
#		"icon-gen@5.0.0" # Must go before node-sharp_yarn_rebuild_sharp
#	)
#	eyarn add "${L[@]}" -D --no-optional

	# Remove nested sharp and prebuilt sharp
	rm -rf "node_modules/icon-gen/node_modules/sharp" || true
	rm -rf "node_modules/@img" || true

	SHARP_INSTALL_ARGS=( "-D" )

	# Remove nested sharp to avoid conflicts
	rm -rf "node_modules/icon-gen/node_modules/sharp" || true

	local configuration="Debug"
	local nconfiguration="Release"
	if [[ "${NODE_SHARP_DEBUG}" != "1" ]] ; then
		configuration="Release"
		nconfiguration="Debug"
	fi
	local sharp_platform=$(node-sharp_get_platform)

	# Rebuild sharp
	local fn="sharp-${sharp_platform}-${NODE_SHARP_PV}.node"
	einfo "Rebuilding sharp in ${S}"
	pushd "${S}" >/dev/null 2>&1 || die
		node-sharp_yarn_rebuild_sharp
	# Copy sharp binary to expected location
		mkdir -p "node_modules/sharp/build/${configuration}" \
			|| die "Failed to create node_modules/sharp/build/${configuration}"
		[[ -e "node_modules/sharp/src/build/${configuration}/${fn}" ]] || die "Missing"
		cp \
			"node_modules/sharp/src/build/${configuration}/${fn}" \
			"node_modules/sharp/build/${configuration}/${fn}" \
			|| die "Failed to copy ${fn}"
		ls -l "node_modules/sharp/build/${configuration}/${fn}" || die "${fn} not found"
	popd >/dev/null 2>&1 || die

	# Copy sharp binary to icon-gen if needed
	if [[ -d "node_modules/icon-gen/node_modules/sharp" ]]; then
		einfo "Copying sharp binary to node_modules/icon-gen/node_modules/sharp"
		mkdir -p "node_modules/icon-gen/node_modules/sharp/build/${configuration}" \
			|| die "Failed to create icon-gen sharp build directory"
		[[ -e "node_modules/sharp/build/${configuration}/${fn}" ]] || die "Missing"
		cp "node_modules/sharp/build/${configuration}/${fn}" \
			"node_modules/icon-gen/node_modules/sharp/build/${configuration}/${fn}" \
			|| die "Failed to copy ${fn} to icon-gen"
		ls -l "node_modules/icon-gen/node_modules/sharp/build/${configuration}/${fn}" \
			|| die "Copied ${fn} not found"
	fi

	ewarn "Removing nested sharp or @img/sharp-linux-x64"
	rm -rfv "node_modules/@img/"*"sharp"*
	rm -rfv "node_modules/@types/icon-gen/node_modules/sharp"
	rm -rfv "node_modules/icon-gen/node_modules/sharp"
	rm -rfv "node_modules/sharp/node_modules/@img"
	rm -rfv "node_modules/icon-gen/node_modules/@img"

	node-sharp_verify_dedupe

	if [[ "${YARN_UPDATE_LOCK}" != "1" ]] ; then
		: #gen_icon # Segfaults
	fi

	grep -q -e "Something went wrong" "${T}/build.log" && die "Detected error"

#	cat \
#		"${FILESDIR}/icon-gen.mjs" \
#			> \
#		"${S}/script/icon-gen.mjs" \
#		|| die

}

get_ffmpeg_arch() {
	if use kernel_linux && use amd64 ; then
		echo "linux-x64"
	elif use kernel_linux && use x86 ; then
		echo "linux-ia32"
	elif use kernel_linux && use arm64 ; then
		echo "linux-arm64"
	elif use kernel_linux && use arm ; then
		echo "linux-arm"
	elif use kernel_Darwin && use amd64 ; then
		echo "darwin-x64"
	elif use kernel_Darwin && use arm64 ; then
		echo "darwin-arm64"
	elif in_iuse "kernel_Winnt" && use kernel_Winnt && use amd64 ; then
		echo "win32-x64"
	elif in_iuse "kernel_Winnt" && use kernel_Winnt && use x86 ; then
		echo "win32-ia32"
	elif in_iuse "kernel_Winnt" && use kernel_Winnt && use arm64 ; then
		echo "win32-arm64"
	else
eerror "ARCH=${ARCH}, ABI=${ABI} is not supported"
		die
	fi
}

src_compile() {
einfo "Running src_compile"
	yarn_hydrate
	yarn --version || die
	electron-app_cp_electron

	node "script/downloadFfmpeg.ts" $(get_ffmpeg_arch) || die

	edo electron-vite build
	edo electron-builder \
		$(electron-app_get_electron_platarch_args) \
		-l "dir"
	grep -q -e "failedTask" "${T}/build.log" && die "Detected error"
	grep -q -e "Error:" "${T}/build.log" && die "Detected error"
	grep -q -e "Failed with errors" "${T}/build.log" && die "Detected error"
}

src_install() {
	docinto "licenses"
	dodoc "LICENSE"


	electron-app_gen_wrapper \
		"${MY_PN}" \
		"${YARN_INSTALL_PATH}/${MY_PN}"
	if [[ -e "icon-build/app-512.png" ]] ; then
		newicon "icon-build/app-512.png" "no.mifi.losslesscut.png"
	fi
	insinto "/usr/share/applications"
	doins "no.mifi.losslesscut.desktop"
	insinto "${YARN_INSTALL_PATH}"
	doins -r "dist/linux-unpacked/"*
	fperms 0755 "${YARN_INSTALL_PATH}/${MY_PN}"

	local EXE_FILES=(
		"libffmpeg.so"
		"libvk_swiftshader.so"
		"libvulkan.so.1"
		"losslesscut"
		"chrome-sandbox"
		"chrome_crashpad_handler"
	)

	local x
	for x in "${EXE_FILES[@]}" ; do
		fperms 0755 "${YARN_INSTALL_PATH}/${x}"
	done

	sed -i \
		-e "s|/app/bin/run.sh|/usr/bin/${MY_PN}|g" \
		"${ED}/usr/share/applications/no.mifi.losslesscut.desktop" \
		|| die

	lcnr_install_files
	electron-app_set_sandbox_suid "/opt/${MY_PN}/chrome-sandbox"

	# It is leaking stdout in stderr.
	cat "${FILESDIR}/ffprobe" > "${ED}/opt/losslesscut/resources/ffprobe" || die

	local s=$(ffmpeg_get_slot)
	if has_version "media-video/ffmpeg:${s}" ; then
		dosym "/usr/lib/ffmpeg/${s}/bin/ffmpeg" "/opt/losslesscut/resources/ffmpeg"
		dosym "/usr/lib/ffmpeg/${s}/bin/ffprobe" "/opt/losslesscut/resources/ffprobe"
	else
		dosym "/usr/bin/ffmpeg" "/opt/losslesscut/resources/ffmpeg"
		dosym "/usr/bin/ffprobe" "/opt/losslesscut/resources/ffprobe"
	fi
}

pkg_postinst() {
	xdg_pkg_postinst
}

# OILEDMACHINE-OVERLAY-META:  INDEPENDENTLY-CREATED-EBUILD
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.64.0, 20241222)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.64.0, 20250117 with Electron 34.0.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.64.0, 20250214 with Electron 34.1.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.64.0, 20250312 with Electron 34.3.2)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.64.0, 20250630 with Electron 37.1.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.64.0, 20250809 with Electron 37.2.6)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.64.0, 20251003 with Electron 38.2.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.68.0, 20260304 with Electron 40.6.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.68.0, 20260304 with Electron 40.7.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.68.1, 20260422 with Electron 41.3.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.69.0, 20260725 with Electron 42.3.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.69.0, 20260921 with Electron 42.3.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.69.0, 20260921 with Electron 44.5.1)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.70.1, 20261024 with Electron 45.0.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.70.1, 20261028 with Electron 45.1.0)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (3.70.1, 20261028 with Electron 45.6.1)
# UI load:  pass
# Load video:  pass
# Export by segment:  pass
