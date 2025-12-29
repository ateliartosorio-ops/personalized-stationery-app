# Guia de Implementação - Backend (Opcional)

Se desejar um backend robusto separado do app, você pode usar Node.js com Express.

## 📁 Estrutura do Backend

```
backend/
├── server.js              # Servidor Express
├── routes/
│   └── api.js            # Rotas da API
├── controllers/
│   └── artController.js  # Lógica da IA
├── middleware/
│   └── auth.js           # Autenticação (opcional)
├── .env                  # Variáveis de ambiente
├── package.json          # Dependências
└── README.md             # Documentação
```

## 🔧 Instalação

### 1. Inicializar projeto Node.js
```bash
cd backend
npm init -y
```

### 2. Instalar dependências
```bash
npm install express dotenv google-generative-ai multer cors axios
npm install -D nodemon
```

### 3. Criar `package.json`
```json
{
  "name": "papelaria-personalizada-backend",
  "version": "1.0.0",
  "description": "Backend para app de papelaria personalizada",
  "main": "server.js",
  "scripts": {
    "start": "node server.js",
    "dev": "nodemon server.js"
  },
  "dependencies": {
    "express": "^4.18.2",
    "dotenv": "^16.0.3",
    "google-generative-ai": "^0.11.0",
    "multer": "^1.4.5-lts.1",
    "cors": "^2.8.5",
    "axios": "^1.4.0"
  },
  "devDependencies": {
    "nodemon": "^2.0.22"
  }
}
```

### 4. Criar `server.js`

```javascript
const express = require('express');
const dotenv = require('dotenv');
const cors = require('cors');
const multer = require('multer');
const { GoogleGenerativeAI } = require("@google/generative-ai");

dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json({ limit: '50mb' }));
app.use(express.urlencoded({ limit: '50mb' }));

// Configurar multer para upload
const upload = multer({ 
  limits: { fileSize: 5 * 1024 * 1024 } // 5MB
});

// Inicializar Gemini
const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);

// System Prompt
const SYSTEM_PROMPT = `
Você é um especialista em design para papelaria personalizada.

Sua tarefa é:
1. Analisar a imagem fornecida
2. Extrair e limpar todos os elementos visuais da arte
3. Remover fundos, sombras e imperfeições
4. Recriar os elementos em um design limpo e profissional
5. Adaptar o texto fornecido pelo usuário se necessário
6. Gerar uma imagem pronta para impressão em A4 (210x297mm)
7. Otimizar para corte e acabamento

O design final deve:
- Ter fundo BRANCO
- Ser em alta resolução (300 DPI)
- Estar centrado na página A4
- Incluir o texto do usuário se fornecido
- Ser viável para corte e dobra
- Usar cores que se alinhem com a arte original
`;

// Rota de teste
app.get('/', (req, res) => {
  res.json({ message: 'API de Papelaria Personalizada está funcionando!' });
});

// Rota para gerar arte
app.post('/api/generate-art', upload.single('image'), async (req, res) => {
  try {
    const { customText } = req.body;

    if (!req.file) {
      return res.status(400).json({ error: 'Nenhuma imagem foi enviada' });
    }

    // Converter para base64
    const imageBase64 = req.file.buffer.toString('base64');
    const mimeType = req.file.mimetype;

    let userPrompt = 'Gere uma arte limpa e profissional para impressão em A4 baseada nesta imagem.';

    if (customText) {
      userPrompt += `\n\nTexto para incluir na arte: ${customText}`;
    }

    userPrompt += '\n\nGaranta que o resultado seja uma imagem PNG em alta resolução (300 DPI), pronta para impressão em papel A4.';

    // Chamada à API Gemini
    const model = genAI.getGenerativeModel({ 
      model: "gemini-1.5-flash",
      systemInstruction: SYSTEM_PROMPT
    });

    const result = await model.generateContent([
      userPrompt,
      {
        inlineData: {
          data: imageBase64,
          mimeType: mimeType,
        },
      },
    ]);

    const responseText = result.response.text();

    res.json({
      success: true,
      message: 'Arte gerada com sucesso!',
      data: {
        result: responseText,
        customText: customText || null,
        generatedAt: new Date(),
      },
    });

  } catch (error) {
    console.error('Erro ao gerar arte:', error);
    res.status(500).json({
      error: 'Erro ao processar a requisição',
      details: error.message,
    });
  }
});

// Tratamento de erros
app.use((err, req, res, next) => {
  console.error(err);
  res.status(500).json({
    error: 'Erro interno do servidor',
    details: process.env.NODE_ENV === 'development' ? err.message : undefined,
  });
});

// Iniciar servidor
app.listen(PORT, () => {
  console.log(`🚀 Servidor rodando em http://localhost:${PORT}`);
});
```

### 5. Criar `.env`
```
GEMINI_API_KEY=sua_chave_aqui
PORT=3000
NODE_ENV=development
```

### 6. Executar
```bash
npm run dev
```

## 📤 Integração no Flutter

Atualize `lib/services/gemini_service.dart`:

```dart
Future<String> generateArtViaBackend({
  required File imageFile,
  required String? customText,
}) async {
  try {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('http://localhost:3000/api/generate-art'),
    );

    request.files.add(
      await http.MultipartFile.fromPath('image', imageFile.path),
    );

    if (customText != null) {
      request.fields['customText'] = customText;
    }

    var response = await request.send();
    var responseData = await response.stream.bytesToString();
    
    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(responseData);
      return jsonResponse['data']['result'];
    } else {
      throw Exception('Erro do servidor: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Erro ao comunicar com backend: $e');
  }
}
```

## 🚀 Deploy (Heroku)

```bash
heroku create seu-app-papelaria
git push heroku main
heroku config:set GEMINI_API_KEY=sua_chave
```

---

**Nota**: O backend é opcional. O Flutter pode chamar a API diretamente (veja `gemini_service.dart`).
