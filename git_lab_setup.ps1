$ErrorActionPreference = "Stop"

Write-Host "=== Git repository setup ===" -ForegroundColor Cyan
$name = Read-Host "Enter your name for Git"
$email = Read-Host "Enter your email for Git"

if ([string]::IsNullOrWhiteSpace($name) -or [string]::IsNullOrWhiteSpace($email)) {
    throw "Name and email cannot be empty."
}

git config --global user.name "$name"
git config --global user.email "$email"

if (Test-Path ".git") {
    throw "A .git folder already exists. Do not run this script again in this project."
}

git init --initial-branch=main
if ($LASTEXITCODE -ne 0) { throw "git init failed. Check your Git version." }

git add -A
git commit -m "Create initial study website"
if ($LASTEXITCODE -ne 0) { throw "Initial commit failed." }

git branch feature/improve-page
git branch
git checkout feature/improve-page

Add-Content -Path "README.md" -Value "`n## Change in feature branch`nAdded a note about Git branching."
git add README.md
git commit -m "Add branching description"

Add-Content -Path "README.md" -Value "`nChanges from feature/improve-page are merged into main."
git add README.md
git commit -m "Clarify branch workflow"

git checkout main
git merge feature/improve-page

Write-Host "`n=== BRANCHES: take screenshot now ===" -ForegroundColor Green
git branch
Write-Host "`n=== COMMIT HISTORY: take screenshot now ===" -ForegroundColor Green
git log --oneline --decorate
Write-Host "`n=== GRAPH: take screenshot now ===" -ForegroundColor Green
git log --graph --full-history --all --oneline --decorate

Write-Host "`nCreate a PUBLIC GitHub repository without a README." -ForegroundColor Cyan
Write-Host "Paste its HTTPS URL ending in .git. Press Enter to skip for now."
$remote = Read-Host "GitHub HTTPS URL"
if (-not [string]::IsNullOrWhiteSpace($remote)) {
    git remote add origin $remote
    git push -u origin main
}
