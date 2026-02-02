# Build & Development Guide

## Development Setup

### Prerequisites
- Node.js 18.x or 20.x
- npm 9+
- VS Code 1.85.0+
- Git

### Initial Setup

```bash
# Clone repository
git clone https://github.com/yourusername/vscode-multi-agent-chat.git
cd vscode-multi-agent-chat

# Install dependencies
npm install

# Compile TypeScript
npm run compile
```

## Development Workflow

### Watch Mode
```bash
npm run watch
# TypeScript will recompile automatically on file changes
```

### Debug Extension
1. Open project in VS Code
2. Press `F5` to launch Extension Development Host
3. Test extension in the new window
4. Set breakpoints in your TypeScript code
5. Check Debug Console for logs

### Web Development
```bash
npm run open-in-browser
# Opens VSCode Web at http://localhost:3000 with extension loaded
```

## Code Quality

### Linting
```bash
# Check for issues
npm run lint

# Auto-fix issues
npm run lint:fix
```

### Type Checking
```bash
# Compile without emitting files (type check only)
npx tsc --noEmit
```

## Testing

### Run Tests
```bash
npm test
```

### Test Coverage
```bash
npm run test:coverage  # TODO: Add coverage script
```

## Building

### Clean Build
```bash
# Remove old build artifacts
npm run clean

# Fresh compile
npm run compile
```

### Package Extension
```bash
# Create .vsix package
npm run package

# Output: vscode-multi-agent-chat-1.0.0.vsix
```

### Check Package Contents
```bash
# List files in package
npx vsce ls

# Inspect package
unzip -l vscode-multi-agent-chat-1.0.0.vsix
```

## Project Structure

```
vscode-multi-agent-chat/
├── .github/
│   └── workflows/          # CI/CD pipelines
│       ├── ci.yml
│       ├── release.yml
│       └── web-test.yml
├── .vscode/
│   ├── launch.json         # Debug configurations
│   └── tasks.json          # Build tasks
├── images/
│   ├── icon.png            # Extension icon
│   └── icon.svg            # Source icon
├── out/                    # Compiled JavaScript (gitignored)
├── src/
│   ├── agents/
│   │   └── agentManager.ts # Multi-agent system
│   ├── chat/
│   │   └── chatProvider.ts # Chat UI and logic
│   ├── models/
│   │   ├── baseProvider.ts
│   │   ├── modelManager.ts
│   │   ├── ollamaProvider.ts
│   │   └── openaiProvider.ts
│   └── extension.ts        # Entry point
├── .gitignore
├── .vscodeignore          # Files excluded from package
├── BUILD.md               # This file
├── CHANGELOG.md
├── INSTALLATION.md
├── LICENSE
├── package.json
├── README.md
├── tsconfig.json
└── WEB_COMPATIBILITY.md
```

## Publishing

### Pre-publish Checklist
- [ ] Update version in `package.json`
- [ ] Update `CHANGELOG.md`
- [ ] Run `npm run lint`
- [ ] Run `npm run compile`
- [ ] Run `npm test`
- [ ] Test extension manually
- [ ] Test web compatibility
- [ ] Update README if needed

### Publish to Marketplace

```bash
# First time: Get a Personal Access Token from Azure DevOps
# https://dev.azure.com → User Settings → Personal Access Tokens

# Login to vsce
npx vsce login your-publisher-name

# Publish (automatically creates package)
npm run publish
# or
npx vsce publish
```

### Publish to Open VSX

```bash
# Get token from https://open-vsx.org/user-settings/tokens

# Publish
npx ovsx publish -p YOUR_TOKEN
```

### GitHub Release

```bash
# Create and push tag
git tag v1.0.0
git push origin v1.0.0

# GitHub Actions will automatically:
# 1. Build the extension
# 2. Create GitHub release
# 3. Upload .vsix file
# 4. Publish to marketplace (if configured)
```

## CI/CD Pipeline

### Automated Workflows

1. **CI (ci.yml)**
   - Triggers: Push/PR to main/develop
   - Runs: Lint, compile, test
   - Matrix: Ubuntu/Windows/macOS × Node 18/20

2. **Release (release.yml)**
   - Triggers: Tag push (v*.*.*)
   - Creates GitHub release
   - Publishes to marketplace
   - Publishes to Open VSX

3. **Web Test (web-test.yml)**
   - Triggers: Push/PR to main/develop
   - Tests web platform compatibility

### Required Secrets (GitHub)
- `VSCE_TOKEN`: VS Code Marketplace token
- `OVSX_TOKEN`: Open VSX token

## Troubleshooting Build Issues

### TypeScript Errors
```bash
# Clear and rebuild
npm run clean
npm install
npm run compile
```

### Dependency Issues
```bash
# Clear node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
```

### Package Issues
```bash
# Check what's included
npx vsce ls

# Validate package
npx vsce package --allow-missing-repository
```

### Web Compatibility
```bash
# Test in browser
npm run open-in-browser

# Check browser console (F12)
# Ensure no Node.js-specific APIs used
```

## Performance Optimization

### Bundle Size
```bash
# Check package size
ls -lh *.vsix

# Large files
npx vsce ls | grep -E "MB|KB" | sort -k2 -h
```

### Icon Optimization
```bash
# Compress PNG
pngquant images/icon.png --output images/icon.png --force

# Or convert from SVG
npx svgexport images/icon.svg images/icon.png 128:128
```

## Code Style

### TypeScript Guidelines
- Use strict mode
- Prefer `const` over `let`
- Use async/await over promises
- Add JSDoc comments for public APIs
- Follow existing code patterns

### Naming Conventions
- Classes: PascalCase
- Functions/methods: camelCase
- Constants: UPPER_SNAKE_CASE
- Files: camelCase.ts

### Error Handling
- Always catch and log errors
- Provide user-friendly error messages
- Use try-catch for async operations
- Log to console for debugging

## Contributing

1. Fork the repository
2. Create feature branch
3. Make changes
4. Run linter and tests
5. Commit with clear message
6. Push and create PR

## Resources

- [VS Code Extension API](https://code.visualstudio.com/api)
- [Extension Guidelines](https://code.visualstudio.com/api/references/extension-guidelines)
- [Publishing Extensions](https://code.visualstudio.com/api/working-with-extensions/publishing-extension)
- [Web Extensions](https://code.visualstudio.com/api/extension-guides/web-extensions)
