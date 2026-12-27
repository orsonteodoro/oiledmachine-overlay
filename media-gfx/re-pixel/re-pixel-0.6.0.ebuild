# Copyright 2024-2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# D12, F36, U22

# This file used AI suggestions.
# Use upstream's Cargo.toml, Cargo.lock.  Do not delete Cargo.toml and update it.

MY_PN="${PN}"
MY_P="${MY_PN}-${PV}"

inherit secure-version

CARGO_LOCK_CHECKSUM="162d1d5f263a7a0cc6dc11a01a7fab2f5918e486662ed5b8e103a79e2bc6e93965aed161475bb913b4243f7f307a081b65934a57252685e8b7532065ebe62438"
CFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"
RUST_MAX_VER="${RUST_LLVM_LIVE_PV}"
RUST_MIN_VER="${RUST_LLVM_LIVE_PV}"
RUST_PV="${RUST_MAX_VER}"
RUSTFLAGS_HARDENED_USE_CASES="security-critical sensitive-data untrusted-data"

CPU_FLAGS_X86=(
	"cpu_flags_x86_sse4_1"
)

CRAFT_AI_INTEGRATIONS_COMMIT="a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5"
CRAFT_LIBS_COMMIT="5c5e0d52c387c0a4ae2908a07e476d7584f60362"
EGUI_COMMIT="f5025284445ea19c35f746d96fc0b75468b3f560"
LIGHTCRAFT_COMMIT="ea033fbe1c6dacdc7e1e99ee5a3e9fa0ce35d78c"
VECTORCRAFT_COMMIT="6b3a6b8788ebcb420d69449199cbdf323888d27e"
WGPU_COMMIT="b658cd09d1bbf66c65bd7cdcbd74647982ed9930"
WINIT_COMMIT="a517b3846ee8457d84ee4975110bfda6797c44dc"

declare -A GIT_CRATES=(
[craft]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/craft" # 0.1.0
[craft-ai-artcraft]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/api/ai-artcraft" # 0.1.0
[craft-ai-bfl]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/api/ai-bfl" # 0.1.0
[craft-ai-client]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/app/ai-client" # 0.1.0
[craft-ai-comfy-env]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/local/ai-comfy-env" # 0.1.0
[craft-ai-comfyui]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/local/ai-comfyui" # 0.1.0
[craft-ai-core]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/foundation/ai-core" # 0.1.0
[craft-ai-declarative]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/api/ai-declarative" # 0.1.0
[craft-ai-egui]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/app/ai-egui" # 0.1.0
[craft-ai-engine]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/local/ai-engine" # 0.1.0
[craft-ai-features]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/foundation/ai-features" # 0.1.0
[craft-ai-gemini]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/api/ai-gemini" # 0.1.0
[craft-ai-http]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/foundation/ai-http" # 0.1.0
[craft-ai-media]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/foundation/ai-media" # 0.1.0
[craft-ai-native]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/foundation/ai-native" # 0.1.0
[craft-ai-openai]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/api/ai-openai" # 0.1.0
[craft-ai-sam3]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/local/ai-sam3" # 0.1.0
[craft-ai-seedance]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/api/ai-seedance" # 0.1.0
[craft-ai-vertex]="https://github.com/storytold/craft-ai-integrations;a822ad5b4db2c0dcd7a43bb62d6d75251fd3f8b5;craft-ai-integrations-%commit%/crates/api/ai-vertex" # 0.1.0
[craft-atomic]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/atomic" # 0.1.0
[craft-automation]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/automation" # 0.1.0
[craft-behavior]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/behavior" # 0.1.0
[craft-browse]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/browse" # 0.1.0
[craft-cloud-ui]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/cloud-ui" # 0.1.0
[craft-cms]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/cms" # 0.1.0
[craft-codepage]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/codepage" # 0.1.0
[craft-color]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/color" # 0.1.0
[craft-color-transform]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/color-transform" # 0.1.0
[craft-color-ui]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/color-ui" # 0.1.0
[craft-control]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/control" # 0.1.0
[craft-crw]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/crw" # 0.1.0
[craft-dds]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/dds" # 0.1.0
[craft-develop]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/develop" # 0.1.0
[craft-develop-model]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/develop-model" # 0.1.0
[craft-dialogs]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/dialogs" # 0.1.0
[craft-docpath]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/docpath" # 0.1.0
[craft-draw]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/draw" # 0.1.0
[craft-font-catalog]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/font-catalog" # 0.1.0
[craft-font-manager]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/font-manager" # 0.1.0
[craft-fonts-build]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/fonts-build" # 0.1.0
[craft-font-store]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/font-store" # 0.1.0
[craft-geom]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/geom" # 0.1.0
[craft-gpu]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/gpu" # 0.1.0
[craft-host]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/host" # 0.1.0
[craft-i18n]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/i18n" # 0.1.0
[craft-image-codecs]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/image-codecs" # 0.1.0
[craft-imaging]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/imaging" # 0.1.0
[craft-jpeg]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/jpeg" # 0.1.0
[craft-keymap]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/keymap" # 0.1.0
[craft-menu]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/menu" # 0.1.0
[craft-metadata]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/metadata" # 0.1.0
[craft-pages]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/pages" # 0.1.0
[craft-pdf]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/pdf" # 0.1.0
[craft-platform]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/platform" # 0.1.0
[craft-print]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/print" # 0.1.0
[craft-quit]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/quit" # 0.1.0
[craft-raw]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/raw" # 0.1.0
[craft-review]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/review" # 0.1.0
[craft-settings]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/settings" # 0.1.0
[craft-svg]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/svg" # 0.1.0
[craft-table]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/table" # 0.1.0
[craft-text]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/text" # 0.1.0
[craft-theme]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/theme" # 0.1.0
[craft-theme-store]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/theme-store" # 0.1.0
[craft-tiff]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/tiff" # 0.1.0
[craft-time]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/time" # 0.1.0
[craft-timeline]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/timeline" # 0.1.0
[craft-tracked]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/tracked" # 0.1.0
[craft-ui]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/ui" # 0.1.0
[craft-ui-canvas]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/ui-canvas" # 0.1.0
[craft-ui-contract]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/ui-contract" # 0.1.0
[craft-ui-macros]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/ui-macros" # 0.1.0
[craft-ui-panels]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/ui-panels" # 0.1.0
[craft-ui-patterns]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/ui-patterns" # 0.1.0
[craft-ui-shell]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/ui-shell" # 0.1.0
[craft-ui-widgets]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/ui-widgets" # 0.1.0
[craft-update]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/update" # 0.1.0
[craft-win32]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/win32" # 0.1.0
[craft-window]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/window" # 0.1.0
[craft-winprint-gdi]="https://github.com/storytold/winprint.rs;64e7afd4d1483512385012c340ecaaaf0f3beb7f;winprint.rs-%commit%/crates/gdi" # 0.1.0
[craft-xml]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/xml" # 0.1.0
[craft-xtask]="https://github.com/storytold/craft-libs;5c5e0d52c387c0a4ae2908a07e476d7584f60362;craft-libs-%commit%/crates/xtask" # 0.1.0
[ecolor]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/ecolor" # 0.37.0
[eframe]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/eframe" # 0.37.0
[egui]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/egui" # 0.37.0
[egui_demo_lib]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/egui_demo_lib" # 0.37.0
[egui_extras]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/egui_extras" # 0.37.0
[egui_glow]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/egui_glow" # 0.37.0
[egui_inspection]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/egui_inspection" # 0.37.0
[egui_kittest]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/egui_kittest" # 0.37.0
[egui_system_font_provider]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/egui_system_font_provider" # 0.37.0
[egui-wgpu]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/egui-wgpu" # 0.37.0
[egui-winit]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/egui-winit" # 0.37.0
[emath]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/emath" # 0.37.0
[epaint]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/epaint" # 0.37.0
[epaint_default_fonts]="https://github.com/storytold/egui;f5025284445ea19c35f746d96fc0b75468b3f560;egui-%commit%/crates/epaint_default_fonts" # 0.37.0
[lightcraft-faces]="https://github.com/storytold/lightcraft;ea033fbe1c6dacdc7e1e99ee5a3e9fa0ce35d78c;lightcraft-%commit%/crates/faces" # 0.21.1
[naga]="https://github.com/gfx-rs/wgpu;b658cd09d1bbf66c65bd7cdcbd74647982ed9930;wgpu-%commit%/naga" # 30.0.2
[naga-types]="https://github.com/gfx-rs/wgpu;b658cd09d1bbf66c65bd7cdcbd74647982ed9930;wgpu-%commit%/naga-types" # 30.0.2
[vectorcraft-geom]="https://github.com/storytold/vectorcraft;6b3a6b8788ebcb420d69449199cbdf323888d27e;vectorcraft-%commit%/crates/geom" # 0.18.0
[vectorcraft-pathops]="https://github.com/storytold/vectorcraft;6b3a6b8788ebcb420d69449199cbdf323888d27e;vectorcraft-%commit%/crates/pathops" # 0.18.0
[wgpu]="https://github.com/gfx-rs/wgpu;b658cd09d1bbf66c65bd7cdcbd74647982ed9930;wgpu-%commit%/wgpu" # 30.0.2
[wgpu-core]="https://github.com/gfx-rs/wgpu;b658cd09d1bbf66c65bd7cdcbd74647982ed9930;wgpu-%commit%/wgpu-core" # 30.0.2
[wgpu-core-deps-apple]="https://github.com/gfx-rs/wgpu;b658cd09d1bbf66c65bd7cdcbd74647982ed9930;wgpu-%commit%/wgpu-core/platform-deps/apple" # 30.0.2
[wgpu-core-deps-emscripten]="https://github.com/gfx-rs/wgpu;b658cd09d1bbf66c65bd7cdcbd74647982ed9930;wgpu-%commit%/wgpu-core/platform-deps/emscripten" # 30.0.2
[wgpu-core-deps-wasm]="https://github.com/gfx-rs/wgpu;b658cd09d1bbf66c65bd7cdcbd74647982ed9930;wgpu-%commit%/wgpu-core/platform-deps/wasm" # 30.0.2
[wgpu-core-deps-windows-linux-android]="https://github.com/gfx-rs/wgpu;b658cd09d1bbf66c65bd7cdcbd74647982ed9930;wgpu-%commit%/wgpu-core/platform-deps/windows-linux-android" # 30.0.2
[wgpu-hal]="https://github.com/gfx-rs/wgpu;b658cd09d1bbf66c65bd7cdcbd74647982ed9930;wgpu-%commit%/wgpu-hal" # 30.0.2
[wgpu-naga-bridge]="https://github.com/gfx-rs/wgpu;b658cd09d1bbf66c65bd7cdcbd74647982ed9930;wgpu-%commit%/wgpu-naga-bridge" # 30.0.2
[wgpu-types]="https://github.com/gfx-rs/wgpu;b658cd09d1bbf66c65bd7cdcbd74647982ed9930;wgpu-%commit%/wgpu-types" # 30.0.2
[winit]="https://github.com/storytold/winit;a517b3846ee8457d84ee4975110bfda6797c44dc;winit-%commit%" # 0.30.13
[winprint]="https://github.com/storytold/winprint.rs;8ae097ef941b432b0e7671b1ec3a506800e65e57;winprint.rs-%commit%" # 0.2.1
)

DISABLED_CRATES="
repixel-0.6.0
repixel-cli-0.6.0
repixel-core-0.6.0
repixel-engine-0.6.0
repixel-enhancement-0.6.0
repixel-faces-0.6.0
repixel-image-io-0.6.0
repixel-inference-0.6.0
repixel-tiling-0.6.0
repixel-ui-egui-0.6.0
repixel-upscale-burn-0.6.0
repixel-upscale-candle-0.6.0
repixel-upscale-diffusion-0.6.0
xtask-0.6.0
"

# From "./convert-cargo-lock.sh 0.6.0 0.6.0"
CRATES="
accelerate-src-0.3.2
accesskit-0.25.2
addr2line-0.27.1
adler2-2.0.1
aead-0.5.2
aead-0.6.1
aegis-0.9.22
aes-0.8.4
aes-0.9.4
aes-gcm-0.10.3
ahash-0.8.13
aho-corasick-1.1.5
aligned-0.4.3
aligned-vec-0.6.4
allocator-api2-0.2.21
allocator-api2-0.4.0
alloc-no-stdlib-2.0.4
alloc-no-stdlib-3.0.0
alloc-stdlib-0.2.4
alloc-stdlib-0.3.0
ambient-authority-0.0.2
android-activity-0.6.1
android-properties-0.2.2
android_system_properties-0.1.6
annotate-snippets-0.11.5
anstream-1.0.0
anstyle-1.0.14
anstyle-parse-1.0.0
anstyle-query-1.1.5
anstyle-wincon-3.0.11
antithesis_sdk-0.3.0
anyhow-1.0.105
apple-native-keyring-store-1.0.3
arbitrary-1.5.0
arc-swap-1.9.5
arg_enum_proc_macro-0.3.4
argon2-0.6.0
aristo-0.4.1
aristo-macros-0.4.1
arrayref-0.3.9
arrayvec-0.7.8
ash-0.38.0+1.3.281
as-raw-xcb-connection-1.0.1
as-slice-0.2.1
assoc-0.1.3
async-broadcast-0.7.2
async-channel-2.5.0
async-executor-1.14.1
async-io-2.6.0
async-lock-3.5.0
async-process-2.5.0
async-recursion-1.2.0
async-signal-0.2.14
async-task-4.7.1
async-trait-0.1.92
atomic_float-1.1.0
atomic-waker-1.1.2
autocfg-1.5.1
av1-grain-0.2.5
avif-serialize-0.8.9
av-scenechange-0.14.1
awint-0.19.0
awint_core-0.19.0
awint_dag-0.19.0
awint_ext-0.19.0
awint_internals-0.19.0
awint_macro_internals-0.19.0
awint_macros-0.19.0
aws-lc-rs-1.19.0
aws-lc-sys-0.47.0
backtrace-0.3.77
base64-0.13.1
base64-0.22.1
base64-0.23.1
base64ct-1.8.3
bigdecimal-0.4.11
bindgen-0.69.5
bindgen-0.72.1
bit_field-0.10.4
bitflags-1.3.2
bitflags-2.13.2
bit-set-0.10.0
bit-set-0.11.1
bit-set-0.8.0
bitstream-io-4.10.0
bit-vec-0.10.2
bit-vec-0.8.0
bit-vec-0.9.1
bitvec-1.1.1
blake2-0.11.0
block-0.1.6
block2-0.5.1
block2-0.6.2
block-buffer-0.10.4
block-buffer-0.12.1
blocking-1.7.0
block-padding-0.4.2
bon-3.10.3
bon-macros-3.10.3
borsh-1.8.1
borsh-derive-1.8.1
branches-0.4.6
brotli-decompressor-5.0.3
brotli-decompressor-6.4.0
buildid-1.1.0
built-0.8.1
bumpalo-3.20.4
burn-0.22.1
burn-autodiff-0.22.1
burn-backend-0.22.1
burn-backend-extension-0.22.1
burn-core-0.22.1
burn-cpu-0.22.1
burn-cubecl-0.22.1
burn-cubecl-fusion-0.22.1
burn-cuda-0.22.1
burn-derive-0.22.1
burn-dispatch-0.22.1
burn-einsum-0.22.1
burn-flex-0.22.1
burn-fusion-0.22.1
burn-ir-0.22.1
burn-linalg-0.22.1
burn-ndarray-0.22.1
burn-nn-0.22.1
burn-optim-0.22.1
burn-pack-0.22.1
burn-remote-0.22.1
burn-rocm-0.22.1
burn-router-0.22.1
burn-signal-0.22.1
burn-std-0.22.1
burn-store-0.22.1
burn-tch-0.22.1
burn-tensor-0.22.1
burn-vision-0.22.1
burn-wgpu-0.22.1
bytemuck-1.25.2
bytemuck_derive-1.12.1
byteorder-1.5.0
byteorder-lite-0.1.0
bytes-1.12.2
bzip2-0.4.4
bzip2-0.6.1
bzip2-sys-0.1.13+1.0.8
calendrical_calculations-0.2.4
calloop-0.13.0
candle-core-0.11.1
candle-metal-kernels-0.11.1
candle-nn-0.11.1
cap-primitives-4.0.3
castaway-0.2.4
cbc-0.2.1
cc-1.11.3
cexpr-0.6.0
cfg_aliases-0.2.2
cfg_block-0.1.1
cfg-expr-0.20.11
cfg-if-1.0.5
cgl-0.3.2
chacha20-0.10.2
chacha20poly1305-0.11.0
chrono-0.4.45
ciborium-0.2.2
ciborium-io-0.2.2
ciborium-ll-0.2.2
cipher-0.4.4
cipher-0.5.2
clang-sys-1.9.1
clap-4.6.9
clap_builder-4.6.7
clap_derive-4.6.9
clap_lex-1.1.2
cmake-0.1.58
cmov-0.5.4
cmpv2-0.2.0
cms-0.2.3
cobs-0.3.0
codespan-reporting-0.13.1
color-0.3.3
colorchoice-1.0.5
colored-3.1.1
color_quant-1.1.0
combine-4.6.9
compact_str-0.9.1
concurrent-queue-2.5.0
constant_time_eq-0.1.5
constant_time_eq-0.6.1
constcat-0.6.1
const_fn-0.4.12
const-oid-0.10.3
const-oid-0.9.6
const-random-0.1.20
const-random-macro-0.1.18
convert_case-0.10.0
convert_case-0.11.0
cookie-factory-0.3.3
core_detect-1.0.0
core-foundation-0.10.1
core-foundation-0.9.4
core-foundation-sys-0.8.7
core-graphics-0.23.2
core-graphics2-0.6.1
core-graphics-types-0.1.3
core_maths-0.1.1
cpubits-0.1.1
cpufeatures-0.2.17
cpufeatures-0.3.1
crc32c-0.6.9
crc32fast-1.5.6
critical-section-1.2.0
crmf-0.2.0
crossbeam-channel-0.5.17
crossbeam-deque-0.8.8
crossbeam-epoch-0.9.21
crossbeam-utils-0.8.23
crunchy-0.2.4
crypto-common-0.1.7
crypto-common-0.2.2
ctr-0.9.2
ctutils-0.4.8
cubecl-0.11.4
cubecl-common-0.11.4
cubecl-core-0.11.4
cubecl-cpp-0.11.4
cubecl-cpu-0.11.4
cubecl-cuda-0.11.4
cubecl-environment-0.11.4
cubecl-hip-0.11.4
cubecl-hip-sys-7.14.6085002
cubecl-ir-0.11.4
cubecl-llvm-0.11.4
cubecl-macros-0.11.4
cubecl-macros-internal-0.11.4
cubecl-metal-0.11.4
cubecl-monitoring-0.11.4
cubecl-opt-0.11.4
cubecl-runtime-0.11.4
cubecl-server-0.11.4
cubecl-spirv-0.11.4
cubecl-std-0.11.4
cubecl-wgpu-0.11.4
cubecl-zspace-0.11.4
cubek-0.3.1
cubek-attention-0.3.1
cubek-convolution-0.3.1
cubek-fft-0.3.1
cubek-interpolate-0.3.1
cubek-matmul-0.3.1
cubek-pool-0.3.1
cubek-quant-0.3.1
cubek-random-0.3.1
cubek-reduce-0.3.1
cubek-std-0.3.1
cubek-tile-0.3.1
cudarc-0.19.10
cursor-icon-1.2.0
daachorse-3.0.3
darling-0.20.11
darling-0.21.3
darling-0.24.1
darling_core-0.20.11
darling_core-0.21.3
darling_core-0.24.1
darling_macro-0.20.11
darling_macro-0.21.3
darling_macro-0.24.1
dary_heap-0.3.9
data-encoding-2.11.1
data-url-0.3.2
der-0.7.10
deranged-0.5.9
der_derive-0.7.3
derive_builder-0.20.2
derive_builder_core-0.20.2
derive_builder_macro-0.20.2
derive_more-2.1.1
derive_more-impl-2.1.1
derive-new-0.7.0
digest-0.10.7
digest-0.11.3
dirs-6.0.0
dirs-7.0.0
dirs-sys-0.5.0
dispatch-0.2.0
dispatch2-0.3.1
displaydoc-0.2.7
dlib-0.5.3
document-features-0.2.12
downcast-rs-1.2.1
downcast-rs-2.0.2
dpi-0.1.2
drm-0.14.1
drm-0.15.0
drm-ffi-0.9.1
drm-fourcc-2.2.0
drm-sys-0.8.1
dunce-1.0.5
dyn-clone-1.0.20
dyn-stack-0.13.2
dyn-stack-macros-0.1.3
either-1.19.0
embassy-futures-0.1.2
embassy-time-0.5.1
embassy-time-driver-0.2.2
embedded-hal-0.2.7
embedded-hal-1.0.0
embedded-hal-async-1.0.0
embedded-io-0.4.0
embedded-io-0.6.1
encoding_rs-0.8.44
endi-1.1.1
enum-as-inner-0.6.1
enumflags2-0.7.12
enumflags2_derive-0.7.12
enumset-1.1.15
enumset_derive-0.15.1
env_filter-2.1.0
env_logger-0.11.12
equator-0.4.2
equator-macro-0.4.2
equivalent-1.0.3
errno-0.3.15
esaxx-rs-0.1.10
etcetera-0.11.0
euclid-0.22.14
event-listener-5.4.2
event-listener-strategy-0.5.4
exr-1.74.3
fallible-iterator-0.3.0
fancy-regex-0.17.0
fastbloom-0.14.1
fastrand-2.5.0
fax-0.2.7
fdeflate-0.3.7
fearless_simd-0.4.1
filetime-0.2.30
find-msvc-tools-0.1.15
fixed_decimal-0.7.3
flagset-0.4.7
flate2-1.1.11
float4-0.2.0
float8-0.7.0
float-cmp-0.9.0
float-ord-0.3.2
fmt-derive-0.1.2
fmt-derive-proc-0.1.2
fnv-1.0.7
foldhash-0.1.5
foldhash-0.2.0
fontique-0.11.1
font-types-0.12.7
foreign-types-0.5.0
foreign-types-macros-0.2.4
foreign-types-shared-0.3.1
form_urlencoded-1.2.3
fs4-1.1.0
fs_extra-1.3.0
fs-set-times-0.20.3
funty-2.0.0
futures-channel-0.3.34
futures-core-0.3.34
futures-io-0.3.34
futures-lite-2.6.1
futures-macro-0.3.34
futures-sink-0.3.34
futures-task-0.3.34
futures-util-0.3.34
gbm-0.18.0
gbm-sys-0.4.0
gemm-0.19.0
gemm-c32-0.19.0
gemm-c64-0.19.0
gemm-common-0.19.0
gemm-f16-0.19.0
gemm-f32-0.19.0
gemm-f64-0.19.0
genawaiter-0.99.1
genawaiter-macro-0.99.1
generator-0.8.12
generic-array-0.14.7
gethostname-1.1.0
getrandom-0.2.17
getrandom-0.3.4
getrandom-0.4.3
ghash-0.5.1
gif-0.14.2
gimli-0.34.0
gl-0.14.0
gl_generator-0.14.0
glifo-0.3.0
glob-0.3.4
gloo-timers-0.4.1
glow-0.17.0
glutin-0.32.3
glutin_egl_sys-0.7.1
glutin_glx_sys-0.6.1
glutin_wgl_sys-0.6.1
glutin-winit-0.5.0
gpu-allocator-0.28.0
guillotiere-0.7.0
h2-0.4.20
half-2.7.1
harfrust-0.12.0
harfrust-0.13.3
hashbrown-0.13.2
hashbrown-0.15.5
hashbrown-0.16.1
hashbrown-0.17.2
hayro-jpeg2000-0.3.5
heck-0.5.0
hermit-abi-0.5.3
hex-0.4.3
hi_sparse_bitset-0.10.1
hi_sparse_bitset-0.9.0
hkdf-0.13.0
hmac-0.12.1
hmac-0.13.0
home-0.5.12
http-1.5.0
httparse-1.10.1
http-body-1.1.0
http-body-util-0.1.5
hybrid-array-0.4.15
hyper-1.13.0
hyper-rustls-0.27.10
hyper-util-0.1.21
hypher-0.1.8
iana-time-zone-0.1.65
iana-time-zone-haiku-0.1.2
icu_calendar-2.3.0
icu_collator-2.3.1
icu_collator_data-2.3.0
icu_collections-2.3.0
icu_datetime-2.3.0
icu_decimal-2.3.0
icu_locale-2.3.1
icu_locale_core-2.3.0
icu_locale_data-2.3.0
icu_locale_fallback-2.3.0
icu_locale_fallback_data-2.3.0
icu_normalizer-2.3.0
icu_normalizer_data-2.3.0
icu_pattern-0.5.1
icu_plurals-2.3.0
icu_properties-2.3.0
icu_properties_data-2.3.0
icu_provider-2.3.1
icu_provider_adapters-2.3.0
icu_provider_blob-2.3.0
icu_time-2.3.0
ident_case-1.0.1
idna-1.1.0
idna_adapter-1.2.2
image-0.25.10
imagesize-0.15.0
image-webp-0.2.4
imgref-1.12.3
indexmap-2.14.2
inflections-1.1.1
inout-0.1.4
inout-0.2.6
internment-0.8.6
interpolate_name-0.2.4
intrusive-collections-0.9.7
inventory-0.3.25
io-extras-0.19.0
io-lifetimes-2.0.4
io-lifetimes-3.0.1
io-uring-0.7.16
ipnet-2.12.2
is_terminal_polyfill-1.70.2
itertools-0.12.1
itertools-0.13.0
itertools-0.14.0
itertools-0.15.0
itoa-1.0.19
jni-0.22.4
jni-macros-0.22.4
jni-sys-0.3.1
jni-sys-0.4.1
jni-sys-macros-0.4.1
jobserver-0.1.35
jpeg-encoder-0.6.1
js-sys-0.3.107
jxl-bitstream-1.1.0
jxl-coding-1.0.1
jxl-color-0.11.0
jxl-frame-0.13.3
jxl-grid-0.6.2
jxl-image-0.13.0
jxl-jbr-0.2.1
jxl-modular-0.11.3
jxl-oxide-0.12.6
jxl-oxide-common-1.0.0
jxl-render-0.12.4
jxl-threadpool-1.0.0
jxl-vardct-0.11.1
keyboard-types-0.8.3
keyring-4.2.0
keyring-core-1.1.0
khronos_api-3.1.0
khronos-egl-6.0.0
kurbo-0.13.1
lazycell-1.3.0
lazy_static-1.5.1
lebe-0.5.3
libbz2-rs-sys-0.2.7
libc-0.2.191
libfuzzer-sys-0.4.13
libloading-0.8.9
libloading-0.9.1
liblzma-0.4.9
liblzma-sys-0.4.9
libm-0.2.16
libredox-0.1.25
libspa-0.10.1
libspa-sys-0.10.1
libwayshot-xcap-0.3.3
linebender_resource_handle-0.1.1
linesweeper-0.5.0
linkme-0.3.38
linkme-impl-0.3.38
linux-raw-sys-0.12.1
linux-raw-sys-0.4.15
linux-raw-sys-0.9.4
litemap-0.8.3
litrs-1.1.0
llvm-sys-231.0.2
lock_api-0.4.14
log-0.4.35
loom-0.7.3
loop9-0.1.5
lru-slab-0.1.3
lzma-rust2-0.25.0
macerator-0.5.2
macerator-macros-0.3.2
macro_rules_attribute-0.2.3
macro_rules_attribute-proc_macro-0.2.3
matchers-0.2.0
matrixmultiply-0.3.11
maybe-owned-0.3.4
maybe-rayon-0.1.1
md-5-0.10.6
memchr-2.8.3
memmap2-0.9.12
memoffset-0.9.1
miette-7.6.0
miette-derive-7.6.0
mime-0.3.18
minimal-lexical-0.2.1
miniz_oxide-0.8.9
miniz_oxide-0.9.1
mio-1.2.5
moddef-0.3.0
monostate-0.1.18
monostate-impl-0.1.18
moxcms-0.8.1
muda-0.21.2
multiversion-0.8.1
multiversion-macros-0.8.1
multiversion_no_op-1.0.0
mutants-0.0.3
nb-0.1.3
nb-1.1.0
ndarray-0.16.1
ndarray-0.17.2
ndk-0.9.0
ndk-context-0.1.1
ndk-sys-0.6.0+11769913
new_debug_unreachable-1.0.6
nix-0.32.0
nohash-hasher-0.2.0
nom-7.1.3
nom-8.0.0
noop_proc_macro-0.3.0
no_std_io2-0.9.4
ntapi-0.4.3
nu-ansi-term-0.50.3
num-0.4.3
num-bigint-0.4.8
num-complex-0.4.6
num-conv-0.2.2
num_cpus-1.17.0
num-derive-0.4.2
num_enum-0.7.6
num_enum_derive-0.7.6
num-integer-0.1.47
num-iter-0.1.46
num-rational-0.4.2
num-traits-0.2.19
nvml-wrapper-0.13.0
nvml-wrapper-sys-0.10.0
objc2-0.5.3
objc2-0.6.5
objc2-app-kit-0.2.2
objc2-app-kit-0.3.2
objc2-avf-audio-0.3.2
objc2-av-foundation-0.3.2
objc2-cloud-kit-0.2.2
objc2-cloud-kit-0.3.2
objc2-contacts-0.2.2
objc2-core-audio-0.3.2
objc2-core-audio-types-0.3.2
objc2-core-data-0.2.2
objc2-core-data-0.3.2
objc2-core-foundation-0.3.2
objc2-core-graphics-0.3.2
objc2-core-image-0.2.2
objc2-core-image-0.3.2
objc2-core-location-0.2.2
objc2-core-media-0.3.2
objc2-core-text-0.3.2
objc2-core-video-0.3.2
objc2-encode-4.1.0
objc2-foundation-0.2.2
objc2-foundation-0.3.2
objc2-image-io-0.3.2
objc2-io-kit-0.3.2
objc2-io-surface-0.3.2
objc2-link-presentation-0.2.2
objc2-media-toolbox-0.3.2
objc2-metal-0.2.2
objc2-metal-0.3.2
objc2-open-directory-0.3.2
objc2-quartz-core-0.2.2
objc2-quartz-core-0.3.2
objc2-symbols-0.2.2
objc2-ui-kit-0.2.2
objc2-ui-kit-0.3.2
objc2-uniform-type-identifiers-0.2.2
objc2-user-notifications-0.2.2
objc-sys-0.3.5
object-0.40.0
once_cell-1.21.4
once_cell_polyfill-1.70.2
once_vec-0.4.0
oneshot-0.2.1
opaque-debug-0.3.1
openssl-probe-0.2.2
option-ext-0.2.0
orbclient-0.3.55
ordered-float-5.5.1
ordered-stream-0.2.0
owo-colors-3.5.0
pack1-1.1.0
parking-2.2.1
parking_lot-0.12.5
parking_lot_core-0.9.12
parlance-0.1.1
password-hash-0.4.2
password-hash-0.6.1
paste-1.0.15
pastey-0.1.1
pastey-0.2.3
pbkdf2-0.11.0
pem-3.0.6
pem-rfc7468-0.7.0
peniko-0.6.1
percent-encoding-2.3.2
phc-0.6.1
pico-args-0.5.0
pin-project-1.2.0
pin-project-internal-1.2.0
pin-project-lite-0.2.18
piper-0.2.5
pipewire-0.10.1
pipewire-sys-0.10.1
pkg-config-0.3.34
plain-0.2.3
pliron-0.19.0
pliron-derive-0.19.0
pliron-llvm-0.19.0
pliron-spirv-0.16.1+sdk-1.4.357.0
plist-1.10.4
png-0.17.16
png-0.18.1
polling-3.11.0
pollster-0.4.0
pollster-1.0.3
poly1305-0.9.1
polycool-0.4.0
polyval-0.6.2
portable-atomic-1.15.0
portable-atomic-util-0.2.8
postcard-1.2.0
potential_utf-0.1.6
powerfmt-0.2.1
ppmd-rust-1.5.2
ppv-lite86-0.2.21
presser-0.3.1
prettyplease-0.2.37
prettyplease-0.3.0
proc-macro2-1.0.107
proc-macro-crate-3.5.0
proc-macro-error-1.0.4
proc-macro-error-attr-1.0.4
profiling-1.0.18
profiling-procmacros-1.0.18
proptest-1.12.0
prost-0.14.6
prost-derive-0.14.6
pulp-0.22.3
pulp-wasm-simd-flag-0.1.1
pxfm-0.1.30
qoi-0.4.1
quick-error-1.2.3
quick-error-2.0.1
quick-xml-0.41.0
quick-xml-0.42.0
quinn-0.11.12
quinn-proto-0.11.19
quinn-udp-0.5.16
quote-1.0.47
radium-0.7.0
rand-0.10.4
rand-0.8.8
rand-0.9.5
rand_chacha-0.3.1
rand_chacha-0.9.0
rand_core-0.10.1
rand_core-0.6.4
rand_core-0.9.5
rand_distr-0.5.1
rand_distr-0.6.0
rand_pcg-0.10.3
rand_pcg-0.3.1
rand_xorshift-0.5.0
range-alloc-0.1.5
rapidhash-4.5.1
rav1e-0.8.1
ravif-0.13.0
raw-cpuid-11.6.0
rawpointer-0.2.1
raw-window-handle-0.6.2
raw-window-metal-1.1.0
rayon-1.12.0
rayon-cond-0.4.0
rayon-core-1.13.0
read-fonts-0.41.0
read-fonts-0.43.3
read-fonts-0.44.0
reborrow-0.5.5
recasting-0.2.3
redox_syscall-0.4.1
redox_syscall-0.5.18
redox_syscall-0.9.5
redox_users-0.5.3
r-efi-5.3.0
r-efi-6.0.0
regex-1.13.2
regex-automata-0.4.19
regex-lite-0.1.9
regex-syntax-0.8.12
renderdoc-sys-1.1.0
reqwest-0.13.5
resvg-0.48.1
rfd-0.17.2
rgb-0.8.53
ring-0.17.14
rmp-0.8.15
rmp-serde-1.3.1
roaring-0.11.5
roxmltree-0.21.2
rten-0.28.0
rten-base-0.28.0
rten-gemm-0.28.0
rten-onnx-0.28.0
rten-parallel-0.28.0
rten-shape-inference-0.28.0
rten-simd-0.28.0
rten-tensor-0.28.0
rten-vecmath-0.28.0
rustc_apfloat-0.2.3+llvm-462a31f5a5ab
rustc-demangle-0.1.28
rustc-hash-1.1.0
rustc-hash-2.1.3
rustc_version-0.4.1
rustc_version_runtime-0.3.0
rustix-0.38.44
rustix-1.1.6
rustix-linux-procfs-0.1.1
rustls-0.23.46
rustls-native-certs-0.8.5
rustls-pki-types-1.16.0
rustls-platform-verifier-0.7.1
rustls-platform-verifier-android-0.2.0
rustls-webpki-0.103.17
rustversion-1.0.23
rusty-fork-0.3.1
ruzstd-0.9.1
ryu-1.0.23
ryu-js-1.0.4
safe_arch-1.2.0
safetensors-0.3.3
safetensors-0.6.2
safetensors-0.8.0
same-file-1.0.6
sanitize-filename-0.6.0
schannel-0.1.30
scoped-tls-1.0.1
scopeguard-1.2.0
secret-service-5.2.0
security-framework-3.7.0
security-framework-sys-2.17.0
self_cell-1.3.0
semver-1.0.28
send_wrapper-0.6.0
seq-macro-0.3.6
serde-1.0.229
serde_bytes-0.11.19
serde_core-1.0.229
serde_derive-1.0.229
serde_json-1.0.154
serde_json_canonicalizer-0.3.2
serde_repr-0.1.21
serde_spanned-1.1.3
serde_urlencoded-0.7.1
sevenz-rust2-0.25.0
sha1-0.10.7
sha1_smol-1.0.1
sha2-0.10.9
sha2-0.11.1
sharded-slab-0.1.7
shlex-1.3.0
shlex-2.0.1
shuttle-0.8.1
signal-hook-registry-1.4.8
signature-2.2.0
sigstore-bundle-0.6.6
sigstore-crypto-0.6.6
sigstore-merkle-0.6.6
sigstore-rekor-0.6.6
sigstore-trust-root-0.6.6
sigstore-tsa-0.6.6
sigstore-types-0.6.6
sigstore-verify-0.6.6
simd-adler32-0.3.10
simd_cesu8-1.2.0
simd_helpers-0.1.1
simdutf8-0.1.5
simplecss-0.2.2
simsimd-6.5.16
siphasher-1.0.4
skrifa-0.44.0
skrifa-0.47.0
slab-0.4.12
slotmap-1.1.1
smallvec-1.16.6
smol_str-0.2.2
socket2-0.6.5
softaes-0.1.8
spin-0.12.3
spirv-0.4.0+sdk-1.4.341.0
spki-0.7.3
spm_precompiled-0.1.4
stable_deref_trait-1.2.1
static_assertions-1.1.0
strict-num-0.1.1
strsim-0.11.1
strum-0.26.3
strum-0.28.0
strum_macros-0.26.4
strum_macros-0.28.0
subtle-2.6.1
svgtypes-0.16.2
symlink-0.1.0
syn-1.0.109
syn-2.0.119
syn-3.0.10
sync_wrapper-1.0.2
synstructure-0.14.0
sysctl-0.6.0
sysinfo-0.39.6
sys-locale-0.3.2
system-configuration-0.7.0
system-configuration-sys-0.6.0
system-deps-7.0.8
tap-1.0.1
tar-0.4.46
target-features-0.1.6
target-lexicon-0.13.5
tch-0.22.0
tempfile-3.27.0
termcolor-1.4.1
textdistance-1.1.1
text_placeholder-0.5.1
thiserror-1.0.69
thiserror-2.0.21
thiserror-impl-1.0.69
thiserror-impl-2.0.21
thread_local-1.1.10
tiff-0.11.3
time-0.3.55
time-core-0.1.9
time-macros-0.2.32
tiny-keccak-2.0.2
tiny-skia-0.12.0
tiny-skia-path-0.12.0
tinystr-0.8.5
tinyvec-1.13.3
tls_codec-0.4.2
tls_codec_derive-0.4.2
tokenizers-0.23.2
tokio-1.54.1
tokio-macros-2.7.2
tokio-rustls-0.26.6
tokio-util-0.7.20
toml-1.2.2+spec-1.1.0
toml_datetime-1.1.3+spec-1.1.0
toml_edit-0.25.20+spec-1.1.0
toml_parser-1.1.6+spec-1.1.0
toml_writer-1.2.0+spec-1.1.0
torch-sys-0.22.0
tower-0.5.3
tower-http-0.6.11
tower-layer-0.3.3
tower-service-0.3.3
tracel-llvm-bundler-23.1.0-4
tracel-rspirv-0.16.1+sdk-1.4.357.0
tracing-0.1.44
tracing-appender-0.2.5
tracing-attributes-0.1.31
tracing-core-0.1.36
tracing-log-0.2.0
tracing-subscriber-0.3.23
triple_arena-0.15.1
try-lock-0.2.5
turso-0.8.4
turso_core-0.8.4
turso_ext-0.8.4
turso_macros-0.8.4
turso_parser-0.8.4
turso_sdk_kit-0.8.4
turso_sdk_kit_macros-0.8.4
turso_sync_engine-0.8.4
turso_sync_sdk_kit-0.8.4
twox-hash-2.1.5
tynm-0.2.0
typed-path-0.13.0
typeid-1.0.3
type-map-0.5.1
typenum-1.20.1
uds_windows-1.2.1
unarray-0.1.4
uncased-0.9.10
unicode-bidi-0.3.18
unicode-bidi-mirroring-0.4.0
unicode_categories-0.1.1
unicode-general-category-1.1.0
unicode-ident-1.0.27
unicode-linebreak-0.1.5
unicode-normalization-alignments-0.1.12
unicode-properties-0.1.5
unicode-segmentation-1.13.3
unicode-width-0.1.14
unicode-width-0.2.3
unicode-xid-0.2.6
universal-hash-0.5.1
universal-hash-0.6.1
unsynn-0.3.0
untrusted-0.7.1
untrusted-0.9.0
ureq-2.12.1
ureq-3.5.2
ureq-proto-0.7.1
url-2.5.9
usvg-0.48.1
utf16_iter-1.1.0
utf8-chars-3.0.7
utf8_iter-1.1.0
utf8parse-0.2.2
utf8-zero-0.8.1
utf_types-1.0.0
uuid-1.29.3
valuable-0.1.1
variadics_please-2.0.0
vello_common-0.2.0
vello_cpu-0.2.0
verifysign-1.1.2
version_check-0.9.5
version-compare-0.2.1
v_frame-0.3.9
void-1.0.2
wait-timeout-0.2.1
walkdir-2.5.1
want-0.3.2
wasi-0.11.1+wasi-snapshot-preview1
wasip2-1.0.4+wasi-0.2.12
wasm-bindgen-0.2.130
wasm-bindgen-futures-0.4.80
wasm-bindgen-macro-0.2.130
wasm-bindgen-macro-support-0.2.130
wasm-bindgen-shared-0.2.130
wayland-backend-0.3.17
wayland-client-0.31.15
wayland-protocols-0.32.13
wayland-protocols-wlr-0.3.12
wayland-scanner-0.31.11
wayland-server-0.31.14
wayland-sys-0.31.11
webpki-root-certs-1.0.12
webpki-roots-0.26.11
webpki-roots-1.0.12
web-sys-0.3.107
web-time-1.1.0
weezl-0.1.12
which-4.4.2
wide-1.7.1
widestring-1.2.1
winapi-0.3.9
winapi-i686-pc-windows-gnu-0.4.0
winapi-util-0.1.11
winapi-x86_64-pc-windows-gnu-0.4.0
windows-0.62.2
windows_aarch64_gnullvm-0.52.6
windows_aarch64_gnullvm-0.53.1
windows_aarch64_msvc-0.52.6
windows_aarch64_msvc-0.53.1
windows-collections-0.3.2
windows-core-0.100.0
windows-core-0.62.2
windows-future-0.3.2
windows_i686_gnu-0.52.6
windows_i686_gnu-0.53.1
windows_i686_gnullvm-0.52.6
windows_i686_gnullvm-0.53.1
windows_i686_msvc-0.52.6
windows_i686_msvc-0.53.1
windows-implement-0.100.0
windows-implement-0.60.2
windows-interface-0.100.0
windows-interface-0.59.3
windows-link-0.100.0
windows-link-0.2.1
windows-native-keyring-store-1.1.0
windows-numerics-0.3.1
windows-registry-0.6.1
windows-result-0.100.0
windows-result-0.4.1
windows-strings-0.100.0
windows-strings-0.5.1
windows-sys-0.52.0
windows-sys-0.59.0
windows-sys-0.60.2
windows-sys-0.61.2
windows-targets-0.52.6
windows-targets-0.53.5
windows-threading-0.2.1
windows_x86_64_gnu-0.52.6
windows_x86_64_gnu-0.53.1
windows_x86_64_gnullvm-0.52.6
windows_x86_64_gnullvm-0.53.1
windows_x86_64_msvc-0.52.6
windows_x86_64_msvc-0.53.1
winnow-1.0.5
winreg-0.55.0
winresource-0.1.34
winsafe-0.0.29
winx-0.36.4
wit-bindgen-0.57.1
wrapcenum-derive-0.4.1
write16-1.0.0
writeable-0.6.4
wyz-0.5.1
x11-dl-2.21.0
x11rb-0.13.2
x11rb-protocol-0.13.2
x509-cert-0.2.5
x509-tsp-0.1.0
xattr-1.7.0
xcap-0.9.8
xcb-1.7.1
xkbcommon-dl-0.4.2
xkeysym-0.2.1
xml-1.4.0
xml-rs-0.8.29
xxhash-rust-0.8.21
y4m-0.8.0
yeslogic-fontconfig-sys-6.0.1
yoke-0.8.4
yoke-derive-0.8.4
zbus-5.19.0
zbus_macros-5.19.0
zbus_names-4.3.5
zbus-secret-service-keyring-store-1.0.1
zcheapstr-1.4.0
zerocopy-0.8.64
zerocopy-derive-0.8.64
zerofrom-0.1.8
zerofrom-derive-0.1.8
zeroize-1.9.2
zeroize_derive-1.5.0
zerotrie-0.2.5
zerovec-0.11.9
zerovec-derive-0.11.7
zip-0.6.6
zip-9.8.2
zlib-rs-0.6.9
zmij-1.0.23
zstd-0.11.2+zstd.1.5.2
zstd-safe-5.0.2+zstd.1.5.2
zstd-sys-2.2.0+zstd.1.6.0
zune-core-0.5.3
zune-inflate-0.2.54
zune-jpeg-0.5.15
zune-jpegxl-0.5.2
zvariant-5.15.1
zvariant_derive-5.15.1
zvariant_utils-4.2.0
"

CHKL_TIMESTAMPS=(
	"dev-libs/wayland-9999"
	"media-libs/fontconfig-9999"
	"media-libs/freetype-9999"
	"media-libs/libglvnd-9999"
	"media-libs/mesa-9999"
	"sys-apps/dbus-9999"
	"x11-libs/libX11-9999"
	"x11-libs/libxcb-9999"
	"x11-libs/libXcursor-9999"
	"x11-libs/libxkbcommon-9999"
)

inherit cargo cflags-hardened chkl edo lcnr rust rustflags-hardened xdg

if [[ "${PV}" =~ "9999" ]] ; then
	EGIT_BRANCH="main"
	EGIT_CHECKOUT_DIR="${WORKDIR}/${P}"
	EGIT_REPO_URI="https://github.com/juansebsol/re-pixel.git"
	FALLBACK_COMMIT="b1520a0ef37cd0639e32545193969842ff9743d2"
	if [[ -n "${FALLBACK_COMMIT}" ]] ; then
		IUSE+=" fallback-commit"
	fi
	inherit git-r3
	S="${WORKDIR}/${P}"
else
	KEYWORDS="~amd64 ~arm64"
	S="${WORKDIR}/${MY_PN}-${PV}"
	SRC_URI+="
https://github.com/juansebsol/re-pixel/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz
	"
fi
SRC_URI+="
$(cargo_crate_uris ${CRATES})
"

DESCRIPTION="RePixel is an open-source desktop application for AI image upscaling, enhancement and restoration, written in Rust"
HOMEPAGE="
	https://github.com/juansebsol/re-pixel
"
CARGO_CRATE_LICENSES="
	(
		all-rights-reserved
		Apache-2.0
	)
	(
		all-rights-reserved
		MIT
	)
	0BSD
	Apache-2.0
	Apache-2.0-with-LLVM-exceptions
	APSL-2
	Boost-1.0
	BSD
	BSD-2
	CC0-1.0
	CC-BY-3.0
	CDLA-Permissive-2.0
	custom
	GPL-2+
	GPL-3+
	icu
	ISC
	LGPL-2.1+
	MIT
	MIT-0
	MPL-2.0
	public-domain
	Unicode-3.0
	Unicode-DFS-2016
	ZLIB
	|| (
		Apache-2.0
		GPL-2
	)
"
# 0BSD, GPL-2+, GPL-3+, LGPL-2.1+, public-domain,  - ./cargo_home/gentoo/liblzma-sys-0.4.9/xz/COPYING
# ( all-rights-reserved Apache-2.0 ), Apache-2.0, BSD, ISC, MIT, MIT-0, || ( Apache-2.0 ISC ), || ( Apache-2.0 ISC MIT ), || ( Apache-2.0 ISC MIT-0 ) - ./cargo_home/gentoo/aws-lc-sys-0.47.0/LICENSE
# ( all-rights-reserved MIT ) - ./cargo_home/gentoo/uds_windows-1.2.1/LICENSE
# APSL-2 - ./cargo_home/gentoo/security-framework-3.7.0/THIRD_PARTY
# CC-BY-3.0 - ./cargo_home/gentoo/crossbeam-channel-0.5.17/LICENSE-THIRD-PARTY
# CDLA-Permissive-2.0 - ./cargo_home/gentoo/webpki-roots-1.0.12/LICENSE
# custom - ./craft-libs-5c5e0d52c387c0a4ae2908a07e476d7584f60362/crates/text/assets/spell/LICENSE-SCOWL.txt
# custom - ./cargo_home/gentoo/harfrust-0.12.0/src/hb/unicode_emoji_table.rs, https://www.unicode.org/terms_of_use.html
# GPL-2 - ./cargo_home/gentoo/liblzma-sys-0.4.9/xz/COPYING.GPLv2
# GPL-3 - ./cargo_home/gentoo/liblzma-sys-0.4.9/xz/COPYING.GPLv3
# LGPL-2.1 - ./cargo_home/gentoo/liblzma-sys-0.4.9/xz/COPYING.LGPLv2.1
# icu, Unicode-3.0 - ./cargo_home/gentoo/icu_time-2.3.0/src/third_party.rs
# MPL-2.0 - ./cargo_home/gentoo/option-ext-0.2.0/LICENSE.txt
# unicode - ./cargo_home/gentoo/harfrust-0.12.0/src/hb/unicode_emoji_table.rs
# Unicode-3.0 - ./cargo_home/gentoo/unicode-properties-0.1.5/LICENSE-UNICODE
# Unicode-DFS-2016 - ./cargo_home/gentoo/regex-syntax-0.8.12/src/unicode_tables/LICENSE-UNICODE
# || ( Apache-2.0 GPL-2 ) - ./cargo_home/gentoo/self_cell-1.3.0/README.md
# The distro's Apache-2.0 license template does not have all rights reserved.
# The distro's MIT license template does not have all rights reserved.
# The distro's unicode template is not updated so custom used instead for https://www.unicode.org/terms_of_use.html.
LICENSE="
	${CARGO_CRATE_LICENSES}
	|| (
		Apache-2.0
		MIT
	)
"
RESTRICT="mirror" # Speed up downloads
SLOT="0"
IUSE+="
${CPU_FLAGS_X86[@]}
doc wayland X
ebuild_revision_1
"
RDEPEND+="
	>=dev-libs/wayland-${WAYLAND_PV}:=
	>=media-libs/fontconfig-${FONTCONFIG_PV}:=
	>=media-libs/freetype-${FREETYPE_PV}:=
	>=media-libs/libglvnd-${LIBGLVND_PV}:=
	>=media-libs/mesa-${MESA_PV}:=
	>=sys-apps/dbus-${DBUS_PV}:=
	>=sys-libs/glibc-${GLIBC_PV}:=
	>=x11-libs/libX11-${LIBX11_PV}:=
	>=x11-libs/libxcb-${LIBXCB_PV}:=
	>=x11-libs/libXcursor-${LIBXCURSOR_PV}:=
	>=x11-libs/libXi-${LIBXI_PV}:=
	>=x11-libs/libxkbcommon-${LIBXKBCOMMON_PV}:=[wayland?,X?]
	>=x11-libs/libXrandr-${LIBXRANDR_PV}:=
	dev-libs/appstream:=
	dev-util/desktop-file-utils:=

"
DEPEND+="
	${RDEPEND}
"
BDEPEND+="
	virtual/pkgconfig:*
	|| (
		dev-lang/rust:${RUST_PV}
		dev-lang/rust-bin:${RUST_PV}
	)
"
DOCS=(
	"README.md"
)

pkg_setup() {
	rust_pkg_setup
}

src_unpack() {
	if [[ "${PV}" =~ "9999" ]] ; then
		if in_iuse fallback-commit && use fallback-commit ; then
			EGIT_COMMIT="${FALLBACK_COMMIT}"
		fi
		git-r3_src_unpack
	else
		unpack ${A}
	fi
#	die
	local actual_checksum=$(sha512sum "${S}/Cargo.lock" | cut -f 1 -d " ")
	local expected_checksum="${CARGO_LOCK_CHECKSUM}"
	if [[ "${actual_checksum}" != "${expected_checksum}" ]] ; then
eerror "Update CRATES, GIT_CRATES, CARGO_LOCK_CHECKSUM"
eerror "Actual Cargo.lock checksum:  ${actual_checksum}"
eerror "Expected Cargo.lock checksum:  ${expected_checksum}"
		die
	fi
	cargo_src_unpack
	cp -aT \
		"${FILESDIR}/${PV}"* \
		"${S}" \
		|| die
}

# This function is partially AI generated.
src_prepare() {
	default

	local EGUI="${WORKDIR}/egui-${EGUI_COMMIT}"
	local WINIT="${WORKDIR}/winit-${WINIT_COMMIT}"
	local WGPU="${WORKDIR}/wgpu-${WGPU_COMMIT}"

	# Point every iced git patch at the unpacked tree (package → subdir).
	# Keys must match [patch.crates-io] names.
	local -A _PATHS=(
		[ecolor]="${EGUI}/crates/ecolor" # 0.37.0
		[eframe]="${EGUI}/crates/eframe"
		[egui]="${EGUI}/crates/egui"
		[egui_demo_lib]="${EGUI}/crates/egui_demo_lib"
		[egui_extras]="${EGUI}/crates/egui_extras"
		[egui_glow]="${EGUI}/crates/egui_glow"
		[egui_inspection]="${EGUI}/crates/egui_inspection"
		[egui_kittest]="${EGUI}/crates/egui_kittest"
		[egui_system_font_provider]="${EGUI}/crates/egui_system_font_provider"
		[egui-wgpu]="${EGUI}/crates/egui-wgpu"
		[egui-winit]="${EGUI}/crates/egui-winit"
		[emath]="${EGUI}/crates/emath"
		[epaint]="${EGUI}/crates/epaint"
		[epaint_default_fonts]="${EGUI}/crates/epaint_default_fonts"
		[winit]="${WINIT}"
		[wgpu]="${WGPU}/wgpu"
	)

	local pkg
	for pkg in "${!_PATHS[@]}"; do
		[[ -f ${_PATHS[${pkg}]}/Cargo.toml ]] || die "missing ${_PATHS[${pkg}]}"
		# Match the git form used in Cargo.toml (with or without trailing #rev).
		sed -i \
			-e "s|^${pkg} = { git = \"https://github.com/storytold/egui.git\".*$|${pkg} = { path = \"${_PATHS[${pkg}]}\" }|" \
			-e "s|^${pkg} = { git = \"https://github.com/storytold/winit.git\".*$|${pkg} = { path = \"${_PATHS[${pkg}]}\" }|" \
			-e "s|^${pkg} = { git = \"https://github.com/gfx-rs/wgpu\".*$|${pkg} = { path = \"${_PATHS[${pkg}]}\" }|" \
			"${S}/Cargo.toml" \
			"${WORKDIR}/craft-ai-integrations-${CRAFT_AI_INTEGRATIONS_COMMIT}/Cargo.toml" \
			"${WORKDIR}/craft-ai-integrations-${CRAFT_AI_INTEGRATIONS_COMMIT}/consumer-smoke/Cargo.toml" \
			"${WORKDIR}/craft-libs-${CRAFT_LIBS_COMMIT}/Cargo.toml" \
			"${WORKDIR}/lightcraft-${LIGHTCRAFT_COMMIT}/Cargo.toml" \
			"${WORKDIR}/vectorcraft-${VECTORCRAFT_COMMIT}/Cargo.toml" \
			|| die
	done

	einfo "patch.crates-io after rewrite:"
	sed -n '/^\[patch\.crates-io\]/,/^\[/{p}' "${S}/Cargo.toml" || true
}

src_configure() {
	chkl_check_many_timestamps
	export CARGO_TERM_VERBOSE="true"

	cflags-hardened_append							# For *-sys crates
	rustflags-hardened_append						# For CET/Retpoline, int overflow mitigation

	export RUSTFLAGS

	cargo_src_configure
}

src_compile() {
	cd "${S}" || die
	cargo_src_compile -p "repixel" -p "repixel-cli"
}

src_install() {
	local app_id="io.github.juansebsol.repixel"
	exeinto "/usr/bin"
	doexe "target/release/repixel"
	doexe "target/release/repixel-cli"

	insinto "/usr/share/metainfo"
	local date=$(date -u "+%F")
	sed \
		-e "s/@VERSION@/${PV}/g" \
		-e "s/@DATE@/${date}/g" \
		"packaging/linux/${app_id}.metainfo.xml.in" \
			> \
		"${T}/${app_id}.metainfo.xml" \
		|| die
	doins "${T}/${app_id}.metainfo.xml"

	insinto "/usr/share/applications"
	doins "packaging/linux/${app_id}.desktop"

	insinto "/usr/share/icons"
	doins -r "assets/app-icon/hicolor"

	use doc && einstalldocs
	docinto "licenses"
	dodoc "ATTRIBUTION.md"
	dodoc "LICENSE-APACHE"
	dodoc "LICENSE-MIT"
	dodoc "NOTICE"

	# Copy all the licenses, copyright notices, readmes
        LCNR_SOURCE="${WORKDIR}/cargo_home/gentoo"
        LCNR_TAG="third_party"
	lcnr_install_files
}

# OILEDMACHINE-OVERLAY-META:  INDEPENDENTLY-CREATED-EBUILD
# OILEDMACHINE-OVERLAY-TEST:  PASSED 0.6.0 (20261227)
