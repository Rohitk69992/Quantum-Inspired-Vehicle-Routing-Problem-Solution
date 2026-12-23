# Quantum-Inspired Vehicle Routing Problem — Recovery & Archival Guide

**Archival date:** 2026-12-23
**Repository URL:** https://github.com/Rohitk69992/Quantum-Inspired-Vehicle-Routing-Problem-Solution
**Branch:** `main`
**Recoverable source commit:** `29820267beefce5dc96cb2f140c166371f4ab040` (docs commit `55fd4de2a4918f8268299c8f9193a359e2d941b7`)
**Recovery script:** [`scripts/recover_vrp.ps1`](scripts/recover_vrp.ps1) (PowerShell 5.1 & 7+, non-destructive, idempotent)

> Existing `README.md` is preserved unchanged.

## 1. Local Repository Reconciliation (2026-12-23)

- `C:\sih_version_2` (`L03`): clean at `29820267beefce5dc96cb2f140c166371f4ab040` (matches `origin/main` source!). Ignored external assets: `sumo simulation/` (46.15 MiB incl. `experiments.db` 24.86 MiB) and `video/` (899.03 MiB, 4 videos).
- `C:\VRP-history-cleanup` (`L12`): clean at `bf0660864897cc19ca5385c64af67b1e36768caf` (direct ancestor of `2982026`, no unique source).
- `C:\VRP-public-backup.git` (`L13`): historic pre-cleanup bare mirror at `c4fa587a21935e29e8e5c2f92ffef8dd6703cf6e`. Diff vs `L12` showed **only 55 files under `sumo simulation/research_paper/`**. All 55 files were verified present in `C:\VRP_Research_Private\research_paper` (44 byte-identical, 11 newer updated versions in `L26`), and all unique research files are now preserved in private repo `VRP-Research-Privat` on branch `archive/full-paper-artifacts`!
- Standalone `experiments.db` (18.80 MiB, `L34`): back up externally before deleting.

## 2. Fresh Windows Recovery Workflow

```powershell
$TargetDir = Read-Host "Parent directory"
git clone --branch main https://github.com/Rohitk69992/Quantum-Inspired-Vehicle-Routing-Problem-Solution.git (Join-Path $TargetDir "QIVRPS")
Set-Location (Join-Path $TargetDir "QIVRPS")

.\scripts\recover_vrp.ps1 -Mode Check
.\scripts\recover_vrp.ps1 -Mode Bootstrap -ApproveInstall
.\scripts\recover_vrp.ps1 -Mode Verify
```

- **External prerequisites:** SUMO (matching `SUMO_HOME`), restored `experiments.db`, and demo videos (`video/`).
- **Tests:** `Set-Location 'sumo simulation'; ..\.venv\Scripts\python.exe -m unittest discover tests -v`
- **API:** `..\.venv\Scripts\python.exe -m uvicorn backend.api.server:app --host 127.0.0.1 --port 8000`
- **Verification status (2026-12-23):** Source & `L13`->`L26`->`VRP-Research-Privat` reconciliation **VERIFIED**; `scripts/recover_vrp.ps1` pushed (`gitleaks`: 0 leaks). External backup of `experiments.db` & `video/` **NOT YET EXECUTED**.
