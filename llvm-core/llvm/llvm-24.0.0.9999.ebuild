# Copyright 2022-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"
CXX_STANDARD=17
PYTHON_COMPAT=( "python3_"{13..14} )

if [[ "${PV}" =~ "9999" ]] ; then
	IUSE+="
		fallback-commit
	"
fi

inherit llvm-ebuilds

_llvm_set_globals() {
	if [[ "${USE}" =~ "fallback-commit" && "${PV}" =~ "9999" ]] ; then
		EGIT_OVERRIDE_COMMIT_LLVM_LLVM_PROJECT="${LLVM_EBUILDS_LLVM24_FALLBACK_COMMIT}"
		EGIT_BRANCH="${LLVM_EBUILDS_LLVM24_BRANCH}"
	fi
}
_llvm_set_globals
unset -f _llvm_set_globals

inherit libstdcxx-compat
GCC_COMPAT=(
	"${LIBSTDCXX_COMPAT_STDCXX17[@]}"
)

CHKL_TIMESTAMPS=(
	"app-arch/zstd-9999"
	"dev-cpp/cpp-httplib-9999"
	"dev-libs/jemalloc-9999"
	"dev-libs/libffi-9999"
	"dev-libs/libxml2-9999"
	"net-misc/curl-9999"
	"sys-devel/binutils-9999"
	"sys-libs/binutils-libs-9999"
)

inherit cflags-hardened check-compiler-switch chkl cmake dhms libstdcxx-slot llvm.org multilib-minimal pax-utils python-r1 secure-version toolchain-funcs
inherit flag-o-matic git-r3 ninja-utils

DESCRIPTION="Low Level Virtual Machine"
HOMEPAGE="https://llvm.org/"
LICENSE="
	Apache-2.0-with-LLVM-exceptions
	BSD
	public-domain
	rc
	UoI-NCSA
"
# Additional licenses:
# 1. OpenBSD regex: Henry Spencer's license ('rc' in Gentoo) + BSD.
# 2. xxhash: BSD.
# 3. MD5 code: public-domain.
# 4. ConvertUTF.h: TODO.
SLOT="${LLVM_MAJOR}/${LLVM_SOABI}"
IUSE+="
${LLVM_EBUILDS_LLVM24_REVISION}
+binutils-plugin bolt bolt-heatmap +debug debuginfod doc -dump exegesis jemalloc
libedit +libffi tcmalloc test xml z3 zstd
ebuild_revision_6
"
REQUIRED_USE+="
	${PYTHON_REQUIRED_USE}
	!amd64? (
		!arm64? (
			!bolt
		)
	)
	amd64? (
		llvm_targets_X86
	)
	arm? (
		llvm_targets_ARM
	)
	arm64? (
		llvm_targets_AArch64
	)
	bolt-heatmap? (
		bolt
	)
	jemalloc? (
		bolt
	)
	loong? (
		llvm_targets_LoongArch
	)
	m68k? (
		llvm_targets_M68k
	)
	mips? (
		llvm_targets_Mips
	)
	ppc? (
		llvm_targets_PowerPC
	)
	ppc64? (
		llvm_targets_PowerPC
	)
	riscv? (
		llvm_targets_RISCV
	)
	sparc? (
		llvm_targets_Sparc
	)
	tcmalloc? (
		bolt
	)
	x86? (
		llvm_targets_X86
	)
"
RDEPEND="
	>=virtual/zlib-${ZLIB_PV}:=[${MULTILIB_USEDEP}]
	binutils-plugin? (
		>=sys-devel/binutils-${BINUTILS_PV}:=[plugins]
	)
	debuginfod? (
		>=dev-cpp/cpp-httplib-${CPP_HTTPLIB_PV}:=
		>=net-misc/curl-${CURL_PV}:=
	)
	exegesis? (
		dev-libs/libpfm:=
	)
	jemalloc? (
		>=dev-libs/jemalloc-${JEMALLOC_PV}:=
	)
	libedit? (
		dev-libs/libedit:=[${MULTILIB_USEDEP}]
	)
	libffi? (
		>=dev-libs/libffi-${LIBFFI_PV}:=[${MULTILIB_USEDEP}]
	)
	tcmalloc? (
		>=dev-util/google-perftools-${GOOGLE_PERFTOOLS_PV}:=[${MULTILIB_USEDEP}]
	)
	xml? (
		>=dev-libs/libxml2-${LIBXML2_PV}:=[${MULTILIB_USEDEP}]
	)
	z3? (
		>=sci-mathematics/z3-4.7.1:=[${MULTILIB_USEDEP}]
	)
	zstd? (
		>=app-arch/zstd-${ZSTD_PV}:=[${MULTILIB_USEDEP}]
	)
"
DEPEND="
	${RDEPEND}
	binutils-plugin? (
		>=sys-libs/binutils-libs-${BINUTILS_PV}:=
	)
"
BDEPEND="
	${PYTHON_DEPS}
	$(secure-version_gen_perl_depends)
	>=dev-build/cmake-3.16
	sys-devel/gnuconfig
	kernel_Darwin? (
		<llvm-runtimes/libcxx-${LLVM_VERSION_CANONICAL}.9999
	)
	libffi? (
		virtual/pkgconfig:*[${MULTILIB_USEDEP}]
	)
"
# There are no file collisions between these versions but having :0
# installed means llvm-config there will take precedence.
RDEPEND="
	${RDEPEND}
	!llvm-core/llvm:0
"
PDEPEND="
	>=llvm-core/llvm-common-${LLVM_VERSION}
	llvm-core/llvm-toolchain-symlinks:${LLVM_MAJOR}
	binutils-plugin? (
		>=llvm-core/llvmgold-${LLVM_MAJOR}
	)
"
RESTRICT="
	!test? (
		test
	)
"
PATCHES=(
	"${FILESDIR}/llvm-14.0.0.9999-stop-triple-spam.patch"
	"${FILESDIR}/llvm-24.0.0.9999-9a0f815-disable-assert-for-fpic-with-fno-delete-null-pointer-checks-gcc-15_3.patch"
)
LLVM_COMPONENTS=(
	"llvm"
	"bolt"
	"cmake"
	"libc"
	"mlir/utils/pygments"
	"third-party"
	"utils/docs"
)
LLVM_MANPAGES=1
LLVM_USE_TARGETS="provide"
llvm.org_set_globals

[[ -n ${LLVM_MANPAGE_DIST} ]] && BDEPEND+=" doc? ( "
BDEPEND+="
	dev-python/myst-parser[python_targets_python3_12(+),python_targets_python3_13(+)?,python_targets_python3_14(+)?]
	dev-python/sphinx[python_targets_python3_12(+),python_targets_python3_13(+)?,python_targets_python3_14(+)?]
"
[[ -n ${LLVM_MANPAGE_DIST} ]] && BDEPEND+=" ) "

pkg_setup() {
	llvm-ebuilds_message
einfo "Called pkg_setup()"
	dhms_start
	check-compiler-switch_start
	python-single-r1_pkg_setup
ewarn
ewarn "To avoid long linking delays, close programs that produce unexpectedly"
ewarn "high disk activity (web browsers) and possibly switch to -j1."
ewarn

# See https://bugs.gentoo.org/767700
einfo
einfo "To remove the hard USE mask for llvm_targets_*, do:"
einfo
	local t
	for t in "${ALL_LLVM_TARGET_FLAGS[@]}" ; do
echo "echo \"${CATEGORY}/${PN} -${t}\" >> ${EROOT}/etc/portage/profile/package.use.force"
	done
	for t in "${ALL_LLVM_EXPERIMENTAL_TARGETS[@]/#/llvm_targets_}" ; do
echo "echo \"${CATEGORY}/${PN} -${t}\" >> ${EROOT}/etc/portage/profile/package.use.mask"
	done
einfo
einfo "However, some packages still need some or all of these.  Some are"
einfo "mentioned in bug #767700."
einfo

	if ! use llvm_targets_AMDGPU ; then
ewarn
ewarn "There is a high rebuild cost if llvm_targets_AMDGPU is not enabled now"
ewarn "before building llvm-runtimes/openmp[offload,llvm_targets_AMDGPU]."
ewarn "Plus, the libomp does not do proper USE flag checks for this flag."
ewarn
	fi
	if ! use llvm_targets_NVPTX ; then
ewarn
ewarn "There is a high rebuild cost if llvm_targets_NVPTX is not enabled now"
ewarn "before building llvm-runtimes/openmp[cuda,offload,llvm_targets_NVPTX]."
ewarn "Plus, the libomp ebuild does not do proper USE flag checks for this"
ewarn "flag."
ewarn
	fi
	if ! use llvm_targets_WebAssembly ; then
ewarn
ewarn "There is a high rebuild cost if llvm_targets_WebAssembly is not enabled"
ewarn "now before building dev-util/emscripten."
ewarn
	fi

einfo
einfo "See llvm-core/clang/metadata.xml for details on PGO/BOLT optimization."
einfo
	libstdcxx-slot_verify
}

python_check_deps() {
	llvm_are_manpages_built || return 0

	python_has_version -b "dev-python/myst-parser[python_targets_python3_12(+),python_targets_python3_13(+)?,python_targets_python3_14(+)?]" &&
	python_has_version -b "dev-python/sphinx[python_targets_python3_12(+),python_targets_python3_13(+)?,python_targets_python3_14(+)?]"
}

check_uptodate() {
	local prod_targets=(
		$(sed -n -e '/set(LLVM_ALL_TARGETS/,/)/p' CMakeLists.txt \
			| tail -n +2 | head -n -1)
	)
	local all_targets=(
		lib/Target/*/
	)
	all_targets=( "${all_targets[@]#lib/Target/}" )
	all_targets=( "${all_targets[@]%/}" )

	local exp_targets=() i
	for i in "${all_targets[@]}"; do
		has "${i}" "${prod_targets[@]}" || exp_targets+=( "${i}" )
	done

	local outdated
	if [[ ${exp_targets[*]} != ${ALL_LLVM_EXPERIMENTAL_TARGETS[*]} ]]; then
eerror "ALL_LLVM_EXPERIMENTAL_TARGETS are outdated!"
eerror "    Have: ${ALL_LLVM_EXPERIMENTAL_TARGETS[*]}"
eerror "Expected: ${exp_targets[*]}"
eerror
		outdated=1
	fi

	if [[ ${prod_targets[*]} != ${ALL_LLVM_PRODUCTION_TARGETS[*]} ]]; then
eerror "ALL_LLVM_PRODUCTION_TARGETS are outdated!"
eerror "    Have: ${ALL_LLVM_PRODUCTION_TARGETS[*]}"
eerror "Expected: ${prod_targets[*]}"
		outdated=1
	fi
	[[ ${outdated} ]] && die "Update ALL_LLVM*_TARGETS"
}

check_distribution_components() {
	if [[ ${CMAKE_MAKEFILE_GENERATOR} == ninja ]]; then
		local all_targets=() my_targets=() l
		cd "${BUILD_DIR}" || die

		while read -r l; do
			if [[ ${l} == install-*-stripped:* ]]; then
				l=${l#install-}
				l=${l%%-stripped*}

				case ${l} in
					# shared libs
					LLVM|LLVMgold)
						;;
					# TableGen/mlir lib + deps
					LLVMDemangle|LLVMSupport|LLVMSupportLSP|LLVMTableGen)
						;;
					# for mlir-tblgen
					LLVMCodeGenTypes)
						;;
					# used by lldb
					LLVMDebuginfod|LLVMHTTP)
						;;
					# testing libraries
					LLVMTestingAnnotations|LLVMTestingSupport)
						;;
					# BOLT static libs
					LLVMBOLT*)
						( ( use amd64 || use arm64 ) && use bolt ) || continue
						;;
					# BOLT static libs
					bolt_rt)
						( use amd64 && use bolt ) || continue
						;;
					# static libs
					LLVM*)
						continue
						;;
					# meta-targets
					distribution|llvm-libraries)
						continue
						;;
					# used only w/ USE=doc
					docs-llvm-html)
						use doc || continue
						;;
					# used only w/ USE=debuginfd
					llvm-debuginfod)
						use debuginfod || continue
						;;
					# used only w/ USE=xml
					llvm-mt)
						use xml || continue
						;;
				esac

				all_targets+=( "${l}" )
			fi
		done < <(${NINJA} -t targets all)

		while read -r l; do
			my_targets+=( "${l}" )
		done < <(get_distribution_components $"\n")

		local add=() remove=()
		for l in "${all_targets[@]}"; do
			if ! has "${l}" "${my_targets[@]}"; then
				add+=( "${l}" )
			fi
		done
		for l in "${my_targets[@]}"; do
			if ! has "${l}" "${all_targets[@]}"; then
				remove+=( "${l}" )
			fi
		done

		if [[ ${#add[@]} -gt 0 || ${#remove[@]} -gt 0 ]]; then
eerror "get_distribution_components() is outdated!"
eerror "   Add: ${add[*]}"
eerror "Remove: ${remove[*]}"
eerror "Update get_distribution_components()!"
die
		fi
		cd - >/dev/null || die
	fi
}

src_unpack() {
	llvm.org_src_unpack
}

src_prepare() {
	# disable use of SDK on OSX, bug #568758
	sed -i -e 's/xcrun/false/' "utils/lit/lit/util.py" || die

	# Update config.guess to support more systems
	cp "${BROOT}/usr/share/gnuconfig/config.guess" "cmake/" || die

	# Disable lit tests (we run them in dev-python/lit).
	> "utils/lit/CMakeLists.txt" || die

	# Verify that the ebuild is up-to-date
	check_uptodate

	llvm.org_src_prepare

	if use bolt ; then
		pushd "${WORKDIR}" || die
			eapply "${FILESDIR}/llvm-16.0.5-bolt-set-cmake-libdir.patch"
			eapply "${FILESDIR}/llvm-21.1.5-bolt_rt-RuntimeLibrary.cpp-path.patch"
		popd
	fi
}

get_distribution_components() {
	local sep=${1-;}

	local out=(
		# shared libs
		LLVM
		LTO
		Remarks

		# tools
		llvm-config

		# common stuff
		cmake-exports
		llvm-headers

		# libraries needed for clang-tblgen/mlir
		LLVMCodeGenTypes
		LLVMDemangle
		LLVMSupport
		LLVMTableGen

		# mlir-tblgen
		LLVMCodeGenTypes
		LLVMSupportLSP

		# testing libraries
		llvm_gtest
		llvm_gtest_main
		LLVMTestingAnnotations
		LLVMTestingSupport
	)

	if multilib_is_native_abi; then
		out+=(
			# library used by lldb
			LLVMDebuginfod
			LLVMHTTP

			# utilities
			llvm-tblgen
			llvm-test-mustache-spec
			FileCheck
			llvm-PerfectShuffle
			count
			not
			yaml-bench
			UnicodeNameMappingGenerator

			# tools
			clang-offload-packager
			dsymutil
			llc
			lli
			lli-child-target
			llubi
			llvm-addr2line
			llvm-ar
			llvm-as
			llvm-bcanalyzer
			llvm-bitcode-strip
			llvm-c-test
			llvm-calc-occupancy
			llvm-cas
			llvm-cat
			llvm-cfi-verify
			llvm-cgdata
			llvm-config
			llvm-cov
			llvm-ctxprof-util
			llvm-cvtres
			llvm-cxxdump
			llvm-cxxfilt
			llvm-cxxmap
			llvm-debuginfo-analyzer
			llvm-debuginfod-find
			llvm-diff
			llvm-dis
			llvm-dlltool
			llvm-dwarfdump
			llvm-dwarfutil
			llvm-dwp
			llvm-exegesis
			llvm-extract
			llvm-extract-bundle-entry
			llvm-gpu-loader
			llvm-gsymutil
			llvm-ifs
			llvm-install-name-tool
			llvm-ir2vec
			llvm-jitlink
			llvm-jitlink-executor
			llvm-lib
			llvm-libtool-darwin
			llvm-link
			llvm-lipo
			llvm-lto
			llvm-lto2
			llvm-mc
			llvm-mca
			llvm-ml
			llvm-ml64
			llvm-modextract
			llvm-nm
			llvm-objcopy
			llvm-objdump
			llvm-offload-binary
			llvm-offload-wrapper
			llvm-opt-report
			llvm-otool
			llvm-pdbutil
			llvm-profdata
			llvm-profgen
			llvm-ranlib
			llvm-rc
			llvm-readelf
			llvm-readobj
			llvm-readtapi
			llvm-reduce
			llvm-remarkutil
			llvm-rtdyld
			llvm-size
			llvm-split
			llvm-stress
			llvm-strings
			llvm-strip
			llvm-symbolizer
			llvm-tli-checker
			llvm-undname
			llvm-windres
			llvm-xray
			obj2yaml
			opt
			reduce-chunk-list
			sancov
			sanstats
			split-file
			verify-uselistorder
			yaml2obj

			# python modules
			opt-viewer
		)

		if llvm_are_manpages_built; then
			out+=(
				# manpages
				docs-dsymutil-man
				docs-llvm-dwarfdump-man
				docs-llvm-man
			)
		fi
		use bolt && use amd64 && out+=(
			# static libs
			bolt_rt
		)
		( use amd64 || use arm64 ) \
		&& use bolt && out+=(
			bolt
			merge-fdata
		)
		use bolt-heatmap && out+=(
			llvm-bolt-heatmap
		)
		use doc && out+=(
			docs-llvm-html
		)

		use binutils-plugin && out+=(
			LLVMgold
		)

		use debuginfod && out+=(
			llvm-debuginfod
		)

		use xml && out+=(
			llvm-mt
		)
	fi

	printf "%s${sep}" "${out[@]}"
}

src_configure() {
	chkl_check_many_timestamps
}

_src_configure_compiler() {
	export CC=$(tc-getCC)
	export CXX=$(tc-getCXX)
	export CPP=$(tc-getCPP)
	llvm-ebuilds_fix_toolchain # Compiler switch

	check-compiler-switch_end
	if check-compiler-switch_is_flavor_slot_changed ; then
einfo "Detected compiler switch.  Disabling LTO."
		filter-lto
	fi
}

_src_configure() {
	mkdir -p "${BUILD_DIR}" || die # strange?
	cd "${BUILD_DIR}" || die

	cflags-hardened_append

	# ODR violations (bug #917536, bug #926529). Just do it for GCC for now
	# to avoid people grumbling. GCC is, anecdotally, more likely to miscompile
	# LLVM with LTO anyway (which is not necessarily its fault).
	tc-is-gcc && filter-lto

	# https://github.com/llvm/llvm-project/issues/219693
	append-flags -fno-strict-aliasing

	local ffi_cflags ffi_ldflags
	if use libffi; then
		ffi_cflags=$($(tc-getPKG_CONFIG) --cflags-only-I libffi)
		ffi_ldflags=$($(tc-getPKG_CONFIG) --libs-only-L libffi)
	fi

	# LLVM can have very high memory consumption while linking,
	# exhausting the limit on 32-bit linker executable
	use x86 && local -x LDFLAGS="${LDFLAGS} -Wl,--no-keep-memory"

	# LLVM_ENABLE_ASSERTIONS=NO does not guarantee this for us, #614844
	use debug || local -x CPPFLAGS="${CPPFLAGS} -DNDEBUG"

	# Fix longer than usual build times when building webkit-gtk.
	# Fix longer than usual build times when building rocm ebuilds in sci-libs.
	# -O3 may cause random segfaults/ICE.
	replace-flags '-O*' '-O2'

	# Remove unused flag.  Reduce systemwide vulnerability backlog with older hardware.
	filter-flags '-flto*'

	filter-flags -m32 -m64 -mx32 -m31 '-mabi=*'
	[[ ${CHOST} =~ "risc" ]] && filter-flags '-march=*'
	export CFLAGS="$(get_abi_CFLAGS ${ABI}) ${CFLAGS}"
	export CXXFLAGS="$(get_abi_CFLAGS ${ABI}) ${CXXFLAGS}"
einfo
einfo "CFLAGS=${CFLAGS}"
einfo "CXXFLAGS=${CXXFLAGS}"
einfo

	local libdir=$(get_libdir)
	local mycmakeargs=(
		# disable appending VCS revision to the version to improve
		# direct cache hit ratio
		-DLLVM_APPEND_VC_REV=OFF
		-DCMAKE_INSTALL_PREFIX="${EPREFIX}/usr/lib/llvm/${LLVM_MAJOR}"
		-DLLVM_LIBDIR_SUFFIX=${libdir#lib}

		-DBUILD_SHARED_LIBS=OFF
		-DLLVM_BUILD_LLVM_DYLIB=ON
		-DLLVM_LINK_LLVM_DYLIB=ON
		-DLLVM_DISTRIBUTION_COMPONENTS=$(get_distribution_components)

		# cheap hack: LLVM combines both anyway, and the only difference
		# is that the former list is explicitly verified at cmake time
		-DLLVM_TARGETS_TO_BUILD=""
		-DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD="${LLVM_TARGETS// /;}"
		-DLLVM_INCLUDE_BENCHMARKS=OFF
		-DLLVM_INCLUDE_TESTS=ON
		-DLLVM_BUILD_TESTS=$(usex test)
		-DLLVM_INSTALL_GTEST=ON

		-DLLVM_ENABLE_DUMP=$(usex dump)
		-DLLVM_ENABLE_FFI=$(usex libffi)
		-DLLVM_ENABLE_LIBEDIT=$(usex libedit)
		-DLLVM_ENABLE_LIBXML2=$(usex xml)
		-DLLVM_ENABLE_ASSERTIONS=$(usex debug)
		-DLLVM_ENABLE_LIBPFM=$(usex exegesis)
		-DLLVM_ENABLE_EH=ON
		-DLLVM_ENABLE_RTTI=ON
		-DLLVM_ENABLE_Z3_SOLVER=$(usex z3)
		-DLLVM_ENABLE_ZLIB=FORCE_ON
		-DLLVM_ENABLE_ZSTD=$(usex zstd FORCE_ON OFF)
		-DLLVM_ENABLE_CURL=$(usex debuginfod)
		-DLLVM_ENABLE_HTTPLIB=$(usex debuginfod)
		-DLLVM_UNREACHABLE_OPTIMIZE=OFF

		-DLLVM_HOST_TRIPLE="${CHOST}"

		-DPython3_EXECUTABLE="${PYTHON}"

		# disable OCaml bindings (now in dev-ml/llvm)
		-DOCAMLFIND=NO
	)

	use kernel_Darwin && mycmakeargs+=(
		# Use our libtool instead of looking it up with xcrun \
		-DCMAKE_LIBTOOL="${EPREFIX}/usr/bin/${CHOST}-libtool"
	)

	local suffix=
	if [[ -n ${EGIT_VERSION} && ${EGIT_BRANCH} != release/* ]]; then
		# the ABI of the main branch is not stable, so let's include
		# the commit id in the SOVERSION to contain the breakage
		suffix+="git${EGIT_VERSION::8}"
	fi
	if [[ $(tc-get-cxx-stdlib) == libc++ ]]; then
		# Smart hack: alter version suffix -> SOVERSION when linking
		# against libc++. This way we won't end up mixing LLVM libc++
		# libraries with libstdc++ clang, and the other way around.
		suffix+="+libcxx"
		mycmakeargs+=(
			-DLLVM_ENABLE_LIBCXX=ON
		)
	fi
	mycmakeargs+=(
		-DLLVM_VERSION_SUFFIX="${suffix}"
	)

	use bolt && mycmakeargs+=(
		-DLLVM_ENABLE_PROJECTS="bolt"
	)

	use test && mycmakeargs+=(
		-DLLVM_LIT_ARGS="$(get_lit_flags)"
	)

	if multilib_is_native_abi; then
		local build_docs=OFF
		if llvm_are_manpages_built; then
			build_docs=ON
			mycmakeargs+=(
				-DCMAKE_INSTALL_MANDIR="${EPREFIX}/usr/lib/llvm/${LLVM_MAJOR}/share/man"
				-DLLVM_INSTALL_SPHINX_HTML_DIR="${EPREFIX}/usr/share/doc/${PF}/html"
				-DSPHINX_WARNINGS_AS_ERRORS=OFF
			)
		fi

		mycmakeargs+=(
			-DLLVM_BUILD_DOCS=${build_docs}
			-DLLVM_ENABLE_OCAMLDOC=OFF
			-DLLVM_ENABLE_SPHINX=${build_docs}
			-DLLVM_ENABLE_DOXYGEN=OFF
			-DLLVM_INSTALL_UTILS=ON
		)
		use binutils-plugin && mycmakeargs+=(
			-DLLVM_BINUTILS_INCDIR="${EPREFIX}"/usr/include
		)
	fi

	mycmakeargs+=(
		-DCMAKE_C_COMPILER="${CC}"
		-DCMAKE_CXX_COMPILER="${CXX}"
		-DCMAKE_ASM_COMPILER="${CC}"
	)

	cmake_src_configure

	grep -q -E "^CMAKE_PROJECT_VERSION_MAJOR(:.*)?=${LLVM_MAJOR}$" \
			CMakeCache.txt ||
		die "Incorrect version, did you update _LLVM_MAIN_MAJOR?"
	multilib_is_native_abi && check_distribution_components
}

_src_compile() {
	cd "${BUILD_DIR}" || die
	cmake_build distribution
	use test && cmake_build test-depends

	pax-mark m "${BUILD_DIR}"/bin/llvm-rtdyld
	pax-mark m "${BUILD_DIR}"/bin/lli
	pax-mark m "${BUILD_DIR}"/bin/lli-child-target

	if use test; then
		pax-mark m "${BUILD_DIR}"/unittests/ExecutionEngine/Orc/OrcJITTests
		pax-mark m "${BUILD_DIR}"/unittests/ExecutionEngine/MCJIT/MCJITTests
		pax-mark m "${BUILD_DIR}"/unittests/Support/SupportTests
	fi
}

src_compile() {
	_compile_abi() {
		export BUILD_DIR="${WORKDIR}/${PN}_build-${MULTILIB_ABI_FLAG}.${ABI}"
		_src_configure_compiler
		_src_configure
		_src_compile
	}
	multilib_foreach_abi _compile_abi
}

src_test() {
	cd "${BUILD_DIR}" || die
	# respect TMPDIR!
	local -x LIT_PRESERVES_TMP=1
	cmake_build check
}

src_install() {
	local MULTILIB_CHOST_TOOLS=(
		/usr/lib/llvm/${LLVM_MAJOR}/bin/llvm-config
	)

	local MULTILIB_WRAPPED_HEADERS=(
		/usr/include/llvm/Config/llvm-config.h
	)

	local LLVM_LDPATHS=()
	multilib-minimal_src_install

	# move wrapped headers back
	mv "${ED}"/usr/include "${ED}"/usr/lib/llvm/${LLVM_MAJOR}/include || die
}

multilib_src_install() {
	cd "${BUILD_DIR}" || die
	DESTDIR=${D} cmake_build install-distribution

	# move headers to /usr/include for wrapping
	rm -rf "${ED}"/usr/include || die
	mv "${ED}"/usr/lib/llvm/${LLVM_MAJOR}/include "${ED}"/usr/include || die

	LLVM_LDPATHS+=( "${EPREFIX}/usr/lib/llvm/${LLVM_MAJOR}/$(get_libdir)" )
}

multilib_src_install_all() {
	local revord=$(( 9999 - ${LLVM_MAJOR} ))
	newenvd - "60llvm-${revord}" <<-_EOF_
		PATH="${EPREFIX}/usr/lib/llvm/${LLVM_MAJOR}/bin"
		# we need to duplicate it in ROOTPATH for Portage to respect...
		ROOTPATH="${EPREFIX}/usr/lib/llvm/${LLVM_MAJOR}/bin"
		MANPATH="${EPREFIX}/usr/lib/llvm/${LLVM_MAJOR}/share/man"
		LDPATH="$( IFS=:; echo "${LLVM_LDPATHS[*]}" )"
	_EOF_

	docompress "/usr/lib/llvm/${LLVM_MAJOR}/share/man"
	llvm_install_manpages
	if [[ -e "${ED}/var/tmp" ]] ; then
		rm -rf "${ED}/var/tmp" || die
	fi
}

pkg_postinst() {
	dhms_end
einfo
einfo "You can find additional opt-viewer utility scripts in:"
einfo
einfo "  ${EROOT}/usr/lib/llvm/${LLVM_MAJOR}/share/opt-viewer"
einfo
einfo "To use these scripts, you will need Python along with the following"
einfo "packages:"
einfo
einfo "  dev-python/pygments (for opt-viewer)"
einfo "  dev-python/pyyaml (for all of them)"
einfo
}

# OILEDMACHINE-OVERLAY-META:  LEGAL-PROTECTIONS
# OILEDMACHINE-OVERLAY-META-MOD-TYPE:  patch, stop-compile-spam
# OILEDMACHINE-OVERLAY-META-WIP:  bolt, pgo
