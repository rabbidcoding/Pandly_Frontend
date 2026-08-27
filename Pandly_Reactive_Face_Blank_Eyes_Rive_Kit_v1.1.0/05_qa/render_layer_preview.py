#!/usr/bin/env python3
"""Render the default layer stack using MANIFEST registration data."""

from __future__ import annotations

import json
from pathlib import Path

from PIL import Image


ROOT = Path(__file__).resolve().parents[1]
MANIFEST_PATH = ROOT / "04_rive" / "MANIFEST.json"
OUTPUT = ROOT / "05_qa" / "reconstructed_layers_preview.png"


def paste_registered(
    canvas: Image.Image,
    source: Image.Image,
    source_bbox: dict[str, float],
    target_bbox: dict[str, float],
    fit_mode: str,
) -> None:
    source_crop = source.crop(
        (
            round(source_bbox["x"]),
            round(source_bbox["y"]),
            round(source_bbox["x"] + source_bbox["w"]),
            round(source_bbox["y"] + source_bbox["h"]),
        )
    )
    target_width = round(target_bbox["w"])
    target_height = round(target_bbox["h"])
    target_x = round(target_bbox["x"])
    target_y = round(target_bbox["y"])

    if fit_mode == "stretch":
        resized = source_crop.resize((target_width, target_height), Image.Resampling.LANCZOS)
        canvas.alpha_composite(resized, (target_x, target_y))
        return

    scale = min(target_width / source_crop.width, target_height / source_crop.height)
    resized_width = max(1, round(source_crop.width * scale))
    resized_height = max(1, round(source_crop.height * scale))
    resized = source_crop.resize((resized_width, resized_height), Image.Resampling.LANCZOS)
    offset_x = target_x + (target_width - resized_width) // 2
    offset_y = target_y + (target_height - resized_height) // 2
    canvas.alpha_composite(resized, (offset_x, offset_y))


def main() -> int:
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    artboard = manifest["artboard"]
    canvas = Image.new("RGBA", (artboard["width"], artboard["height"]), (0, 0, 0, 0))

    for layer in sorted(manifest["layers"], key=lambda item: item["z"]):
        if layer.get("enabled_by_default", True) is False:
            continue
        source_path = (MANIFEST_PATH.parent / layer["file"]).resolve()
        with Image.open(source_path).convert("RGBA") as source:
            paste_registered(
                canvas,
                source,
                layer["source_bbox"],
                layer["target_bbox"],
                layer["fit_mode"],
            )

    canvas.save(OUTPUT)
    print(f"Wrote {OUTPUT.relative_to(ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

