import json

from pytest import CaptureFixture

from guardbatxat_ml.cli import main


def test_stages_are_listed_in_reproducible_order(capsys: CaptureFixture[str]) -> None:
    assert main(["stages", "--json"]) == 0

    output = json.loads(capsys.readouterr().out)
    assert [stage["code"] for stage in output] == [
        "prepare-data",
        "build-dataset",
        "build-road-graph",
        "calculate-exposure",
        "publish-results",
    ]
    assert {stage["status"] for stage in output} == {"SHELL_ONLY"}
