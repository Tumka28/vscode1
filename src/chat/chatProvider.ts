import * as vscode from 'vscode';
import { ModelManager } from '../models/modelManager';
import { AgentManager } from '../agents/agentManager';
import { ChatMessage } from '../models/baseProvider';
import { marked } from 'marked';

export class ChatProvider implements vscode.WebviewViewProvider {
    private view?: vscode.WebviewView;
    private messages: ChatMessage[] = [];

    constructor(
        private context: vscode.ExtensionContext,
        private modelManager: ModelManager,
        private agentManager: AgentManager
    ) { }

    resolveWebviewView(
        webviewView: vscode.WebviewView,
        context: vscode.WebviewViewResolveContext,
        token: vscode.CancellationToken
    ) {
        this.view = webviewView;

        webviewView.webview.options = {
            enableScripts: true,
            localResourceRoots: [this.context.extensionUri]
        };

        webviewView.webview.html = this.getHtmlContent(webviewView.webview);

        // Handle messages from webview
        webviewView.webview.onDidReceiveMessage(async (message) => {
            switch (message.type) {
                case 'sendMessage':
                    await this.handleUserMessage(message.content);
                    break;
                case 'clearHistory':
                    this.clearHistory();
                    break;
            }
        });

        // Send initial state
        this.updateWebview();
    }

    private async handleUserMessage(content: string) {
        // Add user message
        const userMessage: ChatMessage = { role: 'user', content };
        this.messages.push(userMessage);

        // Send user message to webview
        this.view?.webview.postMessage({
            type: 'userMessage',
            content: content
        });

        try {
            // Auto-route to appropriate agent if enabled
            const config = vscode.workspace.getConfiguration('multiAgent');
            if (config.get('agents.autoRoute', true)) {
                const suggestedAgent = await this.agentManager.routeTask(content);
                if (suggestedAgent.id !== this.agentManager.getCurrentAgent().id) {
                    this.agentManager.setCurrentAgent(suggestedAgent);
                    this.view?.webview.postMessage({
                        type: 'agentChanged',
                        agent: suggestedAgent.name
                    });
                }
            }

            // Start streaming response
            this.view?.webview.postMessage({ type: 'streamStart' });

            let fullResponse = '';
            const stream = this.agentManager.chat(this.messages);

            for await (const chunk of stream) {
                fullResponse += chunk;
                this.view?.webview.postMessage({
                    type: 'streamChunk',
                    content: chunk
                });
            }

            // Add assistant message to history
            this.messages.push({
                role: 'assistant',
                content: fullResponse
            });

            this.view?.webview.postMessage({ type: 'streamEnd' });

        } catch (error: any) {
            console.error('Chat error:', error);

            let errorMessage = 'An error occurred while processing your request.';

            // Provide more specific error messages
            if (error.message?.includes('No model selected')) {
                errorMessage = 'No AI model selected. Please select a model using the "Multi-Agent: Select Model" command.';
            } else if (error.message?.includes('Provider') && error.message?.includes('not found')) {
                errorMessage = 'AI provider not available. Please check your Ollama server is running or configure your API keys.';
            } else if (error.message?.includes('fetch') || error.message?.includes('network')) {
                errorMessage = 'Network error. Please check your connection and ensure the AI service is accessible.';
            } else if (error.message?.includes('CORS')) {
                errorMessage = 'CORS error. If using Ollama in web mode, ensure CORS is properly configured.';
            } else if (error.message) {
                errorMessage = error.message;
            }

            this.view?.webview.postMessage({
                type: 'error',
                content: errorMessage
            });
        }
    }

    public clearHistory() {
        this.messages = [];
        this.view?.webview.postMessage({ type: 'clearMessages' });
    }

    private updateWebview() {
        if (this.view) {
            const model = this.modelManager.getCurrentModel();
            const agent = this.agentManager.getCurrentAgent();

            this.view.webview.postMessage({
                type: 'updateStatus',
                model: model?.name || 'No model selected',
                agent: agent.name
            });
        }
    }

    private getHtmlContent(webview: vscode.Webview): string {
        return `<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Multi-Agent Chat</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: var(--vscode-font-family);
            font-size: var(--vscode-font-size);
            color: var(--vscode-foreground);
            background-color: var(--vscode-editor-background);
            padding: 10px;
            height: 100vh;
            display: flex;
            flex-direction: column;
        }

        #status {
            padding: 8px;
            background-color: var(--vscode-badge-background);
            border-radius: 4px;
            margin-bottom: 10px;
            font-size: 12px;
            display: flex;
            justify-content: space-between;
        }

        #messages {
            flex: 1;
            overflow-y: auto;
            margin-bottom: 10px;
            padding: 10px;
            background-color: var(--vscode-editor-background);
            border-radius: 4px;
        }

        .message {
            margin-bottom: 15px;
            padding: 10px;
            border-radius: 6px;
            line-height: 1.5;
        }

        .message.user {
            background-color: var(--vscode-input-background);
            border-left: 3px solid var(--vscode-activityBarBadge-background);
        }

        .message.assistant {
            background-color: var(--vscode-editor-inactiveSelectionBackground);
            border-left: 3px solid var(--vscode-terminal-ansiGreen);
        }

        .message.error {
            background-color: var(--vscode-inputValidation-errorBackground);
            border-left: 3px solid var(--vscode-inputValidation-errorBorder);
            color: var(--vscode-inputValidation-errorForeground);
        }

        .message-label {
            font-weight: bold;
            margin-bottom: 5px;
            font-size: 12px;
            opacity: 0.8;
        }

        .message-content {
            white-space: pre-wrap;
            word-wrap: break-word;
        }

        .message-content pre {
            background-color: var(--vscode-textCodeBlock-background);
            padding: 10px;
            border-radius: 4px;
            overflow-x: auto;
            margin: 10px 0;
        }

        .message-content code {
            font-family: var(--vscode-editor-font-family);
            font-size: 13px;
        }

        #input-area {
            display: flex;
            gap: 5px;
        }

        #user-input {
            flex: 1;
            padding: 10px;
            background-color: var(--vscode-input-background);
            color: var(--vscode-input-foreground);
            border: 1px solid var(--vscode-input-border);
            border-radius: 4px;
            font-family: var(--vscode-font-family);
            resize: none;
        }

        #send-btn, #clear-btn {
            padding: 10px 15px;
            background-color: var(--vscode-button-background);
            color: var(--vscode-button-foreground);
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        #send-btn:hover, #clear-btn:hover {
            background-color: var(--vscode-button-hoverBackground);
        }

        #clear-btn {
            background-color: var(--vscode-button-secondaryBackground);
            color: var(--vscode-button-secondaryForeground);
        }

        .streaming {
            animation: pulse 1.5s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        ::-webkit-scrollbar {
            width: 10px;
        }

        ::-webkit-scrollbar-track {
            background: var(--vscode-scrollbarSlider-background);
        }

        ::-webkit-scrollbar-thumb {
            background: var(--vscode-scrollbarSlider-hoverBackground);
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <div id="status">
        <span>Model: <strong id="model-name">Loading...</strong></span>
        <span>Agent: <strong id="agent-name">Loading...</strong></span>
    </div>

    <div id="messages"></div>

    <div id="input-area">
        <textarea id="user-input" placeholder="Type your message..." rows="3"></textarea>
        <button id="send-btn">Send</button>
        <button id="clear-btn">Clear</button>
    </div>

    <script>
        const vscode = acquireVsCodeApi();
        const messagesDiv = document.getElementById('messages');
        const userInput = document.getElementById('user-input');
        const sendBtn = document.getElementById('send-btn');
        const clearBtn = document.getElementById('clear-btn');
        const modelName = document.getElementById('model-name');
        const agentName = document.getElementById('agent-name');

        let currentAssistantMessage = null;

        function addMessage(role, content) {
            const messageDiv = document.createElement('div');
            messageDiv.className = \`message \${role}\`;

            const label = document.createElement('div');
            label.className = 'message-label';
            label.textContent = role === 'user' ? 'You' : role === 'assistant' ? 'Assistant' : 'Error';

            const contentDiv = document.createElement('div');
            contentDiv.className = 'message-content';
            contentDiv.textContent = content;

            messageDiv.appendChild(label);
            messageDiv.appendChild(contentDiv);
            messagesDiv.appendChild(messageDiv);
            messagesDiv.scrollTop = messagesDiv.scrollHeight;

            return messageDiv;
        }

        function sendMessage() {
            const message = userInput.value.trim();
            if (!message) return;

            vscode.postMessage({
                type: 'sendMessage',
                content: message
            });

            userInput.value = '';
            userInput.focus();
        }

        sendBtn.addEventListener('click', sendMessage);
        clearBtn.addEventListener('click', () => {
            vscode.postMessage({ type: 'clearHistory' });
        });

        userInput.addEventListener('keydown', (e) => {
            if (e.key === 'Enter' && !e.shiftKey) {
                e.preventDefault();
                sendMessage();
            }
        });

        window.addEventListener('message', (event) => {
            const message = event.data;

            switch (message.type) {
                case 'userMessage':
                    addMessage('user', message.content);
                    break;

                case 'streamStart':
                    currentAssistantMessage = addMessage('assistant', '');
                    currentAssistantMessage.classList.add('streaming');
                    break;

                case 'streamChunk':
                    if (currentAssistantMessage) {
                        const contentDiv = currentAssistantMessage.querySelector('.message-content');
                        contentDiv.textContent += message.content;
                        messagesDiv.scrollTop = messagesDiv.scrollHeight;
                    }
                    break;

                case 'streamEnd':
                    if (currentAssistantMessage) {
                        currentAssistantMessage.classList.remove('streaming');
                        currentAssistantMessage = null;
                    }
                    break;

                case 'error':
                    addMessage('error', message.content);
                    if (currentAssistantMessage) {
                        currentAssistantMessage.remove();
                        currentAssistantMessage = null;
                    }
                    break;

                case 'clearMessages':
                    messagesDiv.innerHTML = '';
                    break;

                case 'updateStatus':
                    modelName.textContent = message.model;
                    agentName.textContent = message.agent;
                    break;

                case 'agentChanged':
                    const notification = document.createElement('div');
                    notification.className = 'message';
                    notification.style.backgroundColor = 'var(--vscode-badge-background)';
                    notification.style.borderLeft = '3px solid var(--vscode-terminal-ansiYellow)';
                    notification.innerHTML = \`<div class="message-content">🔄 Switched to <strong>\${message.agent}</strong> agent</div>\`;
                    messagesDiv.appendChild(notification);
                    messagesDiv.scrollTop = messagesDiv.scrollHeight;
                    agentName.textContent = message.agent;
                    break;
            }
        });

        userInput.focus();
    </script>
</body>
</html>`;
    }
}
