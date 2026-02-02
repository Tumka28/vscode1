@echo off
REM Quick Launch - Just compile and run (assumes npm install is done)

echo ========================================
echo  Multi-Agent Chat - Quick Launch
echo ========================================
echo.

REM Check if node_modules exists
if not exist node_modules (
    echo ERROR: Dependencies not installed!
    echo Please run FIX_NPM_INSTALL.bat first
    echo.
    pause
    exit /b 1
)

echo [1/2] Compiling TypeScript...
call npm run compile
if errorlevel 1 (
    echo ERROR: Compilation failed!
    pause
    exit /b 1
)
echo    Compilation complete!
echo.

echo [2/2] Launching Extension...
code .

timeout /t 2 /nobreak >nul

echo.
echo ✓ VS Code opened!
echo   Press F5 to launch the extension
echo.
pause
