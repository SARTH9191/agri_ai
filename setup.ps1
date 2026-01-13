# Smart Farming System - Automated Setup Script
# Run this script to set up everything automatically

Write-Host @"
╔════════════════════════════════════════════════════╗
║   🌾 Smart Farming AI System - Auto Setup 🤖      ║
╔════════════════════════════════════════════════════╝
"@ -ForegroundColor Green

# Get project path
$ProjectPath = "c:\Users\sarth\OneDrive\Desktop\New folder (4)"

# Step 1: Check Python
Write-Host "`n[1/7] 🐍 Checking Python installation..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version 2>&1
    Write-Host "   ✅ Found: $pythonVersion" -ForegroundColor Green
    
    if ($pythonVersion -match "3\.13") {
        Write-Host "   ⚠️  Warning: Python 3.13 may have compatibility issues" -ForegroundColor Red
        Write-Host "   💡 Recommended: Install Python 3.11 for best compatibility" -ForegroundColor Cyan
    }
} catch {
    Write-Host "   ❌ Python not found! Please install Python 3.11 from python.org" -ForegroundColor Red
    exit 1
}

# Step 2: Check Node.js
Write-Host "`n[2/7] 📦 Checking Node.js installation..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version 2>&1
    Write-Host "   ✅ Found: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "   ❌ Node.js not found! Please install Node.js from nodejs.org" -ForegroundColor Red
    exit 1
}

# Step 3: Navigate to project
Write-Host "`n[3/7] 📁 Navigating to project directory..." -ForegroundColor Yellow
Set-Location $ProjectPath
Write-Host "   ✅ Current directory: $PWD" -ForegroundColor Green

# Step 4: Create virtual environment
Write-Host "`n[4/7] 🔧 Creating Python virtual environment..." -ForegroundColor Yellow
if (Test-Path "venv") {
    Write-Host "   ⚠️  Virtual environment already exists. Skipping..." -ForegroundColor Cyan
} else {
    python -m venv venv
    Write-Host "   ✅ Virtual environment created!" -ForegroundColor Green
}

# Step 5: Activate virtual environment and install Python packages
Write-Host "`n[5/7] 📥 Installing Python packages..." -ForegroundColor Yellow
Write-Host "   This may take 2-5 minutes..." -ForegroundColor Gray

# Activate venv and install packages
& "$ProjectPath\venv\Scripts\python.exe" -m pip install --upgrade pip setuptools wheel --quiet
Write-Host "   ✅ Upgraded pip, setuptools, wheel" -ForegroundColor Green

Set-Location "$ProjectPath\backend"

# Install packages one by one for better error handling
$packages = @(
    "fastapi",
    "uvicorn[standard]",
    "pydantic",
    "sqlalchemy",
    "python-multipart",
    "requests"
)

foreach ($package in $packages) {
    Write-Host "   Installing $package..." -ForegroundColor Gray
    & "$ProjectPath\venv\Scripts\pip.exe" install $package --quiet
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   ✅ $package installed" -ForegroundColor Green
    } else {
        Write-Host "   ⚠️  $package installation had issues (may still work)" -ForegroundColor Yellow
    }
}

# Try to install NumPy (optional, may fail on Python 3.13)
Write-Host "   Installing numpy (optional)..." -ForegroundColor Gray
& "$ProjectPath\venv\Scripts\pip.exe" install numpy --quiet 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✅ numpy installed" -ForegroundColor Green
} else {
    Write-Host "   ⚠️  numpy skipped (not critical for basic functionality)" -ForegroundColor Yellow
}

# Step 6: Install frontend packages
Write-Host "`n[6/7] 📦 Installing Node.js packages..." -ForegroundColor Yellow
Write-Host "   This may take 3-5 minutes..." -ForegroundColor Gray
Set-Location "$ProjectPath\frontend"

if (Test-Path "node_modules") {
    Write-Host "   ⚠️  node_modules already exists. Skipping..." -ForegroundColor Cyan
} else {
    npm install 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "   ✅ Frontend packages installed!" -ForegroundColor Green
    } else {
        Write-Host "   ⚠️  Frontend installation had issues. Try running 'npm install' manually" -ForegroundColor Yellow
    }
}

# Step 7: Create startup scripts
Write-Host "`n[7/7] 📝 Creating startup scripts..." -ForegroundColor Yellow

# Create backend starter
$backendScript = @"
# Start Backend Server
Write-Host "🚀 Starting Smart Farming Backend Server..." -ForegroundColor Green
Set-Location "$ProjectPath\backend"
& "$ProjectPath\venv\Scripts\python.exe" main.py
"@
$backendScript | Out-File -FilePath "$ProjectPath\start_backend.ps1" -Encoding UTF8
Write-Host "   ✅ Created start_backend.ps1" -ForegroundColor Green

# Create frontend starter
$frontendScript = @"
# Start Frontend Server
Write-Host "🚀 Starting Smart Farming Frontend..." -ForegroundColor Green
Set-Location "$ProjectPath\frontend"
npm start
"@
$frontendScript | Out-File -FilePath "$ProjectPath\start_frontend.ps1" -Encoding UTF8
Write-Host "   ✅ Created start_frontend.ps1" -ForegroundColor Green

# Step 8: Summary
Write-Host @"

╔═══════════════════════════════════════════════════════════════╗
║              ✅ SETUP COMPLETE! ✅                             ║
╠═══════════════════════════════════════════════════════════════╣
║                                                               ║
║  🎯 TO START THE SYSTEM:                                      ║
║                                                               ║
║  Option 1 - Using Startup Scripts:                           ║
║  ----------------------------------                           ║
║  Terminal 1: .\start_backend.ps1                             ║
║  Terminal 2: .\start_frontend.ps1                            ║
║                                                               ║
║  Option 2 - Manual Start:                                    ║
║  ----------------------------------                           ║
║  Terminal 1:                                                  ║
║    cd "$ProjectPath\backend"
║    & "$ProjectPath\venv\Scripts\python.exe" main.py
║                                                               ║
║  Terminal 2:                                                  ║
║    cd "$ProjectPath\frontend"
║    npm start                                                  ║
║                                                               ║
║  🌐 ACCESS URLS:                                              ║
║  ----------------------------------                           ║
║  Frontend:  http://localhost:3000                            ║
║  Backend:   http://localhost:8000                            ║
║  API Docs:  http://localhost:8000/docs                       ║
║                                                               ║
║  📚 DOCUMENTATION:                                            ║
║  ----------------------------------                           ║
║  - SETUP_PYTHON_ENV.md - Detailed setup guide                ║
║  - COMMANDS.md - All terminal commands                       ║
║  - QUICKSTART.md - 5-minute quick start                      ║
║  - README.md - Project overview                              ║
║                                                               ║
║  🧪 RUN TESTS:                                                ║
║  ----------------------------------                           ║
║  & "$ProjectPath\venv\Scripts\python.exe" test_system.py
║                                                               ║
╚═══════════════════════════════════════════════════════════════╝

"@ -ForegroundColor Green

Write-Host "🌾 Ready to revolutionize farming with AI! 🤖" -ForegroundColor Cyan
Write-Host ""
