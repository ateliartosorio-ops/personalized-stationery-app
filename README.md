# Aplicativo de Papelaria Personalizada - MVP

## 📱 Visão Geral
Aplicativo móvel que utiliza IA (Google Gemini 1.5 Flash) para converter referências de arte em designs prontos para impressão e corte.

## 🎯 Funcionalidades Principais
- Upload de imagem ou captura por câmera
- Descrição customizada (nome, idade, texto)
- Geração de arte via Gemini API
- Download em alta resolução
- Exportação em PDF A4

## 📁 Estrutura do Projeto

```
personalized_stationery_app/
├── flutter_app/              # Aplicativo mobile (Flutter)
│   ├── lib/
│   │   ├── main.dart        # Arquivo principal
│   │   ├── screens/         # Telas da aplicação
│   │   ├── services/        # Serviços (API, etc)
│   │   ├── models/          # Modelos de dados
│   │   └── utils/           # Funções utilitárias
│   ├── pubspec.yaml         # Dependências do Flutter
│   └── android/ios/         # Código nativo
│
├── backend/                 # Backend Node.js (opcional)
│   ├── server.js
│   ├── .env
│   └── package.json
│
└── docs/                    # Documentação
    └── SETUP.md
```

## 🚀 Como Começar

### Pré-requisitos
- Flutter SDK instalado
- Google Gemini API Key
- Android Studio / Xcode (para compilar)

### Instalação

1. **Clone/Acesse o projeto**
```bash
cd flutter_app
flutter pub get
```

2. **Configure suas variáveis de ambiente**
   - Adicione sua API Key do Google Gemini

3. **Execute o app**
```bash
flutter run
```

## 🔑 Google Gemini API Setup

1. Acesse [Google AI Studio](https://aistudio.google.com)
2. Crie uma nova API Key
3. Guarde-a com segurança (nunca commite no Git)

## 📝 Prompt Mestre
[Insira aqui o seu prompt detalhado]

## 📦 Dependências Principais
- `google_generative_ai`: Para integração com Gemini API
- `image_picker`: Para captura de câmera e galeria
- `pdf`: Para gerar PDFs
- `path_provider`: Para salvar arquivos
- `cached_network_image`: Para cache de imagens

## 🛠️ Tecnologias
- **Frontend**: Flutter (Dart)
- **Backend API**: Google Generative AI
- **Banco de Dados**: Não necessário (MVP)

---
**Versão**: 1.0.0 (MVP)
