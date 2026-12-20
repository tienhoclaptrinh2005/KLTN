import json
from pathlib import Path

import pytest

from guardbatxat_ml.manifest import (
    DataClassification,
    ManifestValidationError,
    load_manifest,
)


def _valid_manifest() -> dict[str, object]:
    return {
        "dataset_code": "fixture-only",
        "version": "test-v1",
        "classification": "SIMULATED",
        "source": "unit-test fixture",
        "license": "test-only",
        "collected_at": "2026-12-14T00:00:00Z",
        "extent": "not a real study boundary",
        "crs": "EPSG:4326",
        "resolution": "not applicable",
        "checksum_sha256": "a" * 64,
        "processing_steps": ["Create an explicitly labelled test fixture"],
        "confidence": "not for research use",
        "limitations": "SIMULATED unit-test metadata only",
    }


def test_loads_a_complete_explicitly_classified_manifest(tmp_path: Path) -> None:
    path = tmp_path / "manifest.json"
    path.write_text(json.dumps(_valid_manifest()), encoding="utf-8")

    manifest = load_manifest(path)

    assert manifest.classification is DataClassification.SIMULATED
    assert manifest.checksum_sha256 == "a" * 64


def test_rejects_unknown_classification(tmp_path: Path) -> None:
    payload = _valid_manifest()
    payload["classification"] = "REAL"
    path = tmp_path / "manifest.json"
    path.write_text(json.dumps(payload), encoding="utf-8")

    with pytest.raises(ManifestValidationError, match="classification must be one of"):
        load_manifest(path)
