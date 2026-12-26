#!/bin/bash

# Converts cargo.lock to a format used by CRATES variable used by the cargo.eclass.
# cargo-ebuild is broken

CATEGORY="net-irc"
PN="halloy"
MY_PN="halloy"
PV="${1}" # left version in ${S}
MY_PV="${1}" # right version in ${S}

# - has ambiguous means
declare -A CARGO_PATHS=(
[cosmic-text]="cosmic-text-%commit%" # 0.19.0
[cryoglyph]="cryoglyph-%commit%" # 0.1.0
[dpi]="winit-%commit%/dpi" # 0.1.1
[iced]="iced-%commit%" # 0.15.0-dev
[iced_beacon]="iced-%commit%/beacon" # 0.15.0-dev
[iced_core]="iced-%commit%/core" # 0.15.0-dev
[iced_debug]="iced-%commit%/debug" # 0.15.0-dev
[iced_devtools]="iced-%commit%/devtools" # 0.15.0-dev
[iced_futures]="iced-%commit%/futures" # 0.15.0-dev
[iced_graphics]="iced-%commit%/graphics" # 0.15.0-dev
[iced_highlighter]="iced-%commit%/highlighter" # 0.15.0-dev
[iced_program]="iced-%commit%/program" # 0.15.0-dev
[iced_renderer]="iced-%commit%/renderer" # 0.15.0-dev
[iced_runtime]="iced-%commit%/runtime" # 0.15.0-dev
[iced_tiny_skia]="iced-%commit%/tiny_skia" # 0.15.0-dev
[iced_wgpu]="iced-%commit%/wgpu" # 0.15.0-dev
[iced_widget]="iced-%commit%/widget" # 0.15.0-dev
[iced_winit]="iced-%commit%/winit" # 0.15.0-dev
[winit]="winit-%commit%" # 0.30.8
)

main() {
	unset IFS
	local l

	local lockfiles=(
		"files/${PV}/Cargo.lock"
	)

	local s_live=""
	local s_nlive=""

	for p in "${lockfiles[@]}" ; do
		echo "Processing ${p}"
		rm "${PN}-config"*".txt"
		csplit \
			--quiet \
			--prefix="${PN}-config" \
			--suffix-format="%02d.txt"  \
			"${p}" \
			/^$/ \
			{*}

		echo "Done splitting ${p}"

		local live_packages=()

		# live (GIT_CRATES)
		local L=(
			$(grep -l -F "git+" "${PN}-config"*".txt")
		)
		for l in "${L[@]}" ; do
			local name=$(grep "name = " "${l}" \
				| cut -f 2 -d '"')
			local version=$(grep "version = " "${l}" \
				| cut -f 2 -d '"')
			local source=$(grep "source = " "${l}" \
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
			live_packages+=( "${name}" )
		done

		# non-live (CRATES)
		local NL=(
			$(grep -v -l -F "git+" "${PN}-config"*".txt")
		)
		for l in "${NL[@]}" ; do
			local name=$(grep "name = " "${l}" \
				| cut -f 2 -d '"')
			local version=$(grep "version = " "${l}" \
				| cut -f 2 -d '"')

			local is_live=0
			local x
			for x in "${live_packages[@]}" ; do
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

	rm "${PN}-config"*".txt"

}

main
