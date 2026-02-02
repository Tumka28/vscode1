# Multi-Agent Chat Extension Startup Script

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Multi-Agent Chat Extension" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "[1/2] Opening extension folder in Cursor..." -ForegroundColor Yellow
Set-Location $PSScriptRoot
code .

Write-Host ""
Write-Host "[2/2] Instructions:" -ForegroundColor Yellow
Write-Host "   1. Cursor window will open" -ForegroundColor White
Write-Host "   2. Press F5 to run extension" -ForegroundColor White
Write-Host "   3. New 'Extension Development Host' window opens" -ForegroundColor White
Write-Host "   4. Press F1 and type: Multi-Agent: Open Chat" -ForegroundColor White
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Waiting for Cursor to load..." -ForegroundColor Gray

# Wait a bit then show completion message
Start-Sleep -Seconds 3
Write-Host ""
Write-Host "✅ Extension folder opened!" -ForegroundColor Green
Write-Host "   Now press F5 in Cursor to launch the extension" -ForegroundColor Yellow
Write-Host ""
