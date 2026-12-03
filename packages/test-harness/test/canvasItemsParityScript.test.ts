// @vitest-environment node
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { expect, it } from "vitest";

it("skips canvas-items parity when the sibling builder is absent", () => {
  const script = fileURLToPath(
    new URL("../../../scripts/test-canvas-items-parity.sh", import.meta.url),
  );
  const result = spawnSync("bash", [script], {
    encoding: "utf8",
    env: {
      ...process.env,
      GSW_CANVAS_ITEMS_PARITY_OUT: ".local/canvas-items-parity",
      SCENE_WEB_SCENEWIRE_ROOT: script,
    },
  });
  expect(result.status, result.stderr).toBe(0);
  expect(result.stderr).toBe("");
  expect(result.stdout.trimEnd().split("\n")).toEqual([
    expect.stringMatching(
      /^Skipping canvas-items parity: .*build script not found/,
    ),
  ]);
});
