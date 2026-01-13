# Project Cleanup Script - Remove unnecessary files before GitHub upload
# This keeps only files needed to run the project

Write-Host "🧹 Smart Farming AI - Project Cleanup" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host ""

Write-Host "This will remove the following unnecessary files:" -ForegroundColor Yellow
Write-Host ""
Write-Host "Documentation Files (explanatory only - not needed to run):" -ForegroundColor Cyan
$docsToRemove = @(
    "AI_ML_CLARIFICATION.md",
    "AUTHENTICATION_SYSTEM_DOCS.md",
    "BLOCKCHAIN_ENHANCED_GUIDE.md",
    "BLOCKCHAIN_IMPLEMENTATION_GUIDE.md",
    "BLOCKCHAIN_QUICK_SUMMARY.md",
    "BLOCKCHAIN_VISUAL_GUIDE.md",
    "COMMANDS.md",
    "COMPLETE_API_DOCUMENTATION.md",
    "COMPLETE_TECHNOLOGY_DOCUMENTATION.md",
    "CONTRIBUTING.md",
    "CROPS_AND_ACTIONS_GUIDE.md",
    "DATA_STORAGE_OPTIONS.md",
    "DATABASE_MANAGEMENT_CONCEPTS.md",
    "DATABASE_UPDATE_SUMMARY.md",
    "DATABASE_VISUAL_GUIDE.md",
    "FILTER_FIX.md",
    "FILTER_NOT_WORKING_FIX.md",
    "FIX_GREEN_TOKENS_AUTO_LOG.md",
    "FIX_INVALID_LOGIN_ERROR.md",
    "FIX_USER_NOT_FOUND_ERROR.md",
    "FRONTEND_INTEGRATION_COMPLETE.md",
    "GITHUB_READY.md",
    "HORIZONTAL_LAYOUT_RESTORE.md",
    "HOW_TO_EARN_GREEN_TOKENS.md",
    "HOW_TO_VIEW_DATABASE.md",
    "INDEX.md",
    "LOGIN_AND_REFRESH_UPDATE.md",
    "LOGIN_CREDENTIALS_GUIDE.md",
    "LOGIN_NO_SCROLL_FIX.md",
    "LOGIN_UPDATE_SUMMARY.md",
    "MARATHI_GUIDE.md",
    "MULTILINGUAL_FIX_DOCUMENTATION.md",
    "NAME_AND_UPDATE_FIX.md",
    "PATENT_APPLICATION_COMPLETE.md",
    "PROJECT_CONTRIBUTION_REVIEW.md",
    "PROJECT_SUMMARY.md",
    "QUICK_COMMANDS.md",
    "QUICK_FIX_REFERENCE.md",
    "QUICK_START_VOICE.md",
    "QUICK_SUMMARY.md",
    "QUICK_TOKEN_EARNING_GUIDE.md",
    "QUICKSTART_CROPS_ACTIONS.md",
    "REAL_TIME_BLOCKCHAIN_UPDATES.md",
    "REALTIME_DEMO_GUIDE.md",
    "REALTIME_RECOMMENDATIONS_UPGRADE.md",
    "RESTART_INSTRUCTIONS.md",
    "RUN_ALL_BUTTON_STYLE_FIX.md",
    "RUNTIME_ERROR_FIX.md",
    "SCHEMA_LOCATION_GUIDE.md",
    "SENSOR_DATA_GENERATION_EXPLAINED.md",
    "SETUP_PYTHON_ENV.md",
    "START_HERE.md",
    "TEST_BUTTONS_ON_DASHBOARD.md",
    "TEXT_INPUT_GUIDE.md",
    "TOKEN_STATS_AUTO_UPDATE_FIX.md",
    "UPLOAD_TO_GITHUB.md",
    "VISUAL_GUIDE.md",
    "VOICE_ASSISTANT_COMPLETE_GUIDE.md",
    "VOICE_ASSISTANT_GUIDE.md",
    "VOICE_ASSISTANT_TECHNICAL_BUILD.md",
    "VOICE_RECOGNITION_SETUP.md",
    "WEATHER_INPUT_FIX.md"
)

foreach ($doc in $docsToRemove) {
    Write-Host "  - $doc" -ForegroundColor White
}

Write-Host ""
Write-Host "Test/Script Files (not needed for production):" -ForegroundColor Cyan
$testFilesToRemove = @(
    "create_test_user.py",
    "register_via_api.py",
    "test_auth.py",
    "test_crops_actions.ps1",
    "test_scenarios.html",
    "test_system.py",
    "test_voice_recognition.html",
    "setup.bat",
    "setup.ps1"
)
foreach ($file in $testFilesToRemove) {
    Write-Host "  - $file" -ForegroundColor White
}

Write-Host ""
Write-Host "Temporary/Cache Files:" -ForegroundColor Cyan
Write-Host "  - __pycache__/ folders" -ForegroundColor White
Write-Host "  - *.pyc files" -ForegroundColor White
Write-Host "  - .pytest_cache/" -ForegroundColor White
Write-Host "  - node_modules/ (ignored by Git anyway)" -ForegroundColor White
Write-Host ""
Write-Host "Files that WILL BE KEPT (essential):" -ForegroundColor Green
Write-Host "  ✅ README.md - Main documentation" -ForegroundColor White
Write-Host "  ✅ INSTALLATION.md - Setup guide" -ForegroundColor White
Write-Host "  ✅ QUICKSTART.md - Quick start guide" -ForegroundColor White
Write-Host "  ✅ LICENSE - MIT License" -ForegroundColor White
Write-Host "  ✅ .gitignore - Git ignore rules" -ForegroundColor White
Write-Host "  ✅ .gitattributes - Git attributes" -ForegroundColor White
Write-Host "  ✅ .env.example - Environment template" -ForegroundColor White
Write-Host "  ✅ setup_github.ps1 - GitHub upload script" -ForegroundColor White
Write-Host "  ✅ start_backend.bat - Backend starter" -ForegroundColor White
Write-Host "  ✅ start_frontend.bat - Frontend starter" -ForegroundColor White
Write-Host "  ✅ backend/ - All backend source code" -ForegroundColor White
Write-Host "  ✅ frontend/ - All frontend source code" -ForegroundColor White
Write-Host "  ✅ blockchain/ - Blockchain ledger" -ForegroundColor White
Write-Host "  ✅ data/ - Sample crop data" -ForegroundColor White
Write-Host "  ✅ database/ - Database files" -ForegroundColor White
Write-Host "  ✅ docs/ - Architecture documentation" -ForegroundColor White
Write-Host ""

$confirm = Read-Host "Do you want to proceed with cleanup? (y/n)"
if ($confirm -ne "y") {
    Write-Host "Cancelled." -ForegroundColor Yellow
    pause
    exit
}

Write-Host ""
Write-Host "🧹 Starting cleanup..." -ForegroundColor Yellow
$removedCount = 0
$removedFiles = @()

# Function to safely remove files
function Remove-SafeFile {
    param($path)
    if (Test-Path $path) {
        Remove-Item $path -Force
        Write-Host "  ✓ Removed: $path" -ForegroundColor Gray
        $script:removedFiles += $path
        return 1
    }
    return 0
}

# Function to safely remove directories
function Remove-SafeDirectory {
    param($path)
    if (Test-Path $path) {
        Remove-Item $path -Recurse -Force
        Write-Host "  ✓ Removed directory: $path" -ForegroundColor Gray
        $script:removedFiles += $path
        return 1
    }
    return 0
}

# Remove explanatory documentation files
Write-Host ""
Write-Host "Removing explanatory documentation..." -ForegroundColor Cyan
foreach ($doc in $docsToRemove) {
    $removedCount += Remove-SafeFile $doc
}

# Remove test/script files
Write-Host ""
Write-Host "Removing test files..." -ForegroundColor Cyan
foreach ($file in $testFilesToRemove) {
    $removedCount += Remove-SafeFile $file
}

# Remove Python cache
Write-Host ""
Write-Host "Removing Python cache..." -ForegroundColor Cyan
Get-ChildItem -Recurse -Directory -Filter "__pycache__" -ErrorAction SilentlyContinue | ForEach-Object {
    $removedCount += Remove-SafeDirectory $_.FullName
}
Get-ChildItem -Recurse -Include *.pyc -File -ErrorAction SilentlyContinue | ForEach-Object {
    Remove-Item $_.FullName -Force
    Write-Host "  ✓ Removed: $($_.Name)" -ForegroundColor Gray
    $removedCount++
}
$removedCount += Remove-SafeDirectory ".pytest_cache"

# Remove backend test files
Write-Host ""
Write-Host "Removing backend test files..." -ForegroundColor Cyan
if (Test-Path "backend/test_multilingual_responses.py") {
    $removedCount += Remove-SafeFile "backend/test_multilingual_responses.py"
}

# Remove node_modules (will be in .gitignore anyway)
Write-Host ""
Write-Host "Checking for node_modules..." -ForegroundColor Cyan
if (Test-Path "frontend/node_modules") {
    Write-Host "  ℹ node_modules found (will be ignored by Git automatically)" -ForegroundColor Gray
}

# Remove old/backup files
Write-Host ""
Write-Host "Removing backup files..." -ForegroundColor Cyan
Get-ChildItem -Recurse -Include *.bak, *.old, *.backup -File -ErrorAction SilentlyContinue | ForEach-Object {
    Remove-Item $_.FullName -Force
    Write-Host "  ✓ Removed: $($_.Name)" -ForegroundColor Gray
    $removedCount++
}

# Remove log files
Write-Host ""
Write-Host "Removing log files..." -ForegroundColor Cyan
Get-ChildItem -Recurse -Include *.log -File -ErrorAction SilentlyContinue | ForEach-Object {
    Remove-Item $_.FullName -Force
    Write-Host "  ✓ Removed: $($_.Name)" -ForegroundColor Gray
    $removedCount++
}

# Remove OS-specific files
Write-Host ""
Write-Host "Removing OS-specific files..." -ForegroundColor Cyan
$removedCount += Remove-SafeFile "Thumbs.db"
$removedCount += Remove-SafeFile "desktop.ini"
$removedCount += Remove-SafeFile ".DS_Store"

# Check for .env file
Write-Host ""
Write-Host "Checking for .env files..." -ForegroundColor Cyan
if (Test-Path ".env") {
    $removeEnv = Read-Host ".env file found. Remove it? (y/n) [Recommended: Yes, .env.example will be kept]"
    if ($removeEnv -eq "y") {
        $removedCount += Remove-SafeFile ".env"
    }
}

# Summary
Write-Host ""
Write-Host "======================================" -ForegroundColor Green
Write-Host "✅ Cleanup Complete!" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Green
Write-Host ""
Write-Host "📊 Summary:" -ForegroundColor Yellow
Write-Host "  Files/folders removed: $removedCount" -ForegroundColor Cyan
Write-Host ""
Write-Host "Your project is now clean and GitHub-ready!" -ForegroundColor Green
Write-Host ""
Write-Host "Essential files kept for running the project:" -ForegroundColor Yellow
Write-Host "  📄 README.md - Main documentation" -ForegroundColor White
Write-Host "  📄 INSTALLATION.md - Installation guide" -ForegroundColor White
Write-Host "  📄 QUICKSTART.md - Quick start guide" -ForegroundColor White
Write-Host "  📄 LICENSE - MIT License" -ForegroundColor White
Write-Host "  📄 .gitignore - Git configuration" -ForegroundColor White
Write-Host "  📄 .env.example - Environment template" -ForegroundColor White
Write-Host "  🚀 setup_github.ps1 - GitHub upload helper" -ForegroundColor White
Write-Host "  🚀 start_backend.bat - Start backend server" -ForegroundColor White
Write-Host "  🚀 start_frontend.bat - Start frontend app" -ForegroundColor White
Write-Host "  📂 backend/ - Backend source code + agents" -ForegroundColor White
Write-Host "  📂 frontend/ - React frontend" -ForegroundColor White
Write-Host "  📂 blockchain/ - Blockchain ledger" -ForegroundColor White
Write-Host "  📂 data/ - Sample data" -ForegroundColor White
Write-Host "  📂 docs/ - Architecture docs" -ForegroundColor White
Write-Host ""
Write-Host "Project structure is now clean and professional! 🎉" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Review the remaining files" -ForegroundColor White
Write-Host "  2. Run: .\setup_github.ps1 to upload to GitHub" -ForegroundColor White
Write-Host "  3. Add screenshots after uploading (optional)" -ForegroundColor White
Write-Host ""
pause
