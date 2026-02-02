export interface Model {
    id: string;
    name: string;
    provider: string;
    description?: string;
    contextLength?: number;
}

export interface ChatMessage {
    role: 'system' | 'user' | 'assistant';
    content: string;
}

export interface ChatOptions {
    temperature?: number;
    maxTokens?: number;
    stream?: boolean;
}

export abstract class BaseProvider {
    constructor(
        public baseURL: string,
        public apiKey?: string
    ) {}

    abstract listModels(): Promise<Model[]>;
    abstract chat(modelId: string, messages: ChatMessage[], streaming: boolean): AsyncIterable<string>;
    abstract isAvailable(): Promise<boolean>;
}
