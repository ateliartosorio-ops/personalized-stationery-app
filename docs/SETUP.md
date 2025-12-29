# Configuração Rápida - Papelaria Personalizada

## 📋 Pré-requisitos
- Flutter SDK (versão 3.0+)
- Dart SDK
- Android Studio ou Xcode
- Google Gemini API Key

## 🚀 Instalação Passo a Passo

### 1. Clonar o Projeto
```bash
cd personalized_stationery_app
cd flutter_app
```

### 2. Instalar Dependências
```bash
flutter pub get
```

### 3. Obter Google Gemini API Key

#### Opção A: Google AI Studio (Recomendado para testes)
1. Acesse https://aistudio.google.com
2. Clique em "Get API Key"
3. Selecione seu projeto Google Cloud
4. Copie a chave gerada

#### Opção B: Google Cloud Console (Para produção)
1. Vá para https://console.cloud.google.com
2. Crie um novo projeto
3. Ative "Generative Language API"
4. Crie uma chave de API (tipo Chave de API)

### 4. Configurar API Key no Projeto

**Arquivo: `lib/utils/constants.dart`**

Substitua:
```dart
static const String geminiApiKey = 'COLE_SUA_API_KEY_AQUI';
```

Por:
```dart
static const String geminiApiKey = 'AIzaSyDxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx';
```

⚠️ **IMPORTANTE**: Nunca commite a chave real no Git!

### 5. Usar Variáveis de Ambiente (Melhor Prática)

Para evitar expor a API Key:

**Criar arquivo `.env` na raiz do projeto `flutter_app/`:**
```
GEMINI_API_KEY=AIzaSyDxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

**Instalar dependência:**
```bash
flutter pub add flutter_dotenv
```

**Atualizar `lib/main.dart`:**
```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  await dotenv.load();
  runApp(const MyApp());
}
```

**Atualizar `lib/utils/constants.dart`:**
```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  static String get geminiApiKey => dotenv.env['GEMINI_API_KEY'] ?? '';
  // ... resto do código
}
```

### 6. Executar o App

#### Android
```bash
flutter run -d android
```

#### iOS
```bash
flutter run -d ios
```

#### Web (Experimental)
```bash
flutter run -d chrome
```

## 🔧 Customização do Prompt

Para alterar o comportamento da IA, edite o `_systemPrompt` em:

**Arquivo: `lib/services/gemini_service.dart`**

```dart
static const String _systemPrompt = '''
Seu novo prompt aqui...
''';
```

Ou use o método `updateSystemPrompt()` em tempo de execução:
```dart
_geminiService.updateSystemPrompt('Novo prompt');
```

## 📱 Estrutura da Aplicação

```
flutter_app/
├── lib/
│   ├── main.dart                    # Entrada principal
│   ├── screens/
│   │   ├── home_screen.dart        # Tela principal
│   │   └── result_screen.dart      # Tela de resultados
│   ├── services/
│   │   └── gemini_service.dart     # Integração com Gemini API
│   ├── models/
│   │   └── art_request.dart        # Modelos de dados
│   ├── utils/
│   │   └── constants.dart          # Constantes do app
│   └── ... (outros arquivos)
├── pubspec.yaml                     # Dependências
├── android/                         # Código Android nativo
├── ios/                             # Código iOS nativo
└── .env                             # Variáveis de ambiente (não commitar)
```

## 🎨 Funcionalidades Implementadas

✅ Upload de imagem (galeria e câmera)
✅ Campo de texto customizável
✅ Integração com Gemini API
✅ Exibição de resultados
✅ UI moderna e responsiva

## ⏳ Funcionalidades a Implementar

- [ ] Download de imagem em alta resolução
- [ ] Geração de PDF A4
- [ ] Cache de imagens geradas
- [ ] Histórico de artes geradas
- [ ] Compartilhamento social
- [ ] Modo offline
- [ ] Múltiplos idiomas

## 🐛 Troubleshooting

### "API Key inválida"
- Verifique se a chave foi copiada corretamente
- Certifique-se que "Generative Language API" está ativada

### "Erro de permissão"
- Android: Verifique `android/app/src/main/AndroidManifest.xml`
- iOS: Verifique `ios/Runner/Info.plist`
- Permissões necessárias: câmera, galeria, armazenamento

### "Imagem muito grande"
- Reduza o tamanho antes de enviar (máx 5MB)
- Comprima a qualidade em `ImagePicker`

## 📚 Recursos Úteis

- [Google Generative AI SDK](https://ai.google.dev/tutorials/dart_quickstart)
- [Flutter Documentation](https://flutter.dev/docs)
- [Image Picker Plugin](https://pub.dev/packages/image_picker)
- [PDF Package](https://pub.dev/packages/pdf)

## 💰 Preços API

Google Gemini 1.5 Flash é **GRATUITO** para:
- Até 15 requisições por minuto (com chave de API)
- Até 1.000 requisições por dia
- Excelente para desenvolvimento e testes

[Ver planos de preço](https://ai.google.dev/pricing)

---

**Desenvolvido com ❤️ para criadores de papelaria personalizada**
