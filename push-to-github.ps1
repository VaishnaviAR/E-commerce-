# One-time setup: run  gh auth login  if not signed in, then push this project to GitHub.
$ErrorActionPreference = "Stop"
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Set-Location $PSScriptRoot

Write-Host "Checking GitHub login..." -ForegroundColor Cyan
$auth = gh auth status 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "You need to sign in to GitHub once." -ForegroundColor Yellow
    Write-Host "Follow the prompts (choose GitHub.com, HTTPS, and login via browser)." -ForegroundColor Yellow
    gh auth login
}

$repoName = "stylevault-ecommerce"
Write-Host "Creating public repo '$repoName' and pushing..." -ForegroundColor Cyan

gh repo create $repoName --public --source=. --remote=origin --push --description "StyleVault e-commerce: Spring Boot API + React + Angular storefronts"

if ($LASTEXITCODE -eq 0) {
    $url = gh repo view --json url -q .url
    Write-Host ""
    Write-Host "Done! Repository:" -ForegroundColor Green
    Write-Host $url
} else {
    Write-Host "Push failed. If the repo already exists, run:" -ForegroundColor Yellow
    Write-Host "  git remote add origin https://github.com/YOUR_USERNAME/$repoName.git"
    Write-Host "  git push -u origin master"
}
