# Quantum-Inspired-Vehicle-Routing-Problem-Solution recovery

The traffic platform combines vehicle routing solvers, SUMO network inputs, a FastAPI simulation service and experiment scripts.

## Source record for 2026-12-23

[Quantum-Inspired-Vehicle-Routing-Problem-Solution](https://github.com/Rohitk69992/Quantum-Inspired-Vehicle-Routing-Problem-Solution) on `main` at `29820267beefce5dc96cb2f140c166371f4ab040` is the inspected source before this guide. Source date 2026-10-12T12:43:02+05:30. A commit identifies source, not a last known passing build.

Observed checkout pins. To continue one of these snapshots, substitute its hash for the source below. Keep each working directory separate.

- `main` at `bf0660864897cc19ca5385c64af67b1e36768caf`

A local checkout was inspected. Git cannot reconstruct private settings, ignored state or unsaved changes. Preserve the index, working files, local refs and any stashes in an encrypted snapshot before changing branch.

## Fresh Windows checkout

Install Git for Windows and PowerShell. Authenticate with an authorized account using Git Credential Manager. Install Python with the Windows launcher. Use 3.11 as a reconstruction baseline unless the project manifest specifies otherwise. Start in a new parent directory. Review storage and network requirements before fetching a full clone. Stop after any failed command.

```powershell
$source = "29820267beefce5dc96cb2f140c166371f4ab040"
git clone --branch main https://github.com/Rohitk69992/Quantum-Inspired-Vehicle-Routing-Problem-Solution.git Quantum-Inspired-Vehicle-Routing-Problem-Solution
if ($LASTEXITCODE) { throw "Clone failed" }
Set-Location Quantum-Inspired-Vehicle-Routing-Problem-Solution
git switch -c recovery-$($source.Substring(0,8)) $source
if ($LASTEXITCODE -or (git rev-parse HEAD) -ne $source) { throw "Source check failed" }
git status --short
```

## Dependencies and private inputs

GitHub language inventory includes Python, JavaScript, HTML, CSS, TeX, Batchfile, Shell. Inspect `requirements.txt`, `sumo simulation/requirements.txt` for versions and build requirements. Do not commit recovered settings or data. Use a separate encrypted store for irreplaceable inputs. No external backup ID or validated restore was established.

Selected version constraints include `fastapi>=0.110,<1.0`, `numpy>=2.0,<3.0`, `qiskit>=2.0,<3.0`, `uvicorn>=0.27,<1.0`, `numpy>=2.0.0`, `qiskit>=2.0.0`, `fastapi>=0.110.0`, `uvicorn>=0.28.0`.

Restore the matching SUMO installation, SUMO_HOME, tools, map, trips, configurations and experiment databases. Check the root and simulation requirements against the selected source. Preserve each clone and historical mirror independently until their histories have been reconciled. Never initialize over an existing experiments.db. Run only one simulation server against an isolated database.

## Rebuild the environment

Work in a new checkout. Review package scripts before installation. Use the same PowerShell session for the checks below.

```powershell
py -3.11 -m venv .recovery-venv
. .\.recovery-venv\Scripts\Activate.ps1
Set-Location 'sumo simulation'
python -m pip install -r requirements.txt
```

## Checks and startup

Run schema changes and tests only after confirming a disposable target and a verified restore point. Run checks first.

```powershell
python -m unittest discover tests -v
```

Continue with the following commands after resolving the prerequisites above.

```powershell
python -m uvicorn backend.api.server:app --host 127.0.0.1 --port 8000
```

## Next development task

Check the API schema and compare a small seeded routing instance with recorded results. Inspect config/experiments.yaml and scripts/run_experiments.py before larger jobs.

## Verification and troubleshooting

PARTIALLY VERIFIED. The default branch, source object, tracked paths and available implementation were inspected. The audit used a filtered clone. Large blobs were excluded from content verification. Runtime behavior and the last fully working state are unverified. All other installation, service, data recovery and test steps are DOCUMENTED BUT NOT EXECUTED. If a file is missing, compare git ls-tree -r --name-only HEAD with the expected path and check the private manifest. On version conflicts, compare the active runtime and dependency pins before changing any lockfile. Preserve the failing copy and diagnostic output privately.
