# Copyright 2022-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PN="typescript-go-typescript"

# For this release, the https://github.com/microsoft/TypeScript had no tsgo bootstrap to TS7 but instead reported TS6.
# This is why https://github.com/microsoft/typescript-go is used instead.

# To update lockfile
# PATH=$(realpath "../../scripts")":${PATH}"
# NPM_UPDATER_VERSIONS="7.0.2" npm_updater_update_locks.sh

# Same as package-lock but uses latest always latest.
# See https://www.npmjs.com/package/@types/node
CFLAGS_HARDENED_APPEND_GOFLAGS=1
CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"
NODE_SLOT="24" # Same as major version of NPM_SECAUDIT_AT_TYPES_NODE_PV
NPM_AUDIT_FATAL=0
NPM_INSTALL_PATH="/opt/${PN}/${PV}"
NPM_TARBALL="${P}.typescript-go.tar.gz"

NPM_SECAUDIT_AT_TYPES_NODE_PV="26.0.1"

NPM_EXE_LIST=(
	"${NPM_INSTALL_PATH}/bin/tsc"
	"${NPM_INSTALL_PATH}/bin/tsserver"
)

NPM_AUDIT_FIX_ARGS=(
	"--prefer-offline"
)

NPM_DEDUPE_ARGS=(
	"--prefer-offline"
)

NPM_INSTALL_ARGS=(
	"--prefer-offline"
)

CHKL_TIMESTAMPS=(
	"dev-vcs/git-9999"	# maint
	"dev-vcs/git-9999-r1"	# master
	"dev-vcs/git-9999-r2"	# next
	"dev-vcs/git-9999-r3"	# seen
)

inherit chkl cflags-hardened secure-version secure-version-node sandbox-changes npm

KEYWORDS="~amd64 ~arm64"
S="${WORKDIR}/${MY_PN}-v${PV}"
SRC_URI="
https://github.com/microsoft/typescript-go/archive/refs/tags/typescript/v${PV}.tar.gz
	-> ${P}.typescript-go.tar.gz
"

DESCRIPTION="TypeScript is a statically typed superset of JavaScript that \
compiles to clean JavaScript output"
HOMEPAGE="
https://www.typescriptlang.org/
https://github.com/microsoft/TypeScript
https://github.com/microsoft/typescript-go
"
LICENSE="
	(
		all-rights-reserved
		Apache-2.0
	)
	CC-BY-4.0
	MIT
	Unicode-DFS-2016
	W3C-Community-Final-Specification-Agreement
	W3C-Software-and-Document-Notice-and-License-2015
"
# TODO:  Inspect downloaded dependencies
# (Apache-2.0 all-rights-reserved) - CopyrightNotice.txt
# Apache-2.0 is the main
# Rest of the licenses are third party licenses
RESTRICT="mirror"
SLOT=$(ver_cut "1-2" "${PV}")"/${PV}"
IUSE+="
test
ebuild_revision_32
"
RDEPEND+="
	>=net-libs/nodejs-${NODE_SLOT}:${NODE_SLOT}
	app-eselect/eselect-typescript
"
DEPEND+="
	${RDEPEND}
"
BDEPEND+="
	>=dev-lang/go-${GO_PV}:=
	>=dev-vcs/git-${GIT_PV}
	>=net-libs/nodejs-${NODE_SLOT}:${NODE_SLOT}[npm]
"

pkg_setup() {
	npm_pkg_setup
	sandbox-changes_no_network_sandbox "To download tsgo dependencies"
}

gen_git_tag() {
	local path="${1}"
	local tag_name="${2}"
einfo "Generating tag start for ${path}"
	pushd "${path}" >/dev/null 2>&1 || die
		git init || die
		git config user.email "name@example.com" || die
		git config user.name "John Doe" || die
		git add -f * || die
		git commit -m "Dummy" || die
		git tag "${tag_name}" || die
	popd >/dev/null 2>&1 || die
einfo "Generating tag done"
}

npm_update_lock_install_pre() {
	if [[ "${NPM_UPDATE_LOCK}" == "1" ]] ; then
		enpm install "@types/node@${NPM_SECAUDIT_AT_TYPES_NODE_PV}" --prefer-offline
	fi
}

npm_update_lock_install_post() {
einfo "QA:  Remove node_modules/mocha/node_modules/serialize-javascript from ${S}/package-lock.json"
	if [[ "${NPM_UPDATE_LOCK}" == "1" ]] ; then
		patch_lockfiles() {
			sed -i -e "s|\"esbuild\": \"^0.27.4\"|\"esbuild\": \"^${NODE_ESBUILD_PV}\"|g" "package-lock.json" || die

			sed -i -e "s|\"fast-xml-parser\": \"^5.5.9\"|\"fast-xml-parser\": \"^${NODE_FAST_XML_PARSER_5_PV}\"|g" "package-lock.json" || die

			sed -i -e "s|\"serialize-javascript\": \"^6.0.2\"|\"serialize-javascript\": \"^${NODE_SERIALIZE_JAVASCRIPT_PV}\"|g" "package-lock.json" || die
		}

		#patch_lockfiles

		local L=(
			"esbuild@^${NODE_ESBUILD_PV}"
			"fast-xml-parser@^${NODE_FAST_XML_PARSER_5_PV}"
			"serialize-javascript@^${NODE_SERIALIZE_JAVASCRIPT_PV}"
		)
		#enpm install "${L[@]}" -D "${NPM_AUDIT_FIX_ARGS[@]}"

		#patch_lockfiles

		enpm dedupe

		patch_lockfiles
	fi
}

gen_wrappers() {
	sed \
		-e "s|@PV@|${PV}|g" \
		-e "s|@NODE_SLOT@|${NODE_SLOT}|g" \
		-e "s|@TSC_PATH@|built/local/tsgo|g" \
		"${FILESDIR}/wrappers/tsc" \
			> \
		"${ED}/opt/${PN}/${PV}/.bin/tsc" \
		|| die

	# TypeScript (stage 0) is used to build TypeScript (stage final).
	# The old stage 0 compiler is rejected once the stage final compiler is built.
	#fperms +x "/opt/${PN}/${PV}/node_modules/typescript/bin/tsc"		# Seed compiler (stage 0), toss into the trash
	#fperms +x "/opt/${PN}/${PV}/node_modules/typescript/bin/tsserver"	# Part of stage 0, toss into the trash.  tsgo uses --lsp instead.
	fperms +x "/opt/${PN}/${PV}/built/local/tsgo"				# tsgo, final compiler
	fperms +x "/opt/${PN}/${PV}/.bin/tsc"
}

src_configure() {
	chkl_check_many_timestamps
	export GOFLAGS="-x"		# Increase build verbosity with Go
	cflags-hardened_append
}

src_compile() {
	npm_hydrate
	gen_git_tag "${S}" "typescript/v${PV}"

	# Use this safer build command without heavy memory requirement.
	# The release build has a memory leak or heavy IO, spawning 4 procs at about 2 GiB each.
	enpm run build
}

src_install() {
	# You can verify tsc with file and it will say Go.
	insinto "/opt/typescript/${PV}/built"
	doins -r "${S}/built/local/"
	insinto "/opt/typescript/${PV}"
	doins "LICENSE" "NOTICE.txt"
	dodoc "README.md"
	# Pruned the seed stage 0 compiler for security.

	# Move wrappers
	dodir "/opt/${PN}/${PV}/.bin"
	gen_wrappers
	rm -rf "${ED}/usr/bin/tsc"
	rm -rf "${ED}/usr/bin/tsserver"
einfo "Removing npm-packages-offline-cache"
        rm -rf "${ED}/opt/${PN}/npm-packages-offline-cache"
	#dosym \
	#	"/opt/typescript/${PV}/built/local" \
	#	"/opt/typescript/${PV}/lib"
}

pkg_postinst() {
	if eselect typescript list | grep "${PV}" >/dev/null ; then
		eselect typescript set "${PV}"
	fi
}

# OILEDMACHINE-OVERLAY-META:  CREATED-EBUILD
# OILEDMACHINE-OVERLAY-TEST:  PASSED (test suite) 5.1.3 (20230607)
# 87465 passing (17m)

# OILEDMACHINE-OVERLAY-TEST:  PASSED (test suite) 5.1.6 (20230709)
#  87478 passing (15m)
#
#Finished do-runtests-parallel in 15m 11.9s

# OILEDMACHINE-OVERLAY-TEST:  PASSED (test suite) 5.5.2 (20240620)
#12 errors
#Error in lint in 2m 45.1s
#  [▬▬▬▬▬▬▬▬▬▬] ✔ 94798 passing (24m)
#
#
#  94798 passing (24m)

# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 7.0.2 (20261220)
# OILEDMACHINE-OVERLAY-TEST:  PASSED (interactive) 7.1.2 (20261220)
