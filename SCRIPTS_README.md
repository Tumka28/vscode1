# 🚀 Quick Start Scripts

Эдгээр batch файлууд нь extension-г хялбархан ажиллуулахад туслана.

## ⚡ ШУУРХАЙ ЭХЛЭЛ

**Хамгийн хялбар арга:**

```cmd
RUN_EXTENSION_NOW.bat
```

Энэ нь:
1. ✅ VS Code/Cursor нээнэ
2. ✅ Popup анхааруулга харуулна
3. ✅ Та F5 дарна
4. ✅ Extension ажиллана!

---

## 📋 Available Scripts

### 1. **INSTALL_AND_DEBUG.bat** ⭐ (Санал болгож байна)

**Бүх зүйлийг автоматаар хийнэ:**
- Dependencies install хийнэ
- TypeScript compile хийнэ
- VS Code нээнэ
- Debug хийхэд бэлтгэнэ

```cmd
INSTALL_AND_DEBUG.bat
```

**Хэзээ ашиглах:**
- Анх удаа ажиллуулах үед
- Dependencies шинэчлэх үед
- Бүх зүйлийг цэвэрлээд шинээр эхлэх үед

---

### 2. **FIX_NPM_INSTALL.bat**

**Dependencies install + compile + launch**

```cmd
FIX_NPM_INSTALL.bat
```

**Юу хийх:**
1. Node.js шалгана
2. Хуучин node_modules устгана
3. `npm install` ажиллуулна
4. `npm run compile` ажиллуулна
5. VS Code нээнэ

**Хэзээ ашиглах:**
- npm install алдаа гарсан үед
- Dependencies өөрчлөгдсөн үед

---

### 3. **QUICK_LAUNCH.bat**

**Шуурхай compile + launch** (npm install хийсэн байх шаардлагатай)

```cmd
QUICK_LAUNCH.bat
```

**Юу хийх:**
1. Compile хийнэ
2. VS Code нээнэ

**Хэзээ ашиглах:**
- Код өөрчилсний дараа дахин ажиллуулахад
- Dependencies аль хэдийн install хийгдсэн үед

---

### 4. **LAUNCH_DEBUG.bat**

**Debug mode-оор нээнэ**

```cmd
LAUNCH_DEBUG.bat
```

**Юу хийх:**
1. Compile шалгана (хэрэв хийгээгүй бол хийнэ)
2. VS Code-г extension.ts файлтай нээнэ
3. F5 дарахад бэлэн болгоно

**Хэзээ ашиглах:**
- Код debug хийх үед
- Breakpoint тавихад

---

## 🎯 Workflow Examples

### Анхны удаа:

```cmd
1. INSTALL_AND_DEBUG.bat ажиллуулах
2. VS Code нээгдсэний дараа F5 дарах
3. Extension Development Host нээгдэнэ
4. Robot icon (🤖) дээр дарах
```

### Код өөрчилсний дараа:

```cmd
1. QUICK_LAUNCH.bat ажиллуулах
2. F5 дарах
```

### Dependencies нэмсэн үед:

```cmd
1. FIX_NPM_INSTALL.bat ажиллуулах
2. F5 дарах
```

### Алдаа гарвал:

```cmd
1. INSTALL_AND_DEBUG.bat ажиллуулах (бүгдийг шинээр эхлүүлнэ)
```

---

## 🔧 Manual Commands

Хэрэв batch файл ашиглахыг хүсэхгүй бол:

```cmd
# Dependencies install
npm install

# Compile TypeScript
npm run compile

# Watch mode (auto-compile on changes)
npm run watch

# Lint code
npm run lint

# Package extension
npm run package

# Open VS Code
code .
```

---

## ⚡ VS Code-д extension ажиллуулах

1. **F5** товч дарах ЭсВЭЛ
2. **Run → Start Debugging** сонгох

Шинэ цонх нээгдэж, extension load болно.

---

## 🤖 Extension ашиглах

Extension Development Host нээгдсэний дараа:

### Option 1: Activity Bar
- Зүүн талын Activity Bar дээр **robot icon (🤖)** дарна
- Multi-Agent Chat panel нээгдэнэ

### Option 2: Command Palette
1. **Ctrl+Shift+P** дарах
2. "Multi-Agent" гэж бичих
3. "Multi-Agent: Open Chat" сонгох

---

## 📝 Configuration

### Ollama (Local AI - Санал болгож байна)

```
Settings → Multi-Agent → Ollama Base URL
http://localhost:11434
```

### OpenAI

```
Settings → Multi-Agent → OpenAI API Key
Your API key here
```

---

## 🐛 Troubleshooting

### "node is not recognized"
- Node.js суулгаагүй эсвэл PATH-д байхгүй
- https://nodejs.org/en/download татаж суулгана

### "npm install failed"
```cmd
npm cache clean --force
FIX_NPM_INSTALL.bat
```

### "Compilation failed"
```cmd
npm run clean
npm run compile
```

### "VS Code not opening"
- VS Code суулгаагүй эсвэл PATH-д байхгүй
- Гараар нээнэ: `code .` команд ажиллуулах

### "Extension not loading"
1. F5 дарсан эсэхээ шалгах
2. Output panel шалгах (алдаа харагдана)
3. `npm run compile` дахин ажиллуулах

---

## 💡 Tips

- **Auto-compile**: `npm run watch` ажиллуулаад хөгжүүлэлт хий
- **Fast iteration**: QUICK_LAUNCH.bat ашигла
- **Fresh start**: INSTALL_AND_DEBUG.bat ажиллуулна
- **Debug**: Breakpoint тавиад F5 дар

---

## 📚 Resources

- [Extension README](README.md) - Үндсэн мэдээлэл
- [Build Guide](BUILD.md) - Хөгжүүлэгчдийн гарын авлага
- [Installation](INSTALLATION.md) - Суулгах заавар
- [Web Compatibility](WEB_COMPATIBILITY.md) - Web platform

---

**Амжилт хүсье! 🚀**
