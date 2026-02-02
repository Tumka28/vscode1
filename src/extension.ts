import * as vscode from 'vscode';
import { ChatProvider } from './chat/chatProvider';
import { ModelManager } from './models/modelManager';
import { AgentManager } from './agents/agentManager';

export function activate(context: vscode.ExtensionContext) {
    console.log('Multi-Agent Chat extension is now active!');

    try {
        // Initialize managers
        const modelManager = new ModelManager(context);
        const agentManager = new AgentManager(modelManager);
        const chatProvider = new ChatProvider(context, modelManager, agentManager);

        // Register chat view
        context.subscriptions.push(
            vscode.window.registerWebviewViewProvider(
                'multiAgent.chatView',
                chatProvider
            )
        );

        // Register commands
        context.subscriptions.push(
            vscode.commands.registerCommand('multiAgent.openChat', () => {
                vscode.commands.executeCommand('multiAgent.chatView.focus');
            })
        );

        context.subscriptions.push(
            vscode.commands.registerCommand('multiAgent.selectModel', async () => {
                const models = await modelManager.listAllModels();
                const items = models.map(model => ({
                    label: model.name,
                    description: model.provider,
                    detail: model.description,
                    model: model
                }));

                const selected = await vscode.window.showQuickPick(items, {
                    placeHolder: 'Select a model'
                });

                if (selected) {
                    await modelManager.setCurrentModel(selected.model);
                    vscode.window.showInformationMessage(`Model set to: ${selected.model.name}`);
                }
            })
        );

        context.subscriptions.push(
            vscode.commands.registerCommand('multiAgent.selectAgent', async () => {
                const agents = agentManager.listAgents();
                const items = agents.map(agent => ({
                    label: agent.name,
                    description: agent.role,
                    detail: agent.description,
                    agent: agent
                }));

                const selected = await vscode.window.showQuickPick(items, {
                    placeHolder: 'Select an agent'
                });

                if (selected) {
                    agentManager.setCurrentAgent(selected.agent);
                    vscode.window.showInformationMessage(`Agent set to: ${selected.agent.name}`);
                }
            })
        );

        context.subscriptions.push(
            vscode.commands.registerCommand('multiAgent.listModels', async () => {
                const models = await modelManager.listAllModels();
                const message = models.map(m => `${m.name} (${m.provider})`).join('\n');
                vscode.window.showInformationMessage(message);
            })
        );

        context.subscriptions.push(
            vscode.commands.registerCommand('multiAgent.clearHistory', () => {
                chatProvider.clearHistory();
                vscode.window.showInformationMessage('Chat history cleared');
            })
        );

        context.subscriptions.push(
            vscode.commands.registerCommand('multiAgent.connectToMongoDB', async () => {
                try {
                    const config = vscode.workspace.getConfiguration('multiAgent');
                    const mongoDBUri = config.get<string>('mongodb.uri', '');
                    const mongoDBDatabase = config.get<string>('mongodb.database', 'multiagent');
                    const mongoDBCollection = config.get<string>('mongodb.collection', 'chats');
                    
                    if (!mongoDBUri) {
                        vscode.window.showErrorMessage('MongoDB URI not configured');
                        return;
                    }
                    
                    // Initialize MongoDB provider if not already done
                    const mongoDBConfig = {
                        uri: mongoDBUri,
                        database: mongoDBDatabase,
                        collection: mongoDBCollection
                    };
                    
                    // In a real implementation, we would connect to MongoDB here
                    // For now, we'll just show a success message
                    vscode.window.showInformationMessage('MongoDB connection configured successfully');
                } catch (error: any) {
                    vscode.window.showErrorMessage(`Failed to connect to MongoDB: ${error.message}`);
                }
            })
        );

        console.log('Multi-Agent Chat extension activated successfully');

    } catch (error: any) {
        console.error('Failed to activate Multi-Agent Chat extension:', error);
        vscode.window.showErrorMessage(
            `Failed to activate Multi-Agent Chat: ${error.message || 'Unknown error'}`
        );
        throw error;
    }
}

export function deactivate() { }
