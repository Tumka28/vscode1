# Web Platform Compatibility Guide

This document explains how the Multi-Agent Chat extension works on VS Code Web platforms.

## Overview

The extension is fully compatible with:
- ✅ VS Code Web (vscode.dev)
- ✅ GitHub Codespaces
- ✅ github.dev
- ✅ Local development server (`npm run open-in-browser`)

## Key Changes for Web Support

### 1. Fetch API Instead of Axios

The extension uses browser-native `fetch()` API instead of Node.js `axios`:

```typescript
// Before (Node.js only)
import axios from 'axios';
const response = await axios.get(url);

// After (Web compatible)
const response = await fetch(url);
const data = await response.json();
```

### 2. Streaming with ReadableStream

Web-compatible streaming uses `ReadableStream`:

```typescript
const response = await fetch(url, { method: 'POST', body: JSON.stringify(data) });
const reader = response.body.getReader();
const decoder = new TextDecoder();

while (true) {
  const { done, value } = await reader.read();
  if (done) break;
  const text = decoder.decode(value, { stream: true });
  // Process streamed data
}
```

### 3. Package.json Configuration

```json
{
  "main": "./out/extension.js",
  "browser": "./out/extension.js",
  "scripts": {
    "open-in-browser": "vscode-test-web --browserType=chromium --extensionDevelopmentPath=. ."
  }
}
```

## CORS Configuration for Ollama

When using Ollama from a browser, CORS must be configured:

### Option 1: Environment Variable (Recommended)

```bash
# Set before starting Ollama
export OLLAMA_ORIGINS="http://localhost:3000,https://vscode.dev,https://github.dev"
ollama serve
```

### Option 2: Systemd Service (Linux)

Edit `/etc/systemd/system/ollama.service`:

```ini
[Service]
Environment="OLLAMA_ORIGINS=http://localhost:3000,https://vscode.dev,https://github.dev"
```

Then reload:
```bash
sudo systemctl daemon-reload
sudo systemctl restart ollama
```

### Option 3: Launchd Service (macOS)

Edit `~/Library/LaunchAgents/com.ollama.ollama.plist`:

```xml
<key>EnvironmentVariables</key>
<dict>
  <key>OLLAMA_ORIGINS</key>
  <string>http://localhost:3000,https://vscode.dev,https://github.dev</string>
</dict>
```

Then reload:
```bash
launchctl unload ~/Library/LaunchAgents/com.ollama.ollama.plist
launchctl load ~/Library/LaunchAgents/com.ollama.ollama.plist
```

### Option 4: Reverse Proxy (Advanced)

Use nginx or similar to proxy Ollama with CORS headers:

```nginx
location /ollama/ {
    proxy_pass http://localhost:11434/;
    add_header Access-Control-Allow-Origin *;
    add_header Access-Control-Allow-Methods "GET, POST, OPTIONS";
    add_header Access-Control-Allow-Headers "Content-Type";
}
```

## Testing Web Compatibility

### Local Testing

```bash
npm run open-in-browser
# Opens http://localhost:3000 with extension loaded
```

### GitHub Codespaces

1. Create a codespace
2. Install the extension from `.vsix` or marketplace
3. Configure Ollama endpoint if using remote server
4. Port forwarding is automatic

### vscode.dev

1. Open https://vscode.dev
2. Install extension from marketplace
3. Configure remote Ollama server with CORS
4. Or use OpenAI API

## Limitations

### Not Supported in Web

- Direct local file system access (use VS Code FS API instead)
- Node.js-specific modules (child_process, fs, path, etc.)
- Native binary dependencies

### Workarounds

- Use VS Code's file system API
- Use browser APIs (fetch, WebSocket, etc.)
- Use web-compatible libraries

## Debugging Web Issues

### Enable Browser Console

1. Open browser DevTools (F12)
2. Check Console tab for errors
3. Check Network tab for failed requests

### Common Issues

**Issue**: "CORS error"
- **Solution**: Configure OLLAMA_ORIGINS as shown above

**Issue**: "Failed to fetch"
- **Solution**: Check Ollama server is running and accessible

**Issue**: "Network error"
- **Solution**: Verify firewall/network settings

**Issue**: "Extension not loading"
- **Solution**: Check browser console for specific error

## Best Practices

1. ✅ Use `fetch()` instead of `axios`
2. ✅ Use `ReadableStream` for streaming
3. ✅ Handle CORS properly
4. ✅ Provide clear error messages
5. ✅ Test in actual web environment
6. ✅ Check browser compatibility
7. ✅ Document web-specific setup

## Browser Support

Tested and working on:
- ✅ Chrome/Edge (Chromium)
- ✅ Firefox
- ✅ Safari (with CORS configuration)

## Resources

- [VS Code Web Extensions Guide](https://code.visualstudio.com/api/extension-guides/web-extensions)
- [Fetch API Documentation](https://developer.mozilla.org/en-US/docs/Web/API/Fetch_API)
- [Ollama CORS Configuration](https://github.com/ollama/ollama/blob/main/docs/faq.md)
