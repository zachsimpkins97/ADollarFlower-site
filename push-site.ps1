# push-site.ps1 — uploads this folder to your PUBLIC GitHub repo "adollarflower-site" (GitHub Pages hosts it free).
# Only these public web pages go up. Safe to re-run. Touches nothing else on your PC or GitHub.
$ErrorActionPreference = "Continue"                      # git prints progress to stderr; we check exit codes instead
Set-Location -Path $PSScriptRoot                         # always run from this folder
$repoUrl = "https://zachsimpkins97@github.com/zachsimpkins97/adollarflower-site.git"  # personal account, not work

git ls-remote $repoUrl 2>&1 | Out-Null                   # does the repo exist (and can we reach it)?
if ($LASTEXITCODE -ne 0) {
    Write-Host "Repo not found. Create it at https://github.com/new -> name: adollarflower-site, PUBLIC, no README." -ForegroundColor Red
    exit 1
}
if (-not (Test-Path ".git")) { git init -b main | Out-Null }
if (-not (git config user.name))  { git config user.name  "zachsimpkins97" }
if (-not (git config user.email)) { git config user.email "zachsimpkins97@users.noreply.github.com" }

# Stage the site files only
git add index.html terms.html refunds.html privacy.html 404.html style.css CNAME README.md flowers push-site.ps1
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) { git commit -q -m "adollarflower.com info site" }
if (git remote) { git remote set-url origin $repoUrl } else { git remote add origin $repoUrl }
git push -u origin main
if ($LASTEXITCODE -ne 0) { Write-Host "Push failed - see the message above." -ForegroundColor Red; exit 1 }
Write-Host "Done. Next: turn on GitHub Pages (Settings -> Pages)." -ForegroundColor Green
