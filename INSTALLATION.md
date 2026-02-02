# Installation Guide

## Prerequisites

- Visual Studio Code 1.85.0 or higher
- Node.js 18+ (for Ollama) or OpenAI API key

## Option 1: From VSIX File (Recommended for Testing)

1. Download `vscode-multi-agent-chat-1.0.0.vsix`
2. Open VS Code
3. Press `Ctrl+Shift+P` (Cmd+Shift+P on Mac)
4. Type "Install from VSIX"
5. Select the downloaded `.vsix` file
6. Reload VS Code when prompted

## Option 2: From VS Code Marketplace (Coming Soon)

1. Open VS Code
2. Click Extensions icon (Ctrl+Shift+X)
3. Search for "Multi-Agent Chat"
4. Click Install

## Option 3: From Source (Development)

```bash
git clone https://github.com/yourusername/vscode-multi-agent-chat.git
cd vscode-multi-agent-chat
npm install
npm run compile
```

Then press F5 to launch Extension Development Host.

## Post-Installation Setup

### For Ollama Users (100% Local, Free)

1. **Install Ollama**

   macOS/Linux:
   ```bash
   curl -fsSL https://ollama.ai/install.sh | sh
   ```

   Windows:
   - Download from https://ollama.ai/download

2. **Pull a Model**
   ```bash
   ollama pull llama3.2
   # or
   ollama pull codellama
   ```

3. **Configure Extension**
   - Press `Ctrl+,` to open Settings
   - Search for "Multi-Agent"
   - Set `multiAgent.ollama.baseURL` to `http://localhost:11434`
   - Set `multiAgent.ollama.defaultModel` to your model name

### For OpenAI Users

1. Get API key from https://platform.openai.com/api-keys
2. Open VS Code Settings (Ctrl+,)
3. Search for "Multi-Agent"
4. Set `multiAgent.openai.apiKey` to your API key

### For Web Platform (vscode.dev, Codespaces)

1. Install extension normally
2. Configure Ollama CORS:
   ```bash
   export OLLAMA_ORIGINS="https://vscode.dev,https://github.dev"
   ollama serve
   ```
3. Or use OpenAI API (works without CORS setup)

## Verify Installation

1. Click robot icon (🤖) in Activity Bar
2. Type a message
3. You should see a response from your AI model

## Troubleshooting

### Extension not showing
- Reload VS Code window (Ctrl+R)
- Check Extensions view to confirm it's installed
- Check Output panel for errors

### "No model selected" error
- Run command: "Multi-Agent: Select Model"
- Choose a model from the list
- If list is empty, check Ollama is running

### "Provider not found" error
- For Ollama: Ensure `ollama serve` is running
- For OpenAI: Check API key is correct
- Check Settings configuration

### CORS errors (Web platform)
- Configure OLLAMA_ORIGINS environment variable
- See WEB_COMPATIBILITY.md for detailed setup

### Performance issues
- Try a smaller model (e.g., `llama3.2:1b`)
- Disable streaming in settings if needed
- Close other heavy applications

## Uninstallation

1. Open Extensions view (Ctrl+Shift+X)
2. Find "Multi-Agent Chat"
3. Click Uninstall
4. Reload VS Code

## Next Steps

- Read [README.md](README.md) for features and usage
- Check [WEB_COMPATIBILITY.md](WEB_COMPATIBILITY.md) for web platform setup
- See [CHANGELOG.md](CHANGELOG.md) for version history

## Support

- GitHub Issues: https://github.com/yourusername/vscode-multi-agent-chat/issues
- Discussions: https://github.com/yourusername/vscode-multi-agent-chat/discussions
