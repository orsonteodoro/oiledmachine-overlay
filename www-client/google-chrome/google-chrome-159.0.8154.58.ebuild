# Copyright 2011-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

WEB_KERNEL_CONFIG_CHECK_LANDLOCK=1
WEB_KERNEL_CONFIG_CHECK_YAMA=1

CHROMIUM_LANGS="af am ar bg bn ca cs da de el en-GB es es-419 et fa fi fil fr gu he
	hi hr hu id it ja kn ko lt lv ml mr ms nb nl pl pt-BR pt-PT ro ru sk sl sr
	sv sw ta te th tr uk ur vi zh-CN zh-TW"

MITIGATION_DATE="Dec 8, 2026" # Official annoucement (blog)
MITIGATION_LAST_UPDATE=1796169782 # From `date +%s -d "Tue, 1 Dec 2026 16:03:02 -0800"` From GitHub date
MITIGATION_URI="https://chromereleases.googleblog.com/2026/12/stable-channel-update-for-desktop_01009249016.html"
VULNERABILITIES_FIXED=(
	# 159.0.8154.58
	"CVE-2026-147933;BO;"
	"CVE-2026-148045;BO;"
	"CVE-2026-147989;UVAR;"
	"CVE-2026-147913;UAF;"
	"CVE-2026-147937;UAF;"
	"CVE-2026-147970;BO;"
	"CVE-2026-147976;URES;"
	"CVE-2026-148031;BO;"
	"CVE-2026-147961;IAPC;"
	"CVE-2026-147941;OOBW;"
	"CVE-2026-148039;BO;"
	"CVE-2026-147973;PE;"
	"CVE-2026-147994;IAPC;"
	"CVE-2026-148103;IAPC;"
	"CVE-2026-148023;BO;"
	"CVE-2026-148017;UAF;"
	"CVE-2026-147866;IAPC;"
	"CVE-2026-147915;URES;"
	"CVE-2026-147894;URES;"
	"CVE-2026-148112;URES;"
	"CVE-2026-147864;URES;"
	"CVE-2026-147857;UAF;"
	"CVE-2026-148096;URES;"
	"CVE-2026-148114;UAF;"
	"CVE-2026-148036;UAF;"
	"CVE-2026-148106;BO;"
	"CVE-2026-147884;OOBR;"
	"CVE-2026-148048;UAF;"
	"CVE-2026-147945;;"
	"CVE-2026-148066;BO;"
	"CVE-2026-148077;OOBW;"
	"CVE-2026-148116;URES;"
	"CVE-2026-148120;URES;"
	"CVE-2026-147874;URES;"
	"CVE-2026-147881;BO;"
	"CVE-2026-147922;UVAR;"
	"CVE-2026-148012;UAF;"
	"CVE-2026-147930;IAPC;"
	"CVE-2026-148062;IAPC;"
	"CVE-2026-147947;IV;"
	"CVE-2026-148007;URES;"
	"CVE-2026-147969;IAPC;"
	"CVE-2026-147910;OOBW;"
	"CVE-2026-147871;IAPC;"
	"CVE-2026-148009;IAPC;"
	"CVE-2026-148033;TC;"
	"CVE-2026-147926;RC;"
	"CVE-2026-147895;UAF;"
	"CVE-2026-147882;URES;"
	"CVE-2026-147907;URES;"
	"CVE-2026-147987;MC;"
	"CVE-2026-148037;UAF;"
	"CVE-2026-148121;UAF;"
	"CVE-2026-148038;OOBR;"
	"CVE-2026-148091;UAF;"
	"CVE-2026-148030;IAPC;"
	"CVE-2026-148081;IAPC;"
	"CVE-2026-147955;OOBW;"
	"CVE-2026-148024;;"
	"CVE-2026-147965;OOBW;"
	"CVE-2026-147856;URES;"
	"CVE-2026-148108;URES;"
	"CVE-2026-147916;OOBR;"
	"CVE-2026-147852;IV;"
	"CVE-2026-147905;UAF;"
	"CVE-2026-147863;;"
	"CVE-2026-148093;OOBW;"
	"CVE-2026-147996;OOBW;"
	"CVE-2026-147873;URES;"
	"CVE-2026-147998;UAF;"
	"CVE-2026-147993;IAPC;"
	"CVE-2026-148117;UAF;"
	"CVE-2026-147878;URES;"
	"CVE-2026-147980;IAPC;"
	"CVE-2026-148052;UAF;"
	"CVE-2026-148083;UAF;"
	"CVE-2026-148097;RC;"
	"CVE-2026-147862;UAF;"
	"CVE-2026-147885;IAPC;"
	"CVE-2026-148071;IAPC;"
	"CVE-2026-148016;URES;"
	"CVE-2026-148085;UAF;"
	"CVE-2026-147960;UAF;"
	"CVE-2026-147927;BO, CRSH, DoS;"
	"CVE-2026-148032;INFOLEAK, ID;"
	"CVE-2026-148105;UAF;"
	"CVE-2026-147911;UAF;"
	"CVE-2026-148080;UAF;"
	"CVE-2026-148109;II;"
	"CVE-2026-148078;OOBR;"
	"CVE-2026-148107;UAF;"
	"CVE-2026-148051;UAF;"
	"CVE-2026-147890;UAF;"
	"CVE-2026-147938;MC;"
	"CVE-2026-147903;UoRR;"
	"CVE-2026-148088;;"
	"CVE-2026-148115;BO;"
	"CVE-2026-147952;IV;"
	"CVE-2026-148089;UAF;"
	"CVE-2026-147982;UAF;"
	"CVE-2026-147966;UAF;"
	"CVE-2026-148124;UAF;"
	"CVE-2026-148125;RC;"
	"CVE-2026-147984;OOBR;"
	"CVE-2026-147931;BO;"
	"CVE-2026-148026;IAPC;"
	"CVE-2026-147855;UAF;"
	"CVE-2026-147972;TC;"
	"CVE-2026-147975;TC;"
	"CVE-2026-147967;UAF;"
	"CVE-2026-147940;IAPC;"
	"CVE-2026-148102;IV;"
	"CVE-2026-147954;UAF;"
	"CVE-2026-148056;PE, CD;"
	"CVE-2026-147962;UAF;"
	"CVE-2026-148076;OOBR;"
	"CVE-2026-148044;UAF;"
	"CVE-2026-147956;UAF;"
	"CVE-2026-148061;;"
	"CVE-2026-148040;IV;"
	"CVE-2026-147897;UAF;"
	"CVE-2026-147876;INFOLEAK, ID;"
	"CVE-2026-147880;UAF;"
	"CVE-2026-147858;;"
	"CVE-2026-148011;IAPC;"
	"CVE-2026-147896;UAF;"
	"CVE-2026-148065;UAF;"
	"CVE-2026-148086;UAF;"
	"CVE-2026-147854;IV;"
	"CVE-2026-147928;INFOLEAK, ID;"
	"CVE-2026-148075;IAPC;"
	"CVE-2026-148041;IAPC;"
	"CVE-2026-147898;IAPC;"
	"CVE-2026-147919;IV;"
	"CVE-2026-147892;INFOLEAK, ID;"
	"CVE-2026-147860;IAPC;"
	"CVE-2026-147959;;"
	"CVE-2026-148053;ICU;"
	"CVE-2026-147988;;"
	"CVE-2026-148003;IV;"
	"CVE-2026-148073;IAPC;"
	"CVE-2026-147943;;"
	"CVE-2026-147932;IAPC;"
	"CVE-2026-148057;INFOLEAK, ID;"
	"CVE-2026-147942;PE;"
	"CVE-2026-147950;UAF;"
	"CVE-2026-147891;UAF;"
	"CVE-2026-147951;IV;"
	"CVE-2026-148020;IAPC;"
	"CVE-2026-147875;UAF;"
	"CVE-2026-147853;IAPC;"
	"CVE-2026-148094;IAPC;"
	"CVE-2026-147953;IAPC;"
	"CVE-2026-148101;PE, CD;"
	"CVE-2026-148095;;"
	"CVE-2026-147906;IAPC;"
	"CVE-2026-148000;;"
	"CVE-2026-148004;IAPC;"
	"CVE-2026-147936;URES;"
	"CVE-2026-148008;INFOLEAK, ID;"
	"CVE-2026-148098;PE;"
	"CVE-2026-147964;UAF;"
	"CVE-2026-147986;INFOLEAK, ID;"
	"CVE-2026-147939;UAF;"
	"CVE-2026-148068;UAF;"
	"CVE-2026-147900;IAPC;"
	"CVE-2026-147992;URES;"
	"CVE-2026-147879;BO;"
	"CVE-2026-147918;WPP2BWBUI, UI;"
	"CVE-2026-148028;;"
	"CVE-2026-147904;INFOLEAK, ID;"
	"CVE-2026-148122;IAPC;"
	"CVE-2026-148084;IO;"
	"CVE-2026-148013;IAPC;"
	"CVE-2026-148099;INFOLEAK, ID;"
	"CVE-2026-148074;;"
	"CVE-2026-148029;UAF;"
	"CVE-2026-147999;URES;"
	"CVE-2026-148002;UAF;"
	"CVE-2026-148042;IAPC;"
	"CVE-2026-148035;WPP2BWBUI, UI;"
	"CVE-2026-147963;UAF;"
	"CVE-2026-147865;;"
	"CVE-2026-148069;IV;"
	"CVE-2026-148005;UAF;"
	"CVE-2026-147991;IV;"
	"CVE-2026-147971;URES;"
	"CVE-2026-147883;;"
	"CVE-2026-148059;TC;"
	"CVE-2026-147924;INFOLEAK, ID;"
	"CVE-2026-148050;IAPC;"
	"CVE-2026-147886;IAPC;"
	"CVE-2026-147995;UAF;"
	"CVE-2026-147983;INFOLEAK, ID;"
	"CVE-2026-148010;WPP2BWBUI, UI;"
	"CVE-2026-147899;IAPC;"
	"CVE-2026-147870;UAF;"
	"CVE-2026-147920;UAF;"
	"CVE-2026-147877;UAF;"
	"CVE-2026-148110;IV;"
	"CVE-2026-147921;UAF;"
	"CVE-2026-147979;IV;"
	"CVE-2026-148100;BO, CRSH, DoS;"
	"CVE-2026-147997;IV;"
	"CVE-2026-148049;UAF;"
	"CVE-2026-147909;UAF;"
	"CVE-2026-147929;;"
	"CVE-2026-148022;IV;"
	"CVE-2026-147944;IAPC;"
	"CVE-2026-147917;PE, CD;"
	"CVE-2026-148092;IAPC;"
	"CVE-2026-148072;IAPC;"
	"CVE-2026-147861;IAPC;"
	"CVE-2026-147935;RC;"
	"CVE-2026-148064;PE;"
	"CVE-2026-147934;INFOLEAK, ID;"
	"CVE-2026-148060;TC;"
	"CVE-2026-147977;IAPC;"
	"CVE-2026-147887;;"
	"CVE-2026-148006;OOBR;"
	"CVE-2026-147990;IAPC;"
	"CVE-2026-148025;PE, CD;"
	"CVE-2026-148123;IV;"
	"CVE-2026-147867;IAPC;"
	"CVE-2026-147901;PE;"
	"CVE-2026-147889;IAPC;"
	"CVE-2026-147968;IAPC;"
	"CVE-2026-148015;RC;"
	"CVE-2026-148119;IAPC;"
	"CVE-2026-147893;IAPC;"
	"CVE-2026-148046;PE, CD;"
	"CVE-2026-147946;WPP2BWBUI, UI;"
	"CVE-2026-147872;IAPC;"
	"CVE-2026-148043;II;"
	"CVE-2026-147948;;"
	"CVE-2026-148070;IAPC;"
	"CVE-2026-147978;RC;"
	"CVE-2026-147923;IAPC;"
	"CVE-2026-147958;IAPC;"
	"CVE-2026-148118;WPP2BWBUI, UI;"
	"CVE-2026-148034;UAF;"
	"CVE-2026-147957;IAPC;"
	"CVE-2026-147949;IAPC;"
	"CVE-2026-148001;IV;"
	"CVE-2026-147868;UAF;"
	"CVE-2026-148021;IAPC;"
	"CVE-2026-148054;UAF;"
	"CVE-2026-148087;IAPC;"
	"CVE-2026-148104;IAPC;"
	"CVE-2026-148063;;"
	"CVE-2026-147869;IAPC;"
	"CVE-2026-148014;IAPC;"
	"CVE-2026-147974;WPP2BWBUI, UI;"
	"CVE-2026-148047;UAF;"
	"CVE-2026-148067;OOBR;"
	"CVE-2026-147908;INFOLEAK, ID;"
	"CVE-2026-147902;RC;"
	"CVE-2026-147985;OOBR;"
	"CVE-2026-148079;UAF;"
	"CVE-2026-147888;RC;"
	"CVE-2026-148019;IAPC;"
	"CVE-2026-148090;IAPC;"
	"CVE-2026-147981;IAPC;"
	"CVE-2026-148111;WPP2BWBUI, UI;"
	"CVE-2026-148058;UAF;"
	"CVE-2026-148027;BO;"
	"CVE-2026-147859;IAPC;"
	"CVE-2026-148082;WPP2BWBUI, UI;"
	"CVE-2026-147925;RC;"
	"CVE-2026-148055;;"
	"CVE-2026-147914;PE;"
	"CVE-2026-147912;OOBR;"
	"CVE-2026-148018;PE;"
)

CHKL_TIMESTAMPS=(
	"app-accessibility/at-spi2-core-9999"
	"dev-libs/expat-9999"
	"dev-libs/glib-2.91.9999"
	"dev-qt/qtbase-6.9999"
	"gui-libs/gtk-4.25.9999"
	"media-libs/alsa-lib-9999"
	"media-libs/mesa-9999"
	"net-misc/curl-9999"
	"net-print/cups-9999"
	"sys-apps/dbus-9999"
	"sys-libs/libcap-9999"
	"sys-libs/libselinux-9999"
	"x11-libs/cairo-9999"
	"x11-libs/gtk+-3.24.9999"
	"x11-libs/libX11-9999"
	"x11-libs/libxcb-9999"
	"x11-libs/libxkbcommon-9999"
)

inherit chkl chromium-2 desktop pax-utils secure-version unpacker vf web-kernel-config xdg

DESCRIPTION="The web browser from Google"
HOMEPAGE="https://www.google.com/chrome/"

if [[ ${PN} == google-chrome ]]; then
	MY_PN=${PN}-stable
else
	MY_PN=${PN}
fi

MY_P="${MY_PN}_${PV}-1"
SRC_URI="https://dl.google.com/linux/chrome/deb/pool/main/g/${MY_PN}/${MY_P}_amd64.deb"
S=${WORKDIR}

LICENSE="google-chrome"
SLOT="0"
KEYWORDS="-* amd64"

IUSE="
gtk3 +gtk4 qt6 selinux
ebuild_revision_6
"
REQUIRED_USE="
	|| (
		gtk3
		gtk4
	)
"

RESTRICT="bindist mirror strip"

RDEPEND="
	>=app-accessibility/at-spi2-core-${AT_SPI2_CORE_PV}
	>=app-misc/ca-certificates-${CA_CERTIFICATES_PV}
	>=dev-libs/expat-${EXPAT_PV}
	>=dev-libs/glib-${GLIB_PV}
	>=dev-libs/nspr-${NSPR_PV}
	>=dev-libs/nss-${NSS_PV}
	>=media-libs/alsa-lib-${ALSA_LIB_PV}
	>=media-libs/mesa-${MESA_PV}[gbm(+)]
	>=net-misc/curl-${CURL_PV}
	>=net-print/cups-${CUPS_PV}
	>=sys-apps/dbus-${DBUS_PV}
	>=sys-libs/glibc-${GLIBC_PV}
	>=sys-libs/libcap-${LIBCAP_PV}
	>=x11-libs/cairo-${CAIRO_PV}
	>=x11-libs/gdk-pixbuf-${GDK_PIXBUF_PV}
	>=x11-libs/libdrm-${LIBDRM_PV}
	>=x11-libs/libX11-${LIBX11_PV}
	>=x11-libs/libXext-${LIBXEXT_PV}
	>=x11-libs/libXfixes-${LIBXFIXES_PV}
	>=x11-libs/libXrandr-${LIBXRANDR_PV}
	>=x11-libs/libxcb-${LIBXCB_PV}
	>=x11-libs/libxkbcommon-${LIBXKBCOMMON_PV}
	>=x11-libs/libxshmfence-${LIBXSHMFENCE_PV}
	>=x11-libs/pango-${PANGO_PV}
	>=x11-misc/xdg-utils-${XDG_UTILS_PV}
	media-fonts/liberation-fonts
	sys-kernel/secure-kernel:*[landlock,mseal]
	x11-libs/libXcomposite
	x11-libs/libXdamage
	gtk3? (
		>=x11-libs/gtk+-${GTK3_PV}:3[X]
	)
	gtk4? (
		>=gui-libs/gtk-${GTK4_PV}:4[X]
	)
	qt6? (
		>=dev-qt/qtbase-${QTBASE_6_PV}:6[gui,widgets]
	)
	selinux? (
		sec-policy/selinux-chromium:*
	)
"

QA_PREBUILT="*"
QA_DESKTOP_FILE="usr/share/applications/google-chrome.*\\.desktop"
CHROME_HOME="opt/google/chrome${PN#google-chrome}"

pkg_nofetch() {
	eerror "Please wait 24 hours and sync your tree before reporting a bug for google-chrome fetch failures."
}

pkg_pretend() {
	# Protect against people using autounmask overzealously
	use amd64 || die "google-chrome only works on amd64"
}

pkg_setup() {
	chromium_suid_sandbox_check_kernel_config
	web-kernel-config_setup

	if [[ -n "${MITIGATION_URI}" ]] ; then
einfo "Security announcement date:  ${MITIGATION_DATE}"
einfo "Security fixes applied:  ${MITIGATION_URI}"
	fi
	vf_show
}

src_unpack() {
	:
}

src_configure() {
	chkl_check_many_timestamps
}

src_install() {
	dodir /
	cd "${ED}" || die
	unpacker

	mv usr/share/doc/${MY_PN} usr/share/doc/${PF} || die

	# Since M141 Google Chrome comes with its own bundled cron
	# scripts which invoke `apt` directly. Useless on Gentoo!
	rm -r etc/cron.daily || die "Failed to remove cron scripts"
	rm -r "${CHROME_HOME}"/cron || die "Failed to remove cron scripts"

	gzip -d usr/share/doc/${PF}/changelog.gz || die
	gzip -d usr/share/man/man1/${MY_PN}.1.gz || die
	if [[ -L usr/share/man/man1/google-chrome.1.gz ]]; then
		rm usr/share/man/man1/google-chrome.1.gz || die
		dosym ${MY_PN}.1 usr/share/man/man1/google-chrome.1
	fi

	pushd "${CHROME_HOME}/locales" > /dev/null || die
	chromium_remove_language_paks
	popd > /dev/null || die

	rm "${CHROME_HOME}/libqt5_shim.so" || die
	if ! use qt6; then
		rm "${CHROME_HOME}/libqt6_shim.so" || die
	fi

	local suffix=
	[[ ${PN} == google-chrome-beta ]] && suffix=_beta
	[[ ${PN} == google-chrome-unstable ]] && suffix=_dev

	local size
	for size in 16 24 32 48 64 128 256 ; do
		newicon -s ${size} "${CHROME_HOME}/product_logo_${size}${suffix}.png" ${PN}.png
	done

	pax-mark m "${CHROME_HOME}/chrome"
}

pkg_postinst() {
	xdg_pkg_postinst
einfo "TIP:  If the interface is flickering, run google-chrome-stable in wayland or in x11 do \`google-chrome-stable --disable-gpu\`."
}

# OILEDMACHINE-OVERLAY-TEST:  PASSED 150.0.7871.124 (interactive testing, 20260714)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 151.0.7922.71 (interactive testing, 20260730)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 152.0.7977.64 (interactive testing, 20260826)
# OILEDMACHINE-OVERLAY-TEST:  PASSED 153.0.8010.36 (interactive testing, 20260909)
