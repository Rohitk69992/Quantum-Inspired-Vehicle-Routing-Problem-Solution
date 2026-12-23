<#
.SYNOPSIS
    Non-destructive, idempotent recovery helper for Quantum-Inspired VRP (PS 5.1 & 7+).
#>
[CmdletBinding()]
param(
    [ValidateSet("Check", "Bootstrap", "Verify")]
    [string]$Mode = "Check",
    [string]$ExternalArtifactsRoot = "",
    [switch]$ApproveInstall
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$ExtRoot = if ($ExternalArtifactsRoot) { $ExternalArtifactsRoot } else { $RepoRoot }

Write-Host "=== Quantum-Inspired VRP Recovery Helper ==="
Write-Host "Branch : $((git -C $RepoRoot rev-parse --abbrev-ref HEAD 2>$null | Out-String).Trim())"
Write-Host "Commit : $((git -C $RepoRoot rev-parse HEAD 2>$null | Out-String).Trim())"

foreach ($rel in @("requirements.txt", "sumo simulation", "video")) {
    $p = Join-Path $ExtRoot $rel
    Write-Host ("[{0}] {1}" -f ($(if (Test-Path -LiteralPath $p) { "OK" } else { "MISSING/EXTERNAL" })), $rel)
}

if ($Mode -eq "Bootstrap") {
    if (-not $ApproveInstall) {
        Write-Host "DRY-RUN: Pass -ApproveInstall to create .venv and install requirements.txt."
        exit 0
    }
    $venv = Join-Path $RepoRoot ".venv"
    if (-not (Test-Path -LiteralPath $venv)) {
        & py -3.11 -m venv $venv
        if ($LASTEXITCODE -ne 0) { throw "venv creation failed" }
    }
    $pyExe = Join-Path $venv "Scripts\python.exe"
    $simReq = Join-Path $RepoRoot "sumo simulation\requirements.txt"
    $reqPath = if (Test-Path -LiteralPath $simReq) { $simReq } else { Join-Path $RepoRoot "requirements.txt" }
    & $pyExe -m pip install -r $reqPath
    if ($LASTEXITCODE -ne 0) { throw "pip install failed for $reqPath" }
}
if ($Mode -eq "Verify") {
    Write-Host "External assets note: keep SUMO experiment SQLite databases (experiments.db) and video demos outside Git."
    Write-Host "Research manuscript source is preserved separately in private repo VRP-Research-Privat."
}
exit 0
