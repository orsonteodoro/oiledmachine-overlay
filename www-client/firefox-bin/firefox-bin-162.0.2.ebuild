# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# For versioning, the ebuild does accept the 157.0 like in the ftp folder.
# See also https://ftp.mozilla.org/pub/firefox/releases/

MOZ_ESR=

MOZ_PV=${PV}
MOZ_PV_SUFFIX=
if [[ ${PV} =~ (_(alpha|beta|rc).*)$ ]] ; then
	MOZ_PV_SUFFIX=${BASH_REMATCH[1]}

	# Convert the ebuild version to the upstream Mozilla version
	MOZ_PV="${MOZ_PV/_alpha/a}" # Handle alpha for SRC_URI
	MOZ_PV="${MOZ_PV/_beta/b}"  # Handle beta for SRC_URI
	MOZ_PV="${MOZ_PV%%_rc*}"    # Handle rc for SRC_URI
fi

if [[ -n ${MOZ_ESR} ]] ; then
	# ESR releases have slightly different version numbers
	MOZ_PV="${MOZ_PV}esr"
	HOMEPAGE="https://www.firefox.com https://www.firefox.com/enterprise/"
	SLOT="esr"
else
	HOMEPAGE="https://www.firefox.com"
	SLOT="rapid"
fi

MOZ_PN="${PN%-bin}"
MOZ_P="${MOZ_PN}-${MOZ_PV}"
MOZ_PV_DISTFILES="${MOZ_PV}${MOZ_PV_SUFFIX}"
MOZ_P_DISTFILES="${MOZ_PN}-${MOZ_PV_DISTFILES}"

MITIGATION_DATE="Dec 21, 2026" # Official annoucement (advisories)
MITIGATION_LAST_UPDATE=1797883980 # From `date +%s -d "21-Dec-2026 12:13"` From https://ftp.mozilla.org/pub/firefox/releases/162.0.2/source/
MITIGATION_URI="https://www.firefox.com/en-US/firefox/162.0.2/releasenotes/"
VULNERABILITIES_FIXED=(
	# 162.0.2
	";CRSH;"

	# 162.0.1
	"CVE-2026-151049;IPR;"

	# 162.0
	"CVE-2026-147061;UAF, PE;"
	"CVE-2026-147062;IOV;"
	"CVE-2026-147025;IBC;"
	"CVE-2026-147063;SOPB, WBSPB;"
	"CVE-2026-147026;UM, ID;"
	"CVE-2026-147064;IBC, SBE;"
	"CVE-2026-147065;UAF, SBE;"
	"CVE-2026-147027;UAF;"
	"CVE-2026-147028;SBE;"
	"CVE-2026-147029;UAF;"
	"CVE-2026-147030;UAF, SBE;"
	"CVE-2026-147066;UAF;"
	"CVE-2026-147031;IBC;"
	"CVE-2026-147032;UAF;"
	"CVE-2026-147067;UAF;"
	"CVE-2026-147033;UAF;"
	"CVE-2026-147034;IBC;"
	"CVE-2026-147035;UAF;"
	"CVE-2026-147068;UAF, SBE;"
	"CVE-2026-147036;UAF;"
	"CVE-2026-147037;IBC;"
	"CVE-2026-147069;UAF;"
	"CVE-2026-147038;UAF;"
	"CVE-2026-147039;UAF;"
	"CVE-2026-147040;UAF;"
	"CVE-2026-147041;IBC, SBE;"
	"CVE-2026-147042;;"
	"CVE-2026-147043;;"
	"CVE-2026-147044;;"
	"CVE-2026-147070;PE;"
	"CVE-2026-147071;PE;"
	"CVE-2026-147045;SBE;"
	"CVE-2026-147072;UAF;"
	"CVE-2026-147073;SBE;"
	"CVE-2026-147046;UAF;"
	"CVE-2026-147047;IBC, SBE;"
	"CVE-2026-147074;UAF;"
	"CVE-2026-147048;UAF;"
	"CVE-2026-147049;IBC;"
	"CVE-2026-147075;UAF;"
	"CVE-2026-147076;UAF;"
	"CVE-2026-147050;IBC, PE;"
	"CVE-2026-147051;UAF;"
	"CVE-2026-147052;IBC;"
	"CVE-2026-147077;;"
	"CVE-2026-147053;UAF;"
	"CVE-2026-147054;PE;"
	"CVE-2026-147078;UAF;"
	"CVE-2026-147055;SBE;"
	"CVE-2026-147079;UAF;"
	"CVE-2026-147080;UAF;"
	"CVE-2026-147056;UAF;"
	"CVE-2026-147057;IBC;"
	"CVE-2026-147058;UB;"
	"CVE-2026-147081;;"
	"CVE-2026-147082;IBC;"
	"CVE-2026-147083;UAF;"
	"CVE-2026-147084;IBC;"
	"CVE-2026-147059;IBC;"
	"CVE-2026-147085;UAF;"
	"CVE-2026-147086;UAF;"
	"CVE-2026-147087;PE;"
	"CVE-2026-147088;SB;"
	"CVE-2026-147089;SBE;"
	"CVE-2026-147090;PE;"
	"CVE-2026-147091;IBC, SBE;"
	"CVE-2026-147092;PE;"
	"CVE-2026-147093;IOV;"
	"CVE-2026-147094;IBC, PE;"
	"CVE-2026-147095;UAF, PE;"
	"CVE-2026-147096;ID, IOV;"
	"CVE-2026-147097;IBC;"
	"CVE-2026-147098;IBC, SBE;"
	"CVE-2026-147099;IBC, SBE;"
	"CVE-2026-147100;IBC;"
	"CVE-2026-147101;ID;"
	"CVE-2026-147102;CRSH, DoS, ID;"
	"CVE-2026-147103;ID;"
	"CVE-2026-147104;ID;"
	"CVE-2026-147105;SOPB, WBSPB;"
	"CVE-2026-147106;CRSH, DoS, ID;"
	"CVE-2026-147107;IBC;"
	"CVE-2026-147108;IBC;"
	"CVE-2026-147109;UAF;"
	"CVE-2026-147110;IBC;"
	"CVE-2026-147111;IOV;"
	"CVE-2026-147112;SOPB, WBSPB;"
	"CVE-2026-147113;IOV;"
	"CVE-2026-147114;ID;"
	"CVE-2026-147115;IBC;"
	"CVE-2026-147116;UAF;"
	"CVE-2026-147060;UAF;"
	"CVE-2026-147117;IOV;"
	"CVE-2026-147118;UAF;"
	"CVE-2026-147119;;"
	"CVE-2026-147120;;"
	"CVE-2026-147121;SB;"
	"CVE-2026-147122;ID;"
	"CVE-2026-147123;SB;"
	"CVE-2026-147124;SB;"
	"CVE-2026-147125;IBC;"
	"CVE-2026-147126;RC;"
	"CVE-2026-147127;RC;"
	"CVE-2026-147128;ID;"
	"CVE-2026-147129;;"
	"CVE-2026-147130;SB;"
	"CVE-2026-147131;SB;"
	"CVE-2026-147132;SB;"
	"CVE-2026-147133;SB;"
	"CVE-2026-147134;;"
	"CVE-2026-147135;;"
	"CVE-2026-147136;;"
	"CVE-2026-147137;PE;"
	"CVE-2026-147138;DoS;"
)

CHKL_TIMESTAMPS=(
	"app-accessibility/at-spi2-core-9999"
	"dev-libs/glib-2.91.9999"
	"media-libs/alsa-lib-9999"
	"media-libs/fontconfig-9999"
	"media-libs/freetype-9999"
	"sys-apps/dbus-9999"
	"sys-libs/libselinux-9999"
	"x11-libs/cairo-9999"
	"x11-libs/gtk+-3.24.9999"
	"x11-libs/libX11-9999"
	"x11-libs/libxcb-9999"
	"x11-libs/libXcursor-9999"
)

inherit chkl desktop linux-info optfeature pax-utils secure-version vf web-kernel-config xdg

MOZ_SRC_BASE_URI="https://archive.mozilla.org/pub/${MOZ_PN}/releases/${MOZ_PV}"

SRC_URI="amd64? ( ${MOZ_SRC_BASE_URI}/linux-x86_64/en-US/${MOZ_P}.tar.xz -> ${PN}_x86_64-${PV}.tar.xz )
	arm64? ( ${MOZ_SRC_BASE_URI}/linux-aarch64/en-US/${MOZ_P}.tar.xz -> ${PN}_aarch64-${PV}.tar.xz )"

DESCRIPTION="Firefox Web Browser"

KEYWORDS="-* amd64 ~arm64"
LICENSE="MPL-2.0 GPL-2 LGPL-2.1"
IUSE="
apulse +gmp-autoupdate +libpulse selinux wayland
ebuild_revision_5
"
REQUIRED_USE="
	|| (
		apulse
		libpulse
	)
"

RESTRICT="strip mirror" # Speed up downloads and reduce snooping

BDEPEND="app-arch/unzip"
RDEPEND="${DEPEND}
	!www-client/firefox-bin:0
	$(secure-version_gen_ffmpeg_depends '4.0-8.1' '' 'single')
	>=app-accessibility/at-spi2-core-${AT_SPI2_CORE_PV}
	>=dev-libs/glib-${GLIB_PV}
	>=media-libs/alsa-lib-${ALSA_LIB_PV}
	>=media-libs/fontconfig-${FONTCONFIG_PV}
	>=media-libs/freetype-${FREETYPE_PV}
	>=sys-apps/dbus-${DBUS_PV}
	>=sys-libs/glibc-${GLIBC_PV}
	>=x11-libs/cairo-${CAIRO_PV}[X]
	>=x11-libs/gdk-pixbuf-${GDK_PIXBUF_PV}
	>=x11-libs/gtk+-${GTK3_PV}:3[X,wayland?]
	>=x11-libs/libX11-${LIBX11_PV}
	>=x11-libs/libXcursor-${LIBXCURSOR_PV}
	>=x11-libs/libXext-${LIBXEXT_PV}
	>=x11-libs/libXfixes-${LIBXFIXES_PV}
	>=x11-libs/libXi-${LIBXI_PV}
	>=x11-libs/libXrandr-${LIBXRANDR_PV}
	>=x11-libs/libXrender-${LIBXRENDER_PV}
	>=x11-libs/libxcb-${LIBXCB_PV}
	>=x11-libs/pango-${PANGO_PV}
	sys-kernel/secure-kernel:*
	virtual/freedesktop-icon-theme
	x11-libs/libXcomposite
	x11-libs/libXdamage
	apulse? (
		>=media-libs/libpulse-${LIBPULSE_PV}
	)
	libpulse? (
		media-sound/apulse
	)
	selinux? (
		sec-policy/selinux-mozilla:*
	)
"

# ESR and rapid dependencies.
if [[ -n ${MOZ_ESR} ]] ; then
	RDEPEND+=" !www-client/firefox-bin:rapid"
else
	RDEPEND+=" !www-client/firefox-bin:esr"
fi

QA_PREBUILT="opt/${MOZ_PN}/*"

# Allow MOZ_GMP_PLUGIN_LIST to be set in an eclass or
# overridden in the enviromnent (advanced hackers only)
if [[ -z "${MOZ_GMP_PLUGIN_LIST+set}" ]] ; then
	MOZ_GMP_PLUGIN_LIST=( gmp-gmpopenh264 gmp-widevinecdm )
fi

MOZ_LANGS=(
	ach af an ar ast az be bg bn br bs ca-valencia ca cak cs cy
	da de dsb el en-CA en-GB en-US eo es-AR es-CL es-ES es-MX et eu
	fa ff fi fr fy-NL ga-IE gd gl gn gu-IN he hi-IN hr hsb hu hy-AM
	ia id is it ja ka kab kk km kn ko lij lt lv mk mr ms my
	nb-NO ne-NP nl nn-NO oc pa-IN pl pt-BR pt-PT rm ro ru sco
	si sk skr sl son sq sr sv-SE ta te th tl tr trs uk ur uz vi
	xh zh-CN zh-TW
)

mozilla_set_globals() {
	# https://bugs.gentoo.org/587334
	local MOZ_TOO_REGIONALIZED_FOR_L10N=(
		fy-NL ga-IE gu-IN hi-IN hy-AM nb-NO ne-NP nn-NO pa-IN sv-SE
	)

	local lang xflag
	for lang in "${MOZ_LANGS[@]}" ; do
		# en and en_US are handled internally
		if [[ ${lang} == en ]] || [[ ${lang} == en-US ]] ; then
			continue
		fi

		# strip region subtag if $lang is in the list
		if has ${lang} "${MOZ_TOO_REGIONALIZED_FOR_L10N[@]}" ; then
			xflag=${lang%%-*}
		else
			xflag=${lang}
		fi

		SRC_URI+=" l10n_${xflag/[_@]/-}? ("
		SRC_URI+=" ${MOZ_SRC_BASE_URI}/linux-x86_64/xpi/${lang}.xpi -> ${MOZ_P_DISTFILES}-${lang}.xpi"
		SRC_URI+=" )"
		IUSE+=" l10n_${xflag/[_@]/-}"
	done
}
mozilla_set_globals

moz_install_xpi() {
	debug-print-function ${FUNCNAME} "$@"

	if [[ ${#} -lt 2 ]] ; then
		die "${FUNCNAME} requires at least two arguments"
	fi

	local DESTDIR=${1}
	shift

	insinto "${DESTDIR}"

	local emid xpi_file xpi_tmp_dir
	for xpi_file in "${@}" ; do
		emid=
		xpi_tmp_dir=$(mktemp -d --tmpdir="${T}")

		# Unpack XPI
		unzip -qq "${xpi_file}" -d "${xpi_tmp_dir}" || die

		# Determine extension ID
		if [[ -f "${xpi_tmp_dir}/install.rdf" ]] ; then
			emid=$(sed -n -e '/install-manifest/,$ { /em:id/!d; s/.*[\">]\([^\"<>]*\)[\"<].*/\1/; p; q }' "${xpi_tmp_dir}/install.rdf")
			[[ -z "${emid}" ]] && die "failed to determine extension id from install.rdf"
		elif [[ -f "${xpi_tmp_dir}/manifest.json" ]] ; then
			emid=$(sed -n -e 's/.*"id": "\([^"]*\)".*/\1/p' "${xpi_tmp_dir}/manifest.json")
			[[ -z "${emid}" ]] && die "failed to determine extension id from manifest.json"
		else
			die "failed to determine extension id"
		fi

		einfo "Installing ${emid}.xpi into ${ED}${DESTDIR} ..."
		newins "${xpi_file}" "${emid}.xpi"
	done
}

pkg_setup() {
	CONFIG_CHECK="~SECCOMP"
	WARNING_SECCOMP="CONFIG_SECCOMP not set! This system will be unable to play DRM-protected content."

	linux-info_pkg_setup
	web-kernel-config_setup

	if [[ -n "${MITIGATION_URI}" ]] ; then
einfo "Security announcement date:  ${MITIGATION_DATE}"
einfo "Security fixes applied:  ${MITIGATION_URI}"
	fi
	vf_show
}

src_unpack() {
	local _lp_dir="${WORKDIR}/language_packs"
	local _src_file

	mkdir "${S}" || die

	if [[ ! -d "${_lp_dir}" ]] ; then
		mkdir "${_lp_dir}" || die
	fi

	for _src_file in ${A} ; do
		if [[ ${_src_file} == *.xpi ]]; then
			cp "${DISTDIR}/${_src_file}" "${_lp_dir}" || die "Failed to copy '${_src_file}' to '${_lp_dir}'!"
		else
			MY_SRC_FILE=${_src_file}
		fi
	done
}

src_configure() {
	chkl_check_many_timestamps
}

src_install() {
	# Set MOZILLA_FIVE_HOME
	local MOZILLA_FIVE_HOME="/opt/${MOZ_PN}"

	dodir /opt
	pushd "${ED}"/opt &>/dev/null || die
	unpack "${MY_SRC_FILE}"
	popd &>/dev/null || die

	pax-mark m \
		"${ED}${MOZILLA_FIVE_HOME}"/${MOZ_PN} \
		"${ED}${MOZILLA_FIVE_HOME}"/${MOZ_PN}-bin \
		"${ED}${MOZILLA_FIVE_HOME}"/plugin-container

	# Prevent auto-updater from popping up.
	echo "This installation is managed by Gentoo's package manager." > "${ED}${MOZILLA_FIVE_HOME}"/is-packaged-app

	# Install system-wide preferences
	local PREFS_DIR="${MOZILLA_FIVE_HOME}/browser/defaults/preferences"
	insinto "${PREFS_DIR}"
	newins "${FILESDIR}"/gentoo-default-prefs.js all-gentoo.js

	local GENTOO_PREFS="${ED}${PREFS_DIR}/all-gentoo.js"

	if ! use gmp-autoupdate ; then
		local plugin
		for plugin in "${MOZ_GMP_PLUGIN_LIST[@]}" ; do
			einfo "Disabling auto-update for ${plugin} plugin ..."
			cat >>"${GENTOO_PREFS}" <<-EOF || die "failed to disable autoupdate for ${plugin} media plugin"
			pref("media.${plugin}.autoupdate",   false);
			EOF
		done
	fi

	# Install language packs
	local langpacks=( $(find "${WORKDIR}/language_packs" -type f -name '*.xpi') )
	if [[ -n "${langpacks}" ]] ; then
		moz_install_xpi "${MOZILLA_FIVE_HOME}/distribution/extensions" "${langpacks[@]}"
	fi

	# Install icons
	local icon_srcdir="${ED}/${MOZILLA_FIVE_HOME}/browser/chrome/icons/default"
	local icon_symbolic_file="${FILESDIR}/firefox-symbolic.svg"

	insinto /usr/share/icons/hicolor/symbolic/apps
	newins "${icon_symbolic_file}" ${PN}-symbolic.svg

	local icon size
	for icon in "${icon_srcdir}"/default*.png ; do
		size=${icon%.png}
		size=${size##*/default}

		if [[ ${size} -eq 48 ]] ; then
			newicon "${icon}" ${PN}.png
		fi

		newicon -s ${size} "${icon}" ${PN}.png
	done

	# Install menu
	local app_name="Mozilla ${MOZ_PN^} (bin)"
	local desktop_file="${FILESDIR}/${PN}-r3.desktop"
	local desktop_filename="${PN}.desktop"
	local exec_command="${PN} --name=firefox-bin"
	local icon="${PN}"
	local use_wayland="false"

	if use wayland ; then
		use_wayland="true"
	fi

	cp "${desktop_file}" "${WORKDIR}/${PN}.desktop-template" || die

	# Add apulse support through our wrapper shell launcher, patchelf-method broken since 119.0.
	# See bgo#916230, bgo#941873
	local apulselib=
	if has_version -r media-sound/apulse[-sdk] ; then
		apulselib="${EPREFIX}/usr/$(get_libdir)/apulse"
		ewarn "media-sound/apulse with -sdk use flag detected!"
		ewarn "Firefox-bin will be installed with a wrapper, that attempts to load"
		ewarn "apulse instead of pipewire/pulseadio. This may lead to sound issues."
		ewarn "Please either enable sdk use flag for apulse, or remove apulse"
		ewarn "completely and re-install firefox-bin to utilize pipewire/pulseaudio instead."
	fi

	sed -i \
		-e "s:@NAME@:${app_name}:" \
		-e "s:@EXEC@:${exec_command}:" \
		-e "s:@ICON@:${icon}:" \
		"${WORKDIR}/${PN}.desktop-template" \
		|| die

	newmenu "${WORKDIR}/${PN}.desktop-template" "${desktop_filename}"

	rm "${WORKDIR}/${PN}.desktop-template" || die

	# Install wrapper script
	[[ -f "${ED}/usr/bin/${PN}" ]] && rm "${ED}/usr/bin/${PN}"
	newbin "${FILESDIR}/${PN}-r1.sh" ${PN}

	# Update wrapper
	sed -i \
		-e "s:@PREFIX@:${EPREFIX}/usr:" \
		-e "s:@MOZ_FIVE_HOME@:${EPREFIX}${MOZILLA_FIVE_HOME}:" \
		-e "s:@APULSELIB_DIR@:${apulselib}:" \
		-e "s:@DEFAULT_WAYLAND@:${use_wayland}:" \
		"${ED}/usr/bin/${PN}" \
		|| die
}

pkg_postinst() {
	xdg_pkg_postinst

	if ! use gmp-autoupdate ; then
		elog "USE='-gmp-autoupdate' has disabled the following plugins from updating or"
		elog "installing into new profiles:"
		local plugin
		for plugin in "${MOZ_GMP_PLUGIN_LIST[@]}" ; do
			elog "\t ${plugin}"
		done
		elog
	fi

	local show_doh_information show_normandy_information

	if [[ -z "${REPLACING_VERSIONS}" ]] ; then
		# New install; Tell user that DoH is disabled by default
		show_doh_information=yes
		show_normandy_information=yes
	fi

	if [[ -n "${show_doh_information}" ]] ; then
		elog
		elog "Note regarding Trusted Recursive Resolver aka DNS-over-HTTPS (DoH):"
		elog "Due to privacy concerns (encrypting DNS might be a good thing, sending all"
		elog "DNS traffic to Cloudflare by default is not a good idea and applications"
		elog "should respect OS configured settings), \"network.trr.mode\" was set to 5"
		elog "(\"Off by choice\") by default."
		elog "You can enable DNS-over-HTTPS in ${PN^}'s preferences."
	fi

	# bug 713782
	if [[ -n "${show_normandy_information}" ]] ; then
		elog
		elog "Upstream operates a service named Normandy which allows Mozilla to"
		elog "push changes for default settings or even install new add-ons remotely."
		elog "While this can be useful to address problems like 'Armagadd-on 2.0' or"
		elog "revert previous decisions to disable TLS 1.0/1.1, privacy and security"
		elog "concerns prevail, which is why we have switched off the use of this"
		elog "service by default."
		elog
		elog "To re-enable this service set"
		elog
		elog "    app.normandy.enabled=true"
		elog
		elog "in about:config."
	fi

	optfeature_header "Optional programs for extra features:"
	optfeature "speech syntesis (text-to-speech) support" app-accessibility/speech-dispatcher
	optfeature "fallback mouse cursor theme e.g. on WMs" gnome-base/gsettings-desktop-schemas
	# optfeature "ffmpeg-based audio/video codec support, required for HTML5 video rendering" media-video/ffmpeg
	optfeature "desktop notifications" x11-libs/libnotify
}

# OILEDMACHINE-OVERLAY-TEST:  PASSED 152.0.6 (interactive, 20260714)
