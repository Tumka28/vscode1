import * as vscode from 'vscode';
import { OllamaProvider } from './ollamaProvider';
import { OpenAIProvider } from './openaiProvider';
import { MongoDBProvider } from './mongodbProvider';
import { BaseProvider, Model, ChatMessage } from './baseProvider';

export class ModelManager {
    private providers: Map<string, BaseProvider> = new Map();
    private currentModel: Model | null = null;

    constructor(private context: vscode.ExtensionContext) {
        this.initializeProviders();
    }

    private initializeProviders() {
        const config = vscode.workspace.getConfiguration('multiAgent');

        // Add Ollama provider
        const ollamaURL = config.get<string>('ollama.baseURL', 'http://localhost:11434');
        const ollamaProvider = new OllamaProvider(ollamaURL);
        this.providers.set('ollama', ollamaProvider);

        // Add OpenAI provider if API key is configured
        const openaiKey = config.get<string>('openai.apiKey', '');
        const openaiURL = config.get<string>('openai.baseURL', 'https://api.openai.com/v1');
        if (openaiKey) {
            const openaiProvider = new OpenAIProvider(openaiURL, openaiKey);
            this.providers.set('openai', openaiProvider);
        }

        // Add MongoDB provider if configured
        const mongoDBUri = config.get<string>('mongodb.uri', '');
        const mongoDBDatabase = config.get<string>('mongodb.database', 'multiagent');
        const mongoDBCollection = config.get<string>('mongodb.collection', 'chats');
        if (mongoDBUri) {
            const mongoDBProvider = new MongoDBProvider({
                uri: mongoDBUri,
                database: mongoDBDatabase,
                collection: mongoDBCollection
            });
            this.providers.set('mongodb', mongoDBProvider);
        }
    }

    async listAllModels(): Promise<Model[]> {
        const allModels: Model[] = [];

        for (const [name, provider] of this.providers) {
            try {
                const models = await provider.listModels();
                if (models && models.length > 0) {
                    allModels.push(...models);
                    console.log(`Listed ${models.length} models from ${name}`);
                }
            } catch (error: any) {
                console.error(`Failed to list models from ${name}:`, error);
                console.error(`Error details: ${error.message || 'Unknown error'}`);
            }
        }

        if (allModels.length === 0) {
            console.warn('No models available from any provider');
        }

        return allModels;
    }

    async setCurrentModel(model: Model) {
        this.currentModel = model;
        await this.context.globalState.update('currentModel', model);
    }

    getCurrentModel(): Model | null {
        if (!this.currentModel) {
            // Try to load from storage
            const stored = this.context.globalState.get<Model>('currentModel');
            this.currentModel = stored || null;
        }
        return this.currentModel;
    }

    getProvider(providerName: string): BaseProvider | undefined {
        return this.providers.get(providerName);
    }

    chat(messages: ChatMessage[], streaming: boolean = true): AsyncIterable<string> {
        const model = this.getCurrentModel();
        if (!model) {
            console.error('Attempted to chat without model selected');
            throw new Error('No model selected. Please select a model first.');
        }

        const provider = this.getProvider(model.provider);
        if (!provider) {
            console.error(`Provider ${model.provider} not found for model ${model.name}`);
            throw new Error(`Provider ${model.provider} not found. Please check your configuration.`);
        }

        console.log(`Starting chat with model: ${model.name} (${model.provider})`);
        return provider.chat(model.id, messages, streaming);
    }
}
