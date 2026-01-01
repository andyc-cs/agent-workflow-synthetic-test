"""Deterministic checks for the synthetic repository."""

import json
import os
import shutil
import subprocess
from pathlib import Path

import hcl2
import pytest
import yaml

ROOT = Path(__file__).resolve().parents[1]
CONTRACTS = yaml.safe_load((ROOT / "interfaces/contracts.yaml").read_text())


def load_module(name):
    blocks = {"variable": {}, "output": {}, "resource": []}
    for tf in sorted((ROOT / "terraform/modules" / name).glob("*.tf")):
        parsed = hcl2.loads(tf.read_text())
        for var in parsed.get("variable", []):
            blocks["variable"].update(var)
        for out in parsed.get("output", []):
            blocks["output"].update(out)
        blocks["resource"].extend(parsed.get("resource", []))
    return blocks


def _clean(name):
    return name.strip('"')


@pytest.mark.parametrize("module", sorted(CONTRACTS["terraform"]))
def test_module_matches_declared_interface(module):
    blocks = load_module(module)
    declared = CONTRACTS["terraform"][module]
    assert sorted(map(_clean, blocks["variable"])) == sorted(declared["variables"])
    assert sorted(map(_clean, blocks["output"])) == sorted(declared["outputs"])


@pytest.mark.parametrize("module", sorted(CONTRACTS["terraform"]))
def test_variables_and_outputs_are_documented(module):
    blocks = load_module(module)
    for kind in ("variable", "output"):
        for name, body in blocks[kind].items():
            assert body.get("description"), f"{module} {kind} {name} lacks a description"
    for name, body in blocks["variable"].items():
        assert "type" in body, f"{module} variable {name} lacks a type"


def test_consumed_interfaces_exist():
    for spec in CONTRACTS["terraform"].values():
        for variable, source in spec.get("consumes", {}).items():
            producer, output = source.split(".")
            assert output in CONTRACTS["terraform"][producer]["outputs"]
            assert variable in spec["variables"]


def test_modules_are_provider_free():
    for module in CONTRACTS["terraform"]:
        for resource in load_module(module)["resource"]:
            for rtype in resource:
                assert _clean(rtype) == "terraform_data", f"{module} uses provider resource {rtype}"


def test_helm_values_match_contract_and_schema():
    chart = ROOT / "helm/platform"
    values = yaml.safe_load((chart / "values.yaml").read_text())
    schema = json.loads((chart / "values.schema.json").read_text())
    assert sorted(values) == sorted(CONTRACTS["helm"]["platform"]["values"])
    assert sorted(schema["properties"]) == sorted(values)
    for key in schema["required"]:
        assert key in values


@pytest.mark.skipif(shutil.which("terraform") is None, reason="terraform not installed")
def test_terraform_validate(tmp_path):
    env_dir = ROOT / "terraform/environments/dev"
    for args in (["init", "-backend=false", "-input=false"], ["validate"]):
        proc = subprocess.run(["terraform", f"-chdir={env_dir}", *args], capture_output=True,
                              text=True, env={**os.environ, "TF_DATA_DIR": str(tmp_path)})
        assert proc.returncode == 0, proc.stderr


@pytest.mark.skipif(shutil.which("helm") is None, reason="helm not installed")
def test_helm_lint():
    proc = subprocess.run(["helm", "lint", str(ROOT / "helm/platform")], capture_output=True,
                          text=True)
    assert proc.returncode == 0, proc.stdout + proc.stderr
