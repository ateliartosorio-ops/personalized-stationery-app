# 🔧 Compilação e Testes

## 🌍 Ambiente de Desenvolvimento

### Requisitos Globais
- **Flutter**: 3.0 ou superior
- **Dart**: 2.19 ou superior
- **Java Development Kit (JDK)**: 11 ou superior
- **Git**: 2.20 ou superior

### Instalação do Flutter

#### Windows
1. Baixar: https://flutter.dev/docs/get-started/install/windows
2. Extrair em local permanente (ex: `C:\flutter`)
3. Adicionar `C:\flutter\bin` ao PATH
4. Executar: `flutter doctor`

```powershell
# Verificar instalação
flutter --version
dart --version
```

#### macOS
```bash
# Via Homebrew (recomendado)
brew install flutter

# Ou manual:
# 1. Download de flutter.dev
# 2. export PATH="$PATH:~/flutter/bin"
# 3. flutter doctor
```

#### Linux
```bash
# Apt (Ubuntu/Debian)
sudo apt-get install flutter

# Ou manual conforme https://flutter.dev
```

---

## 🔌 Configuração do Projeto

### Passo 1: Clonar e Acessar
```bash
cd personalized_stationery_app/flutter_app
```

### Passo 2: Instalar Dependências
```bash
flutter pub get
flutter pub upgrade  # (opcional, para atualizar)
```

### Passo 3: Validar Setup
```bash
flutter doctor
```

Expected output:
```
[✓] Flutter (Channel stable, 3.x.x)
[✓] Android toolchain
[✓] Xcode / Android Studio
[✓] VS Code
[✓] Connected device
```

### Passo 4: Configurar API Key

**Arquivo**: `lib/utils/constants.dart`

```dart
// ANTES
static const String geminiApiKey = 'COLE_SUA_API_KEY_AQUI';

// DEPOIS (exemplo)
static const String geminiApiKey = 'AIzaSyD_yXlr1z8zNn-eY_4w9o0Kx1mN2pQ3rS';
```

---

## 🚀 Executar no Modo Desenvolvimento

### Listar Devices Conectados
```bash
flutter devices
```

### Executar em Emulador Android
```bash
# Listar emuladores disponíveis
emulator -list-avds

# Iniciar emulador
emulator -avd nome_do_emulador

# Executar app
flutter run
```

### Executar em Dispositivo Android
```bash
# Habilitar USB Debugging no telefone
# Conectar via USB

flutter run

# Hot reload durante desenvolvimento
# Pressione 'r' para reload
# Pressione 'R' para restart
```

### Executar em iOS (macOS)
```bash
# iOS requer Xcode
flutter run

# Ou specify device
flutter run -d iPhone
```

### Executar em Web (Chrome)
```bash
flutter run -d chrome

# Abre em: http://localhost:53699
```

---

## 🧪 Testes Locais

### Teste 1: UI Basicamente
```bash
flutter run

# Verificar visualmente:
# ✓ AppBar com título
# ✓ Botões de upload visíveis
# ✓ Campo de texto responsivo
# ✓ Imagem preview funciona
```

### Teste 2: Image Picker
```dart
// Em home_screen.dart, testar:
// 1. Clicar em "Galeria" → selecionar imagem
// 2. Clicar em "Câmera" → tirar foto
// 3. Imagem aparece no preview
```

### Teste 3: Gemini API
```dart
// Criar arquivo de teste: test/gemini_test.dart

import 'package:test/test.dart';
import 'package:personalized_stationery_app/services/gemini_service.dart';

void main() {
  late GeminiService service;

  setUp(() {
    service = GeminiService(apiKey: 'SUA_API_KEY');
  });

  test('Gemini API returns text response', () async {
    // Usar imagem de teste
    final result = await service.generateArt(
      imageFile: File('test/assets/test_image.jpg'),
      customText: 'Test Text',
    );
    
    expect(result, isNotEmpty);
    expect(result, isA<String>());
  });
}
```

Executar testes:
```bash
flutter test
```

---

## 🏗️ Build para Release

### Android APK (para testes)
```bash
flutter build apk --release

# Saída: build/app/outputs/flutter-app.apk
# Instalar em device:
adb install build/app/outputs/flutter-app.apk
```

### Android App Bundle (para Play Store)
```bash
flutter build appbundle --release

# Saída: build/app/outputs/app-release.aab
# Fazer upload em: Google Play Console
```

### iOS IPA (para testes)
```bash
flutter build ios --release

# Requer Xcode, certificados Apple
# Saída: build/ios/ipa/
```

### Build Web
```bash
flutter build web --release

# Saída: build/web/
# Deploy em: Firebase Hosting, Netlify, etc
```

---

## 📦 Preparar para Play Store

### 1. Configuração Básica

**Arquivo**: `android/app/build.gradle`

```gradle
defaultConfig {
    applicationId "com.seudominio.papelaria"  // Mudar ID
    minSdkVersion 21
    targetSdkVersion 33
    versionCode 1
    versionName "1.0.0"
}
```

**Arquivo**: `android/app/src/main/AndroidManifest.xml`

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.seudominio.papelaria">

    <!-- Permissões necessárias -->
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.CAMERA" />
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />

    <application>
        <!-- ... -->
    </application>
</manifest>
```

### 2. Gerar Chave de Assinatura
```bash
# Windows
keytool -genkey -v -keystore c:\Users\SeuUsuario\papelaria-key.jks ^
  -keyalg RSA -keysize 2048 -validity 10000 -alias papelaria-key

# Linux/Mac
keytool -genkey -v -keystore ~/papelaria-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 -alias papelaria-key
```

### 3. Configurar Assinatura

**Arquivo**: `android/key.properties`
```properties
storePassword=sua_senha_aqui
keyPassword=sua_senha_aqui
keyAlias=papelaria-key
storeFile=papelaria-key.jks
```

**Arquivo**: `android/app/build.gradle`
```gradle
android {
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile file(keystoreProperties['storeFile'])
            storePassword keystoreProperties['storePassword']
        }
    }
    
    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}
```

### 4. Build Final
```bash
flutter build appbundle --release

# Arquivo gerado:
# build/app/outputs/bundle/release/app-release.aab
```

### 5. Upload na Play Store
1. Acesse https://play.google.com/console
2. Crie novo aplicativo
3. Preencha formulários:
   - Informações do aplicativo
   - Screenshots
   - Descrição
   - Política de privacidade
4. Upload do `app-release.aab`
5. Configure preço (gratuito)
6. Publique

---

## 🐛 Debugging

### Modo Debug
```bash
flutter run  # Abre em modo debug por padrão
```

### DevTools (Inspector)
```bash
flutter pub global activate devtools
devtools

# Abre em: http://localhost:9100
# Ou no app VS Code: Dev Tools
```

### Ver Logs
```bash
flutter logs

# Filtrar por tag:
flutter logs --grep "gemini"
```

### Hot Reload
Durante `flutter run`:
- Pressionar `r`: Hot reload (mantém state)
- Pressionar `R`: Hot restart (reseta state)
- Pressionar `q`: Quit

### Análise de Código
```bash
# Verificar problemas
flutter analyze

# Formatação
dart format lib/

# Lint
flutter pub run linter
```

---

## 🔍 Troubleshooting

### Problema: "API Key inválida"
```
Solução:
1. Copiar chave exatamente (sem espaços)
2. Verificar se está em constants.dart
3. Confirmar que API está ativada em Google Cloud
4. Restart do app (hot restart)
```

### Problema: "Permissão negada para câmera"
```
Android:
- AndroidManifest.xml tem permissões?
- Usuário concedeu permissão no app?

iOS:
- Info.plist tem NSCameraUsageDescription?
- NSPhotoLibraryUsageDescription?

Solução: Implementar package:permission_handler
```

### Problema: "Imagem muito grande"
```dart
// Reduzir qualidade no image_picker
final XFile? image = await _imagePicker.pickImage(
  source: ImageSource.gallery,
  imageQuality: 70,  // 0-100
);
```

### Problema: "Timeout na API"
```dart
// Aumentar timeout em gemini_service.dart
final response = await _model.generateContent(...)
  .timeout(
    const Duration(minutes: 5),  // Aumentar se necessário
    onTimeout: () => throw TimeoutException('API demorou muito'),
  );
```

### Problema: "Emulador não inicia"
```powershell
# Windows
# Ir em Android Studio → AVD Manager
# Ou terminal:
emulator -avd Pixel_4_API_31 -no-snapshot-load
```

---

## 📊 Performance

### Otimizações
```dart
// 1. Cache de imagens
cached_network_image

// 2. Lazy loading
ListView.builder()

// 3. Comprimir imagens
imageQuality: 70

// 4. Modo release
flutter run --release
```

### Profiling
```bash
# Verificar performance
flutter run --profile

# DevTools → Performance tab
# Ver FPS, memória, CPU
```

---

## ✅ Checklist Final

```
[ ] Flutter e Dart instalados
[ ] flutter doctor passa
[ ] Projeto clonado
[ ] flutter pub get executado
[ ] API Key configurada
[ ] Executado em emulador/device
[ ] HomeScreen renderiza
[ ] Image picker funciona
[ ] Gemini API responde
[ ] ResultScreen navega corretamente
[ ] Build APK funciona
[ ] Build Web funciona (opcional)
[ ] Play Store conforme criado
[ ] App publicado
```

---

**Última atualização: 28 de dezembro de 2025**
