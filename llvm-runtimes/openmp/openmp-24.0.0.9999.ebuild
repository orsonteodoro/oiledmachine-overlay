# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

if [[ "${PV}" =~ "9999" ]] ; then
	IUSE+="
		fallback-commit
	"
fi

CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"
CXX_STANDARD=17
LLVM_SLOT="${PV%%.*}"
PYTHON_COMPAT=( "python3_"{13..14} )

# For NVPTX, see https://github.com/llvm/llvm-project/blob/main/openmp/libomptarget/DeviceRTL/CMakeLists.txt#L57C1-L64C1
# For CUDA sdk versions, see https://github.com/llvm/llvm-project/blob/main/clang/include/clang/Basic/Cuda.h#L22
# See also https://github.com/llvm/llvm-project/blob/main/clang/include/clang/Basic/OffloadArch.h#L21
# See also https://github.com/llvm/llvm-project/blob/main/clang/lib/CodeGen/CGOpenMPRuntimeGPU.cpp#L2269

inherit libstdcxx-compat
GCC_COMPAT=(
	#"${LIBSTDCXX_COMPAT_CUDA_12[@]}" # 14
	#"${LIBSTDCXX_COMPAT_CUDA_13[@]}" # 14, 15, 16
	"${LIBSTDCXX_COMPAT_STDCXX17[@]}" # 14, 15
)

inherit llvm-ebuilds
inherit abseil-cpp cflags-hardened cmake-multilib crossdev flag-o-matic grpc libstdcxx-slot llvm.org llvm-utils protobuf python-single-r1
inherit re2 secure-version toolchain-funcs

if [[ "${PV}" =~ "9999" ]] ; then
	EGIT_BRANCH="${LLVM_EBUILDS_LLVM24_BRANCH}"
	if [[ "${USE}" =~ "fallback-commit" ]] ; then
		EGIT_OVERRIDE_COMMIT_LLVM_LLVM_PROJECT="${LLVM_EBUILDS_LLVM24_FALLBACK_COMMIT}"
	fi
else
	:
#	KEYWORDS="
#~amd64 ~arm ~arm64 ~loong ~mips ~ppc64 ~riscv ~x86 ~x64-macos
#	"
fi

DESCRIPTION="OpenMP runtime libraries for LLVM/clang compiler"
HOMEPAGE="https://openmp.llvm.org"
LICENSE="
	Apache-2.0-with-LLVM-exceptions
	|| (
		MIT
		UoI-NCSA
	)
"
RESTRICT="
	!test? (
		test
	)
"
SLOT="0/${LLVM_SOABI}"
IUSE+="
${LLVM_EBUILDS_LLVM24_REVISION}
+clang cuda +debug fortran gdb-plugin hwloc level-zero offload ompt remote-offloading rocm test llvm_targets_NVPTX
ebuild_revision_13
"
REQUIRED_USE="
	cuda? (
		llvm_targets_NVPTX
		^^ (
			${LIBSTDCXX_COMPAT_STDCXX17[@]}
		)
	)
	gdb-plugin? (
		${PYTHON_REQUIRED_USE}
	)
	llvm_targets_NVPTX? (
		cuda
	)
	remote-offloading? (
		offload
	)
"
RDEPEND="
	cuda? (
		virtual/cuda:=[${LIBSTDCXX_USEDEP_EQ}]
		|| (
			=virtual/cuda-13*[${LIBSTDCXX_USEDEP_EQ}]
			=virtual/cuda-12*[${LIBSTDCXX_USEDEP_EQ}]
		)
	)
	gdb-plugin? (
		${PYTHON_DEPS}
	)
	hwloc? (
		>=sys-apps/hwloc-2.5:=[${MULTILIB_USEDEP}]
	)
	offload? (
		!llvm-runtimes/offload
		>=dev-libs/libffi-${LIBFFI_PV}:=[${MULTILIB_USEDEP}]
		~llvm-core/llvm-${LLVM_VERSION}:${LLVM_MAJOR}=[${LIBSTDCXX_USEDEP},${MULTILIB_USEDEP}]
		cuda? (
			~llvm-runtimes/openmp-nvptx64-nvidia-cuda-${PV}:=
		)
		level-zero? (
			~llvm-runtimes/openmp-spirv64-intel-${PV}:=
			dev-libs/level-zero:=
		)
		rocm? (
			~llvm-runtimes/openmp-amdgcn-amd-amdhsa-${PV}:=
			dev-libs/rocr-runtime:=
		)
	)
	remote-offloading? (
		net-libs/grpc:=[${LIBSTDCXX_USEDEP},cxx]
		|| (
			net-libs/grpc:3/1.30[${LIBSTDCXX_USEDEP},cxx]
			net-libs/grpc:3/1.51[${LIBSTDCXX_USEDEP},cxx]
		)
	)
"
DEPEND="
	${RDEPEND}
"
# Tests:
# - dev-python/lit provides the test runner
# - llvm-core/llvm provide test utils (e.g. FileCheck)
# - llvm-core/clang provides the compiler to run tests
BDEPEND="
	$(secure-version_gen_perl_depends)
	~llvm-core/lld-${LLVM_VERSION}:${LLVM_MAJOR}=
	clang? (
		~llvm-core/clang-${LLVM_VERSION}:=[${LIBSTDCXX_USEDEP}]
	)
	gdb-plugin? (
		${PYTHON_DEPS}
	)
	offload? (
		virtual/pkgconfig
	)
	test? (
		${PYTHON_DEPS}
		$(python_gen_cond_dep "
			>=dev-python/lit-${LLVM_VERSION}[\${PYTHON_USEDEP}]
		")
		~llvm-core/clang-${LLVM_VERSION}:${LLVM_MAJOR}=[${LIBSTDCXX_USEDEP},${MULTILIB_USEDEP}]
		~llvm-core/llvm-${LLVM_VERSION}:${LLVM_MAJOR}=[${LIBSTDCXX_USEDEP},${MULTILIB_USEDEP}]
	)
"
LLVM_COMPONENTS=(
	"runtimes"
	"openmp"
	"offload"
	"cmake"
	"libc"
	"llvm/"{"cmake","include","utils"}
	"third-party/unittest"
)
llvm.org_set_globals
PATCHES=(
	"${FILESDIR}/${PN}-17.0.0.9999-sover-suffix.patch"
#	"${FILESDIR}/${PN}-19.0.0.9999-libffi.patch"
#	"${FILESDIR}/${PN}-24.0.0.9999-GenericProfiler-remove-annotation.patch"
)

MULTILIB_WRAPPED_HEADERS=(
	/usr/include/offload/OffloadAPI.h
	/usr/include/offload/OffloadPrint.hpp
	/usr/include/offload/cuda/cuda_runtime.h
	/usr/include/offload/hip/hip_runtime.h
	/usr/include/offload/kernel/DefineLanguageNames.inc
	/usr/include/offload/kernel/LanguageErrors.h
	/usr/include/offload/kernel/LanguageLaunch.h
	/usr/include/offload/kernel/LanguageRuntime.h
	/usr/include/offload/kernel/Types.h
	/usr/include/offload/kernel/UndefineLanguageNames.inc
)

pkg_pretend() {
	if [[ ${LLVM_ALLOW_GPU_TESTING} ]]; then
		ewarn "LLVM_ALLOW_GPU_TESTING set.  This package will run tests against your"
		ewarn "GPU if it is supported.  Note that these tests may be flaky, fail or"
		ewarn "hang, or even cause your GPU to crash (requiring a reboot)."
	fi
}

pkg_setup() {
	llvm-ebuilds_message
ewarn "You may need to uninstall =libomp-${PV} first if merge is unsuccessful."
	python-single-r1_pkg_setup
	LLVM_MAX_SLOT="${LLVM_SLOT}"
	#llvm_pkg_setup
	libstdcxx-slot_verify
}

src_prepare() {
	llvm.org_src_prepare # Already calls cmake_src_prepare
	pushd "${WORKDIR}" || die
		eapply "${FILESDIR}/${PN}-22.1.0-protobuf_install_path.patch"
	popd
}

gen_nvptx_list() {
	if [[ "${CUDA_TARGETS}" =~ "auto" ]] ; then
		echo "auto"
	else
		local list
		local x
		for x in $(get_cuda_targets) ; do
			list+=";${x/sm_}"
		done
		list="${list:1}"
		echo "${list}"
	fi
}

multilib_src_configure() {
	if use clang && ! is_crosspkg; then
		# Only do this conditionally to allow overriding with
		# e.g. CC=clang-13 in case of breakage
		if ! tc-is-clang ; then
			local -x CC=${CHOST}-clang
			local -x CXX=${CHOST}-clang++
		fi

		strip-unsupported-flags
	fi

	if use fortran ; then
		local -x FC=flang-${LLVM_MAJOR} F77=flang-${LLVM_MAJOR}
		strip-unsupported-flags
	else
		local -x FC= F77=
	fi

	use offload && llvm_prepend_path "${LLVM_MAJOR}"

	cflags-hardened_append

	# LTO causes issues in other packages building, #870127
	filter-lto

	# Avoid possible error:
	# ld.bfd: duplicate version tag `VERS1.0'
	filter-flags "-fuse-ld=*"
	append-ldflags "-fuse-ld=lld"
	strip-unsupported-flags

	# LLVM_ENABLE_ASSERTIONS=NO does not guarantee this for us, #614844
	use debug || local -x CPPFLAGS="${CPPFLAGS} -DNDEBUG"

	local libdir="$(get_libdir)"
	local mycmakeargs=(
		-DLLVM_LIBDIR_SUFFIX="${libdir#lib}"
		-DLLVM_BINARY_DIR="${BROOT}/usr/lib/llvm/${LLVM_MAJOR}"

		-DLLVM_ENABLE_RUNTIMES=openmp
	# Disable unnecessary hack copying stuff back to srcdir. \
		-DLIBOMP_COPY_EXPORTS=OFF
		-DLIBOMP_INSTALL_ALIASES=ON # For binary packages
		-DLIBOMP_OMPD_GDB_SUPPORT=$(multilib_native_usex gdb-plugin)
		-DLIBOMP_OMPT_SUPPORT=$(usex ompt)
		-DLIBOMP_USE_HWLOC=$(usex hwloc)
		-DLLVM_VERSION_MAJOR="${LLVM_MAJOR}"
		-DLLVM_LIBDIR_SUFFIX="${libdir#lib}"
		-DLLVM_BINARY_DIR="${BROOT}/usr/lib/llvm/${LLVM_MAJOR}"

		-DPython3_EXECUTABLE="${PYTHON}"

		# this breaks building static target libs
		-DBUILD_SHARED_LIBS=OFF
	)

	if multilib_is_native_abi && use fortran ; then
		mycmakeargs+=(
			# cmake.eclass does not set if it we don't inherit fortran-2
			# and upstream code relies on it being set before Fortran logic
			# kicks in and reds envvars
			-DCMAKE_Fortran_COMPILER="${FC}"
			-DRUNTIMES_FORTRAN_MODULES=ON
			-DRUNTIMES_INSTALL_RESOURCE_PATH="${EPREFIX}/usr/lib/clang/${LLVM_MAJOR}"
			-DOPENMP_TEST_Fortran_FLAGS="-I${WORKDIR}/offload/test"
		)
	fi

	if use offload && has "${CHOST%%-*}" "aarch64" "powerpc64le" "x86_64" ; then
		mycmakeargs+=(
			-DLIBOMPTARGET_BUILD_AMDGPU_PLUGIN=OFF
			-DLIBOMPTARGET_BUILD_CUDA_PLUGIN=$(usex llvm_targets_NVPTX)
			-DLIBOMPTARGET_ENABLE_EXPERIMENTAL_REMOTE_PLUGIN=$(usex remote-offloading)

	# Prevent trying to access the GPU
			-DLIBOMPTARGET_AMDGPU_ARCH="LIBOMPTARGET_AMDGPU_ARCH-NOTFOUND"
			-DLIBOMPTARGET_NVPTX_ARCH="LIBOMPTARGET_NVPTX_ARCH-NOTFOUND"

			-DOPENMP_ENABLE_LIBOMPTARGET=ON
		)
		if use llvm_targets_NVPTX ; then
			mycmakeargs+=(
				-DLIBOMPTARGET_NVPTX_COMPUTE_CAPABILITIES=$(gen_nvptx_list)
			)
		fi
		if use ppc64 && ( use llvm_targets_NVPTX ) ; then
			if ! [[ "${CHOST}" =~ "powerpc64le" ]] ; then
eerror
eerror "Big endian is not supported for ppc64 for offload.  Disable either the"
eerror "offload or the llvm_targets_NVPTX USE flag(s) to continue."
eerror
				die
			fi
		fi
	else
		mycmakeargs+=(
			-DCMAKE_DISABLE_FIND_PACKAGE_CUDA=ON
			-DLIBOMPTARGET_BUILD_AMDGPU_PLUGIN=OFF
			-DLIBOMPTARGET_BUILD_CUDA_PLUGIN=OFF
			-DLIBOMPTARGET_ENABLE_EXPERIMENTAL_REMOTE_PLUGIN=OFF
			-DOPENMP_ENABLE_LIBOMPTARGET=OFF
		)
	fi

	if multilib_is_native_abi && use offload; then
		local ffi_cflags=$($(tc-getPKG_CONFIG) --cflags-only-I libffi)
		local ffi_ldflags=$($(tc-getPKG_CONFIG) --libs-only-L libffi)
		local plugins="host"

		if has "${CHOST%%-*}" aarch64 powerpc64le x86_64; then
			if use rocm; then
				plugins+=";amdgpu"
			fi
			if use cuda; then
				plugins+=";cuda"
			fi
			if use level-zero; then
				plugins+=";level_zero"
			fi
		fi

		mycmakeargs+=(
			-DLLVM_ENABLE_RUNTIMES="openmp;offload"
			-DOFFLOAD_INCLUDE_TESTS=$(usex test)
			-DLIBOMPTARGET_PLUGINS_TO_BUILD="${plugins}"
			-DLIBOMPTARGET_OMPT_SUPPORT="$(usex ompt)"
		)

		[[ ! ${LLVM_ALLOW_GPU_TESTING} ]] && mycmakeargs+=(
			# prevent trying to access the GPU
			-DLIBOMPTARGET_AMDGPU_ARCH=LIBOMPTARGET_AMDGPU_ARCH-NOTFOUND
			-DLIBOMPTARGET_NVPTX_ARCH=LIBOMPTARGET_NVPTX_ARCH-NOTFOUND
			-DLIBOMPTARGET_OFFLOAD_ARCH=LIBOMPTARGET_OFFLOAD_ARCH-NOTFOUND
		)
	fi

	use test && mycmakeargs+=(
		-DLLVM_LIT_ARGS="$(get_lit_flags)"
		-DOPENMP_TEST_C_COMPILER="$(type -P "${CHOST}"-clang-"${LLVM_MAJOR}")"
		-DOPENMP_TEST_CXX_COMPILER="$(type -P "${CHOST}"-clang++-"${LLVM_MAJOR}")"
		# may be set to empty above
		-DOPENMP_TEST_Fortran_COMPILER="${FC}"
	)

	if use remote-offloading ; then
		if has_version "net-libs/grpc:3/1.30" ; then
			ABSEIL_CPP_SLOT="20200225"
			PROTOBUF_CPP_SLOT="3"
			GRPC_SLOT="3"
			RE2_SLOT="20220623"
		elif has_version "net-libs/grpc:3/1.51" ; then
			ABSEIL_CPP_SLOT="20220623"
			PROTOBUF_CPP_SLOT="3"
			GRPC_SLOT="3"
			RE2_SLOT="20220623"
		fi
		abseil-cpp_src_configure
		protobuf_src_configure
		re2_src_configure
		grpc_src_configure
		mycmakeargs+=(
			-DGRPC_INSTALL_PATH="${ESYSROOT}/usr/lib/grpc/${GRPC_SLOT}/$(get_libdir)/cmake/grpc"
			-DPROTOBUF_INSTALL_PATH="${ESYSROOT}/usr/lib/protobuf/${PROTOBUF_CPP_SLOT}/$(get_libdir)/cmake/protobuf"
		)
	fi

	addpredict "/dev/nvidiactl"
	addpredict "/proc/self/task/"
	cmake_src_configure
}

multilib_src_test() {
	# respect TMPDIR!
	local -x LIT_PRESERVES_TMP=1
	local targets=( check-openmp )
	if multilib_is_native_abi && use offload ; then
		targets+=(
			"check-offload"
			"check-offload-unit"
		)
	fi

	if multilib_is_native_abi && use fortran ; then
		# hack header search around by copying the modules to a directory
		# that is already given via -I
		cp "${BUILD_DIR}/$(get_libdir)/clang/"*"/finclude/flang/"*"/"*".mod" \
			"${WORKDIR}/offload/test/" || die
	fi

	cmake_build "${targets[@]}"
}
