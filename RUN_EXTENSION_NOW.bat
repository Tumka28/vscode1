@echo off
title Multi-Agent Chat - Launch Extension

cls
echo.
echo  ╔═══════════════════════════════════════════╗
echo  ║  Multi-Agent Chat Extension              ║
echo  ║  Launching NOW...                         ║
echo  ╚═══════════════════════════════════════════╝
echo.

REM Check if compiled
if not exist "out\extension.js" (
    echo Compiling TypeScript...
    call npm run compile
    if errorlevel 1 (
        echo ERROR: Compilation failed!
        pause
        exit /b 1
    )
    echo Compilation complete!
    echo.
)

echo [1/3] Opening VS Code...
start "" code .

echo [2/3] Waiting for VS Code to load...
timeout /t 4 /nobreak >nul

echo [3/3] Ready!
echo.
echo ═══════════════════════════════════════════
echo  ATTENTION - READ THIS!
echo ═══════════════════════════════════════════
echo.
echo  VS Code is now open.
echo.
echo  TO START THE EXTENSION:
echo.
echo    Press F5 key
echo    (or click Run ^> Start Debugging)
echo.
echo  A new window will open with your extension!
echo.
echo ═══════════════════════════════════════════
echo.

REM Show notification using PowerShell
powershell -Command "& {Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('VS Code is ready!`n`nPress F5 to launch the extension`n`nLook for the Robot icon (🤖) in the Activity Bar', 'Multi-Agent Chat Extension', 'OK', 'Information')}"

echo.
echo Script finished. You can close this window.
echo.
pause
