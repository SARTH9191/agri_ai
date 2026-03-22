@echo off
echo ========================================
echo   RESTARTING SMART FARMING AI SYSTEM
echo ========================================
echo.

echo [1/3] Stopping any running processes...
taskkill /F /IM python.exe /FI "WINDOWTITLE eq backend*" 2>nul
taskkill /F /IM node.exe /FI "WINDOWTITLE eq npm*" 2>nul
timeout /t 2 >nul

echo.
echo [2/3] Starting Backend Server...
start "Smart Farming Backend" cmd /k "cd /d %~dp0backend && echo Starting Backend Server... && python main.py"
timeout /t 5 >nul

echo.
echo [3/3] Starting Frontend Server...
start "Smart Farming Frontend" cmd /k "cd /d %~dp0frontend && echo Starting Frontend Server... && npm start"

echo.
echo ========================================
echo   SYSTEM RESTART COMPLETE
echo ========================================
echo.
echo Backend: http://localhost:8000
echo Frontend: http://localhost:3000
echo.
echo Both servers are starting in separate windows...
echo Close those windows to stop the servers.
echo.
pause
