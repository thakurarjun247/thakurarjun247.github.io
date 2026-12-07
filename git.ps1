# ============================================
#  Git automation for arjunthakur.dev (PowerShell)
#  Usage:  .\git.ps1 "your commit message"
#     or:  .\git.ps1        (prompts for message)
# ============================================

# Always run from the repo root
Set-Location 'D:\git\thakurarjun247.github.io'

# Clear any stale lock from a crashed/interrupted git run
if (Test-Path '.git\index.lock') {
    Write-Host "`nRemoving stale .git\index.lock..." -ForegroundColor Yellow
    Remove-Item '.git\index.lock' -Force
}

# Pull FIRST. --autostash sets local edits aside, pulls, then puts them back,
# so uncommitted changes no longer block the pull.
Write-Host "`nGit pull..." -ForegroundColor Cyan
git pull --rebase --autostash
if ($LASTEXITCODE -ne 0) {
    Write-Host "`nPull failed (likely a conflict). Fix it, then re-run this script." -ForegroundColor Red
    return
}

Write-Host "`nGit add..." -ForegroundColor Cyan
git add .

Write-Host "`nGit status..." -ForegroundColor Cyan
git status

# Commit message: use argument if given, else prompt
$commitMessage = $args -join ' '
if ([string]::IsNullOrWhiteSpace($commitMessage)) {
    $commitMessage = Read-Host "`nEnter a commit message"
}
if ([string]::IsNullOrWhiteSpace($commitMessage)) {
    Write-Host "`nNo commit message given. Aborting." -ForegroundColor Red
    return
}

Write-Host "`nGit commit..." -ForegroundColor Cyan
git commit -m "$commitMessage"

Write-Host "`nGit push..." -ForegroundColor Cyan
git push
if ($LASTEXITCODE -ne 0) {
    Write-Host "`nPush failed. See the error above." -ForegroundColor Red
    return
}

Write-Host "`nDone!" -ForegroundColor Green
