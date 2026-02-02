# Multi-Agent Chat for VS Code

[![Version](https://img.shields.io/visual-studio-marketplace/v/your-publisher-name.vscode-multi-agent-chat)](https://marketplace.visualstudio.com/items?itemName=your-publisher-name.vscode-multi-agent-chat)
[![Installs](https://img.shields.io/visual-studio-marketplace/i/your-publisher-name.vscode-multi-agent-chat)](https://marketplace.visualstudio.com/items?itemName=your-publisher-name.vscode-multi-agent-chat)
[![Rating](https://img.shields.io/visual-studio-marketplace/r/your-publisher-name.vscode-multi-agent-chat)](https://marketplace.visualstudio.com/items?itemName=your-publisher-name.vscode-multi-agent-chat)

Transform your locally-running Ollama models into an intelligent multi-agent coding assistant. Chat, generate code, debug, test, and automate tasks—all running 100% locally with full privacy. **Now supports VS Code Web!**

## ✨ Features

### 🤖 Multi-Agent System
- **Coder Agent**: Expert in writing clean, efficient code
- **Debugger Agent**: Specialist in finding and fixing bugs
- **Reviewer Agent**: Ensures code quality and best practices
- **Tester Agent**: Writes comprehensive tests
- **Documenter Agent**: Creates clear documentation
- **General Agent**: Handles general programming tasks

### 🔄 Auto-Routing
Automatically routes your tasks to the most appropriate agent based on your message content.

### 🌊 Streaming Responses
Get real-time streaming responses for a smooth chat experience.

### 🔌 Multiple AI Providers
- **Ollama**: 100% local, private, no API keys required
- **OpenAI**: GPT-4, GPT-3.5 Turbo support
- **OpenAI-Compatible APIs**: Support for any OpenAI-compatible endpoint

### 🌐 Web Platform Support
Works seamlessly in VS Code Web (vscode.dev, github.dev) using browser-native Fetch API.

### 🎨 Beautiful UI
Modern, dark-themed interface that integrates perfectly with VS Code.

## 📦 Installation

### From VS Code Marketplace
1. Open VS Code
2. Go to Extensions (Ctrl+Shift+X)
3. Search for "Multi-Agent Chat"
4. Click Install

### From VSIX
```bash
code --install-extension vscode-multi-agent-chat-1.0.0.vsix
```

### For Development
```bash
git clone https://github.com/yourusername/vscode-multi-agent-chat.git
cd vscode-multi-agent-chat
npm install
npm run compile
# Press F5 to launch Extension Development Host
```

## 🚀 Quick Start

### 1. Install Ollama (for local AI)
```bash
# macOS/Linux
curl -fsSL https://ollama.ai/install.sh | sh

# Windows
# Download from https://ollama.ai/download
```

### 2. Pull a Model
```bash
ollama pull llama3.2
# or
ollama pull codellama
ollama pull mistral
```

### 3. Start Chatting
1. Click the robot icon (🤖) in the Activity Bar
2. Type your message
3. Press Enter or click Send

## ⚙️ Configuration

Open Settings (Ctrl+,) and search for "Multi-Agent":

### Ollama Settings
```json
{
  "multiAgent.ollama.baseURL": "http://localhost:11434",
  "multiAgent.ollama.defaultModel": "llama3.2"
}
```

### OpenAI Settings
```json
{
  "multiAgent.openai.apiKey": "your-api-key-here",
  "multiAgent.openai.baseURL": "https://api.openai.com/v1"
}
```

### Agent Settings
```json
{
  "multiAgent.agents.enabled": true,
  "multiAgent.agents.autoRoute": true
}
```

### Chat Settings
```json
{
  "multiAgent.chat.streaming": true,
  "multiAgent.chat.contextLines": 100
}
```

### MongoDB Settings
```json
{
  "multiAgent.mongodb.uri": "mongodb://localhost:27017",
  "multiAgent.mongodb.database": "multiagent",
  "multiAgent.mongodb.collection": "chats"
}
```

## 🎯 Commands

Access via Command Palette (F1):

- `Multi-Agent: Open Chat` - Open the chat panel
- `Multi-Agent: Select Model` - Choose your AI model
- `Multi-Agent: Select Agent` - Choose a specific agent
- `Multi-Agent: List Available Models` - See all available models
- `Multi-Agent: Clear Chat History` - Clear conversation history
- `Multi-Agent: Connect to MongoDB` - Connect to MongoDB for persistent storage

## 💡 Usage Examples

### Generate Code
```
You: Write a function to sort an array using quicksort in TypeScript
Agent: [Automatically routes to Coder Agent]
```

### Debug Issues
```
You: I'm getting a "Cannot read property 'name' of undefined" error
Agent: [Automatically routes to Debugger Agent]
```

### Review Code
```
You: Review this code for potential issues
Agent: [Automatically routes to Reviewer Agent]
```

### Write Tests
```
You: Write unit tests for this function
Agent: [Automatically routes to Tester Agent]
```

## 🌐 Web Platform Usage

### VS Code Web (vscode.dev)
1. Open https://vscode.dev
2. Install the extension
3. Configure your Ollama server to be accessible from the browser
4. Start chatting!

### GitHub Codespaces
Works out of the box with port forwarding for Ollama.

### Development
```bash
npm run open-in-browser
# Opens VS Code Web at http://localhost:3000
```

## 🔒 Privacy & Security

- **100% Local with Ollama**: Your code never leaves your machine
- **No Telemetry**: We don't collect any usage data
- **API Keys**: Stored securely in VS Code settings
- **Open Source**: Full transparency, audit the code yourself

## 🛠️ Development

### Prerequisites
- Node.js 18+
- npm 9+
- VS Code 1.85.0+

### Build
```bash
npm install
npm run compile
```

### Test
```bash
npm test
```

### Lint
```bash
npm run lint
npm run lint:fix
```

### Package
```bash
npm run package
# Creates vscode-multi-agent-chat-1.0.0.vsix
```

### Debug
Press F5 in VS Code to launch Extension Development Host

### Web Development
```bash
npm run open-in-browser
# Test extension in browser at http://localhost:3000
```

## 📝 Changelog

See [CHANGELOG.md](CHANGELOG.md) for release history.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🐛 Known Issues

- Web platform: Local Ollama server must be accessible from browser (CORS configuration required)
- Some Node.js-specific modules may not work in web environment

## 🗺️ Roadmap

- [ ] Support for Anthropic Claude
- [ ] Voice input/output
- [ ] Code context awareness
- [ ] Workspace file search integration
- [ ] Custom agent creation
- [ ] Agent collaboration mode

## 💬 Support

- **Issues**: [GitHub Issues](https://github.com/yourusername/vscode-multi-agent-chat/issues)
- **Discussions**: [GitHub Discussions](https://github.com/yourusername/vscode-multi-agent-chat/discussions)
- **Email**: your-email@example.com

## 🙏 Acknowledgments

- Built with [Ollama](https://ollama.ai/)
- Inspired by the VS Code community
- Uses [marked](https://marked.js.org/) for Markdown rendering

---

**Enjoy coding with your AI agents! 🤖✨**
