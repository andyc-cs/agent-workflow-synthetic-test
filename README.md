# Synthetic platform repository

Baseline for the orchestrator POC scenarios (TEST-SCENARIOS.md). It is deliberately small but has
real shared interfaces, so that specifications A to F overlap in the same files.

| Path | Purpose | Touched by specs |
|---|---|---|
| `terraform/modules/network` | Shared network module | A, B |
| `terraform/modules/workload` | Consumes network outputs | C, D |
| `helm/platform` | Shared Helm chart | D, E, F |
| `interfaces/contracts.yaml` | Declared shared interfaces, checked by tests | all |

Modules are provider-free (only the built-in `terraform_data` resource) so `terraform validate`
needs no registry access.

Run the checks:

```bash
pip install -r tests/requirements.txt
pytest -q tests
```

`terraform validate` and `helm lint` run additionally when those binaries are installed.
