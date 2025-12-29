# 🏗️ Arquitetura do Sistema

## Diagrama de Fluxo Geral

```
┌──────────────────────────────────────────────────────────────────┐
│                    PAPELARIA PERSONALIZADA                       │
│                        (Aplicativo Mobile)                       │
└──────────────────────────────────────────────────────────────────┘

                            📱 FLUTTER APP
                          ────────────────
                                 │
        ┌────────────────────────┼────────────────────────┐
        │                        │                        │
        ▼                        ▼                        ▼
    ┌────────────┐          ┌────────────┐          ┌────────────┐
    │ Home Screen│          │ Result     │          │ Utils &    │
    │            │          │ Screen     │          │ Models     │
    │ - Upload   │          │            │          │            │
    │ - Text     │          │ - Display  │          │ - Constants│
    │ - Generate │          │ - Download │          │ - Models   │
    └──────┬─────┘          └────┬───────┘          └────────────┘
           │                     │
           └─────────────┬───────┘
                         │
                         ▼
                  ┌──────────────────┐
                  │ Gemini Service   │
                  │ (gemini_service) │
                  │                  │
                  │ - Initialize API │
                  │ - Send Image     │
                  │ - Process Text   │
                  └────────┬─────────┘
                           │
        ┌──────────────────┴──────────────────┐
        │                                     │
        ▼                                     ▼
    ┌──────────────────┐            ┌─────────────────────┐
    │  GOOGLE GEMINI   │            │   IMAGE PICKER      │
    │   API CLOUD      │            │   (Camera/Gallery)  │
    │                  │            │                     │
    │ - 1.5 Flash      │            │ - Select image      │
    │ - System Prompt  │            │ - Compress          │
    │ - Remove BG      │            │ - Encode Base64     │
    │ - Clean Art      │            └─────────────────────┘
    │ - Generate PNG   │
    └──────┬───────────┘
           │
           ▼
    ┌──────────────────┐
    │  RESULTADO PNG   │
    │  (300 DPI)       │
    │  (A4 branco)     │
    │  (Pronto print)  │
    └──────┬───────────┘
           │
        ┌──┴──────────────────────────┐
        │                             │
        ▼                             ▼
    ┌─────────────┐          ┌──────────────┐
    │   Download  │          │  Save PDF    │
    │   (PNG HD)  │          │   (A4 300DPI)│
    └─────────────┘          └──────────────┘
```

---

## 📁 Estrutura Detalhada

```
lib/
│
├── main.dart
│   └── Ponto de entrada da aplicação
│       - Inicializa MaterialApp
│       - Define tema (cores, fontes)
│       - Rota inicial: HomeScreen
│
├── screens/
│   ├── home_screen.dart
│   │   ├── Widget: HomeScreen (Stateful)
│   │   ├── Funções:
│   │   │  ├── _pickImage()      → Selecionar imagem
│   │   │  ├── _generateArt()    → Chamar Gemini
│   │   │  └── UI Components:
│   │   │      ├── AppBar
│   │   │      ├── Image Preview
│   │   │      ├── Upload Buttons
│   │   │      ├── Text Field
│   │   │      └── Generate Button
│   │   │
│   │   └── result_screen.dart
│   │       ├── Widget: ResultScreen (Stateful)
│   │       ├── Funções:
│   │       │  ├── _downloadImage()  → Download PNG
│   │       │  ├── _generatePDF()    → Gerar PDF A4
│   │       │  └── UI Components:
│   │       │      ├── Generated Art Display
│   │       │      ├── Original Image
│   │       │      ├── Custom Text Display
│   │       │      ├── Download Button
│   │       │      ├── PDF Button
│   │       │      └── Back Button
│   │
├── services/
│   └── gemini_service.dart
│       ├── Class: GeminiService
│       ├── Propriedades:
│       │  ├── _model: GenerativeModel
│       │  ├── apiKey: String
│       │  └── _systemPrompt: String
│       └── Métodos:
│           ├── _initializeModel()        → Setup Gemini
│           ├── generateArt()             → Process File
│           ├── generateArtWithBase64()   → Process Base64
│           └── updateSystemPrompt()      → Customizar IA
│
├── models/
│   └── art_request.dart
│       ├── Class: ArtRequest
│       │  ├── imagePath: String
│       │  ├── customText: String?
│       │  ├── createdAt: DateTime
│       │  └── toJson(): Map
│       │
│       └── Class: ArtResponse
│           ├── base64Image: String
│           ├── prompt: String
│           ├── generatedAt: DateTime
│           └── fromJson(): ArtResponse
│
└── utils/
    └── constants.dart
        ├── AppConstants
        │  ├── geminiApiKey
        │  ├── a4Width, a4Height
        │  ├── printDPI
        │  ├── maxImageSize
        │  └── Strings
        │
        └── AppColors
           ├── primaryColor (roxo)
           ├── accentColor (coral)
           ├── backgroundColor
           ├── textColor
           ├── successColor
           ├── errorColor
           └── warningColor
```

---

## 🔄 Fluxo de Dados

### Upload → Processamento → Resultado

```
User seleciona imagem
      ↓
ImagePicker (file ou base64)
      ↓
GeminiService.generateArt()
      ├─ Ler arquivo imagem
      ├─ Converter para base64
      ├─ Concatenar com systemPrompt
      ├─ Concatenar com userPrompt
      └─ Enviar para API
         ↓
    Google Gemini API
      ├─ Recebe: imagem + prompts
      ├─ Processa com IA
      └─ Retorna: texto descritivo
         ↓
HomeScreen captura resposta
      └─ Navega para ResultScreen
         ↓
ResultScreen exibe resultado
      ├─ Mostra arte descrita
      ├─ Botão Download (salva PNG)
      ├─ Botão PDF (gera A4)
      └─ Botão Voltar (retorna Home)
```

---

## 🔐 Segurança

```
┌─────────────────────────────────────────┐
│         CAMADAS DE SEGURANÇA            │
├─────────────────────────────────────────┤
│                                         │
│  1️⃣  API KEY MANAGEMENT                │
│      ├─ Nunca exponha em Git           │
│      ├─ Use .env (não commitar)        │
│      ├─ Use flutter_dotenv             │
│      └─ Rate limiting (15 req/min)     │
│                                         │
│  2️⃣  VALIDAÇÃO DE ENTRADA             │
│      ├─ Tamanho máx: 5MB               │
│      ├─ Tipos: JPEG, PNG               │
│      ├─ Texto: max 500 caracteres     │
│      └─ Sanitizar input                │
│                                         │
│  3️⃣  COMUNICAÇÃO                       │
│      ├─ HTTPS obrigatório              │
│      ├─ Certificado SSL/TLS            │
│      └─ Timeout de requisição          │
│                                         │
│  4️⃣  ARMAZENAMENTO                     │
│      ├─ Cache seguro (app temp)        │
│      ├─ Limpar após uso                │
│      └─ Sem dados sensíveis             │
│                                         │
└─────────────────────────────────────────┘
```

---

## 📊 Dependências do Projeto

```dart
pubspec.yaml
│
├── Flutter SDK (3.0+)
│
├── google_generative_ai: ^0.4.2
│   └─ Integração Google Gemini API
│
├── image_picker: ^1.0.5
│   └─ Câmera + Galeria
│
├── cached_network_image: ^3.3.1
│   └─ Cache de imagens
│
├── pdf: ^3.10.7
│   └─ Geração PDF
│
├── printing: ^5.11.2
│   └─ Impressão + PDF
│
├── path_provider: ^2.1.1
│   └─ Diretórios do dispositivo
│
└── flutter_markdown: ^0.6.19
    └─ Renderizar markdown (opcional)
```

---

## 🌐 Integração API (Detalhado)

```
┌─────────────────────────────────────┐
│   GOOGLE GENERATIVE AI API          │
├─────────────────────────────────────┤
│                                     │
│  Endpoint: generativelanguage API  │
│  Model: gemini-1.5-flash          │
│  Auth: API Key                      │
│  Rate Limit: 15 req/min (free)     │
│                                     │
│  Request Format:                    │
│  ├─ Content.multi([               │
│  │   TextPart(prompt),             │
│  │   DataPart(mime, bytes)         │
│  │ ])                              │
│  │                                  │
│  └─ Response: Text (descritivo)    │
│                                     │
│  Tratamento de Erros:              │
│  ├─ API Key inválida → 401        │
│  ├─ Rate limit → 429              │
│  ├─ Timeout → retry 3x            │
│  └─ Erro geral → mensagem user    │
│                                     │
└─────────────────────────────────────┘
```

---

## 🚀 Fluxo de Deployment

```
DESENVOLVIMENTO LOCAL
├─ Flutter run (modo debug)
└─ Hot reload disponível

BUILD PARA RELEASE
├─ Android:
│  └─ flutter build apk --release
│     ou
│     flutter build appbundle --release
│
└─ iOS:
   └─ flutter build ios --release
      (precisa Xcode + certificados)

PUBLICAÇÃO
├─ Play Store (Android)
│  └─ Requer conta + taxas
│
└─ App Store (iOS)
   └─ Requer conta Apple + revisão
```

---

## 📈 Escalabilidade

### MVP (Agora)
```
Usuario → App Local → Gemini API → PNG
         (Flutter)   (Cloud)
```

### Com Backend (Futuro)
```
Usuario → App Mobile → Backend Server → Gemini API → Banco de Dados
         (Flutter)    (Node.js)       (Cloud)      (Firebase/etc)
         
Benefícios:
- Cache de resultados
- Histórico de usuário
- Pagamentos integrados
- Análise de dados
```

---

## ✅ Checklist de Implementação

```
[ ] Clonar/configurar projeto Flutter
[ ] Obter Google Gemini API Key
[ ] Adicionar chave em constants.dart
[ ] flutter pub get
[ ] Testar HomeScreen (UI)
[ ] Testar seleção de imagem
[ ] Testar geração com Gemini
[ ] Testar navegação para ResultScreen
[ ] Implementar download PNG
[ ] Implementar exportar PDF A4
[ ] Testar em dispositivo real
[ ] Customizar prompt para seu caso
[ ] Fazer build release
[ ] Publicar na Play Store / App Store
```

---

**Última atualização: 28 de dezembro de 2025**
