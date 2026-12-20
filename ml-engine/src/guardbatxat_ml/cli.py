"""Command-line entry point for batch pipeline foundations."""

from __future__ import annotations

import argparse
import json
from collections.abc import Sequence
from pathlib import Path

from guardbatxat_ml.manifest import ManifestValidationError, load_manifest
from guardbatxat_ml.pipeline import PIPELINE_STAGES


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="guardbatxat-ml",
        description="GuardBatXat GIS/ML batch pipeline (research prototype)",
    )
    subparsers = parser.add_subparsers(dest="command", required=True)

    stages_parser = subparsers.add_parser(
        "stages", help="List the declared batch stages and implementation state"
    )
    stages_parser.add_argument("--json", action="store_true", help="Emit machine-readable JSON")

    validate_parser = subparsers.add_parser(
        "validate-manifest", help="Validate provenance fields without modifying the dataset"
    )
    validate_parser.add_argument("manifest", type=Path, help="Path to a dataset manifest JSON file")

    return parser


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)

    if args.command == "stages":
        stages = [stage.as_dict() for stage in PIPELINE_STAGES]
        if args.json:
            print(json.dumps(stages, ensure_ascii=False, indent=2))
        else:
            for stage in PIPELINE_STAGES:
                print(f"{stage.order:02d} {stage.code:<24} {stage.status}")
        return 0

    if args.command == "validate-manifest":
        try:
            manifest = load_manifest(args.manifest)
        except (OSError, json.JSONDecodeError, ManifestValidationError) as exception:
            print(f"INVALID: {exception}")
            return 2
        print(
            f"VALID: {manifest.dataset_code}@{manifest.version} "
            f"[{manifest.classification.value}]"
        )
        return 0

    raise AssertionError(f"Unhandled command: {args.command}")
