@echo off
REM Launch Extension in Debug Mode
REM Opens VS Code and automatically starts debugging

echo ========================================
echo  Multi-Agent Chat - Debug Launch
echo ========================================
echo.

REM Check if compiled
if not exist out\extension.js (
    echo Extension not compiled! Compiling now...
    call npm run compile
    if errorlevel 1 (
        echo ERROR: Compilation failed!
        pause
        exit /b 1
    )
)

echo Launching Extension Development Host...
echo.

REM Open VS Code and start debugging
code . --goto src\extension.ts

echo.
echo ========================================
echo  Instructions:
echo ========================================
echo.
echo   1. VS Code opened with extension.ts
echo   2. Press F5 to start debugging
echo   3. New window opens with extension loaded
echo   4. Look for the robot icon in Activity Bar
echo   5. Or press Ctrl+Shift+P → "Multi-Agent: Open Chat"
echo.
echo ========================================
echo.
pause
