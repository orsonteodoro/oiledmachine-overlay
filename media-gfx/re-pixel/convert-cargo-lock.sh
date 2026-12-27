#!/bin/bash

# Converts cargo.lock to a format used by CRATES variable used by the cargo.eclass.
# cargo-ebuild is broken

CATEGORY="media-gfx"
PN="re-pixel"
MY_PN="re-pixel"
PV="${1}" # left version in ${S}
MY_PV="${1}" # right version in ${S}

# - has ambiguous means
declare -A CARGO_PATHS=(
[craft]="craft-libs-%commit%/crates/craft" # 0.1.0
[craft-ai-artcraft]="craft-ai-integrations-%commit%/crates/api/ai-artcraft" # 0.1.0
[craft-ai-bfl]="craft-ai-integrations-%commit%/crates/api/ai-bfl" # 0.1.0
[craft-ai-client]="craft-ai-integrations-%commit%/crates/app/ai-client" # 0.1.0
[craft-ai-comfy-env]="craft-ai-integrations-%commit%/crates/local/ai-comfy-env" # 0.1.0
[craft-ai-comfyui]="craft-ai-integrations-%commit%/crates/local/ai-comfyui" # 0.1.0
[craft-ai-core]="craft-ai-integrations-%commit%/crates/foundation/ai-core" # 0.1.0
[craft-ai-declarative]="craft-ai-integrations-%commit%/crates/api/ai-declarative" # 0.1.0
[craft-ai-egui]="craft-ai-integrations-%commit%/crates/app/ai-egui" # 0.1.0
[craft-ai-engine]="craft-ai-integrations-%commit%/crates/local/ai-engine" # 0.1.0
[craft-ai-features]="craft-ai-integrations-%commit%/crates/foundation/ai-features" # 0.1.0
[craft-ai-gemini]="craft-ai-integrations-%commit%/crates/api/ai-gemini" # 0.1.0
[craft-ai-http]="craft-ai-integrations-%commit%/crates/foundation/ai-http" # 0.1.0
[craft-ai-media]="craft-ai-integrations-%commit%/crates/foundation/ai-media" # 0.1.0
[craft-ai-native]="craft-ai-integrations-%commit%/crates/foundation/ai-native" # 0.1.0
[craft-ai-openai]="craft-ai-integrations-%commit%/crates/api/ai-openai" # 0.1.0
[craft-ai-sam3]="craft-ai-integrations-%commit%/crates/local/ai-sam3" # 0.1.0
[craft-ai-seedance]="craft-ai-integrations-%commit%/crates/api/ai-seedance" # 0.1.0
[craft-ai-vertex]="craft-ai-integrations-%commit%/crates/api/ai-vertex" # 0.1.0
[craft-atomic]="craft-libs-%commit%/crates/atomic" # 0.1.0
[craft-automation]="craft-libs-%commit%/crates/automation" # 0.1.0
[craft-behavior]="craft-libs-%commit%/crates/behavior" # 0.1.0
[craft-browse]="craft-libs-%commit%/crates/browse" # 0.1.0
[craft-cloud-ui]="craft-libs-%commit%/crates/cloud-ui" # 0.1.0
[craft-cms]="craft-libs-%commit%/crates/cms" # 0.1.0
[craft-codepage]="craft-libs-%commit%/crates/codepage" # 0.1.0
[craft-color]="craft-libs-%commit%/crates/color" # 0.1.0
[craft-color-transform]="craft-libs-%commit%/crates/color-transform" # 0.1.0
[craft-color-ui]="craft-libs-%commit%/crates/color-ui" # 0.1.0
[craft-control]="craft-libs-%commit%/crates/control" # 0.1.0
[craft-crw]="craft-libs-%commit%/crates/crw" # 0.1.0
[craft-dds]="craft-libs-%commit%/crates/dds" # 0.1.0
[craft-develop]="craft-libs-%commit%/crates/develop" # 0.1.0
[craft-develop-model]="craft-libs-%commit%/crates/develop-model" # 0.1.0
[craft-dialogs]="craft-libs-%commit%/crates/dialogs" # 0.1.0
[craft-docpath]="craft-libs-%commit%/crates/docpath" # 0.1.0
[craft-draw]="craft-libs-%commit%/crates/draw" # 0.1.0
[craft-font-catalog]="craft-libs-%commit%/crates/font-catalog" # 0.1.0
[craft-font-manager]="craft-libs-%commit%/crates/font-manager" # 0.1.0
[craft-fonts-build]="craft-libs-%commit%/crates/fonts-build" # 0.1.0
[craft-font-store]="craft-libs-%commit%/crates/font-store" # 0.1.0
[craft-geom]="craft-libs-%commit%/crates/geom" # 0.1.0
[craft-gpu]="craft-libs-%commit%/crates/gpu" # 0.1.0
[craft-host]="craft-libs-%commit%/crates/host" # 0.1.0
[craft-i18n]="craft-libs-%commit%/crates/i18n" # 0.1.0
[craft-image-codecs]="craft-libs-%commit%/crates/image-codecs" # 0.1.0
[craft-imaging]="craft-libs-%commit%/crates/imaging" # 0.1.0
[craft-jpeg]="craft-libs-%commit%/crates/jpeg" # 0.1.0
[craft-keymap]="craft-libs-%commit%/crates/keymap" # 0.1.0
[craft-menu]="craft-libs-%commit%/crates/menu" # 0.1.0
[craft-metadata]="craft-libs-%commit%/crates/metadata" # 0.1.0
[craft-pages]="craft-libs-%commit%/crates/pages" # 0.1.0
[craft-pdf]="craft-libs-%commit%/crates/pdf" # 0.1.0
[craft-platform]="craft-libs-%commit%/crates/platform" # 0.1.0
[craft-print]="craft-libs-%commit%/crates/print" # 0.1.0
[craft-quit]="craft-libs-%commit%/crates/quit" # 0.1.0
[craft-raw]="craft-libs-%commit%/crates/raw" # 0.1.0
[craft-review]="craft-libs-%commit%/crates/review" # 0.1.0
[craft-settings]="craft-libs-%commit%/crates/settings" # 0.1.0
[craft-svg]="craft-libs-%commit%/crates/svg" # 0.1.0
[craft-table]="craft-libs-%commit%/crates/table" # 0.1.0
[craft-text]="craft-libs-%commit%/crates/text" # 0.1.0
[craft-theme]="craft-libs-%commit%/crates/theme" # 0.1.0
[craft-theme-store]="craft-libs-%commit%/crates/theme-store" # 0.1.0
[craft-tiff]="craft-libs-%commit%/crates/tiff" # 0.1.0
[craft-time]="craft-libs-%commit%/crates/time" # 0.1.0
[craft-timeline]="craft-libs-%commit%/crates/timeline" # 0.1.0
[craft-tracked]="craft-libs-%commit%/crates/tracked" # 0.1.0
[craft-ui]="craft-libs-%commit%/crates/ui" # 0.1.0
[craft-ui-canvas]="craft-libs-%commit%/crates/ui-canvas" # 0.1.0
[craft-ui-contract]="craft-libs-%commit%/crates/ui-contract" # 0.1.0
[craft-ui-macros]="craft-libs-%commit%/crates/ui-macros" # 0.1.0
[craft-ui-panels]="craft-libs-%commit%/crates/ui-panels" # 0.1.0
[craft-ui-patterns]="craft-libs-%commit%/crates/ui-patterns" # 0.1.0
[craft-ui-shell]="craft-libs-%commit%/crates/ui-shell" # 0.1.0
[craft-ui-widgets]="craft-libs-%commit%/crates/ui-widgets" # 0.1.0
[craft-update]="craft-libs-%commit%/crates/update" # 0.1.0
[craft-win32]="craft-libs-%commit%/crates/win32" # 0.1.0
[craft-window]="craft-libs-%commit%/crates/window" # 0.1.0
[craft-winprint-gdi]="winprint.rs-%commit%/crates/gdi" # 0.1.0
[craft-xml]="craft-libs-%commit%/crates/xml" # 0.1.0
[craft-xtask]="craft-libs-%commit%/crates/xtask" # 0.1.0
[ecolor]="egui-%commit%/crates/ecolor" # 0.37.0
[eframe]="egui-%commit%/crates/eframe" # 0.37.0
[egui]="egui-%commit%/crates/egui" # 0.37.0
[egui_demo_lib]="egui-%commit%/crates/egui_demo_lib" # 0.37.0
[egui_extras]="egui-%commit%/crates/egui_extras" # 0.37.0
[egui_glow]="egui-%commit%/crates/egui_glow" # 0.37.0
[egui_inspection]="egui-%commit%/crates/egui_inspection" # 0.37.0
[egui_kittest]="egui-%commit%/crates/egui_kittest" # 0.37.0
[egui_system_font_provider]="egui-%commit%/crates/egui_system_font_provider" # 0.37.0
[egui-wgpu]="egui-%commit%/crates/egui-wgpu" # 0.37.0
[egui-winit]="egui-%commit%/crates/egui-winit" # 0.37.0
[emath]="egui-%commit%/crates/emath" # 0.37.0
[epaint]="egui-%commit%/crates/epaint" # 0.37.0
[epaint_default_fonts]="egui-%commit%/crates/epaint_default_fonts" # 0.37.0
[lightcraft-faces]="lightcraft-%commit%/crates/faces" # 0.21.1
[naga]="wgpu-%commit%/naga" # 30.0.2
[naga-types]="wgpu-%commit%/naga-types" # 30.0.2
[vectorcraft-geom]="vectorcraft-%commit%/crates/geom" # 0.18.0
[vectorcraft-pathops]="vectorcraft-%commit%/crates/pathops" # 0.18.0
[wgpu]="wgpu-%commit%/wgpu" # 30.0.2
[wgpu-core]="wgpu-%commit%/wgpu-core" # 30.0.2
[wgpu-core-deps-apple]="wgpu-%commit%/wgpu-core/platform-deps/apple" # 30.0.2
[wgpu-core-deps-emscripten]="wgpu-%commit%/wgpu-core/platform-deps/emscripten" # 30.0.2
[wgpu-core-deps-wasm]="wgpu-%commit%/wgpu-core/platform-deps/wasm" # 30.0.2
[wgpu-core-deps-windows-linux-android]="wgpu-%commit%/wgpu-core/platform-deps/windows-linux-android" # 30.0.2
[wgpu-hal]="wgpu-%commit%/wgpu-hal" # 30.0.2
[wgpu-naga-bridge]="wgpu-%commit%/wgpu-naga-bridge" # 30.0.2
[wgpu-types]="wgpu-%commit%/wgpu-types" # 30.0.2
[winit]="winit-%commit%" # 0.30.13
[winprint]="winprint.rs-%commit%" # 0.2.1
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
