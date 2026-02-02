# Change Log

All notable changes to the "Multi-Agent Chat" extension will be documented in this file.

## [1.0.0] - 2026-02-02

### ✨ Initial Release

#### Features
- 🤖 **Multi-Agent System** with 6 specialized agents:
  - Coder Agent: Expert in writing clean, efficient code
  - Debugger Agent: Specialist in finding and fixing bugs
  - Reviewer Agent: Code quality and best practices expert
  - Tester Agent: Comprehensive test writing specialist
  - Documenter Agent: Clear documentation creator
  - General Agent: General purpose programming assistant

- 🔄 **Auto-Routing**: Automatically routes tasks to appropriate agents based on message content
- 🌊 **Streaming Responses**: Real-time streaming for smooth chat experience
- 🔌 **Multiple AI Providers**:
  - Ollama (local, private, no API keys)
  - OpenAI (GPT-4, GPT-3.5 Turbo)
  - OpenAI-compatible APIs
  - MongoDB (persistent chat history storage)

- 🌐 **Web Platform Support**: Full compatibility with VS Code Web (vscode.dev, github.dev)
- 🎨 **Beautiful UI**: Modern interface integrated with VS Code theme
- ⚙️ **Flexible Configuration**: Extensive settings for customization

#### Commands
- `Multi-Agent: Open Chat` - Open the chat panel
- `Multi-Agent: Select Model` - Choose AI model
- `Multi-Agent: Select Agent` - Choose specific agent
- `Multi-Agent: List Available Models` - View available models
- `Multi-Agent: Clear Chat History` - Clear conversation

#### Configuration
- Ollama base URL and default model
- OpenAI API key and base URL
- MongoDB connection URI, database, and collection
- Agent system enable/disable
- Auto-routing toggle
- Streaming toggle
- Context lines configuration

#### Technical
- TypeScript 5.3
- VS Code API 1.85.0+
- Browser-compatible Fetch API (no axios dependency)
- Streaming support via ReadableStream
- Webview-based chat interface

### 🔒 Privacy & Security
- 100% local operation with Ollama
- No telemetry or data collection
- Secure API key storage in VS Code settings
- Open source and auditable

### 📦 Distribution
- Available on VS Code Marketplace
- Web platform compatible
- VSIX package available

---

## [Unreleased]

### Planned Features
- Support for Anthropic Claude
- Voice input/output
- Enhanced code context awareness
- Workspace file search integration
- Custom agent creation
- Agent collaboration mode
- Conversation history persistence
- Export conversations
- Code snippet management
