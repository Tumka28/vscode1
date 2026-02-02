# Multi-Agent Chat Extension - PowerShell Launcher
# This script opens VS Code and guides you to launch the extension

# Set up console
$host.UI.RawUI.WindowTitle = "Multi-Agent Chat - Launch Extension"
Clear-Host

Write-Host ""
Write-Host "  ╔═══════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "  ║  Multi-Agent Chat Extension              ║" -ForegroundColor White
Write-Host "  ║  Launching NOW...                         ║" -ForegroundColor Green
Write-Host "  ╚═══════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Check if compiled
if (-not (Test-Path "out\extension.js")) {
    Write-Host "Compiling TypeScript..." -ForegroundColor Yellow
    npm run compile
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Compilation failed!" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
    Write-Host "✓ Compilation complete!" -ForegroundColor Green
    Write-Host ""
}

Write-Host "[1/3] Opening VS Code..." -ForegroundColor Yellow
Start-Process code -ArgumentList "." -WindowStyle Normal

Write-Host "[2/3] Waiting for VS Code to load..." -ForegroundColor Yellow
Start-Sleep -Seconds 4

Write-Host "[3/3] Ready!" -ForegroundColor Green
Write-Host ""
Write-Host "═══════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  ATTENTION - READ THIS!" -ForegroundColor Yellow -BackgroundColor DarkRed
Write-Host "═══════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "  VS Code is now open." -ForegroundColor White
Write-Host ""
Write-Host "  TO START THE EXTENSION:" -ForegroundColor Yellow
Write-Host ""
Write-Host "    Press F5 key" -ForegroundColor Green
Write-Host "    (or click Run > Start Debugging)" -ForegroundColor Gray
Write-Host ""
Write-Host "  A new window will open with your extension!" -ForegroundColor White
Write-Host ""
Write-Host "═══════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Show notification balloon
Add-Type -AssemblyName System.Windows.Forms
$notification = New-Object System.Windows.Forms.NotifyIcon
$notification.Icon = [System.Drawing.SystemIcons]::Information
$notification.BalloonTipIcon = [System.Windows.Forms.ToolTipIcon]::Info
$notification.BalloonTipTitle = "Multi-Agent Chat Extension"
$notification.BalloonTipText = "VS Code is ready! Press F5 to launch the extension"
$notification.Visible = $true
$notification.ShowBalloonTip(5000)

# Also show message box
[System.Windows.Forms.MessageBox]::Show(
    "VS Code is now open!`n`nPress F5 to launch the extension`n`n" + 
    "Look for the Robot icon (🤖) in the Activity Bar after launching",
    "Multi-Agent Chat Extension",
    [System.Windows.Forms.MessageBoxButtons]::OK,
    [System.Windows.Forms.MessageBoxIcon]::Information
) | Out-Null

# Cleanup
$notification.Dispose()

Write-Host "✓ Script finished. You can close this window." -ForegroundColor Green
Write-Host ""
Read-Host "Press Enter to exit"
