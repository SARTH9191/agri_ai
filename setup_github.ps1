# GitHub Upload Script for Smart Farming AI System
# Run this script to prepare and upload your project to GitHub

Write-Host "🌾 Smart Farming AI - GitHub Upload Helper" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
Write-Host ""

# Check if Git is installed
Write-Host "Checking Git installation..." -ForegroundColor Yellow
$gitInstalled = Get-Command git -ErrorAction SilentlyContinue
if (-not $gitInstalled) {
    Write-Host "❌ Git is not installed!" -ForegroundColor Red
    Write-Host "Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "After installing, restart PowerShell and run this script again." -ForegroundColor Yellow
    pause
    exit
}
Write-Host "✅ Git is installed" -ForegroundColor Green
Write-Host ""

# Check if already a git repository
if (Test-Path ".git") {
    Write-Host "⚠️ This is already a Git repository." -ForegroundColor Yellow
    $continue = Read-Host "Do you want to continue? This will reset Git configuration (y/n)"
    if ($continue -ne "y") {
        Write-Host "Cancelled." -ForegroundColor Yellow
        pause
        exit
    }
}

# Get GitHub repository details
Write-Host "Please provide your GitHub repository details:" -ForegroundColor Cyan
Write-Host ""
$username = Read-Host "Your GitHub username"
$repoName = Read-Host "Repository name (e.g., smart-farming-ai)"

Write-Host ""
Write-Host "Repository URL will be: https://github.com/$username/$repoName" -ForegroundColor Cyan
$confirm = Read-Host "Is this correct? (y/n)"
if ($confirm -ne "y") {
    Write-Host "Cancelled. Please run the script again." -ForegroundColor Yellow
    pause
    exit
}

Write-Host ""
Write-Host "🔄 Initializing Git repository..." -ForegroundColor Yellow

# Initialize Git
if (Test-Path ".git") {
    Remove-Item -Recurse -Force ".git"
}
git init
Write-Host "✅ Git initialized" -ForegroundColor Green

# Configure Git (optional)
Write-Host ""
$configGit = Read-Host "Do you want to configure Git user info? (y/n)"
if ($configGit -eq "y") {
    $gitName = Read-Host "Your name"
    $gitEmail = Read-Host "Your email"
    git config user.name "$gitName"
    git config user.email "$gitEmail"
    Write-Host "✅ Git configured" -ForegroundColor Green
}

Write-Host ""
Write-Host "📦 Adding files to Git..." -ForegroundColor Yellow
git add .
Write-Host "✅ Files added" -ForegroundColor Green

Write-Host ""
Write-Host "💾 Creating initial commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Smart Farming AI System with multi-agent architecture"
Write-Host "✅ Initial commit created" -ForegroundColor Green

Write-Host ""
Write-Host "🌐 Adding GitHub remote..." -ForegroundColor Yellow
git remote add origin "https://github.com/$username/$repoName.git"
Write-Host "✅ Remote added" -ForegroundColor Green

Write-Host ""
Write-Host "🚀 Ready to push to GitHub!" -ForegroundColor Green
Write-Host ""
Write-Host "IMPORTANT: Make sure you have created the repository on GitHub first!" -ForegroundColor Yellow
Write-Host "1. Go to https://github.com/new" -ForegroundColor Yellow
Write-Host "2. Repository name: $repoName" -ForegroundColor Yellow
Write-Host "3. Do NOT initialize with README" -ForegroundColor Yellow
Write-Host "4. Click 'Create repository'" -ForegroundColor Yellow
Write-Host ""
$push = Read-Host "Have you created the repository on GitHub? Ready to push? (y/n)"

if ($push -eq "y") {
    Write-Host ""
    Write-Host "📤 Pushing to GitHub..." -ForegroundColor Yellow
    git branch -M main
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "🎉 SUCCESS! Your project is now on GitHub!" -ForegroundColor Green
        Write-Host ""
        Write-Host "View your repository at: https://github.com/$username/$repoName" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Next steps:" -ForegroundColor Yellow
        Write-Host "1. Add screenshots to showcase your project" -ForegroundColor White
        Write-Host "2. Update README.md with your repository URL" -ForegroundColor White
        Write-Host "3. Add topics/tags to your repository" -ForegroundColor White
        Write-Host "4. Share with the world! 🌟" -ForegroundColor White
    } else {
        Write-Host ""
        Write-Host "❌ Push failed!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Common issues:" -ForegroundColor Yellow
        Write-Host "1. Repository doesn't exist on GitHub - create it first" -ForegroundColor White
        Write-Host "2. Authentication failed - you may need to use a Personal Access Token" -ForegroundColor White
        Write-Host "   Get one from: https://github.com/settings/tokens" -ForegroundColor White
        Write-Host "3. Repository already has content - use 'git push -f origin main' (caution!)" -ForegroundColor White
    }
} else {
    Write-Host ""
    Write-Host "⏸️ Push cancelled. When you're ready, run:" -ForegroundColor Yellow
    Write-Host "   git branch -M main" -ForegroundColor Cyan
    Write-Host "   git push -u origin main" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "📝 Git commands for future updates:" -ForegroundColor Yellow
Write-Host "   git add ." -ForegroundColor Cyan
Write-Host "   git commit -m 'Your commit message'" -ForegroundColor Cyan
Write-Host "   git push" -ForegroundColor Cyan

Write-Host ""
pause
