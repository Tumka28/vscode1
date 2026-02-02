# 🚀 Multi-Agent Chat - Quick Start

## ⚡ ХУРДАН ЭХЛҮҮЛЭХ (1 минут)

### Алхам 1: Скрипт ажиллуулах

**Windows Explorer:**
```
1. C:\Users\Core\Desktop\vscode-multi-agent-chat folder нээх
2. START.bat дээр double-click
   ЭСВЭЛ
   START.ps1 дээр right-click → "Run with PowerShell"
```

**ЭСВЭЛ PowerShell terminal:**
```powershell
cd C:\Users\Core\Desktop\vscode-multi-agent-chat
.\START.ps1
```

---

### Алхам 2: F5 дарах

Cursor window нээгдсэний дараа:

```
F5 дарах (эсвэл Run → Start Debugging)
```

**Үр дүн:**
- ✅ Шинэ "[Extension Development Host]" window нээгдэнэ
- ✅ Extension ачаалагдана

---

### Алхам 3: Chat нээх

Extension Development Host window дээр:

```
F1 → "Multi-Agent: Open Chat"
```

**ЭСВЭЛ:**

```
Activity Bar → Robot icon (🤖) дарах
```

---

### Алхам 4: Model сонгох

```
F1 → "Multi-Agent: Select Model"
```

**Хэрэв Ollama суулгаагүй бол:**
- "No models available" гарна
- Settings → OpenAI API key оруулж болно

**Хэрэв Ollama суулгасан бол:**
- "llama3.2", "phi" гэх мэт models харагдана
- Сонгож болно

---

### Алхам 5: Chat турших!

Chat panel дээр:

```
"Write a TypeScript function to calculate factorial"
```

Enter дарах! 🎉

---

## 🛠️ Командын мөрөөс эхлүүлэх:

### Нэг командаар:

```powershell
cd C:\Users\Core\Desktop\vscode-multi-agent-chat && code .
```

**Дараа нь F5 дарах!**

---

### Эсвэл Extension Development Host шууд:

```powershell
code --extensionDevelopmentPath="C:\Users\Core\Desktop\vscode-multi-agent-chat"
```

---

## 📋 Available Commands:

Extension ажилласны дараа (Extension Development Host window дээр):

```
F1 → Дараах командууд байна:

✅ Multi-Agent: Open Chat
✅ Multi-Agent: Select Model  
✅ Multi-Agent: Select Agent
✅ Multi-Agent: List Available Models
✅ Multi-Agent: Clear Chat History
```

---

## 🦙 Ollama суулгах (Optional):

```powershell
# Browser дээр очих:
start https://ollama.ai

# Суулгасны дараа model татах:
ollama pull llama3.2

# Шалгах:
ollama list
```

---

## 🆘 Troubleshooting:

### "Extension not found"
```
→ Folder зөв нээгдсэн эсэхийг шалгах
→ F5 дахин дарах
```

### "No model selected"
```
→ F1 → "Multi-Agent: Select Model"
→ Ollama суулгах эсвэл OpenAI API key оруулах
```

### Extension reload хэрэгтэй бол:
```
→ Extension Development Host window хаах
→ Original Cursor window дээр дахин F5 дарах
```

---

## ✨ Features турших:

### 1️⃣ Auto-routing:
```
"Fix the bug in this code" 
→ Automatically switches to Debugger agent
```

### 2️⃣ Agent switching:
```
F1 → "Multi-Agent: Select Agent"
→ Code Generator, Debugger, Reviewer, гэх мэт
```

### 3️⃣ Streaming responses:
```
→ Responses stream in real-time
→ No waiting for full response
```

---

## 🎯 Summary:

```bash
# 1. Folder нээх
cd C:\Users\Core\Desktop\vscode-multi-agent-chat
code .

# 2. F5 дарах

# 3. Chat нээх
# F1 → "Multi-Agent: Open Chat"

# 4. Model сонгох
# F1 → "Multi-Agent: Select Model"

# 5. Chat турших!
```

---

**Амжилт хүсье!** 🚀
