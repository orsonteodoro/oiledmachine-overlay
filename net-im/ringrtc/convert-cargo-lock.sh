#!/bin/bash

# Converts cargo.lock to a format used by CRATES variable used by the cargo.eclass.
# cargo-ebuild is broken

CATEGORY="net-im"
PN="ringrtc"
MY_PN="ringrtc"
PV="${1}" # left version in ${S}
MY_PV="${1}" # right version in ${S}

# - has ambiguous means
# %commit%
declare -A CARGO_PATHS=(
	[curve25519-dalek-derive]="curve25519-dalek-%commit%/curve25519-dalek-derive" # 0.1.1
	[curve25519-dalek]="curve25519-dalek-%commit%/curve25519-dalek" # 4.1.3
	[libsignal-account-keys]="libsignal-%commit%/rust/account-keys" # 0.1.0
	[libsignal-core]="libsignal-%commit%/rust/core" # 0.1.0
	[libsignal-debug]="libsignal-%commit%/rust/debug" # 0.89.2
	[poksho]="libsignal-%commit%/rust/poksho" # 0.7.0
	[signal-crypto]="libsignal-%commit%/rust/crypto" # 0.1.0
	[zkcredential]="libsignal-%commit%/rust/zkcredential" # 0.1.0
	[zkgroup]="libsignal-%commit%/rust/zkgroup" # 0.9.0
)

main() {
	unset IFS
	local l

	local lockfiles=(
		"files/${PV}/Cargo.lock"
	)

	local s_live=""
	local s_nlive=""

	for p in ${lockfiles[@]} ; do
		echo "Processing ${p}"
		rm "${PN}-config"*".txt"
		csplit \
			--quiet \
			--prefix=${PN}-config \
			--suffix-format=%02d.txt  \
			"${p}" \
			/^$/ \
			{*}

		echo "Done splitting ${p}"

		local NL=$(grep -v -l -F "git+" ${PN}-config*.txt)
		local L=$(grep -l -F "git+" ${PN}-config*.txt)


		local live_packages=()

		# live (GIT_CRATES)
		local L=$(grep -l -F "git+" ${PN}-config*.txt)
		for l in ${L[@]} ; do
			local name=$(grep "name = " ${l} \
				| cut -f 2 -d '"')
			local version=$(grep "version = " ${l} \
				| cut -f 2 -d '"')
			local source=$(grep "source = " ${l} \
				| cut -f 2 -d '"' \
				| sed -r \
					-e "s|git[+]||g" \
					-e "s|[?]branch=[a-zA-Z0-9.-]+||" \
					-e "s|#|;|g" \
					-e "s|[?]rev=[a-zA-Z0-9]{0,40}||" \
					-e "s|\.git||")
			[[ -z "${version}" ]] && continue
			cargo_path="${CARGO_PATHS[${name}]}"
			s_live+="[${name}]=\"${source};${cargo_path}\" # ${version}\n"
			live_packages+=("${name}")
		done

		# non-live (CRATES)
		for l in ${NL[@]} ; do
			local name=$(grep "name = " ${l} \
				| cut -f 2 -d '"')
			local version=$(grep "version = " ${l} \
				| cut -f 2 -d '"')

			local is_live=0
			local x
			for x in ${live_packages[@]} ; do
				if [[ "${x}" == "${name}" ]] ; then
					is_live=1
				fi
			done

			[[ -z "${name}" ]] && continue
			[[ "${is_live}" == "1" ]] && continue
			s_nlive+="${name}-${version}\n"
		done

	done

	echo
	echo "Live:"
	echo
	echo -e "${s_live}" | sort | uniq

	echo
	echo "Non-live:"
	echo
	echo -e "${s_nlive}" | sort | uniq

	echo ""

	rm ${PN}-config*.txt

}

main
