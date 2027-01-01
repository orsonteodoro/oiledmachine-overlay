# Copyright 2025-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# U24

CHKL_TIMESTAMPS=(
	"dev-libs/openssl-4.1.9999"
	"dev-libs/openssl-4.0.9999"
	"dev-libs/openssl-3.5.9999"
)

inherit chkl cmake secure-version

S="${WORKDIR}/glaze-${PV}"
SRC_URI="
https://github.com/stephenberry/glaze/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
"

DESCRIPTION="Extremely fast, in memory, JSON and interface library for modern C++"
HOMEPAGE="https://github.com/stephenberry/glaze"
LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64"
IUSE+="
eetf examples fuzzing ssl test
ebuild_revision_2
"
RESTRICT="
	!test? (
		test
	)
"
RDEPEND="
	eetf? (
		>=dev-lang/erlang-25.3.2
	)
	ssl? (
		$(secure-version_gen_openssl_depends '' '')
	)
"
DEPEND="
	${RDEPEND}
	test? (
		>=dev-cpp/eigen-3.4.0
		>=dev-cpp/asio-1.36.0
	)
"
BDEPEND="
	>=dev-build/cmake-3.31
"
PATCHES=(
# Unbundle test dependencies otherwise they are fetched from github at build time
#	"${FILESDIR}/${PN}-5.5.5-unbundle-test-deps.patch"
)

src_configure() {
	chkl_check_many_timestamps
	local mycmakeargs=(
		-DCMAKE_SKIP_INSTALL_RULES=OFF
		-Dglaze_DEVELOPER_MODE=ON
		-Dglaze_EETF_FORMAT=$(usex eetf)
		-Dglaze_ENABLE_FUZZING=$(usex fuzzing)
		-Dglaze_BUILD_EXAMPLES=$(usex examples)
		-Dglaze_ENABLE_SSL=$(usex ssl)
		-DBUILD_TESTING=$(usex test)
	)
	cmake_src_configure
}
