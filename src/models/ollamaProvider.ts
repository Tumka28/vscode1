import { BaseProvider, Model, ChatMessage } from './baseProvider';

interface OllamaModel {
    name: string;
    modified_at: string;
    size: number;
}

interface OllamaResponse {
    models: OllamaModel[];
}

export class OllamaProvider extends BaseProvider {
    constructor(baseURL: string) {
        super(baseURL);
    }

    async listModels(): Promise<Model[]> {
        try {
            const response = await fetch(`${this.baseURL}/api/tags`);

            if (!response.ok) {
                throw new Error(`HTTP ${response.status}: ${response.statusText}`);
            }

            const data = await response.json() as OllamaResponse;

            if (!data.models || !Array.isArray(data.models)) {
                console.warn('Ollama returned invalid models data');
                return [];
            }

            return data.models.map(model => ({
                id: model.name,
                name: model.name,
                provider: 'ollama',
                description: `Size: ${(model.size / 1024 / 1024 / 1024).toFixed(2)} GB`
            }));
        } catch (error: any) {
            console.error('Failed to list Ollama models:', error);
            if (error.message?.includes('fetch')) {
                console.error('Ollama server may not be running or accessible');
            }
            return [];
        }
    }

    async *chat(modelId: string, messages: ChatMessage[], streaming: boolean): AsyncIterable<string> {
        try {
            const response = await fetch(`${this.baseURL}/api/chat`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    model: modelId,
                    messages: messages,
                    stream: streaming
                })
            });

            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }

            if (streaming && response.body) {
                // Handle streaming response
                const reader = response.body.getReader();
                const decoder = new TextDecoder();
                let buffer = '';

                while (true) {
                    const { done, value } = await reader.read();
                    if (done) break;

                    buffer += decoder.decode(value, { stream: true });
                    const lines = buffer.split('\n');
                    buffer = lines.pop() || '';

                    for (const line of lines) {
                        if (line.trim()) {
                            try {
                                const data = JSON.parse(line);
                                if (data.message?.content) {
                                    yield data.message.content;
                                }
                            } catch (e) {
                                // Skip invalid JSON
                            }
                        }
                    }
                }
            } else {
                // Non-streaming response
                const data = await response.json() as any;
                yield data.message.content;
            }
        } catch (error: any) {
            console.error('Ollama chat error:', error);
            throw new Error(`Ollama error: ${error.message}`);
        }
    }

    async isAvailable(): Promise<boolean> {
        try {
            const controller = new AbortController();
            const timeoutId = setTimeout(() => controller.abort(), 3000);
            const response = await fetch(`${this.baseURL}/api/tags`, {
                signal: controller.signal
            });
            clearTimeout(timeoutId);
            return response.ok;
        } catch {
            return false;
        }
    }
}
