@echo off
REM Smart Farming System - Quick Setup
REM Double-click this file to run setup

echo ========================================
echo   Smart Farming AI System - Setup
echo ========================================
echo.

cd "c:\Users\sarth\OneDrive\Desktop\New folder (4)"

echo [1/6] Creating virtual environment...
python -m venv venv
if %errorlevel% neq 0 (
    echo ERROR: Failed to create virtual environment
    echo Make sure Python is installed: python.org
    pause
    exit /b 1
)
echo Done!
echo.

echo [2/6] Upgrading pip...
venv\Scripts\python.exe -m pip install --upgrade pip setuptools wheel --quiet
echo Done!
echo.

echo [3/6] Installing backend packages...
echo This may take 2-5 minutes...
cd backend
..\venv\Scripts\pip.exe install fastapi uvicorn pydantic sqlalchemy python-multipart requests --quiet
if %errorlevel% neq 0 (
    echo WARNING: Some packages may have failed to install
)
echo Done!
echo.

echo [4/6] Installing numpy (optional)...
..\venv\Scripts\pip.exe install numpy --quiet 2>nul
echo Done!
echo.

echo [5/6] Installing frontend packages...
echo This may take 3-5 minutes...
cd ..\frontend
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Frontend installation failed
    echo Make sure Node.js is installed: nodejs.org
    pause
    exit /b 1
)
echo Done!
echo.

echo [6/6] Setup complete!
echo.
echo ========================================
echo   SETUP COMPLETE!
echo ========================================
echo.
echo TO START THE SYSTEM:
echo.
echo 1. Open TWO Command Prompt windows
echo.
echo 2. In Terminal 1 (Backend):
echo    cd backend
echo    ..\venv\Scripts\python.exe main.py
echo.
echo 3. In Terminal 2 (Frontend):
echo    cd frontend
echo    npm start
echo.
echo 4. Browser will open at: http://localhost:3000
echo.
echo Press any key to exit...
pause >nul
