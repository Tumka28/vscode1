# Building Windows Installer (EXE)

## Prerequisites

### 1. Install Inno Setup
Download and install Inno Setup from:
https://jrsoftware.org/isdl.php

Choose "Inno Setup 6" (latest stable version)

### 2. Prepare Extension
```bash
# Make sure VSIX is built
npm run package
```

### 3. Create Icon (Optional but Recommended)

Convert PNG to ICO:
```bash
# Using ImageMagick
convert images/icon.png -define icon:auto-resize=256,128,64,48,32,16 images/icon.ico

# Or use online converter:
# https://convertio.co/png-ico/
```

## Build Process

### Method 1: Using Inno Setup GUI

1. Open Inno Setup Compiler
2. File → Open → Select `installer/setup.iss`
3. Build → Compile
4. Output will be in `dist/` folder

### Method 2: Using Command Line

```cmd
"C:\Program Files (x86)\Inno Setup 6\ISCC.exe" installer\setup.iss
```

### Method 3: Using PowerShell Script

```powershell
.\installer\build-installer.ps1
```

## Output

**File**: `dist/MultiAgentChat-Setup-1.0.0.exe`
**Size**: ~4-5 MB (depends on compression)

## Testing

1. Run the installer
2. Follow the wizard
3. Extension should be installed to VS Code
4. Verify in VS Code Extensions panel

## Customization

### Change App Information

Edit `setup.iss`:
```ini
#define MyAppName "Your App Name"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Your Name"
#define MyAppURL "https://your-url.com"
```

### Add Files

```ini
[Files]
Source: "path\to\file"; DestDir: "{app}"; Flags: ignoreversion
```

### Change Icon

Replace or update:
```ini
SetupIconFile=..\images\icon.ico
```

### Customize Wizard

Modify the `[Code]` section for custom logic.

## Advanced Options

### Silent Installation

```cmd
MultiAgentChat-Setup-1.0.0.exe /SILENT
```

### Very Silent (no UI)

```cmd
MultiAgentChat-Setup-1.0.0.exe /VERYSILENT
```

### Custom Installation Directory

```cmd
MultiAgentChat-Setup-1.0.0.exe /DIR="C:\Custom\Path"
```

## Distribution

### Sign the Installer (Recommended)

Use a code signing certificate:
```cmd
signtool sign /f cert.pfx /p password /t http://timestamp.server.com dist\MultiAgentChat-Setup-1.0.0.exe
```

### Create Checksum

```powershell
Get-FileHash dist\MultiAgentChat-Setup-1.0.0.exe -Algorithm SHA256 | Format-List
```

## Troubleshooting

### "VS Code not found"
- Ensure VS Code is in PATH
- Or install VS Code first

### "Permission denied"
- Run installer as Administrator
- Or install for current user only

### "Extension install failed"
- Check VS Code is closed
- Try manual install: `code --install-extension path\to\vsix`

## Automated Build

Add to `package.json`:
```json
{
  "scripts": {
    "build:installer": "npm run package && iscc installer\\setup.iss"
  }
}
```

Then run:
```bash
npm run build:installer
```

## CI/CD Integration

### GitHub Actions

```yaml
- name: Build Installer
  run: |
    choco install innosetup -y
    iscc installer\setup.iss

- name: Upload Installer
  uses: actions/upload-artifact@v3
  with:
    name: installer
    path: dist/*.exe
```

## Resources

- [Inno Setup Documentation](https://jrsoftware.org/ishelp/)
- [Inno Setup Examples](https://github.com/jrsoftware/issrc/tree/main/Examples)
- [Code Signing Guide](https://docs.microsoft.com/en-us/windows/win32/seccrypto/signtool)
