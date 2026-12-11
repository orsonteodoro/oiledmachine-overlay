# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# U22, U24

# Requirements:
# https://github.com/AcademySoftwareFoundation/OpenImageIO/blob/dev-3.1/INSTALL.md
# For OpenEXR to imath correspondence, see https://github.com/AcademySoftwareFoundation/openexr/blob/v3.4.0/MODULE.bazel

CFLAGS_HARDENED_USE_CASES="ip-assets security-critical untrusted-data"
CFLAGS_HARDENED_VULNERABILITY_HISTORY="CE HO SO"
CXX_STANDARD="17"
FONT_PN="OpenImageIO"
LIBCXX_USEDEP_DEV="gcc_slot_skip(+)"
LIBSTDCXX_USEDEP_DEV="gcc_slot_skip(+)"
LLVM_MAX_SLOT="22"
ONETBB_SLOT="0"
OPENVDB_APIS=( {12..9} )
PYTHON_COMPAT=( "python3_"{7..14} )
TEST_OEXR_IMAGE_COMMIT="df16e765fee28a947244657cae3251959ae63c00" # committer-date:<=2024-05-01
TEST_OIIO_IMAGE_COMMIT="aae37a54e31c0e719edcec852994d052ecf6541e" # committer-date:<=2024-05-01

inherit libstdcxx-compat
GCC_COMPAT=(
	"${LIBSTDCXX_COMPAT_STDCXX17[@]}"
)

inherit libcxx-compat
LLVM_COMPAT=(
	"${LIBCXX_COMPAT_STDCXX17[@]/llvm_slot_}" # 18, 19, 21, 22
)

inherit ffmpeg
FFMPEG_COMPAT_SLOTS=(
	"${FFMPEG_COMPAT_SLOTS_8[@]}"
	"${FFMPEG_COMPAT_SLOTS_7[@]}"
	"${FFMPEG_COMPAT_SLOTS_6[@]}"
	"${FFMPEG_COMPAT_SLOTS_5[@]}"
	"${FFMPEG_COMPAT_SLOTS_4[@]}"
)

X86_CPU_FEATURES=(
	"aes:aes"
	"avx:avx"
	"avx2:avx2"
	"avx512f:avx512f"
	"f16c:f16c"
	"sse2:sse2"
	"sse3:sse3"
	"sse4_1:sse4.1"
	"sse4_2:sse4.2"
	"ssse3:ssse3"
)
CPU_FEATURES=( "${X86_CPU_FEATURES[@]/#/cpu_flags_x86_}" ) # Place after X86_CPU_FEATURES

CHKL_TIMESTAMPS=(
	"dev-cpp/tbb-9999"
	"dev-libs/libfmt-9999"
	"media-libs/giflib-9999"
	"media-libs/libjpeg-turbo-9999"
	"media-libs/libjxl-9999"
	"media-libs/libpng-9999"
	"media-libs/opencolorio-9999"
	"media-libs/opencv-4.9999"
	"media-libs/tiff-9999"
	"media-video/ffmpeg-9999"
	"media-video/ffmpeg-9999m"
)

inherit cflags-hardened check-compiler-switch chkl cmake flag-o-matic font
inherit libcxx-slot libstdcxx-slot llvm secure-version virtualx python-single-r1

if [[ "${PV}" =~ "9999" ]] ; then
	INTERNAL_VERSION="3.1.19.0"
	SOVER=$(ver_cut "1-3" "${INTERNAL_VERSION}")
	FALLBACK_COMMIT="0225b1d4129c77ff8c7d32187c585cb60ca77436"
	EGIT_BRANCH="dev-3.1"
	EGIT_CHECKOUT_DIR="${WORKDIR}/OpenImageIO-${PV}"
	EGIT_REPO_URI="https://github.com/AcademySoftwareFoundation/OpenImageIO.git"
	if [[ -n "${FALLBACK-COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	inherit git-r3
else
	SOVER=$(ver_cut "1-2" "${PV}")
	KEYWORDS="~amd64 ~arm64"
	SRC_URI="
https://github.com/OpenImageIO/oiio/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
	test? (
https://github.com/AcademySoftwareFoundation/openexr-images/archive/${TEST_OEXR_IMAGE_COMMIT}.tar.gz
	-> ${PN}-oexr-test-image-${TEST_OEXR_IMAGE_COMMIT:0:7}.tar.gz
https://github.com/AcademySoftwareFoundation/OpenImageIO-images/archive/${TEST_OIIO_IMAGE_COMMIT}.tar.gz
	-> ${PN}-oiio-test-image-${TEST_OIIO_IMAGE_COMMIT:0:7}.tar.gz
		fits? (
https://www.cv.nrao.edu/fits/data/tests/ftt4b/file001.fits
https://www.cv.nrao.edu/fits/data/tests/ftt4b/file002.fits
https://www.cv.nrao.edu/fits/data/tests/ftt4b/file003.fits
https://www.cv.nrao.edu/fits/data/tests/ftt4b/file009.fits
https://www.cv.nrao.edu/fits/data/tests/ftt4b/file012.fits
https://www.cv.nrao.edu/fits/data/tests/pg93/tst0001.fits
https://www.cv.nrao.edu/fits/data/tests/pg93/tst0003.fits
https://www.cv.nrao.edu/fits/data/tests/pg93/tst0005.fits
https://www.cv.nrao.edu/fits/data/tests/pg93/tst0006.fits
https://www.cv.nrao.edu/fits/data/tests/pg93/tst0007.fits
https://www.cv.nrao.edu/fits/data/tests/pg93/tst0008.fits
https://www.cv.nrao.edu/fits/data/tests/pg93/tst0013.fits
		)
		jpeg2k? (
https://www.itu.int/wftp3/Public/t/testsignal/SpeImage/T803/v2002_11/J2KP4files.zip
		)
	)
	"
fi
S="${WORKDIR}/OpenImageIO-${PV}"

DESCRIPTION="A library for reading and writing images"
HOMEPAGE="
https://sites.google.com/site/openimageio/
https://github.com/OpenImageIO
"
LICENSE="BSD"

# test is not quite working yet
RESTRICT="
	test
"

RESTRICT+=" mirror"
SLOT="0/${SOVER}"
# font install is enabled upstream
# building test enabled upstream
IUSE+="
${CPU_FEATURES[@]%:*}
${LLVM_COMPAT[@]/#/llvm_slot_}
aom avif clang color-management cuda dds dicom +doc ffmpeg field3d fits
gcc gif gui heif icc j2c jpeg2k jxl opencv opengl openvdb png ptex +python +qt6 raw
rav1e tbb tools +truetype wayland webp X
ebuild_revision_48
"
gen_llvm_required_use() {
	local s
	for s in "${LLVM_COMPAT[@]}" ; do
		echo "
			llvm_slot_${s}? (
				clang
			)
		"
	done
}
REQUIRED_USE="
	$(gen_llvm_required_use)
	^^ (
		clang
		gcc
		icc
	)
	aom? (
		avif
	)
	avif? (
		|| (
			aom
			rav1e
		)
	)
	clang? (
		^^ (
			${LLVM_COMPAT[@]/#/llvm_slot_}
		)
	)
	cpu_flags_x86_sse3? (
		cpu_flags_x86_sse2
	)
	cpu_flags_x86_ssse3? (
		cpu_flags_x86_sse3
	)
	cpu_flags_x86_sse4_1? (
		cpu_flags_x86_ssse3
		cpu_flags_x86_sse4_2
	)
	cpu_flags_x86_sse4_2? (
		cpu_flags_x86_sse4_1
	)
	cpu_flags_x86_avx? (
		cpu_flags_x86_sse4_2
	)
	cpu_flags_x86_f16c? (
		cpu_flags_x86_avx
	)
	cpu_flags_x86_avx2? (
		cpu_flags_x86_avx
		cpu_flags_x86_f16c
	)
	cpu_flags_x86_avx512f? (
		cpu_flags_x86_avx2
	)
	opengl? (
		|| (
			qt6
		)
	)
	openvdb? (
		tbb
	)
	python? (
		${PYTHON_REQUIRED_USE}
	)
	qt6? (
		opengl
	)
	rav1e? (
		avif
	)
	tbb? (
		openvdb
	)
"

# Depends Mar 16, 2024
RDEPEND+="
	>=dev-libs/boost-1.53:=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
	>=dev-libs/libfmt-${LIBFMT_PV}:=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
	>=dev-libs/pugixml-${PUGIXML_PV}:=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
	>=media-libs/openexr-${OPENEXR_PV}:=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
	>=media-libs/tiff-${TIFF_PV}:=
	>=virtual/zlib-${ZLIB_PV}:=
	>=dev-cpp/robin-map-0.6.2:=
	>=media-libs/libjpeg-turbo-${LIBJPEG_TURBO_PV}:=
	virtual/jpeg:*
	color-management? (
		>=media-libs/opencolorio-${OPENCOLORIO_PV}:=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
	)
	dds? (
		>=media-libs/libsquish-1.13:=
	)
	dicom? (
		>=sci-libs/dcmtk-3.6.1:=
	)
	ffmpeg? (
		$(secure-version_gen_ffmpeg_depends '4.4-8.1')
	)
	field3d? (
		>=media-libs/Field3D-1.7.3:=
	)
	fits? (
		sci-libs/cfitsio:=
	)
	gif? (
		>=media-libs/giflib-${GIFLIB_PV}:=
	)
	heif? (
		>=media-libs/libheif-1.11:=[${LIBCXX_USEDEP_DEV},${LIBSTDCXX_USEDEP_DEV}]
		avif? (
			>=media-libs/libheif-1.11:=[${LIBCXX_USEDEP_DEV},${LIBSTDCXX_USEDEP_DEV},aom?,rav1e?]
		)
	)
	j2c? (
		>=media-libs/jph-0.21.2:=
	)
	jpeg2k? (
		>=media-libs/openjpeg-${OPENJPEG_PV}:=
	)
	jxl? (
		>=media-libs/libjxl-${LIBJXL_PV}:=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
	)
	opencv? (
		>=media-libs/opencv-${OPENCV4_PV}:=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
		|| (
			=media-libs/opencv-${OPENCV4_PV}[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
		)
	)
	opengl? (
		media-libs/glew:=
		virtual/glu:*
		virtual/opengl:*
	)
	openvdb? (
		=media-gfx/openvdb-13*:=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
		tbb? (
			>=dev-cpp/tbb-${TBB_PV}:${ONETBB_SLOT}=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
		)
	)
	png? (
		>=media-libs/libpng-${LIBPNG_PV}:=
	)
	ptex? (
		>=media-libs/ptex-2.3.1:=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
	)
	python? (
		${PYTHON_DEPS}
		$(python_gen_cond_dep '
			>=dev-python/pybind11-2.7[${PYTHON_USEDEP}]
			dev-libs/boost:=[${PYTHON_USEDEP},python]
			virtual/numpy:=[${PYTHON_USEDEP}]
		')
	)
	qt6? (
		>=dev-qt/qtbase-${QTBASE_6_PV}:6=[gui,opengl?,wayland?,widgets,X?]
		wayland? (
			>=dev-qt/qtdeclarative-${QTDECLARATIVE_6_PV}:6=[opengl]
			>=dev-qt/qtwayland-${QTWAYLAND_6_PV}:6=
		)
	)
	raw? (
		>=media-libs/libraw-0.20:=[${LIBCXX_USEDEP},${LIBSTDCXX_USEDEP}]
	)
	truetype? (
		>=media-libs/freetype-${FREETYPE_PV}:=
	)
	webp? (
		>=media-libs/libwebp-${LIBWEBP_PV}:=
	)
"
DEPEND+="
	${RDEPEND}
"
gen_bdepend_clang() {
	local s
	for s in "${LLVM_COMPAT[@]}" ; do
		echo "
			llvm_slot_${s}? (
				=llvm-core/clang-${s}*:=
				=llvm-core/lld-${s}*:=
				=llvm-core/llvm-${s}*:=
			)
		"
	done
}
BDEPEND+="
	>=dev-build/cmake-3.18.2
	clang? (
		$(gen_bdepend_clang)
	)
	doc? (
		app-text/doxygen
		dev-texlive/texlive-bibtexextra
		dev-texlive/texlive-fontsextra
		dev-texlive/texlive-fontutils
		dev-texlive/texlive-latex
		dev-texlive/texlive-latexextra
	)
	icc? (
		>=sys-devel/icc-13:=
	)
	gcc? (
		>=sys-devel/gcc-8.5:=
	)
	jpeg2k? (
		app-arch/unzip
	)
"
DOCS=( "CHANGES.md" "CREDITS.md" "README.md" )
PATCHES=(
	"${FILESDIR}/${PN}-2.5.8.0-fits.patch"
	"${FILESDIR}/${PN}-3.1.14.1-fix-tests.patch"
)

_oiio_use() {
	local value=$(usex "${1}")
	local prod_name="${2}"
	local test_name="${3}"
	if use test ; then
		echo -DENABLE_${test_name}="${value}"
	fi
	echo -DUSE_${prod_name}="${value}"
}

pkg_setup() {
	check-compiler-switch_start
	if use clang && [[ -z "${CC}" || -z "${CXX}" ]] ; then
		local llvm_slot=
		local x
		for x in "${LLVM_COMPAT[@]}" ; do
			if use "llvm_slot_${x}" ; then
				llvm_slot="${x}"
				break
			fi
		done
		export CC="${CHOST}-clang-${llvm_slot}"
		export CXX="${CHOST}-clang++-${llvm_slot}"
		export CPP="${CC} -E"
		strip-unsupported-flags
	fi
	python-single-r1_pkg_setup

	if use icc ; then
		which icc >/dev/null 2>&1 || die "You must set the PATH to icc as a per-package environment variable."
	fi

	if use clang ; then
		llvm_pkg_setup
	fi
	export CC CXX
	libcxx-slot_verify
	libstdcxx-slot_verify
}

src_unpack() {
	local actual_sover
	local expected_sover="${SOVER}"
	if [[ "${PV}" =~ "9999" ]] ; then
		if in_iuse fallback-commit && use fallback-commit ; then
			EGIT_COMMIT="${FALLBACK_COMMIT}"
		fi
		git-r3_fetch
		git-r3_checkout
		actual_sover=$(grep -E -e "OpenImageIO_VERSION" "${S}/CMakeLists.txt" \
			| head -n 1 \
			| grep -o -E -e "[.0-9]+" \
			| cut -f "1-3" -d ".")
	else
		unpack ${A}
		actual_sover=$(grep -E -e "OpenImageIO_VERSION" "${S}/CMakeLists.txt" \
			| head -n 1 \
			| grep -o -E -e "[.0-9]+" \
			| cut -f "1-2" -d ".")
	fi
	if ver_test "${actual_sover}" "-ne" "${expected_sover}" ; then
eerror "QA:  Update SOVER, INTERNAL_VERSION, or PV"
eerror "Actual SOVER:  ${actual_sover}"
eerror "Expected SOVER:  ${expected_sover}"
		die
	fi
}

src_prepare() {
	if ! use dicom; then
		rm -r \
			"${S}/src/dicom.imageio/" \
			|| die
	fi
	cmake_src_prepare
	cmake_comment_add_subdirectory src/fonts
	if use test ; then
		mv -v \
			"${WORKDIR}/OpenImageIO-images-${TEST_OIIO_IMAGE_COMMIT}" \
			"${WORKDIR}/oiio-images" \
			|| die
		mv -v \
			"${WORKDIR}/openexr-images-${TEST_OEXR_IMAGE_COMMIT}" \
			"${WORKDIR}/openexr-images" \
			|| die
		if use jpeg2k; then
			mv -v \
				"${WORKDIR}/J2KP4files" \
				"${WORKDIR}/j2kp4files_v1_5" \
				|| die
		fi
	fi
}

src_configure() {
	chkl_check_many_timestamps

	# Avoid missing symbol in oidn
	if use cuda ; then
		export CC="${CHOST}-gcc"
		export CXX="${CHOST}-g++"
		export CPP="${CC} -E"
	fi
	strip-unsupported-flags

	local cpufeature
	local mysimd=()
	for cpufeature in "${CPU_FEATURES[@]}"; do
		use "${cpufeature%:*}" && mysimd+=("${cpufeature#*:}")
	done

	# If no CPU SIMDs were used, completely disable them
	[[ -z "${mysimd}" ]] && mysimd=("0")

	#
	# This is currently needed on arm64 to get the NEON SIMD wrapper to
	# compile the code successfully.
	#
	# Even if there are no SIMD features selected, it seems like the code
	# will turn on NEON support if it is available.
	#
	use arm64 && append-flags -flax-vector-conversions

	check-compiler-switch_end
	if check-compiler-switch_is_flavor_slot_changed ; then
einfo "Detected compiler switch.  Disabling LTO."
		filter-lto
	fi

	cflags-hardened_append

	use ffmpeg && ffmpeg_src_configure

	local has_qt="OFF"
	if use qt6 ; then
		has_qt="ON"
	fi

	local mycmakeargs=(
		-DBUILD_DOCS=$(usex doc)
		-DCMAKE_UNITY_BUILD_MODE="BATCH"
		-DINSTALL_DOCS=$(usex doc)
		-DINSTALL_FONTS="OFF"
		-DOIIO_BUILD_TESTS="OFF" # as they are RESTRICTed
		-DOIIO_BUILD_TOOLS=$(usex tools)
		-DOIIO_DOWNLOAD_MISSING_TESTDATA="OFF"
		-DUNITY_SMALL_BATCH_SIZE="$(nproc)"
		-DUSE_CCACHE="OFF"
		-DUSE_EXTERNAL_PUGIXML="ON"
		-DUSE_PYTHON=$(usex python)
		-DUSE_SIMD=$(local IFS=','; echo "${mysimd[*]}")
		-DUSE_QT=${has_qt}

	# Config update Mar 16, 2024
	# See https://github.com/AcademySoftwareFoundation/OpenImageIO/blob/v2.5.10.1/src/cmake/externalpackages.cmake

	# You must use ENABLE_ for oiio_add_tests in testing.cmake.

		$(_oiio_use gif GIF GIF)
		$(_oiio_use heif LIBHEIF Libheif)
		$(_oiio_use raw LIBRAW LIBRAW)
		$(_oiio_use openvdb OPENVDB OpenVDB)
		$(_oiio_use png PNG PNG)
		$(_oiio_use ptex PTEX PTEX)
		$(_oiio_use webp WEBP WEBP)

		-DUSE_DCMTK=$(usex dicom)
		-DUSE_FIELD3D=$(usex field3d)
		-DUSE_FFMPEG=$(usex ffmpeg)
		-DUSE_FREETYPE=$(usex truetype)
		-DUSE_JPEGTURBO="ON"
		-DUSE_LIBSQUISH=$(usex dds)
		-DUSE_NUKE="OFF" # Ebuild not in distro ebuild ecosystem
		-DUSE_OCIO=$(usex color-management)
		-DUSE_OPENCOLORIO=$(usex color-management)
		-DUSE_OPENCV=$(usex opencv)
		-DUSE_OPENGL=$(usex opengl)
		-DUSE_OPENJPEG=$(usex jpeg2k)
		-DUSE_PYTHON=$(usex python)
		-DUSE_TBB=$(usex tbb)

		-DSTOP_ON_WARNING="OFF"
		-DVERBOSE="ON"
	)

	if is-flagq '-Ofast' || is-flagq '-ffast-math' ; then
		mycmakeargs+=(
			-DUSE_FAST_MATH="ON"
		)
	else
		mycmakeargs+=(
			-DUSE_FAST_MATH="OFF"
		)
	fi

	if use gui ; then
		mycmakeargs+=(
			-DUSE_IV="ON"
			-DUSE_OPENGL="ON"
			-DUSE_QT="ON"
		)
		if ! use qt6 ; then
			mycmakeargs+=(
				-DCMAKE_DISABLE_FIND_PACKAGE_Qt6="ON"
			)
		fi
	else
		mycmakeargs+=(
			-DUSE_QT="OFF"
		)
	fi

	if use python ; then
		mycmakeargs+=(
			-DPYTHON_VERSION="${EPYTHON#python}"
			-DPYTHON_SITE_DIR="$(python_get_sitedir)"
		)
	fi

	cmake_src_configure
}

src_test() {
	# A lot of tests needs to have access to the installed data files.
	# So install them into the image directory now.
	DESTDIR="${T}" cmake_build install

	CMAKE_SKIP_TESTS=(
		"-broken$"
	)

	sed \
		-i \
		-e "s#../../../testsuite#../../../OpenImageIO-${PV}/testsuite#g" \
		"${CMAKE_USE_DIR}/testsuite/python-imagebufalgo/ref/out.txt" \
		|| die

	local -x CI CMAKE_PREFIX_PATH LD_LIBRARY_PATH OPENIMAGEIO_FONTS PYTHONPATH
	CI=true
	CMAKE_PREFIX_PATH="${T}/usr"
	LD_LIBRARY_PATH="${T}/usr/$(get_libdir)"
	OPENIMAGEIO_FONTS="${CMAKE_USE_DIR}/src/fonts"

	if use python; then
		PYTHONPATH="${T}$(python_get_sitedir)"
	fi

	virtx cmake_src_test

	# Clean up the image directory for src_install
	rm -fr "${T:?}/usr" || die
}

src_install() {
	font_src_install
	cmake_src_install
}

# OILEDMACHINE-OVERLAY-META-EBUILD-CHANGES:  link-to-multislot-tbb
