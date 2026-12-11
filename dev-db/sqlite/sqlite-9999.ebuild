# Copyright 2024-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CFLAGS_HARDENED_USE_CASES="sensitive-data untrusted-data"
CFLAGS_HARDENED_VULNERABILITY_HISTORY="BO BOR CE CRSH DOS HO IO IR MC ML NPD OF OOBA PE UAF"

# EPGO (custom pgo training) disabled for simplification reasons.
UOPTS_SUPPORT_EPGO=0
UOPTS_SUPPORT_EBOLT=0
UOPTS_SUPPORT_TPGO=1
UOPTS_SUPPORT_TBOLT=1

# Choices for live:
# fossil (official)
# git (official mirror)
VCS="git"

CHKL_TIMESTAMPS=(
	"dev-libs/icu-80.0.9999"
	"sys-libs/readline-9999"
)

inherit cflags-hardened check-compiler-switch chkl edo flag-o-matic multilib multilib-minimal secure-version toolchain-funcs uopts

# On version updates, make sure to read the forum (https://sqlite.org/forum/forum)
# for hints regarding test failures, backports, etc.
if [[ "${PV}" == "9999" && "${VCS}" == "git" ]] ; then
	FALLBACK_COMMIT="453b6dfb15ca949c0105d961cedc39eb39686142"
	EGIT_BRANCH="master"
	EGIT_CHECKOUT_DIR="${WORKDIR}/${PN}"
	EGIT_REPO_URI="https://github.com/sqlite/sqlite.git"
	S="${WORKDIR}/${PN}"
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	inherit git-r3
elif [[ "${PV}" == "9999" && "${VCS}" == "fossil" ]] ; then
	S="${WORKDIR}/${PN}"
else
	printf -v SRC_PV "%u%02u%02u%02u" $(ver_rs 1- " ")
	DOC_PV="${SRC_PV}"
	#printf -v DOC_PV "%u%02u%02u00" $(ver_rs 1-3 " ")

	KEYWORDS="~alpha ~amd64 ~arm ~arm64 ~hppa ~loong ~m68k ~mips ~ppc ~ppc64 ~riscv ~s390 ~sparc ~x86 ~arm64-macos ~x64-macos ~x64-solaris"

	S="${WORKDIR}/${PN}-src-${SRC_PV}"
	SRC_URI="
		https://sqlite.org/2026/${PN}-src-${SRC_PV}.zip
		doc? (
			https://sqlite.org/2026/${PN}-doc-${DOC_PV}.zip
		)
	"
fi

DESCRIPTION="SQL database engine"
HOMEPAGE="https://sqlite.org/"
LICENSE="public-domain"
RESTRICT="
	!test? (
		test
	)
"
SLOT="3"
IUSE+="
debug doc icu +readline static-libs tcl test test-full tools
ebuild_revision_34
"
REQUIRED_USE="
	pgo? (
		tcl
	)
	test? (
		tcl
	)
"
RDEPEND="
	>=virtual/zlib-${ZLIB_PV}:=[${MULTILIB_USEDEP}]
	icu? (
		>=dev-libs/icu-${ICU_PV}:=[${MULTILIB_USEDEP}]
	)
	readline? (
		>=sys-libs/readline-${READLINE_PV}:=[${MULTILIB_USEDEP}]
	)
	tcl? (
		dev-lang/tcl:=[${MULTILIB_USEDEP},threads]
	)
	tools? (
		dev-lang/tcl:=
	)
"
DEPEND="
	${RDEPEND}
	test? (
		>=dev-lang/tcl-8.6:=[${MULTILIB_USEDEP}]
	)
"
BDEPEND="
"
if [[ "${PV}" == "9999" && "${VCS}" == "git" ]] ; then
	BDEPEND+="
		dev-vcs/git
	"
elif [[ "${PV}" == "9999" && "${VCS}" == "fossil" ]] ; then
	BDEPEND+="
		dev-vcs/fossil
	"
else
	BDEPEND+="
		app-arch/unzip
	"
fi

PATCHES=(
)

_fossil_fetch() {
	local distdir="${PORTAGE_ACTUAL_DISTDIR:-${DISTDIR}}"
	local repo_id="${1}"
	local repo_uri="${2}"

	local -x FOSSIL_HOME="${HOME}"

	mkdir -p "${T}/fossil/${repo_id}" || die
	pushd "${T}/fossil/${repo_id}" > /dev/null || die

	if [[ -n "${EVCS_OFFLINE}" ]] ; then
		if [[ ! -f "${distdir}/fossil-src/${repo_id}/${repo_id}.fossil" ]] ; then
eerror
eerror "Network activity disabled using EVCS_OFFLINE and clone of repository"
eerror "missing: \"${distdir}/fossil-src/${repo_id}/${repo_id}.fossil\""
eerror
			die
		fi
	else
		if [[ ! -f "${distdir}/fossil-src/${repo_id}/${repo_id}.fossil" ]] ; then
			edo fossil clone \
				--verbose \
				"${repo_uri}" \
				"${repo_id}.fossil"
			echo
		else
			cp -p \
				"${distdir}/fossil-src/${repo_id}/${repo_id}.fossil" \
				. \
				|| die
			edo fossil pull \
				--repository \
				"${repo_id}.fossil" \
				--verbose \
				"${repo_uri}"
			echo
		fi

		(
			addwrite "${distdir}"
			mkdir -p "${distdir}/fossil-src/${repo_id}" || die
			cp -p \
				"${repo_id}.fossil" \
				"${distdir}/fossil-src/${repo_id}/${repo_id}.fossil" \
				|| die
		)
	fi

	popd > /dev/null || die
}

_fossil_checkout() {
	local distdir="${PORTAGE_ACTUAL_DISTDIR:-${DISTDIR}}"
	local repo_id="${1}"
	local branch_or_commit="${2}"
	local target_directory="${3}"

	local -x FOSSIL_HOME="${HOME}"

	if [[ ! -f "${distdir}/fossil-src/${repo_id}/${repo_id}.fossil" ]]; then
eerror
eerror "Clone of repository missing:"
eerror
eerror "  \"${distdir}/fossil-src/${repo_id}/${repo_id}.fossil\""
eerror
		die
	fi

	if [[ ! -f "${T}/fossil/${repo_id}/${repo_id}.fossil" ]]; then
		mkdir -p "${T}/fossil/${repo_id}" || die
		cp -p \
			"${distdir}/fossil-src/${repo_id}/${repo_id}.fossil" \
			"${T}/fossil/${repo_id}" \
			|| die
	fi

	mkdir "${target_directory}" || die
	pushd "${target_directory}" > /dev/null || die

	edo fossil open \
		--quiet \
		"${T}/fossil/${repo_id}/${repo_id}.fossil" \
		"${branch_or_commit}"
	echo

	popd > /dev/null || die
}

fossil_fetch() {
	local repo_id="${1}"
	local repo_uri="${2}"
	local target_directory="${3}"

	local branch_or_commit="${EFOSSIL_COMMIT:-${EFOSSIL_BRANCH:-trunk}}"

	_fossil_fetch "${repo_id}" "${repo_uri}"
	_fossil_checkout "${repo_id}" "${branch_or_commit}" "${target_directory}"
}

pkg_setup() {
	check-compiler-switch_start
	uopts_setup
}

src_unpack() {
	if [[ "${PV}" == "9999" && "${VCS}" == "git" ]] ; then
		if in_iuse fallback-commit && use fallback-commit ; then
			EGIT_COMMIT="${FALLBACK_COMMIT}"
		fi
		git-r3_fetch
		git-r3_checkout
	elif [[ "${PV}" == "9999" && "${VCS}" == "fossil" ]] ; then
		fossil_fetch \
			"sqlite" \
			"https://sqlite.org/src" \
			"${WORKDIR}/${PN}"
		if use doc ; then
			fossil_fetch \
				"sqlite-doc" \
				"https://sqlite.org/docsrc" \
				"${WORKDIR}/${PN}-doc"
		fi
	else
		default
	fi
	local pv=$(cat "${S}/VERSION")
	local actual_slot=$(ver_cut "1" "${pv}")
	local expected_slot="${SLOT}"
	if ver_test "${actual_slot}" "-ne" "${expected_slot}" ; then
eerror "QA:  Update SLOT"
eerror "Actual slot:  ${actual_slot}"
eerror "Expected slot:  ${expected_slot}"
		die
	fi
}

src_prepare() {
	default

	prepare_abi() {
		cp -a \
			"${S}" \
			"${S}-${MULTILIB_ABI_FLAG}.${ABI}" \
			|| die
		uopts_src_prepare
	}

	multilib_foreach_abi prepare_abi
}

src_configure() {
	:
}

_src_configure_compiler() {
	export CC=$(tc-getCC)
	export CXX=$(tc-getCXX)
	export CPP=$(tc-getCPP)
}

_src_configure() {
	chkl_check_many_timestamps

        export BUILD_DIR="${S}-${MULTILIB_ABI_FLAG}.${ABI}"
	cd "${BUILD_DIR}" || die
	uopts_src_configure

	check-compiler-switch_end
	if is-flagq "-flto*" && check-compiler-switch_is_lto_changed ; then
	# Prevent static-libs IR mismatch.
einfo "Detected compiler switch.  Disabling LTO."
		filter-lto
	fi

	# Skip configure check
	append-flags -Wno-error=coverage-mismatch
	cflags-hardened_append
	local -x CPPFLAGS="${CPPFLAGS}"
	local -x CFLAGS="${CFLAGS}"
	local options=()

	options+=(
		--enable-load-extension
		--enable-threadsafe
	)

	# Support detection of misuse of SQLite API.
	# https://sqlite.org/compile.html#enable_api_armor
	append-cppflags -DSQLITE_ENABLE_API_ARMOR

	# Support bytecode and tables_used virtual tables.
	# https://sqlite.org/compile.html#enable_bytecode_vtab
	# https://sqlite.org/bytecodevtab.html
	append-cppflags -DSQLITE_ENABLE_BYTECODE_VTAB

	# Support column metadata functions.
	# https://sqlite.org/compile.html#enable_column_metadata
	# https://sqlite.org/c3ref/column_database_name.html
	append-cppflags -DSQLITE_ENABLE_COLUMN_METADATA

	# Support sqlite_dbpage virtual table.
	# https://sqlite.org/compile.html#enable_dbpage_vtab
	# https://sqlite.org/dbpage.html
	append-cppflags -DSQLITE_ENABLE_DBPAGE_VTAB

	# Support dbstat virtual table.
	# https://sqlite.org/compile.html#enable_dbstat_vtab
	# https://sqlite.org/dbstat.html
	append-cppflags -DSQLITE_ENABLE_DBSTAT_VTAB

	# Support sqlite3_serialize() and sqlite3_deserialize() functions.
	# https://sqlite.org/compile.html#enable_deserialize
	# https://sqlite.org/c3ref/serialize.html
	# https://sqlite.org/c3ref/deserialize.html
	append-cppflags -DSQLITE_ENABLE_DESERIALIZE

	# Support comments in output of EXPLAIN.
	# https://sqlite.org/compile.html#enable_explain_comments
	append-cppflags -DSQLITE_ENABLE_EXPLAIN_COMMENTS

	# Support Full-Text Search versions 3, 4 and 5.
	# https://sqlite.org/compile.html#enable_fts3
	# https://sqlite.org/compile.html#enable_fts3_parenthesis
	# https://sqlite.org/compile.html#enable_fts4
	# https://sqlite.org/compile.html#enable_fts5
	# https://sqlite.org/fts3.html
	# https://sqlite.org/fts5.html
	append-cppflags -DSQLITE_ENABLE_FTS3 -DSQLITE_ENABLE_FTS3_PARENTHESIS
	options+=(
		--enable-fts4
		--enable-fts5
	)

	# Support hidden columns.
	append-cppflags -DSQLITE_ENABLE_HIDDEN_COLUMNS

	# Support memsys5 memory allocator.
	# https://sqlite.org/compile.html#enable_memsys5
	# https://sqlite.org/malloc.html#memsys5
	options+=(
		--enable-memsys5
	)

	# Support sqlite3_normalized_sql() function.
	# https://sqlite.org/c3ref/expanded_sql.html
	append-cppflags -DSQLITE_ENABLE_NORMALIZE

	# Support sqlite_offset() function.
	# https://sqlite.org/compile.html#enable_offset_sql_func
	# https://sqlite.org/lang_corefunc.html#sqlite_offset
	append-cppflags -DSQLITE_ENABLE_OFFSET_SQL_FUNC

	# Support pre-update hook functions.
	# https://sqlite.org/compile.html#enable_preupdate_hook
	# https://sqlite.org/c3ref/preupdate_count.html
	append-cppflags -DSQLITE_ENABLE_PREUPDATE_HOOK

	# Support Resumable Bulk Update extension.
	# https://sqlite.org/compile.html#enable_rbu
	# https://sqlite.org/rbu.html
	append-cppflags -DSQLITE_ENABLE_RBU

	# Support R*Trees.
	# https://sqlite.org/compile.html#enable_rtree
	# https://sqlite.org/compile.html#enable_geopoly
	# https://sqlite.org/rtree.html
	# https://sqlite.org/geopoly.html
	options+=(
		--enable-rtree
		--enable-geopoly
	)

	# Support Session extension.
	# https://sqlite.org/compile.html#enable_session
	# https://sqlite.org/sessionintro.html
	options+=(
		--enable-session
	)

	# Support scan status functions.
	# https://sqlite.org/compile.html#enable_stmt_scanstatus
	# https://sqlite.org/c3ref/stmt_scanstatus.html
	# https://sqlite.org/c3ref/stmt_scanstatus_reset.html
	append-cppflags -DSQLITE_ENABLE_STMT_SCANSTATUS

	# Support sqlite_stmt virtual table.
	# https://sqlite.org/compile.html#enable_stmtvtab
	# https://sqlite.org/stmt.html
	append-cppflags -DSQLITE_ENABLE_STMTVTAB

	# Support unknown() function.
	# https://sqlite.org/compile.html#enable_unknown_sql_function
	append-cppflags -DSQLITE_ENABLE_UNKNOWN_SQL_FUNCTION

	# Support unlock notification.
	# https://sqlite.org/compile.html#enable_unlock_notify
	# https://sqlite.org/c3ref/unlock_notify.html
	# https://sqlite.org/unlock_notify.html
	append-cppflags -DSQLITE_ENABLE_UNLOCK_NOTIFY

	# Support LIMIT and ORDER BY clauses on DELETE and UPDATE statements.
	# https://sqlite.org/compile.html#enable_update_delete_limit
	# https://sqlite.org/lang_delete.html#optional_limit_and_order_by_clauses
	# https://sqlite.org/lang_update.html#optional_limit_and_order_by_clauses
	append-cppflags -DSQLITE_ENABLE_UPDATE_DELETE_LIMIT

	# Support soundex() function.
	# https://sqlite.org/compile.html#soundex
	# https://sqlite.org/lang_corefunc.html#soundex
	append-cppflags -DSQLITE_SOUNDEX

	# Support URI filenames.
	# https://sqlite.org/compile.html#use_uri
	# https://sqlite.org/uri.html
	append-cppflags -DSQLITE_USE_URI

	options+=(
		$(use_enable debug)
	)

	if use icu ; then
		# Support ICU extension.
		# https://sqlite.org/compile.html#enable_icu
		options+=(
			--with-icu-config
		)
	fi

	options+=(
		--disable-editline
		$(use_enable readline)
	)

	if use readline ; then
		options+=(
			--with-readline-inc="-I${ESYSROOT}/usr/include/readline"
		)
	fi

	# Enable secure_delete pragma by default.
	# https://sqlite.org/compile.html#secure_delete
	# https://sqlite.org/pragma.html#pragma_secure_delete
	append-cppflags -DSQLITE_SECURE_DELETE

	options+=(
		$(use_enable static-libs static)
	)

	# tcl, test, tools USE flags.
	if \
		   use tcl \
		|| use test \
		|| { use tools && multilib_is_native_abi ; } \
	; then
		options+=(
			--enable-tcl
			--with-tcl="${ESYSROOT}/usr/$(get_libdir)"
		)
	else
		options+=(
			--disable-tcl
		)
	fi

	if [[ "${ABI}" == "x86" ]] ; then
		if \
			$(tc-getCC) \
				${CPPFLAGS} \
				${CFLAGS} \
				-E \
				-P \
				-dM \
				- \
				< /dev/null \
				2> /dev/null \
			| grep -q "^#define __SSE__ 1$" \
		; then
			append-cflags -mfpmath=sse
		else
			append-cflags -ffloat-store
		fi
	fi

	if [[ "${CHOST}" != *"-darwin"* ]] ; then
		# set SONAME for the library
		options+=(
			--soname=legacy
		)
	else
		# to allow install_name_tool id change
		append-ldflags -headerpad_max_install_names
	fi

	# https://sqlite.org/forum/forumpost/4f4d06a9f6683bb9
	tc-export_build_env BUILD_CC

	CC_FOR_BUILD="${BUILD_CC}" \
	econf "${options[@]}"
}

_src_compile() {
        export BUILD_DIR="${S}-${MULTILIB_ABI_FLAG}.${ABI}"
	cd "${BUILD_DIR}" || die
	emake \
		HAVE_TCL="$(usex tcl 1 0)" \
		TCLLIBDIR="${EPREFIX}/usr/$(get_libdir)/${P}"

	if use tools && multilib_is_native_abi ; then
		local tools=(
			changeset
			dbdump
			dbhash
			dbtotxt
			index_usage
			rbu
			showdb
			showjournal
			showshm
			showstat4
			showwal
			sqldiff
			sqlite3_analyzer
			sqlite3_expert
			sqltclsh
		)
		emake ${tools[@]}
	fi

	if [[ ${PV} == 9999 ]] && use doc && multilib_is_native_abi ; then
		emake tclsqlite3.c

		local build_directory="$(pwd)"
		build_directory="${build_directory##*/}"

		mkdir "${WORKDIR}/${PN}-doc-build" || die
		pushd "${WORKDIR}/${PN}-doc-build" > /dev/null || die

		emake -f "../${PN}-doc/Makefile" \
			-j1 \
			SRC="../${PN}" \
			BLD="../${build_directory}" \
			DOC="../${PN}-doc" \
			CC="$(tc-getBUILD_CC)" \
			TCLINC="" \
			TCLFLAGS="$($(tc-getBUILD_PKG_CONFIG) --libs tcl) -ldl -lm" \
			base \
			doc
		rmdir doc/matrix{/*,} || die

		popd > /dev/null || die
	fi
}

src_compile() {
	compile_abi() {
		export EMESON_SOURCE="${S}"
		export BUILD_DIR="${S}-${MULTILIB_ABI_FLAG}.${ABI}"
		uopts_src_compile
	}
	multilib_foreach_abi compile_abi
}

_src_test() {
	local mode="${1}"
	export BUILD_DIR="${S}-${MULTILIB_ABI_FLAG}.${ABI}"
	cd "${BUILD_DIR}" || die
	if [[ "${EUID}" -eq 0 ]]; then
ewarn "Skipping tests due to root permissions"
		return
	fi

	local -x SQLITE_HISTORY="${T}/sqlite_history_${ABI}"

	# e_uri.test tries to open files in /.
	# bug #839798
	local SANDBOX_PREDICT=${SANDBOX_PREDICT}
	addpredict "/test.db"
	addpredict "/ÿ.db"

	emake tclextension
	if [[ "${mode}" == "default" ]] ; then
		if multilib_is_native_abi ; then
			emake -Onone $(usex test-full 'xdevtest' 'test')
		else
			emake srctree-check fuzztest sourcetest ${TESTPROGS} testrunner
		fi
	elif [[ "${mode}" == "pgo" ]] ; then
# With PGO, only common the common use cases are used.
# This is to prevent increasing junk or wasted space in the cache.
		emake -Onone quicktest
	fi
}

src_test() {
	test_abi() {
		export EMESON_SOURCE="${S}"
		export BUILD_DIR="${S}-${MULTILIB_ABI_FLAG}.${ABI}"
		_src_test "default"
	}
	multilib_foreach_abi test_abi
}

train_trainer_custom() {
	_src_test "pgo"
}

multilib_src_install() {
	export BUILD_DIR="${S}-${MULTILIB_ABI_FLAG}.${ABI}"
	cd "${BUILD_DIR}" || die
	emake \
		DESTDIR="${D}" \
		HAVE_TCL=$(usex tcl 1 "") \
		TCLLIBDIR="${EPREFIX}/usr/$(get_libdir)/${P}" \
		install

	if [[ "${CHOST}" == *"-darwin"* ]] ; then
	# The fix for install_name, soname=legacy doesn't work for this (but
	# breaks the build instead)
		install_name_tool \
			-id "${EPREFIX}/usr/$(get_libdir)/libsqlite3$(get_libname 0)" \
			"${ED}/usr/$(get_libdir)/libsqlite3$(get_libname ${PV})" \
			|| die "failed to fix install_name"
	fi

	if use tools && multilib_is_native_abi ; then
		install_tool() {
			if [[ -f ".libs/${1}" ]] ; then
				newbin ".libs/${1}" "${2}"
			else
				newbin "${1}" "${2}"
			fi
		}

		install_tool changeset sqlite3-changeset
		install_tool dbdump sqlite3-db-dump
		install_tool dbhash sqlite3-db-hash
		install_tool dbtotxt sqlite3-db-to-txt
		install_tool index_usage sqlite3-index-usage
		install_tool rbu sqlite3-rbu
		install_tool showdb sqlite3-show-db
		install_tool showjournal sqlite3-show-journal
		install_tool showshm sqlite3-show-shm
		install_tool showstat4 sqlite3-show-stat4
		install_tool showwal sqlite3-show-wal
		install_tool sqldiff sqlite3-diff
		install_tool sqlite3_analyzer sqlite3-analyzer
		install_tool sqlite3_expert sqlite3-expert
		install_tool sqltclsh sqlite3-tclsh

		unset -f install_tool
	fi
	uopts_src_install
}

multilib_src_install_all() {
	find "${ED}" -name "*.la" -delete || die

	doman sqlite3.1

	if use doc ; then
		if [[ "${PV}" == "9999" ]] ; then
			pushd "${WORKDIR}/${PN}-doc-build/doc" > /dev/null || die
		else
			pushd "${WORKDIR}/${PN}-doc-${DOC_PV}" > /dev/null || die
		fi

		find "(" -name "*.db" -o -name "*.txt" ")" -delete || die
		if [[ "${PV}" != "9999" ]] ; then
			rm search search.d/admin || die
			rmdir search.d || die
			find -name "*~" -delete || die
		fi

		(
			docinto html
			dodoc -r *
		)

		popd > /dev/null || die
	fi
}

pkg_postinst() {
	uopts_pkg_postinst
}

# OILEDMACHINE-OVERLAY-META-EBUILD-CHANGES:  pgo, bolt
