@echo off
REM Complete Setup: Install, Compile, and Launch Debug
REM This does everything in one go

title Multi-Agent Chat - Complete Setup

cls
echo.
echo  ╔═══════════════════════════════════════════╗
echo  ║  Multi-Agent Chat Extension              ║
echo  ║  Complete Setup and Launch                ║
echo  ╚═══════════════════════════════════════════╝
echo.
echo  This will:
echo    - Clean old installations
echo    - Install all dependencies
echo    - Compile TypeScript
echo    - Launch VS Code
echo    - Prepare for debugging
echo.
echo  Time: ~2-5 minutes (depending on internet speed)
echo.
pause

cls
echo.
echo ═══════════════════════════════════════════
echo  Step 1/5: Environment Check
echo ═══════════════════════════════════════════
echo.

REM Check Node.js
echo Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ✗ ERROR: Node.js not found!
    echo.
    echo Please install Node.js:
    echo https://nodejs.org/en/download
    echo.
    pause
    exit /b 1
)
for /f "tokens=*" %%i in ('node --version') do set NODE_VERSION=%%i
echo ✓ Node.js %NODE_VERSION%

REM Check npm
echo Checking npm...
npm --version >nul 2>&1
if errorlevel 1 (
    echo ✗ ERROR: npm not found!
    pause
    exit /b 1
)
for /f "tokens=*" %%i in ('npm --version') do set NPM_VERSION=%%i
echo ✓ npm %NPM_VERSION%

REM Check VS Code
echo Checking VS Code...
code --version >nul 2>&1
if errorlevel 1 (
    echo ⚠ WARNING: VS Code command not found in PATH
    echo   Extension will still be prepared
) else (
    for /f "tokens=*" %%i in ('code --version') do (
        set VSCODE_VERSION=%%i
        goto :vscode_found
    )
    :vscode_found
    echo ✓ VS Code %VSCODE_VERSION%
)

echo.
echo Environment check complete!
timeout /t 2 /nobreak >nul

cls
echo.
echo ═══════════════════════════════════════════
echo  Step 2/5: Cleanup
echo ═══════════════════════════════════════════
echo.

if exist node_modules (
    echo Removing old node_modules...
    rmdir /s /q node_modules 2>nul
    echo ✓ node_modules removed
)

if exist package-lock.json (
    echo Removing old package-lock.json...
    del /f /q package-lock.json 2>nul
    echo ✓ package-lock.json removed
)

if exist out (
    echo Cleaning old build...
    rmdir /s /q out 2>nul
    echo ✓ out directory cleaned
)

echo.
echo Cleanup complete!
timeout /t 2 /nobreak >nul

cls
echo.
echo ═══════════════════════════════════════════
echo  Step 3/5: Installing Dependencies
echo ═══════════════════════════════════════════
echo.
echo This may take 2-3 minutes...
echo Please be patient...
echo.

call npm install
if errorlevel 1 (
    echo.
    echo ✗ ERROR: npm install failed!
    echo.
    echo Troubleshooting:
    echo   1. Check your internet connection
    echo   2. Try: npm cache clean --force
    echo   3. Run this script again
    echo.
    pause
    exit /b 1
)

echo.
echo ✓ Dependencies installed successfully!
timeout /t 2 /nobreak >nul

cls
echo.
echo ═══════════════════════════════════════════
echo  Step 4/5: Compiling TypeScript
echo ═══════════════════════════════════════════
echo.

call npm run compile
if errorlevel 1 (
    echo.
    echo ✗ ERROR: TypeScript compilation failed!
    echo.
    echo Check the errors above and fix them.
    echo.
    pause
    exit /b 1
)

echo.
echo ✓ TypeScript compiled successfully!
timeout /t 2 /nobreak >nul

cls
echo.
echo ═══════════════════════════════════════════
echo  Step 5/5: Launching VS Code
echo ═══════════════════════════════════════════
echo.

echo Opening VS Code...
code .

timeout /t 3 /nobreak >nul

cls
echo.
echo  ╔═══════════════════════════════════════════╗
echo  ║           SETUP COMPLETE! ✓               ║
echo  ╚═══════════════════════════════════════════╝
echo.
echo  ┌───────────────────────────────────────────┐
echo  │  HOW TO USE THE EXTENSION:                │
echo  └───────────────────────────────────────────┘
echo.
echo  1. VS Code should now be open
echo.
echo  2. Press F5 (or click Run → Start Debugging)
echo     This launches "Extension Development Host"
echo.
echo  3. In the new window, you'll see:
echo     - Robot icon (🤖) in the left Activity Bar
echo     - Click it to open Multi-Agent Chat
echo.
echo  4. Alternative: Press Ctrl+Shift+P
echo     Type: "Multi-Agent: Open Chat"
echo.
echo  5. Configure your AI provider:
echo     - Ollama (local, free): http://localhost:11434
echo     - OpenAI: Need API key
echo.
echo  ┌───────────────────────────────────────────┐
echo  │  USEFUL COMMANDS:                         │
echo  └───────────────────────────────────────────┘
echo.
echo  QUICK_LAUNCH.bat     → Compile and launch
echo  npm run compile      → Compile only
echo  npm run watch        → Auto-compile on changes
echo  npm run lint         → Check code quality
echo  npm run package      → Create VSIX
echo.
echo ═══════════════════════════════════════════
echo.
echo Press any key to close...
pause >nul
