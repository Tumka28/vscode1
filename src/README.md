# Multi-Agent Chat for VS Code

AI-powered chat extension with Ollama, open source models, and multi-agent system.

## Features

- 🤖 **Multi-Agent System**: Different AI agents for different tasks (coding, debugging, testing, etc.)
- 🦙 **Ollama Integration**: Use local open source models (Llama, Mistral, CodeLlama, etc.)
- 🔌 **Multiple Providers**: Support for OpenAI, Anthropic Claude, and custom endpoints
- 💬 **Smart Chat UI**: Context-aware chat with code highlighting
- ⚡ **Streaming**: Real-time streaming responses
- 🎯 **Task Routing**: Automatically route tasks to the best agent

## Requirements

- VS Code 1.85.0 or higher
- Ollama installed (for local models): https://ollama.ai

## Installation

1. Install from VS Code Marketplace
2. Install Ollama: `https://ollama.ai`
3. Pull a model: `ollama pull llama3.2`
4. Open chat: `Ctrl+Shift+P` → "Multi-Agent: Open Chat"

## Configuration

Configure in VS Code settings:

```json
{
  "multiAgent.ollama.baseURL": "http://localhost:11434",
  "multiAgent.ollama.defaultModel": "llama3.2",
  "multiAgent.agents.enabled": true
}
```

## Usage

### Open Chat

- Command: `Multi-Agent: Open Chat`
- Sidebar: Click on robot icon

### Select Model

- Command: `Multi-Agent: Select Model`
- Choose from available Ollama models or configured providers

### Select Agent

- Command: `Multi-Agent: Select Agent`
- Choose specialized agent:
  - **Coder**: Code generation
  - **Debugger**: Bug fixing
  - **Reviewer**: Code review
  - **Tester**: Test generation
  - **Documenter**: Documentation

## Supported Models

### Ollama (Local)
- llama3.2, llama3.1, llama2
- codellama
- mistral, mixtral
- phi, gemma
- And more!

### Cloud Providers
- OpenAI (GPT-4, GPT-3.5)
- Anthropic Claude
- Any OpenAI-compatible API

## Development

```bash
npm install
npm run compile
npm run watch
```

Press F5 to launch extension development host.

## License

MIT
