# 🚀 Multi-Agent Chat Extension - Setup & Run

## ✅ Бүтээгдсэн файлууд:

```
vscode-multi-agent-chat/
├── package.json             ✅ Extension manifest
├── tsconfig.json            ✅ TypeScript config
├── README.md                ✅ Documentation
├── src/
│   ├── extension.ts         ✅ Main entry point
│   ├── models/
│   │   ├── baseProvider.ts  ✅ Provider interface
│   │   ├── modelManager.ts  ✅ Model management
│   │   ├── ollamaProvider.ts ✅ Ollama integration
│   │   └── openaiProvider.ts ✅ OpenAI support
│   ├── agents/
│   │   └── agentManager.ts  ✅ Multi-agent system
│   └── chat/
│       └── chatProvider.ts  ✅ Chat UI webview
```

---

## 📋 АЛХАМ 1: Dependencies суулгах

**Terminal нээгээд:**

\`\`\`powershell
cd C:\\Users\\Core\\Desktop\\vscode-multi-agent-chat
npm install
\`\`\`

**Энэ нь суулгана:**
- TypeScript compiler
- VS Code API types
- axios (HTTP client)
- marked (Markdown parser)

---

## 📋 АЛХАМ 2: TypeScript compile хийх

\`\`\`powershell
npm run compile
\`\`\`

**Хүлээгдэж буй үр дүн:**
- `out/` folder үүсэнэ
- JavaScript files compile болно
- 0 errors

---

## 📋 АЛХАМ 3: Extension турших

### Сонголт A: VS Code дээр Extension Development Host ажиллуулах

**Cursor эсвэл VS Code дээр:**

1. Folder нээх:
   \`\`\`
   File → Open Folder → C:\\Users\\Core\\Desktop\\vscode-multi-agent-chat
   \`\`\`

2. **F5** дарах (Run Extension)
   - Шинэ VS Code window нээгдэнэ (Extension Development Host)
   - Таны extension ачаалагдана

3. Шинэ window дээр:
   \`\`\`
   View → Open View... → "Multi-Agent Chat"
   \`\`\`

4. Эсвэл:
   \`\`\`
   F1 → "Multi-Agent: Open Chat"
   \`\`\`

---

## 📋 АЛХАМ 4: Ollama суулгаад Model татах

### Ollama суулгах:

**Browser:**
\`\`\`
https://ollama.ai
→ Download for Windows
→ Суулгах
\`\`\`

### Model татах:

**PowerShell terminal нээгээд:**

\`\`\`powershell
# Llama 3.2 татах (4GB):
ollama pull llama3.2

# Эсвэл бага хэмжээтэй model:
ollama pull phi

# Code generation model:
ollama pull codellama
\`\`\`

### Ollama ажиллаж байгаа эсэхийг шалгах:

\`\`\`powershell
ollama list
\`\`\`

**Үр дүн:**
\`\`\`
NAME            ID              SIZE
llama3.2:latest  abc123          4.0 GB
\`\`\`

---

## 🎯 АЛХАМ 5: Extension турших!

### Extension Development Host window дээр:

1. **Chat нээх:**
   \`\`\`
   Sidebar → Robot icon дарах
   ЭСВЭЛ
   F1 → "Multi-Agent: Open Chat"
   \`\`\`

2. **Model сонгох:**
   \`\`\`
   F1 → "Multi-Agent: Select Model"
   → "llama3.2" сонгох
   \`\`\`

3. **Agent сонгох:**
   \`\`\`
   F1 → "Multi-Agent: Select Agent"
   → "Code Generator" эсвэл өөр agent сонгох
   \`\`\`

4. **Chat хийж турших:**
   \`\`\`
   Chat panel дээр бичих:
   "Write a function to calculate fibonacci numbers"
   
   Enter дарах!
   \`\`\`

---

## ✨ Features турших:

### 1. Code Generation (Coder agent):
\`\`\`
"Write a TypeScript function to sort an array"
\`\`\`

### 2. Bug Fixing (Debugger agent):
\`\`\`
F1 → Select Agent → Debugger
"Why is my code throwing a null reference error?"
\`\`\`

### 3. Code Review (Reviewer agent):
\`\`\`
F1 → Select Agent → Reviewer
"Review this code: [paste code]"
\`\`\`

### 4. Test Generation (Tester agent):
\`\`\`
F1 → Select Agent → Tester
"Write unit tests for this function"
\`\`\`

### 5. Auto-routing (enabled by default):
\`\`\`
"Fix the bug in my code" → Auto-switches to Debugger
"Write a function" → Auto-switches to Coder
"Review my code" → Auto-switches to Reviewer
\`\`\`

---

## ⚙️ Settings тохируулах:

### VS Code Settings нээх:

\`\`\`
File → Preferences → Settings
→ "Multi-Agent" хайх
\`\`\`

### Эсвэл settings.json дээр:

\`\`\`json
{
  "multiAgent.ollama.baseURL": "http://localhost:11434",
  "multiAgent.ollama.defaultModel": "llama3.2",
  "multiAgent.agents.enabled": true,
  "multiAgent.agents.autoRoute": true,
  "multiAgent.chat.streaming": true
}
\`\`\`

---

## 🐛 Troubleshooting:

### Хэрэв "Ollama not available" гарвал:

1. Ollama ажиллаж байгаа эсэхийг шалгах:
   \`\`\`powershell
   ollama serve
   \`\`\`

2. Эсвэл Ollama restart хийх

### Хэрэв "No model selected" гарвал:

\`\`\`
F1 → "Multi-Agent: Select Model"
→ Model сонгох
\`\`\`

### Хэрэв Extension ачаалагдахгүй бол:

1. Output panel шалгах:
   \`\`\`
   View → Output → "Extension Host"
   \`\`\`

2. Developer Console шалгах:
   \`\`\`
   Help → Toggle Developer Tools
   \`\`\`

---

## 📦 Extension Package хийх (Deploy):

### VSIX файл үүсгэх:

\`\`\`powershell
npm install -g @vscode/vsce
vsce package
\`\`\`

**Үр дүн:**
- `vscode-multi-agent-chat-0.0.1.vsix` файл үүсэнэ
- Энэ файлыг суулгаж болно

### VSIX суулгах:

\`\`\`
VS Code → Extensions → "..." menu → "Install from VSIX..."
\`\`\`

---

## 🚀 Дараагийн алхмууд:

1. ✅ Extension бүтээсэн
2. ⏳ npm install
3. ⏳ npm run compile
4. ⏳ F5 дараад турших
5. ⏳ Ollama суулгаад model татах
6. ⏳ Chat хийж турших!

---

**Одоо турших үү?** 🎉
