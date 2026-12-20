"""Declared batch stages; execution is implemented one data task at a time."""

from __future__ import annotations

from dataclasses import dataclass
from typing import TypedDict


class PipelineStageDict(TypedDict):
    order: int
    code: str
    responsibility: str
    status: str


@dataclass(frozen=True, slots=True)
class PipelineStage:
    order: int
    code: str
    responsibility: str
    status: str = "SHELL_ONLY"

    def as_dict(self) -> PipelineStageDict:
        return {
            "order": self.order,
            "code": self.code,
            "responsibility": self.responsibility,
            "status": self.status,
        }


PIPELINE_STAGES = (
    PipelineStage(1, "prepare-data", "Inventory, provenance and quality checks"),
    PipelineStage(2, "build-dataset", "Align CRS, extent, grid and NoData"),
    PipelineStage(3, "build-road-graph", "Create and validate the versioned OSM graph"),
    PipelineStage(4, "calculate-exposure", "Overlay versioned hazard data on road edges"),
    PipelineStage(5, "publish-results", "Publish checksummed artifacts and manifests"),
)
