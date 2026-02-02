@echo off
REM Multi-Agent Chat Extension Startup Script

echo ========================================
echo  Multi-Agent Chat Extension
echo ========================================
echo.

echo [1/2] Opening extension in Cursor...
cd /d "%~dp0"
code .

echo.
echo [2/2] Starting Extension Development Host...
echo.
echo NEXT STEPS:
echo   1. Cursor window will open
echo   2. Press F5 to run extension
echo   3. New window will open with extension loaded
echo   4. Press F1 and type: Multi-Agent: Open Chat
echo.
echo ========================================

pause
