# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Leave the point release in the folder until EOL or older than 6 months.
# The deps hashes will break easily when bazel is bumped systemwide for dependent packages.

CFLAGS_HARDENED_USE_CASES="network secure-critical untrusted-data sensitive-data"
JAVA_SLOT=21 # https://github.com/bazelbuild/bazel/blob/8.9.0/scripts/bootstrap/buildenv.sh#L80

inherit bash-completion-r1 bazel cflags-hardened flag-o-matic java-pkg-2 multiprocessing sandbox-changes secure-version

KEYWORDS="~amd64"
S="${WORKDIR}/${P}"
SRC_URI="https://github.com/bazelbuild/bazel/releases/download/${PV}/${P}-dist.zip"

DESCRIPTION="Fast and correct automated build system"
HOMEPAGE="https://bazel.build/"
LICENSE="Apache-2.0"
# strip corrupts the bazel binary
# test fails with network-sandbox: An error occurred during the fetch of repository 'io_bazel_skydoc' (bug 690794)
RESTRICT="
	strip
	test
"
SLOT="${PV}" # Version sensitive command line args or dependency hashes
IUSE="
bash-completion examples tools zsh-completion
ebuild_revision_8
"
CDEPEND="
	!dev-build/bazel:0
	!dev-build/bazel:${PV%.*}
"
RDEPEND="
	${CDEPEND}
	>=virtual/jre-${JAVA_SLOT}:${JAVA_SLOT}
	sys-devel/gcc:=[cxx]
	>=sys-libs/glibc-${GLIBC_PV}:=
"
DEPEND="
	>=app-arch/unzip-${UNZIP_PV}
	>=app-arch/zip-${ZIP_PV}
	virtual/jdk:${JAVA_SLOT}
"
BDEPEND="
	${CDEPEND}
"
PATCHES=(
	"${FILESDIR}/${PN}-8.9.0-gcc-15-protobuf.patch"
	#"${FILESDIR}/${PN}-8.9.0-disable-tempdir-cleanup.patch" # Enable for generating patch, disable for production
)

pkg_setup() {
	if has ccache ${FEATURES}; then
ewarn "${PN} usually fails to compile with ccache, you have been warned"
	fi
	java-pkg-2_pkg_setup
	java-pkg_ensure-vm-version-eq ${JAVA_SLOT}
	sandbox-changes_no_network_sandbox "For downloading dependencies and metadata files"
}

src_unpack() {
	# Only unpack the main distfile
	mkdir -p "${S}"
	cd "${S}" || die
	unpack "${P}-dist.zip"
#	die
}

src_prepare() {
	default

	# F: fopen_wr
	# S: deny
	# P: /proc/self/setgroups
	# A: /proc/self/setgroups
	# R: /proc/24939/setgroups
	# C: /usr/lib/systemd/systemd
	addpredict /proc
	java-pkg-2_src_prepare
}

src_configure() {
	cflags-hardened_append
	default
}

src_compile() {
	export JAVA_HOME=$(java-config --jre-home) # so keepwork works
einfo "JAVA_HOME:  ${JAVA_HOME}"
	export EMBED_LABEL="${PV}"
	filter-flags -DPROTOBUF_MUSTTAIL=*
	EXTRA_BAZEL_ARGS="
		$(bazel_get_build_flags)
		--action_env=PATH="$PATH"
		--host_action_env=PATH="$PATH"
		--jobs=$(makeopts_jobs)
		--java_runtime_version=local_jdk
		--tool_java_runtime_version=local_jdk
	"

	# Show compiler output
	EXTRA_BAZEL_ARGS+="
		--subcommands
		--verbose_failures
	"

	# Fix protobuf
	#EXTRA_BAZEL_ARGS+="
	#	--copt=-DPROTOBUF_MUSTTAIL=
	#	--host_copt=-DPROTOBUF_MUSTTAIL=
	#"

	export EXTRA_BAZEL_ARGS

	VERBOSE=yes ./compile.sh || die "Failed compiling bazel"

	./scripts/generate_bash_completion.sh \
		--bazel=output/bazel \
		--output=bazel-complete.bash \
		--prepend=scripts/bazel-complete-header.bash \
		--prepend=scripts/bazel-complete-template.bash \
		|| die "Failed to generate bash completions"
}

src_test() {
	output/bazel test \
		--verbose_failures \
		--spawn_strategy=standalone \
		--genrule_strategy=standalone \
		--verbose_test_summary \
		examples/cpp:hello-success_test || die
	output/bazel shutdown
}

src_install() {
	newbin output/bazel bazel-${SLOT}
	if use bash-completion ; then
		newbashcomp bazel-complete.bash ${PN}
		bashcomp_alias ${PN} ibazel
	fi
	if use zsh-completion ; then
		insinto /usr/share/zsh/site-functions
		doins scripts/zsh_completion/_bazel
	fi

	if use examples; then
		docinto examples
		dodoc -r examples/*
		docompress -x /usr/share/doc/${PF}/examples
	fi
	# could really build tools but I don't know which ones
	# are actually used
	if use tools; then
		docinto tools
		dodoc -r tools/*
		docompress -x /usr/share/doc/${PF}/tools
		docompress -x /usr/share/doc/${PF}/tools/build_defs/pkg/testdata
	fi
}

pkg_postinst() {
	pushd "${EROOT}/usr/bin" || die
		local max=$(ls "bazel-"* \
			| sort \
			| tail -n 1)
	popd
	ln -sf \
		"${EROOT}/usr/bin/${max}" \
		"${EROOT}/usr/bin/bazel" \
		|| die
}

pkg_prerm() {
	if [[ -z "${REPLACED_BY_VERSION}" ]] ; then
		rm "${EROOT}/usr/bin/bazel"
	fi
}

# OILEDMACHINE-OVERLAY-TEST:  PASSED (bootstrap/build-self) 6.2.1 (20230608)
