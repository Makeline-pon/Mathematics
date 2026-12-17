# One-click rebuild check and push to GitHub.
#
# Usage:
#   .\push.ps1
#   .\push.ps1 -Message "Add subtraction page"
#   .\push.ps1 -SkipLinkCheck
#
# The script:
#   1. verifies git is available
#   2. initializes the repository if needed
#   3. configures origin to the target GitHub URL
#   4. rebuilds index.md
#   5. runs check_links.py (unless -SkipLinkCheck)
#   6. stages, commits and pushes to main

param(
    [string]$Message = "Update math symbols",
    [string]$RemoteUrl = "https://github.com/Makeline-pon/Mathematics.git",
    [switch]$SkipLinkCheck
)

$ErrorActionPreference = "Stop"

function Run-Git {
    param([string[]]$GitArgs)
    & git @GitArgs
    if ($LASTEXITCODE -ne 0) {
        throw "git $($GitArgs -join ' ') failed with exit code $LASTEXITCODE"
    }
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "git not found in PATH"
}

if (-not (Test-Path ".git")) {
    Run-Git @("init")
    Run-Git @("branch", "-M", "main")
}

$remotes = & git remote 2>$null
if ($LASTEXITCODE -ne 0) { $remotes = @() }

if ($remotes -notcontains "origin") {
    Run-Git @("remote", "add", "origin", $RemoteUrl)
} else {
    $currentRemote = (& git remote get-url origin 2>$null)
    if ($LASTEXITCODE -eq 0 -and $currentRemote.Trim() -ne $RemoteUrl) {
        Run-Git @("remote", "set-url", "origin", $RemoteUrl)
    }
}

if (Get-Command python -ErrorAction SilentlyContinue) {
    & python scripts/build_index.py
    if ($LASTEXITCODE -ne 0) { throw "build_index.py failed" }

    if (-not $SkipLinkCheck) {
        & python scripts/check_links.py
        if ($LASTEXITCODE -ne 0) {
            throw "check_links.py reported dead links. Fix them or run with -SkipLinkCheck."
        }
    }
} else {
    Write-Warning "python not found; skipping index rebuild and link check"
}

Run-Git @("add", "-A")

$hasStaged = $true
& git diff --cached --quiet
if ($LASTEXITCODE -eq 0) { $hasStaged = $false }

if ($hasStaged) {
    Run-Git @("commit", "-m", $Message)
} else {
    Write-Host "No staged changes to commit."
}

Run-Git @("push", "-u", "origin", "main")
Write-Host "Pushed to $RemoteUrl"