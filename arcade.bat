@echo off
title ARCADE INSANITY - Windows Launcher
echo ============================================
echo    ARCADE INSANITY - 20 ARCADE GAMES
echo ============================================
echo.
echo Launching Arcade Insanity...
echo.

:: Check for Node.js
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [INFO] Node.js not found. Opening games directly...
    echo.
    start "" "index.html"
    exit /b
)

:: Try to start the server
echo [INFO] Starting arcade server...
start /B node server.js
timeout /t 2 >nul

:: Open browser
echo [INFO] Opening browser...
start http://localhost:3000
echo.
echo Server running at http://localhost:3000
echo Close this window to stop the server.
echo.
pause
