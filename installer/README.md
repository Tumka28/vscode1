# Windows Installer

This directory contains files for creating a Windows installer (.exe) for the Multi-Agent Chat extension.

## Quick Start

### Prerequisites
1. Install [Inno Setup](https://jrsoftware.org/isdl.php)
2. Build the extension: `npm run package`

### Build Installer

**Option 1: PowerShell Script (Recommended)**
```powershell
.\installer\build-installer.ps1
```

**Option 2: Inno Setup GUI**
1. Open `installer/setup.iss` in Inno Setup
2. Click Build → Compile

**Option 3: Command Line**
```cmd
"C:\Program Files (x86)\Inno Setup 6\ISCC.exe" installer\setup.iss
```

## Output

**Location**: `dist/MultiAgentChat-Setup-1.0.0.exe`
**Size**: ~4-5 MB

## Features

✓ **Automatic VS Code Extension Installation**
- Detects if VS Code is installed
- Installs VSIX automatically
- Handles PATH detection

✓ **AI Provider Setup Wizard**
- Ollama setup guide
- OpenAI configuration help
- Links to download/API pages

✓ **Documentation Included**
- README, Installation guide
- Web compatibility guide
- Changelog

✓ **Clean Uninstall**
- Removes extension from VS Code
- Cleans up files

## Installer Options

### Silent Installation
```cmd
MultiAgentChat-Setup-1.0.0.exe /SILENT
```

### Very Silent (No UI)
```cmd
MultiAgentChat-Setup-1.0.0.exe /VERYSILENT
```

### Custom Install Directory
```cmd
MultiAgentChat-Setup-1.0.0.exe /DIR="C:\Custom\Path"
```

### Extract Files Only
```cmd
MultiAgentChat-Setup-1.0.0.exe /EXTRACTONLY
```

## Files

- `setup.iss` - Main Inno Setup script
- `installer-info.txt` - Pre-installation information
- `build-installer.ps1` - Automated build script
- `BUILD_INSTALLER.md` - Detailed build guide
- `README.md` - This file

## Advanced

### Code Signing
```powershell
.\installer\build-installer.ps1 -Sign -CertPath "cert.pfx" -CertPassword "password"
```

### Clean Build
```powershell
.\installer\build-installer.ps1 -Clean
```

### Verify Installer
```powershell
Get-AuthenticodeSignature dist\MultiAgentChat-Setup-1.0.0.exe
```

## Customization

Edit `setup.iss` to customize:
- App name, version, publisher
- Files to include
- Custom wizard pages
- Post-install actions

See [BUILD_INSTALLER.md](BUILD_INSTALLER.md) for details.

## Distribution

1. Build installer
2. Generate checksum (automatic)
3. Test on clean system
4. Upload to GitHub Releases
5. (Optional) Sign with certificate

## Troubleshooting

**"Inno Setup not found"**
- Install from https://jrsoftware.org/isdl.php
- Or use Chocolatey: `choco install innosetup`

**"VSIX not found"**
- Run `npm run package` first

**"Permission denied"**
- Run as Administrator
- Or install to user directory only

## Resources

- [Inno Setup Documentation](https://jrsoftware.org/ishelp/)
- [Code Signing Guide](https://docs.microsoft.com/en-us/windows/win32/seccrypto/signtool)
