#!/bin/bash

# Converts cargo.lock to a format used by CRATES variable used by the cargo.eclass.
# cargo-ebuild is broken

CATEGORY="app-misc"
PN="rustyfiles"
MY_PN="rustyfiles"
PV="${1}" # left version in ${S}
MY_PV="${1}" # right version in ${S}

# - has ambiguous means
declare -A CARGO_PATHS=(
[accesskit_windows]="rf-gpui-%commit%/compat/accesskit_windows" # 0.35.3
[filmcraft-aac]="filmcraft-%commit%/crates/aac" # 0.8.0
[filmcraft-ac3]="filmcraft-%commit%/crates/ac3" # 0.8.0
[filmcraft-apv]="filmcraft-%commit%/crates/apv" # 0.8.0
[filmcraft-av1]="filmcraft-%commit%/crates/av1" # 0.8.0
[filmcraft-avi]="filmcraft-%commit%/crates/avi" # 0.8.0
[filmcraft-bitstream]="filmcraft-%commit%/crates/bitstream" # 0.8.0
[filmcraft-codecs]="filmcraft-%commit%/crates/codecs" # 0.8.0
[filmcraft-color]="filmcraft-%commit%/crates/color" # 0.8.0
[filmcraft-dng]="filmcraft-%commit%/crates/dng" # 0.8.0
[filmcraft-dnx]="filmcraft-%commit%/crates/dnx" # 0.8.0
[filmcraft-frame]="filmcraft-%commit%/crates/frame" # 0.8.0
[filmcraft-h264]="filmcraft-%commit%/crates/h264" # 0.8.0
[filmcraft-hevc]="filmcraft-%commit%/crates/hevc" # 0.8.0
[filmcraft-isobmff]="filmcraft-%commit%/crates/isobmff" # 0.8.0
[filmcraft-matroska]="filmcraft-%commit%/crates/matroska" # 0.8.0
[filmcraft-media]="filmcraft-%commit%/crates/media" # 0.8.0
[filmcraft-mpa]="filmcraft-%commit%/crates/mpa" # 0.8.0
[filmcraft-mpeg2v]="filmcraft-%commit%/crates/mpeg2v" # 0.8.0
[filmcraft-mpegts]="filmcraft-%commit%/crates/mpegts" # 0.8.0
[filmcraft-mxf]="filmcraft-%commit%/crates/mxf" # 0.8.0
[filmcraft-ogg]="filmcraft-%commit%/crates/ogg" # 0.8.0
[filmcraft-opus]="filmcraft-%commit%/crates/opus" # 0.8.0
[filmcraft-prores]="filmcraft-%commit%/crates/prores" # 0.8.0
[filmcraft-time]="filmcraft-%commit%/crates/time" # 0.8.0
[filmcraft-vp8]="filmcraft-%commit%/crates/vp8" # 0.8.0
[filmcraft-vp9]="filmcraft-%commit%/crates/vp9" # 0.8.0
[gpui]="rf-gpui-%commit%/crates/gpui" # 0.3.0
[gpui_bench_metrics]="rf-gpui-%commit%/crates/bench_metrics" # 0.3.0
[gpui-component]="rf-gpui-%commit%/compat/gpui-component" # 1.0.0
[gpui_derive_refineable]="rf-gpui-%commit%/crates/refineable/derive_refineable" # 0.3.0
[gpui_http_client]="rf-gpui-%commit%/crates/http_client" # 0.3.0
[gpui-macros]="rf-gpui-%commit%/crates/gpui_macros" # 0.3.0
[gpui_platform]="rf-gpui-%commit%/crates/gpui_platform" # 0.3.0
[gpui_platform_apple]="rf-gpui-%commit%/crates/gpui_platform_apple" # 0.3.0
[gpui_platform_ios]="rf-gpui-%commit%/crates/gpui_platform_ios" # 0.3.0
[gpui_platform_linux]="rf-gpui-%commit%/crates/gpui_platform_linux" # 0.3.0
[gpui_platform_macos]="rf-gpui-%commit%/crates/gpui_platform_macos" # 0.3.0
[gpui_platform_web]="rf-gpui-%commit%/crates/gpui_platform_web" # 0.3.0
[gpui_platform_windows]="rf-gpui-%commit%/crates/gpui_platform_windows" # 0.3.0
[gpui_refineable]="rf-gpui-%commit%/crates/refineable" # 0.3.0
[gpui_renderer_d3d11]="rf-gpui-%commit%/crates/gpui_renderer_d3d11" # 0.3.0
[gpui_renderer_metal]="rf-gpui-%commit%/crates/gpui_renderer_metal" # 0.3.0
[gpui_renderer_wgpu]="rf-gpui-%commit%/crates/gpui_renderer_wgpu" # 0.3.0
[gpui_scheduler]="rf-gpui-%commit%/crates/gpui_scheduler" # 0.3.0
[gpui_shared_string]="rf-gpui-%commit%/crates/gpui_shared_string" # 0.3.0
[gpui_sum_tree]="rf-gpui-%commit%/crates/sum_tree" # 0.3.0
[gpui_util]="rf-gpui-%commit%/crates/gpui_util" # 0.3.0
[wasm_thread]="wasm_thread-%commit%" # 0.3.3
[xim-ctext]="xim-rs-%commit%/xim-ctext" # 0.3.0
[xim-parser]="xim-rs-%commit%/xim-parser" # 0.2.1
[zed-font-kit]="font-kit-%commit%" # 0.14.1-zed
[zed-xim]="xim-rs-%commit%" # 0.4.0-zed

)

main() {
	unset IFS
	local l

	local lockfiles=(
		"files/${PV}/Cargo.lock"
		"files/${PV}/crates/rf-mac/Cargo.lock"
		"files/${PV}/fuzz/Cargo.lock"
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
