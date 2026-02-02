# 🦙 Ollama суулгах заавар

## 📥 Ollama татаж авах:

### 1️⃣ Browser нээгээд:

```
https://ollama.ai
```

### 2️⃣ Windows installer татах:

```
→ "Download for Windows" товч дарах
→ OllamaSetup.exe татагдана
```

### 3️⃣ Суулгах:

```
→ OllamaSetup.exe double-click
→ Installation wizard дагах
→ 2-3 минут
```

---

## 🎯 Model татах:

### PowerShell terminal нээгээд:

```powershell
# Llama 3.2 татах (санал болгож байна - 4GB):
ollama pull llama3.2

# Эсвэл бага хэмжээтэй model:
ollama pull phi           # 1.5GB
ollama pull tinyllama     # 600MB

# Code generation:
ollama pull codellama     # 7GB

# Mistral models:
ollama pull mistral       # 4GB
```

---

## ✅ Шалгах:

```powershell
# Ollama ажиллаж байгаа эсэхийг шалгах:
ollama list

# Үр дүн:
# NAME            ID              SIZE
# llama3.2:latest  abc123          4.0 GB
# phi:latest       def456          1.5 GB
```

---

## 🔧 Ollama API шалгах:

```powershell
# API endpoint шалгах:
curl http://localhost:11434/api/tags

# JSON response ирнэ model list-тэй
```

---

## 🚀 Extension дээр ашиглах:

### 1. Extension ажиллуулсны дараа:

```
F1 → "Multi-Agent: Select Model"
→ "llama3.2" харагдана
→ Сонгох!
```

### 2. Chat турших:

```
Chat panel нээгээд:
"Hello, can you help me write a function?"
```

---

## 💡 Санал болгож буй models:

| Model | Size | Хэрэглээ | Хурд |
|-------|------|---------|------|
| **llama3.2** | 4GB | ⭐ Best overall | Medium |
| **phi** | 1.5GB | Fast, small | Fast |
| **codellama** | 7GB | Code generation | Slow |
| **mistral** | 4GB | Good quality | Medium |
| **tinyllama** | 600MB | Very fast | Very Fast |

---

## 🆘 Хэрэв Ollama ажиллахгүй бол:

### Ollama service эхлүүлэх:

```powershell
# Service эхлүүлэх:
ollama serve

# Энэ terminal ажиллаж байх ёстой
# Ctrl+C дарахад зогсоно
```

### ЭСВЭЛ Windows Services дээр:

```
1. Windows + R
2. "services.msc" бичих
3. "Ollama" service хайх
4. Start дарах
```

---

## 🌐 Ollama байхгүй бол OpenAI ашиглах:

Extension нь OpenAI-г бас дэмждэг:

### Settings:

```
File → Preferences → Settings
→ "Multi-Agent" хайх
→ "Openai: Api Key" field дээр API key оруулах
```

### Дараа нь:

```
F1 → "Multi-Agent: Select Model"
→ "GPT-4" эсвэл "GPT-3.5 Turbo" сонгох
```

---

**Ollama татах уу?** 🚀
