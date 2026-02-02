@echo off
REM Fix NPM Install and Launch Extension
REM This script installs dependencies and starts the extension

echo ========================================
echo  Multi-Agent Chat - Setup and Launch
echo ========================================
echo.

REM Step 1: Check Node.js
echo [1/5] Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js not found!
    echo Please install Node.js from: https://nodejs.org
    pause
    exit /b 1
)
echo    Node.js found:
node --version
echo.

REM Step 2: Clean install
echo [2/5] Cleaning old installation...
if exist node_modules (
    echo    Removing old node_modules...
    rmdir /s /q node_modules
)
if exist package-lock.json (
    echo    Removing old package-lock.json...
    del /f /q package-lock.json
)
echo    Cleanup complete!
echo.

REM Step 3: Install dependencies
echo [3/5] Installing dependencies...
echo    This may take a few minutes...
call npm install
if errorlevel 1 (
    echo ERROR: NPM install failed!
    pause
    exit /b 1
)
echo    Dependencies installed!
echo.

REM Step 4: Compile TypeScript
echo [4/5] Compiling TypeScript...
call npm run compile
if errorlevel 1 (
    echo ERROR: Compilation failed!
    pause
    exit /b 1
)
echo    Compilation complete!
echo.

REM Step 5: Launch Extension
echo [5/5] Launching Extension...
echo.
echo ========================================
echo  Extension Ready!
echo ========================================
echo.
echo Opening VS Code with extension...
echo.

REM Open VS Code
code .

REM Wait a bit
timeout /t 3 /nobreak >nul

echo.
echo NEXT STEPS:
echo   1. VS Code will open
echo   2. Press F5 to launch Extension Development Host
echo   3. In the new window, click the robot icon (robot emoji)
echo   4. Or press Ctrl+Shift+P and type: Multi-Agent: Open Chat
echo.
echo ========================================
echo.
echo Done! Press any key to exit...
pause >nul
