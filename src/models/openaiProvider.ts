import { BaseProvider, Model, ChatMessage } from './baseProvider';

export class OpenAIProvider extends BaseProvider {
    constructor(baseURL: string, apiKey: string) {
        super(baseURL, apiKey);
    }

    async listModels(): Promise<Model[]> {
        // Return commonly available OpenAI models
        return [
            {
                id: 'gpt-4',
                name: 'GPT-4',
                provider: 'openai',
                description: 'Most capable model',
                contextLength: 8192
            },
            {
                id: 'gpt-4-turbo-preview',
                name: 'GPT-4 Turbo',
                provider: 'openai',
                description: 'Faster GPT-4 with larger context',
                contextLength: 128000
            },
            {
                id: 'gpt-3.5-turbo',
                name: 'GPT-3.5 Turbo',
                provider: 'openai',
                description: 'Fast and efficient',
                contextLength: 16385
            }
        ];
    }

    async *chat(modelId: string, messages: ChatMessage[], streaming: boolean): AsyncIterable<string> {
        try {
            const response = await fetch(`${this.baseURL}/chat/completions`, {
                method: 'POST',
                headers: {
                    'Authorization': `Bearer ${this.apiKey}`,
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({
                    model: modelId,
                    messages: messages,
                    stream: streaming
                })
            });

            if (!response.ok) {
                const errorData = await response.json() as any;
                throw new Error(`OpenAI error: ${errorData.error?.message || response.statusText}`);
            }

            if (streaming && response.body) {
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
                        if (line.startsWith('data: ')) {
                            const data = line.slice(6);
                            if (data === '[DONE]') continue;

                            try {
                                const parsed = JSON.parse(data);
                                const content = parsed.choices[0]?.delta?.content;
                                if (content) {
                                    yield content;
                                }
                            } catch (e) {
                                // Skip invalid JSON
                            }
                        }
                    }
                }
            } else {
                const data = await response.json() as any;
                yield data.choices[0].message.content;
            }
        } catch (error: any) {
            console.error('OpenAI chat error:', error);
            throw new Error(`OpenAI error: ${error.message}`);
        }
    }

    async isAvailable(): Promise<boolean> {
        return !!this.apiKey;
    }
}
