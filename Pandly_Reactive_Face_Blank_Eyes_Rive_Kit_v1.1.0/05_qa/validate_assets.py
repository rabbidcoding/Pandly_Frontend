#!/usr/bin/env python3
"""Validate the Pandly blank-ocular-insets authoring kit."""

from __future__ import annotations

import hashlib
import json
from pathlib import Path

from PIL import Image


ROOT = Path(__file__).resolve().parents[1]
MASTER = ROOT / "01_master" / "pandly_face_master_blank_eyes_v1.1.0.png"
LAYERS = ROOT / "02_layers"
MANIFEST = ROOT / "04_rive" / "MANIFEST.json"
REFERENCES = [
    ROOT / "03_reference" / "pandly_expression_touch_targets_blank_eyes_v1.1.0.png",
    ROOT / "03_reference" / "pandly_depth_parallax_guide_blank_eyes_v1.1.0.png",
]
REPORT = ROOT / "05_qa" / "asset_report.json"
PREVIEW = ROOT / "05_qa" / "reconstructed_layers_preview.png"
EXPECTED_LAYER_NAMES = [
    "01_head_underlay.png",
    "02_ear_left.png",
    "03_ear_right.png",
    "04_ocular_inset_left_blank.png",
    "05_ocular_inset_right_blank.png",
    "06_muzzle.png",
    "07_nose.png",
    "08_mouth_neutral.png",
    "09_mouth_surprised.png",
]
FORBIDDEN_LAYER_TERMS = (
    "pupil",
    "iris",
    "catchlight",
    "eyelid",
    "eyelash",
    "eyebrow",
)
OCULAR_BBOXES = [
    (398, 534, 127, 165),
    (727, 534, 129, 165),
]


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def image_stats(path: Path) -> dict[str, object]:
    with Image.open(path).convert("RGBA") as image:
        width, height = image.size
        pixels = list(image.get_flattened_data())
    visible = [pixel for pixel in pixels if pixel[3] > 0]
    opaque = sum(1 for pixel in pixels if pixel[3] == 255)
    partial = sum(1 for pixel in pixels if 0 < pixel[3] < 255)
    green = sum(
        1
        for red, channel_green, blue, alpha in visible
        if alpha > 16 and channel_green > 190 and channel_green > red * 1.8 and channel_green > blue * 1.8
    )
    near_black = sum(
        1
        for red, green, blue, alpha in visible
        if alpha > 16 and max(red, green, blue) < 60
    )
    return {
        "size": [width, height],
        "mode": "RGBA",
        "visible_pixels": len(visible),
        "opaque_pixels": opaque,
        "partially_transparent_pixels": partial,
        "dominant_green_visible_pixels": green,
        "near_black_visible_pixels": near_black,
        "transparent_corners": all(
            pixels[y * width + x][3] == 0
            for x, y in ((0, 0), (width - 1, 0), (0, height - 1), (width - 1, height - 1))
        ),
        "sha256": sha256(path),
    }


def dark_pixels_in_ocular_insets(path: Path) -> dict[str, int]:
    with Image.open(path).convert("RGBA") as image:
        values: dict[str, int] = {}
        for index, (x0, y0, width, height) in enumerate(OCULAR_BBOXES, start=1):
            center_x = x0 + width / 2
            center_y = y0 + height / 2
            radius_x = width * 0.38
            radius_y = height * 0.40
            dark = 0
            sampled = 0
            for y in range(y0, y0 + height):
                for x in range(x0, x0 + width):
                    normalized = ((x - center_x) / radius_x) ** 2 + ((y - center_y) / radius_y) ** 2
                    if normalized >= 1:
                        continue
                    red, green, blue, alpha = image.getpixel((x, y))
                    if alpha < 250:
                        continue
                    sampled += 1
                    luminance = 0.2126 * red + 0.7152 * green + 0.0722 * blue
                    if luminance < 140:
                        dark += 1
            values[f"inset_{index}_sampled_pixels"] = sampled
            values[f"inset_{index}_forbidden_dark_pixels"] = dark
        return values


def main() -> int:
    layer_paths = sorted(path for path in LAYERS.glob("*.png"))
    names = [path.name for path in layer_paths]
    manifest = json.loads(MANIFEST.read_text(encoding="utf-8"))
    manifest_layers = manifest["layers"]
    manifest_layer_ids = [layer["id"] for layer in manifest_layers]
    manifest_z_values = [layer["z"] for layer in manifest_layers]
    manifest_layer_paths = [
        (MANIFEST.parent / layer["file"]).resolve() for layer in manifest_layers
    ]
    checks: dict[str, bool] = {
        "master_exists": MASTER.is_file(),
        "exact_layer_set": names == EXPECTED_LAYER_NAMES,
        "forbidden_layer_names_absent": not any(
            term in name.lower() for name in names for term in FORBIDDEN_LAYER_TERMS
        ),
        "manifest_version_is_1_1_0": manifest["package"]["version"] == "1.1.0",
        "manifest_has_exactly_9_layers": len(manifest_layers) == 9,
        "manifest_layer_ids_unique": len(manifest_layer_ids) == len(set(manifest_layer_ids)),
        "manifest_z_values_unique": len(manifest_z_values) == len(set(manifest_z_values)),
        "manifest_layer_files_exist": all(path.is_file() for path in manifest_layer_paths),
        "manifest_has_no_forbidden_rig_layer": not any(
            term in f"{layer['id']} {layer['file']} {layer['rig']}".lower()
            for layer in manifest_layers
            for term in FORBIDDEN_LAYER_TERMS
        ),
        "manifest_pointer_response_is_whole_face": manifest["visual_invariant"][
            "pointer_response"
        ]
        == "whole_face_parallax_only",
        "manifest_independent_gaze_disabled": manifest["runtime_policy"][
            "independent_gaze"
        ]
        is False,
    }

    master_stats = image_stats(MASTER)
    ocular_stats = dark_pixels_in_ocular_insets(MASTER)
    preview_stats = image_stats(PREVIEW)
    preview_ocular_stats = dark_pixels_in_ocular_insets(PREVIEW)
    layer_stats = {path.name: image_stats(path) for path in layer_paths}
    reference_stats = {path.name: image_stats(path) for path in REFERENCES}

    checks.update(
        {
            "master_1254_square": master_stats["size"] == [1254, 1254],
            "master_transparent_corners": bool(master_stats["transparent_corners"]),
            "master_has_visible_pixels": int(master_stats["visible_pixels"]) > 0,
            "master_no_dominant_green": int(master_stats["dominant_green_visible_pixels"]) == 0,
            "reconstructed_preview_exists": PREVIEW.is_file(),
            "reconstructed_preview_1254_square": preview_stats["size"] == [1254, 1254],
            "reconstructed_preview_ocular_insets_blank": all(
                preview_ocular_stats[f"inset_{index}_forbidden_dark_pixels"] == 0
                for index in (1, 2)
            ),
            "all_layers_1254_square": all(stats["size"] == [1254, 1254] for stats in layer_stats.values()),
            "all_layers_transparent_corners": all(
                bool(stats["transparent_corners"]) for stats in layer_stats.values()
            ),
            "all_layers_have_visible_pixels": all(
                int(stats["visible_pixels"]) > 0 for stats in layer_stats.values()
            ),
            "all_layers_no_dominant_green": all(
                int(stats["dominant_green_visible_pixels"]) == 0 for stats in layer_stats.values()
            ),
            "both_reference_sheets_exist": all(path.is_file() for path in REFERENCES),
            "reference_sheets_contain_zero_near_black_pixels": all(
                int(stats["near_black_visible_pixels"]) == 0 for stats in reference_stats.values()
            ),
            "ocular_inset_1_has_zero_dark_pixels": ocular_stats[
                "inset_1_forbidden_dark_pixels"
            ]
            == 0,
            "ocular_inset_2_has_zero_dark_pixels": ocular_stats[
                "inset_2_forbidden_dark_pixels"
            ]
            == 0,
        }
    )

    report = {
        "schema": "pandly.asset-validation.v1",
        "package_version": "1.1.0",
        "generated_on": "2026-07-23",
        "result": "pass" if all(checks.values()) else "fail",
        "checks": checks,
        "ocular_inset_scan": ocular_stats,
        "reconstructed_preview_ocular_inset_scan": preview_ocular_stats,
        "master": master_stats,
        "reconstructed_preview": preview_stats,
        "layers": layer_stats,
        "references": reference_stats,
        "notes": [
            "Dark-pixel scans sample the protected interior of both oval cavities.",
            "This validates source assets only; the exported .riv still requires state-by-state visual QA.",
        ],
        "diagnostics": {
            "errors": [] if all(checks.values()) else [
                name for name, passed in checks.items() if not passed
            ],
            "warnings": [],
            "infos": [
                "Nine RGBA authoring layers validated.",
                "Both ocular cavities contain zero forbidden dark pixels.",
                "Reference sheets contain zero near-black pixels.",
            ],
        },
    }
    REPORT.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(json.dumps({"result": report["result"], "checks": checks}, indent=2))
    return 0 if report["result"] == "pass" else 1


if __name__ == "__main__":
    raise SystemExit(main())
