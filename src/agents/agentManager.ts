import { ModelManager } from '../models/modelManager';
import { ChatMessage } from '../models/baseProvider';

export enum AgentRole {
    CODER = 'coder',
    DEBUGGER = 'debugger',
    REVIEWER = 'reviewer',
    TESTER = 'tester',
    DOCUMENTER = 'documenter',
    GENERAL = 'general'
}

export interface Agent {
    id: string;
    name: string;
    role: AgentRole;
    description: string;
    systemPrompt: string;
    capabilities: string[];
}

export class AgentManager {
    private agents: Map<string, Agent> = new Map();
    private currentAgent: Agent;

    constructor(private modelManager: ModelManager) {
        this.initializeAgents();
        this.currentAgent = this.agents.get('general')!;
    }

    private initializeAgents() {
        const agents: Agent[] = [
            {
                id: 'general',
                name: 'General Assistant',
                role: AgentRole.GENERAL,
                description: 'General purpose assistant for all tasks',
                systemPrompt: 'You are a helpful AI assistant. Help the user with their programming tasks.',
                capabilities: ['general', 'chat', 'help']
            },
            {
                id: 'coder',
                name: 'Code Generator',
                role: AgentRole.CODER,
                description: 'Expert in writing clean, efficient code',
                systemPrompt: `You are an expert software engineer. Your task is to write clean, efficient, and well-documented code.
Focus on:
- Writing production-quality code
- Following best practices
- Adding appropriate comments
- Considering edge cases
- Using appropriate design patterns`,
                capabilities: ['code-generation', 'algorithms', 'patterns']
            },
            {
                id: 'debugger',
                name: 'Bug Fixer',
                role: AgentRole.DEBUGGER,
                description: 'Specialist in finding and fixing bugs',
                systemPrompt: `You are a debugging expert. Your task is to identify and fix bugs in code.
Focus on:
- Analyzing error messages
- Identifying root causes
- Proposing fixes
- Explaining the issue
- Suggesting prevention strategies`,
                capabilities: ['debugging', 'error-analysis', 'troubleshooting']
            },
            {
                id: 'reviewer',
                name: 'Code Reviewer',
                role: AgentRole.REVIEWER,
                description: 'Expert in code quality and best practices',
                systemPrompt: `You are a senior code reviewer. Your task is to review code for quality, maintainability, and best practices.
Focus on:
- Code quality and readability
- Security issues
- Performance concerns
- Design patterns
- Best practices
- Potential bugs`,
                capabilities: ['code-review', 'security', 'performance']
            },
            {
                id: 'tester',
                name: 'Test Generator',
                role: AgentRole.TESTER,
                description: 'Specialist in writing comprehensive tests',
                systemPrompt: `You are a testing expert. Your task is to write comprehensive, maintainable tests.
Focus on:
- Unit tests
- Integration tests
- Edge cases
- Test coverage
- Test maintainability
- Using appropriate testing frameworks`,
                capabilities: ['testing', 'unit-tests', 'integration-tests']
            },
            {
                id: 'documenter',
                name: 'Documentation Writer',
                role: AgentRole.DOCUMENTER,
                description: 'Expert in writing clear documentation',
                systemPrompt: `You are a technical writer. Your task is to write clear, comprehensive documentation.
Focus on:
- API documentation
- Code comments
- README files
- User guides
- Examples
- Clear explanations`,
                capabilities: ['documentation', 'technical-writing', 'examples']
            }
        ];

        agents.forEach(agent => {
            this.agents.set(agent.id, agent);
        });
    }

    listAgents(): Agent[] {
        return Array.from(this.agents.values());
    }

    getAgent(id: string): Agent | undefined {
        return this.agents.get(id);
    }

    setCurrentAgent(agent: Agent) {
        this.currentAgent = agent;
    }

    getCurrentAgent(): Agent {
        return this.currentAgent;
    }

    async routeTask(userMessage: string): Promise<Agent> {
        // Simple keyword-based routing
        const message = userMessage.toLowerCase();

        if (message.includes('bug') || message.includes('error') || message.includes('fix')) {
            return this.agents.get('debugger')!;
        }
        
        if (message.includes('test') || message.includes('spec')) {
            return this.agents.get('tester')!;
        }
        
        if (message.includes('review') || message.includes('improve')) {
            return this.agents.get('reviewer')!;
        }
        
        if (message.includes('document') || message.includes('explain')) {
            return this.agents.get('documenter')!;
        }
        
        if (message.includes('write') || message.includes('create') || message.includes('implement')) {
            return this.agents.get('coder')!;
        }

        return this.currentAgent;
    }

    chat(messages: ChatMessage[]): AsyncIterable<string> {
        // Add system prompt from current agent
        const agentMessages: ChatMessage[] = [
            {
                role: 'system',
                content: this.currentAgent.systemPrompt
            },
            ...messages
        ];

        return this.modelManager.chat(agentMessages, true);
    }
}
