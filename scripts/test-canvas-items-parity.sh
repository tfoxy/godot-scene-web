#!/usr/bin/env bash
# Build the sibling's canvas-items test wasm and compare the Rust and TypeScript executors.
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$ROOT"
SCENEWIRE_ROOT="${SCENE_WEB_SCENEWIRE_ROOT:-$ROOT/../godot-scenewire}"
BUILD="$SCENEWIRE_ROOT/packages/canvas-rs/rust-prototype/scripts/build-canvas-items-test.sh"
if [[ ! -f "$BUILD" ]]; then
	printf 'Skipping canvas-items parity: build script not found at %s\n' "$BUILD"
	exit 0
fi

# Keep wasm and Cargo target output separate from direct Vitest runs.
OUT="${GSW_CANVAS_ITEMS_PARITY_OUT:-$ROOT/artifacts/canvas-items-parity}"
export GSW_CANVAS_ITEMS_PIXEL=1
export GSW_CANVAS_ITEMS_OUT="$OUT/wasm"
export GSW_CANVAS_ITEMS_TARGET="$OUT/target"
unset GSW_CANVAS_ITEMS_WASM
exec "$SCRIPT_DIR/heavy.sh" test:canvas-items-parity -- mise exec -- \
	pnpm exec vitest run --no-file-parallelism packages/test-harness/test/canvasItemsRustPixel.test.ts
