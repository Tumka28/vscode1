@echo off
REM Auto-launch extension in debug mode
REM This script tries to automatically start debugging

title Multi-Agent Chat - Auto Debug

cls
echo.
echo ╔═══════════════════════════════════════════╗
echo ║  Multi-Agent Chat Extension              ║
echo ║  Auto Debug Launcher                      ║
echo ╚═══════════════════════════════════════════╝
echo.

REM Ensure compiled
if not exist "out\extension.js" (
    echo [Compiling...]
    call npm run compile >nul 2>&1
)

echo [1/2] Launching VS Code with debugging...
echo.

REM Method 1: Try to open and trigger debug using command URI
start "" code --goto "src/extension.ts:1:1"
timeout /t 2 /nobreak >nul

REM Method 2: Open debug protocol URL (if extension installed)
start "" "vscode://file/%cd:\=/%?windowId=_blank"

echo [2/2] Instructions:
echo.
echo ┌───────────────────────────────────────────┐
echo │  IN VS CODE:                              │
echo │                                           │
echo │  1. Press F5                              │
echo │  2. Select "Run Extension"                │
echo │  3. Wait for new window                   │
echo │  4. Click robot icon (🤖)                 │
echo └───────────────────────────────────────────┘
echo.

REM Show popup reminder
powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName PresentationFramework; [System.Windows.MessageBox]::Show('Press F5 in VS Code to start debugging!', 'Multi-Agent Chat', 'OK', 'Information')" >nul 2>&1

echo.
echo ═══════════════════════════════════════════
echo  Waiting for you to press F5 in VS Code...
echo ═══════════════════════════════════════════
echo.

timeout /t 10 /nobreak

echo.
echo TIP: Keep this window open for reference!
echo.
pause
