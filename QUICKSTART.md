# 🎨 Papelaria Personalizada - Resumo do Projeto

## 📱 O que foi criado

Um **aplicativo MVP completo** em Flutter que usa IA (Google Gemini 1.5 Flash) para transformar referências em designs prontos para impressão.

---

## 🏗️ Estrutura do Projeto Criada

```
personalized_stationery_app/
│
├── 📄 README.md                    ← Visão geral do projeto
│
├── flutter_app/                    ← APLICATIVO MOBILE
│   ├── lib/
│   │   ├── main.dart              ← Ponto de entrada
│   │   │
│   │   ├── screens/
│   │   │   ├── home_screen.dart    ← Tela principal (upload + texto)
│   │   │   └── result_screen.dart  ← Tela de resultados
│   │   │
│   │   ├── services/
│   │   │   └── gemini_service.dart ← Integração API Gemini
│   │   │
│   │   ├── models/
│   │   │   └── art_request.dart    ← Modelos de dados
│   │   │
│   │   └── utils/
│   │       └── constants.dart      ← Constantes e cores
│   │
│   ├── pubspec.yaml               ← Dependências Flutter
│   └── .gitignore
│
├── backend/                        ← BACKEND (OPCIONAL)
│   ├── server.js                  ← Servidor Node.js
│   ├── package.json               ← Deps Node.js
│   └── .env                       ← Variáveis de ambiente
│
└── docs/                           ← DOCUMENTAÇÃO
    ├── SETUP.md                   ← Passo a passo instalação
    ├── BACKEND.md                 ← Guia backend Node.js
    └── PROMPT_GUIDE.md            ← Como customizar a IA
```

---

## ✨ Funcionalidades Implementadas

### ✅ Tela Principal
- 📸 Upload de imagem (galeria ou câmera)
- 📝 Campo de texto customizável (nome, idade, etc)
- 🎨 Botão "Gerar Arte para Impressão"
- 💡 Dicas e orientações

### ✅ Processamento de IA
- Integração total com Google Gemini API
- Remoção automática de fundos
- Limpeza de sombras e imperfeições
- Criação de design profissional

### ✅ Tela de Resultados
- Exibição da arte gerada
- Visualização do texto customizado
- Botões de download (estrutura pronta)
- Botão para gerar PDF A4 (estrutura pronta)

### ✅ UI/UX
- Design moderno e responsivo
- Cores personalizadas (roxo e coral)
- Feedback visual ao usuário
- Tratamento de erros completo

---

## 🚀 Como Começar

### Passo 1: Obter API Key
1. Acesse https://aistudio.google.com
2. Clique em "Get API Key"
3. Copie a chave gerada

### Passo 2: Configurar Projeto
```bash
cd flutter_app
flutter pub get
```

### Passo 3: Adicionar API Key
Edite `lib/utils/constants.dart`:
```dart
static const String geminiApiKey = 'COLE_SUA_CHAVE_AQUI';
```

### Passo 4: Executar
```bash
flutter run
```

---

## 📱 Fluxo do Usuário

```
┌─────────────────────────────┐
│   TELA INICIAL (Home)       │
│ ┌─────────────────────────┐ │
│ │ [📸 Galeria] [📷 Câmera]│ │
│ │                         │ │
│ │ [Digite o texto...]     │ │
│ │                         │ │
│ │ [Gerar Arte]            │ │
│ └─────────────────────────┘ │
└────────────┬────────────────┘
             │ (clica em Gerar)
             ↓
┌─────────────────────────────┐
│   PROCESSAMENTO NA IA        │
│ (Comunica com Google Gemini) │
└────────────┬────────────────┘
             │ (arte gerada)
             ↓
┌─────────────────────────────┐
│   TELA DE RESULTADOS        │
│ ┌─────────────────────────┐ │
│ │ [Exibe Arte Gerada]     │ │
│ │ [Texto Customizado]     │ │
│ │ [Imagem Original]       │ │
│ │                         │ │
│ │ [⬇️ Download]            │ │
│ │ [📄 Salvar PDF A4]      │ │
│ │ [🏠 Voltar ao Início]   │ │
│ └─────────────────────────┘ │
└─────────────────────────────┘
```

---

## 🔑 Próximos Passos

### Implementação Imediata Necessária

1. **Adicionar sua API Key**
   - `lib/utils/constants.dart` → geminiApiKey

2. **Implementar Download**
   - Usar `path_provider` + `image_picker`
   - Salvar em alta resolução (300 DPI)

3. **Implementar PDF**
   - Usar `pdf` + `printing`
   - Formato A4 (210x297mm)

4. **Ajustar Prompt Mestre**
   - `lib/services/gemini_service.dart` → _systemPrompt
   - Use o guia em `docs/PROMPT_GUIDE.md`

### Extras (Melhorias Futuras)

- [ ] Histórico de artes geradas
- [ ] Ajustes pós-geração (cortes, cores)
- [ ] Compartilhamento via redes sociais
- [ ] Modo escuro
- [ ] Múltiplos idiomas
- [ ] Pagamentos (Stripe/PayPal)

---

## 💰 Custos

### Google Gemini API
- **GRATUITO** para:
  - 15 requisições/minuto
  - 1.000 requisições/dia
  - Perfeito para MVP e testes!

- **Pago** (opcional):
  - Após limite gratuito
  - Confira: https://ai.google.dev/pricing

### Hospedagem (opcional)
- Flutter: Grátis (local)
- Backend Node.js: Gratuito (Heroku Free Tier encerrado, mas pode usar Railway.app)

---

## 📚 Arquivos de Documentação

| Arquivo | Conteúdo |
|---------|----------|
| `README.md` | Visão geral do projeto |
| `docs/SETUP.md` | **LEIA PRIMEIRO!** Passo a passo completo |
| `docs/BACKEND.md` | Como criar backend Node.js (opcional) |
| `docs/PROMPT_GUIDE.md` | Como customizar o prompt da IA |

---

## 🛠️ Tecnologias Utilizadas

| Componente | Tecnologia | Versão |
|-----------|-----------|--------|
| Frontend | Flutter | 3.0+ |
| Backend (opt) | Node.js + Express | 18.0+ |
| IA | Google Gemini 1.5 Flash | Latest |
| Câmera | image_picker | 1.0.5 |
| PDF | pdf + printing | 3.10.7 |
| Armazenamento | path_provider | 2.1.1 |

---

## 🤝 Customizações Comuns

### Mudar Cores
`lib/utils/constants.dart`
```dart
static const int primaryColor = 0xFF6B4CE6;    // Roxo
static const int accentColor = 0xFFFF6B6B;    // Coral
```

### Mudar Prompt da IA
`lib/services/gemini_service.dart`
```dart
static const String _systemPrompt = '''
Seu novo prompt aqui...
''';
```

### Adicionar Novas Telas
1. Criar arquivo em `lib/screens/`
2. Importar em `lib/main.dart`
3. Navegar usando `Navigator.push()`

---

## ⚠️ Importante

1. **Nunca commite sua API Key** no Git
2. Use variáveis de ambiente (`.env`)
3. Teste o prompt em https://aistudio.google.com primeiro
4. Valide imagens antes de enviar (máx 5MB)
5. Trate erros de rede com feedback ao usuário

---

## 📞 Suporte & Recursos

- [Flutter Docs](https://flutter.dev)
- [Google Gemini API](https://ai.google.dev)
- [Image Picker](https://pub.dev/packages/image_picker)
- [PDF Package](https://pub.dev/packages/pdf)

---

## 🎯 Status do MVP

✅ **Completo**: Estrutura, UI, API integration, fluxo básico
⏳ **Pendente**: Download, PDF, testes, deploy
🚀 **Pronto para**: Testes e ajustes iniciais

---

**Desenvolvido com ❤️ para criadores de papelaria**

Data: 28 de dezembro de 2025
Versão: 1.0.0 (MVP)
