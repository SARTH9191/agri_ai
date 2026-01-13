# Automated Project Cleanup - Removes unnecessary files
# Run this to clean your project before GitHub upload

Write-Host "🧹 Auto-Cleanup Starting..." -ForegroundColor Green

$removedCount = 0

# Documentation files to remove (explanatory only, not needed to run)
$docsToRemove = @(
    "AI_ML_CLARIFICATION.md", "AUTHENTICATION_SYSTEM_DOCS.md", "BLOCKCHAIN_ENHANCED_GUIDE.md",
    "BLOCKCHAIN_IMPLEMENTATION_GUIDE.md", "BLOCKCHAIN_QUICK_SUMMARY.md", "BLOCKCHAIN_VISUAL_GUIDE.md",
    "COMMANDS.md", "COMPLETE_API_DOCUMENTATION.md", "COMPLETE_TECHNOLOGY_DOCUMENTATION.md",
    "CONTRIBUTING.md", "CROPS_AND_ACTIONS_GUIDE.md", "DATA_STORAGE_OPTIONS.md",
    "DATABASE_MANAGEMENT_CONCEPTS.md", "DATABASE_UPDATE_SUMMARY.md", "DATABASE_VISUAL_GUIDE.md",
    "FILTER_FIX.md", "FILTER_NOT_WORKING_FIX.md", "FIX_GREEN_TOKENS_AUTO_LOG.md",
    "FIX_INVALID_LOGIN_ERROR.md", "FIX_USER_NOT_FOUND_ERROR.md", "FRONTEND_INTEGRATION_COMPLETE.md",
    "GITHUB_READY.md", "HORIZONTAL_LAYOUT_RESTORE.md", "HOW_TO_EARN_GREEN_TOKENS.md",
    "HOW_TO_VIEW_DATABASE.md", "INDEX.md", "LOGIN_AND_REFRESH_UPDATE.md",
    "LOGIN_CREDENTIALS_GUIDE.md", "LOGIN_NO_SCROLL_FIX.md", "LOGIN_UPDATE_SUMMARY.md",
    "MARATHI_GUIDE.md", "MULTILINGUAL_FIX_DOCUMENTATION.md", "NAME_AND_UPDATE_FIX.md",
    "PATENT_APPLICATION_COMPLETE.md", "PROJECT_CONTRIBUTION_REVIEW.md", "PROJECT_SUMMARY.md",
    "QUICK_COMMANDS.md", "QUICK_FIX_REFERENCE.md", "QUICK_START_VOICE.md",
    "QUICK_SUMMARY.md", "QUICK_TOKEN_EARNING_GUIDE.md", "QUICKSTART_CROPS_ACTIONS.md",
    "REAL_TIME_BLOCKCHAIN_UPDATES.md", "REALTIME_DEMO_GUIDE.md", "REALTIME_RECOMMENDATIONS_UPGRADE.md",
    "RESTART_INSTRUCTIONS.md", "RUN_ALL_BUTTON_STYLE_FIX.md", "RUNTIME_ERROR_FIX.md",
    "SCHEMA_LOCATION_GUIDE.md", "SENSOR_DATA_GENERATION_EXPLAINED.md", "SETUP_PYTHON_ENV.md",
    "START_HERE.md", "TEST_BUTTONS_ON_DASHBOARD.md", "TEXT_INPUT_GUIDE.md",
    "TOKEN_STATS_AUTO_UPDATE_FIX.md", "UPLOAD_TO_GITHUB.md", "VISUAL_GUIDE.md",
    "VOICE_ASSISTANT_COMPLETE_GUIDE.md", "VOICE_ASSISTANT_GUIDE.md", "VOICE_ASSISTANT_TECHNICAL_BUILD.md",
    "VOICE_RECOGNITION_SETUP.md", "WEATHER_INPUT_FIX.md"
)

# Test files to remove
$testFiles = @(
    "create_test_user.py", "register_via_api.py", "test_auth.py",
    "test_crops_actions.ps1", "test_scenarios.html", "test_system.py",
    "test_voice_recognition.html", "setup.bat", "setup.ps1",
    "backend/test_multilingual_responses.py", "cleanup_project.ps1"
)

Write-Host "Removing documentation files..." -ForegroundColor Yellow
foreach ($doc in $docsToRemove) {
    if (Test-Path $doc) {
        Remove-Item $doc -Force
        Write-Host "  ✓ $doc" -ForegroundColor Gray
        $removedCount++
    }
}

Write-Host "Removing test files..." -ForegroundColor Yellow
foreach ($file in $testFiles) {
    if (Test-Path $file) {
        Remove-Item $file -Force
        Write-Host "  ✓ $file" -ForegroundColor Gray
        $removedCount++
    }
}

Write-Host "Removing cache files..." -ForegroundColor Yellow
Get-ChildItem -Recurse -Directory -Filter "__pycache__" -ErrorAction SilentlyContinue | ForEach-Object {
    Remove-Item $_.FullName -Recurse -Force
    Write-Host "  ✓ $($_.FullName)" -ForegroundColor Gray
    $removedCount++
}

Get-ChildItem -Recurse -Include *.pyc,*.log -File -ErrorAction SilentlyContinue | ForEach-Object {
    Remove-Item $_.FullName -Force
    $removedCount++
}

if (Test-Path ".pytest_cache") { Remove-Item ".pytest_cache" -Recurse -Force; $removedCount++ }
if (Test-Path "Thumbs.db") { Remove-Item "Thumbs.db" -Force; $removedCount++ }
if (Test-Path ".DS_Store") { Remove-Item ".DS_Store" -Force; $removedCount++ }

Write-Host ""
Write-Host "✅ Cleanup Complete! Removed $removedCount items" -ForegroundColor Green
Write-Host ""
Write-Host "Your project is now GitHub-ready!" -ForegroundColor Cyan
Write-Host "Next: Run .\setup_github.ps1 to upload" -ForegroundColor Yellow
