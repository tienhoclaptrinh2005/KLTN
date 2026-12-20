"""Dataset provenance contract shared by future batch stages."""

from __future__ import annotations

import json
import re
from collections.abc import Mapping
from dataclasses import dataclass
from enum import StrEnum
from pathlib import Path
from typing import Any

SHA256_PATTERN = re.compile(r"^[0-9a-fA-F]{64}$")


class DataClassification(StrEnum):
    OBSERVED = "OBSERVED"
    DERIVED = "DERIVED"
    ESTIMATED = "ESTIMATED"
    SIMULATED = "SIMULATED"


class ManifestValidationError(ValueError):
    """Raised when a dataset manifest is incomplete or inconsistent."""


@dataclass(frozen=True, slots=True)
class DatasetManifest:
    dataset_code: str
    version: str
    classification: DataClassification
    source: str
    license: str
    collected_at: str
    extent: str
    crs: str
    resolution: str
    checksum_sha256: str
    processing_steps: tuple[str, ...]
    confidence: str
    limitations: str

    @classmethod
    def from_mapping(cls, payload: Mapping[str, Any]) -> DatasetManifest:
        required_strings = (
            "dataset_code",
            "version",
            "source",
            "license",
            "collected_at",
            "extent",
            "crs",
            "resolution",
            "checksum_sha256",
            "confidence",
            "limitations",
        )
        values = {key: _required_string(payload, key) for key in required_strings}

        try:
            classification = DataClassification(_required_string(payload, "classification"))
        except ValueError as exception:
            allowed = ", ".join(item.value for item in DataClassification)
            message = f"classification must be one of: {allowed}"
            raise ManifestValidationError(message) from exception

        checksum = values["checksum_sha256"]
        if not SHA256_PATTERN.fullmatch(checksum):
            raise ManifestValidationError(
                "checksum_sha256 must contain exactly 64 hexadecimal chars"
            )

        raw_steps = payload.get("processing_steps")
        if not isinstance(raw_steps, list) or not raw_steps:
            raise ManifestValidationError("processing_steps must be a non-empty list")
        if not all(isinstance(step, str) and step.strip() for step in raw_steps):
            raise ManifestValidationError("each processing step must be a non-empty string")

        return cls(
            dataset_code=values["dataset_code"],
            version=values["version"],
            classification=classification,
            source=values["source"],
            license=values["license"],
            collected_at=values["collected_at"],
            extent=values["extent"],
            crs=values["crs"],
            resolution=values["resolution"],
            checksum_sha256=checksum.lower(),
            processing_steps=tuple(step.strip() for step in raw_steps),
            confidence=values["confidence"],
            limitations=values["limitations"],
        )


def _required_string(payload: Mapping[str, Any], key: str) -> str:
    value = payload.get(key)
    if not isinstance(value, str) or not value.strip():
        raise ManifestValidationError(f"{key} must be a non-empty string")
    return value.strip()


def load_manifest(path: Path) -> DatasetManifest:
    with path.open(encoding="utf-8") as manifest_file:
        payload = json.load(manifest_file)
    if not isinstance(payload, dict):
        raise ManifestValidationError("manifest root must be a JSON object")
    return DatasetManifest.from_mapping(payload)
