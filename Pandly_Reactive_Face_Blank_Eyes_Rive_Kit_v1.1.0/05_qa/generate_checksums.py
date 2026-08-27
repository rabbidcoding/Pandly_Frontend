#!/usr/bin/env python3
"""Generate deterministic SHA-256 checksums for distributable kit files."""

from __future__ import annotations

import hashlib
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "SHA256SUMS.txt"
EXCLUDED_DIRS = {"00_source", "tmp", "__pycache__"}
EXCLUDED_FILES = {"SHA256SUMS.txt"}


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def is_distributable(path: Path) -> bool:
    relative = path.relative_to(ROOT)
    return (
        path.is_file()
        and path.name not in EXCLUDED_FILES
        and not any(part in EXCLUDED_DIRS for part in relative.parts)
    )


def main() -> int:
    files = sorted(path for path in ROOT.rglob("*") if is_distributable(path))
    lines = [f"{sha256(path)}  {path.relative_to(ROOT).as_posix()}" for path in files]
    OUTPUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Wrote {OUTPUT.relative_to(ROOT)} with {len(lines)} entries")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

