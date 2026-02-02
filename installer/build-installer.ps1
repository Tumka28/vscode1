# Build Windows Installer
# PowerShell script to automate installer creation

param(
    [switch]$Clean,
    [switch]$Sign,
    [string]$CertPath = "",
    [string]$CertPassword = ""
)

$ErrorActionPreference = "Stop"

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Multi-Agent Chat Installer Builder" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# Configuration
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$InstallerDir = $PSScriptRoot
$DistDir = Join-Path $ProjectRoot "dist"
$SetupScript = Join-Path $InstallerDir "setup.iss"
$InnoSetupPath = "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe"

# Step 1: Check prerequisites
Write-Host "[1/6] Checking prerequisites..." -ForegroundColor Yellow

if (-not (Test-Path $InnoSetupPath)) {
    Write-Host "Error: Inno Setup not found!" -ForegroundColor Red
    Write-Host "Please install from: https://jrsoftware.org/isdl.php" -ForegroundColor Red
    exit 1
}
Write-Host "  ✓ Inno Setup found" -ForegroundColor Green

if (-not (Test-Path $SetupScript)) {
    Write-Host "Error: setup.iss not found!" -ForegroundColor Red
    exit 1
}
Write-Host "  ✓ Setup script found" -ForegroundColor Green

# Step 2: Clean previous builds
if ($Clean) {
    Write-Host "[2/6] Cleaning previous builds..." -ForegroundColor Yellow
    if (Test-Path $DistDir) {
        Remove-Item "$DistDir\*.exe" -Force -ErrorAction SilentlyContinue
        Write-Host "  ✓ Cleaned dist folder" -ForegroundColor Green
    }
} else {
    Write-Host "[2/6] Skipping clean (use -Clean to enable)" -ForegroundColor Gray
}

# Step 3: Build extension VSIX
Write-Host "[3/6] Building extension package..." -ForegroundColor Yellow
Set-Location $ProjectRoot

$vsixFiles = Get-ChildItem -Filter "*.vsix" -ErrorAction SilentlyContinue
if ($vsixFiles.Count -eq 0) {
    Write-Host "  No VSIX found, building..." -ForegroundColor Yellow
    npm run package
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Error: Failed to build VSIX" -ForegroundColor Red
        exit 1
    }
    Write-Host "  ✓ VSIX built successfully" -ForegroundColor Green
} else {
    Write-Host "  ✓ VSIX already exists: $($vsixFiles[0].Name)" -ForegroundColor Green
}

# Step 4: Create dist directory
Write-Host "[4/6] Preparing output directory..." -ForegroundColor Yellow
if (-not (Test-Path $DistDir)) {
    New-Item -ItemType Directory -Path $DistDir | Out-Null
    Write-Host "  ✓ Created dist folder" -ForegroundColor Green
} else {
    Write-Host "  ✓ Dist folder exists" -ForegroundColor Green
}

# Step 5: Build installer
Write-Host "[5/6] Building installer..." -ForegroundColor Yellow
Write-Host "  Running Inno Setup Compiler..." -ForegroundColor Gray

$process = Start-Process -FilePath $InnoSetupPath `
    -ArgumentList "`"$SetupScript`"" `
    -NoNewWindow `
    -PassThru `
    -Wait

if ($process.ExitCode -ne 0) {
    Write-Host "Error: Installer build failed!" -ForegroundColor Red
    exit 1
}

$installerFiles = Get-ChildItem "$DistDir\*.exe"
if ($installerFiles.Count -eq 0) {
    Write-Host "Error: No installer file created!" -ForegroundColor Red
    exit 1
}

$installerFile = $installerFiles[0]
$installerSize = [math]::Round($installerFile.Length / 1MB, 2)
Write-Host "  ✓ Installer created: $($installerFile.Name)" -ForegroundColor Green
Write-Host "  ✓ Size: $installerSize MB" -ForegroundColor Green

# Step 6: Code signing (optional)
if ($Sign) {
    Write-Host "[6/6] Signing installer..." -ForegroundColor Yellow

    if (-not $CertPath) {
        Write-Host "Error: Certificate path required for signing (-CertPath)" -ForegroundColor Red
        exit 1
    }

    if (-not (Test-Path $CertPath)) {
        Write-Host "Error: Certificate not found: $CertPath" -ForegroundColor Red
        exit 1
    }

    $signToolPath = "C:\Program Files (x86)\Windows Kits\10\bin\*\x64\signtool.exe"
    $signTool = Get-ChildItem $signToolPath -ErrorAction SilentlyContinue | Select-Object -First 1

    if (-not $signTool) {
        Write-Host "Error: signtool.exe not found!" -ForegroundColor Red
        Write-Host "Install Windows SDK: https://developer.microsoft.com/en-us/windows/downloads/windows-sdk/" -ForegroundColor Yellow
        exit 1
    }

    $signArgs = @(
        "sign",
        "/f", "`"$CertPath`"",
        "/t", "http://timestamp.digicert.com"
    )

    if ($CertPassword) {
        $signArgs += @("/p", "`"$CertPassword`"")
    }

    $signArgs += "`"$($installerFile.FullName)`""

    & $signTool.FullName $signArgs

    if ($LASTEXITCODE -eq 0) {
        Write-Host "  ✓ Installer signed successfully" -ForegroundColor Green
    } else {
        Write-Host "  ✗ Signing failed" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "[6/6] Skipping code signing (use -Sign to enable)" -ForegroundColor Gray
}

# Generate checksum
Write-Host ""
Write-Host "Generating SHA256 checksum..." -ForegroundColor Yellow
$hash = Get-FileHash $installerFile.FullName -Algorithm SHA256
Write-Host "  SHA256: $($hash.Hash)" -ForegroundColor Cyan

# Save checksum to file
$checksumFile = "$($installerFile.FullName).sha256"
$hash.Hash | Out-File -FilePath $checksumFile -Encoding ASCII
Write-Host "  ✓ Checksum saved: $($installerFile.Name).sha256" -ForegroundColor Green

# Summary
Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Build Complete!" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Installer: $($installerFile.FullName)" -ForegroundColor White
Write-Host "Size: $installerSize MB" -ForegroundColor White
Write-Host "Checksum: $checksumFile" -ForegroundColor White
Write-Host ""
Write-Host "To test the installer, run:" -ForegroundColor Yellow
Write-Host "  $($installerFile.FullName)" -ForegroundColor Cyan
Write-Host ""
Write-Host "For silent install:" -ForegroundColor Yellow
Write-Host "  $($installerFile.FullName) /SILENT" -ForegroundColor Cyan
Write-Host ""
