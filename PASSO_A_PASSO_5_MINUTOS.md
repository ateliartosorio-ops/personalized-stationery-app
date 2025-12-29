# 🚀 Guia Passo a Passo - Seus Primeiros 5 Minutos

**Objetivo**: Ter o app rodando em 5 minutos ⏱️

---
Arquivo: flutter_app/lib/utils/constants.dartArquivo: flutter_app/lib/utils/constants.dartArquivo: flutter_app/lib/utils/constants.dartArquivo: flutter_app/lib/utils/constants.dartArquivo: flutter_app/lib/utils/constants.dart
## ✅ PASSO 1: Obter API Key do Google Gemini

### Local: https://aistudio.google.com

#### Passos:

1. **Abra o navegador** (Chrome, Edge, Firefox)
   - Cole na barra de endereços: `https://aistudio.google.com`
   - Pressione Enter

2. **Você verá a tela inicial do Google AI Studio**
   ```
   ┌─────────────────────────────────┐
   │  Google AI Studio               │
   │                                 │
   │  [Sign in with Google]          │
   │  ou                             │
   │  [Continuar com sua conta]      │
   └─────────────────────────────────┘
   ```

3. **Faça login com sua conta Google**
   - Clique em "Sign in"
   - Insira seu email
   - Insira sua senha
   - Complete autenticação de dois fatores (se solicitado)

4. **Procure pelo botão "Get API Key"**
   - Você verá no menu lateral ou na página principal
   - Clique em "Get API Key" (em azul)
   
   ```
   ┌─────────────────────────────────┐
   │  [Get API Key]  ← Clique aqui!  │
   └─────────────────────────────────┘
   ```

5. **Selecione um projeto Google Cloud** (ou crie novo)
   - Se primeira vez: clique "Create new project"
   - Digite um nome (ex: "Papelaria IA")
   - Clique "Create project"

6. **Copie sua API Key**
   - A chave aparecerá em um campo de texto
   - Ela terá este formato: `AIzaSyD_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`
   - Clique no ícone de "cópia" (📋) ao lado
   - Ou selecione a chave inteira com Ctrl+A e Ctrl+C

   ```
   ┌────────────────────────────────────────┐
   │ API Key:                               │
   │ AIzaSyD_xxxxxxxxxxxxxxxxxxxxxxx [📋]  │
   │                                        │
   │ ✅ Copiadoao clipboard!                │
   └────────────────────────────────────────┘
   ```

7. **Guarde a chave com segurança**
   - Cole em um arquivo de texto temporário
   - ⚠️ Nunca compartilhe esta chave!
   - ⚠️ Nunca commite no Git!

**✅ Passo 1 Completo!** ⏱️ ~3 minutos

---

## ✅ PASSO 2: Configurar a Chave no Projeto

### Local: `flutter_app/lib/utils/constants.dart`

#### Passos:

1. **Abra o Visual Studio Code** (ou seu editor)
   - Se não tiver, baixe em: https://code.visualstudio.com

2. **Abra a pasta do projeto**
   - File → Open Folder
   - Selecione: `c:\Users\Usuário\Iartesã\personalized_stationery_app`
   - Clique "Select Folder"

3. **Navegue até o arquivo de configuração**
   - No painel esquerdo, vá para:
     ```
     flutter_app/
       lib/
         utils/
           constants.dart ← AQUI!
     ```
   - Clique para abrir

4. **Procure pela linha da API Key**
   - Use Ctrl+F para abrir busca
   - Digite: `geminiApiKey`
   - Você verá:
     ```dart
     static const String geminiApiKey = 'COLE_SUA_API_KEY_AQUI';
     ```

5. **Substitua pelo sua chave**
   - Selecione o texto: `'COLE_SUA_API_KEY_AQUI'`
   - Delete
   - Cole sua chave copiada
   - Deve ficar assim:
     ```dart
     static const String geminiApiKey = 'AIzaSyD_xxxxxxxxxxxxxxxxxxxxxxx';
     ```

6. **Salve o arquivo**
   - Pressione: `Ctrl + S`
   - Você verá um ponto branco desaparecer da aba (significa salvo)

**✅ Passo 2 Completo!** ⏱️ ~2 minutos

---

## ✅ PASSO 3: Instalar Dependências

### No Terminal

#### Passos:

1. **Abra o Terminal no VS Code**
   - Pressione: `Ctrl + '` (apóstrofo)
   - Ou: View → Terminal
   - Um terminal deve abrir na parte inferior

2. **Navegue para a pasta flutter_app**
   - No terminal, digite:
     ```bash
     cd flutter_app
     ```
   - Pressione Enter
   - Você verá: `c:\...\personalized_stationery_app\flutter_app>`

3. **Instale as dependências Flutter**
   - Digite:
     ```bash
     flutter pub get
     ```
   - Pressione Enter
   - Aguarde (pode levar 2-3 minutos)
   
   ```
   ┌─────────────────────────────────┐
   │ $ flutter pub get               │
   │                                 │
   │ Running "flutter pub get"...    │
   │ ⠋ Getting dependencies...       │
   │                                 │
   │ (aguarde...)                    │
   │                                 │
   │ ✅ Got dependencies             │
   └─────────────────────────────────┘
   ```

4. **Verifique se completou**
   - Você verá no final: `Packages in c:\...\personalized_stationery_app\flutter_app\pubspec.lock...`
   - Sem erros vermelhos
   - Pronto! ✅

5. **Se tiver erros**
   - Tente:
     ```bash
     flutter clean
     flutter pub get
     ```
   - Se persistir, consulte `docs/SETUP.md`

**✅ Passo 3 Completo!** ⏱️ ~3 minutos

---

## ✅ PASSO 4: Executar o App

### No Terminal

#### Passos:

1. **Você já deve estar em `flutter_app`**
   - Confirme digitando:
     ```bash
     pwd
     ```
   - Deve mostrar: `c:\...\flutter_app`

2. **Conecte seu dispositivo ou emulador**

   **Opção A: Device Android Real**
   - Conecte via USB
   - Habilite "USB Debugging" nas configurações
   - Flutter reconhecerá automaticamente

   **Opção B: Emulador Android**
   - Abra Android Studio
   - Clique em "AVD Manager"
   - Inicie um emulador
   - Aguarde iniciar completamente

   **Opção C: Emulador iOS (macOS apenas)**
   - Abra Xcode
   - Xcode → Open Developer Tool → Simulator
   - Aguarde iniciar

3. **Verifique se device está conectado**
   - No terminal, digite:
     ```bash
     flutter devices
     ```
   - Você verá sua(s) dispositivo(s):
     ```
     2 connected devices:
     Android Device (android) • emulator-5554 • android
     Chrome (web) • chrome
     ```

4. **Execute o app**
   - Digite:
     ```bash
     flutter run
     ```
   - Pressione Enter
   - Aguarde (pode levar 1-2 minutos na primeira vez)

   ```
   ┌─────────────────────────────────────┐
   │ $ flutter run                       │
   │                                     │
   │ ⠏ Building for android...          │
   │ (compilando...)                     │
   │                                     │
   │ ⠋ Running Gradle...                │
   │ (instalando...)                     │
   │                                     │
   │ 📱 Launching app on Android Device │
   │                                     │
   │ ✨ App started successfully! ✨    │
   └─────────────────────────────────────┘
   ```

5. **O app deve abrir no seu dispositivo!**
   - Você verá a tela inicial:
     ```
     ┌─────────────────────────────────┐
     │ Papelaria Personalizada         │
     │                                 │
     │ Crie designs profissionais...   │
     │                                 │
     │ [Galeria] [Câmera]              │
     │                                 │
     │ O que deve estar escrito?       │
     │ [Campo de texto]                │
     │                                 │
     │ [Gerar Arte para Impressão]     │
     └─────────────────────────────────┘
     ```

**✅ Passo 4 Completo!** ⏱️ ~2 minutos

---

## ✅ PASSO 5: Testar o App

### No App Mobile

#### Passos:

1. **Tela Inicial Carregou?**
   - ✅ Sim? Ótimo! Continue
   - ❌ Não? Volte para Passo 4

2. **Selecione uma Imagem**
   - Clique em **[Galeria]** OU **[Câmera]**
   
   **Se Galeria:**
   - Clique em [Galeria]
   - Aparecerá sua galeria de fotos
   - Selecione uma imagem (de preferência com designs/desenhos)
   - A imagem deve aparecer em preview na tela

   **Se Câmera:**
   - Clique em [Câmera]
   - Tire uma foto
   - A foto será capturada

   ```
   ┌─────────────────────────────────┐
   │ [Imagem selecionada aparece]    │
   │ ┌───────────────────────────┐   │
   │ │                           │   │
   │ │   [SUA IMAGEM AQUI]       │   │
   │ │                           │   │
   │ │                           │   │
   │ └───────────────────────────┘   │
   │                                 │
   │ [Galeria] [Câmera] (agora cinza)│
   └─────────────────────────────────┘
   ```

3. **Digite um Texto (Opcional)**
   - Toque no campo: "O que deve estar escrito na arte?"
   - Digite algo como:
     - `Maria - 3 anos`
     - `João Festa`
     - `Topo de Bolo`
   - Ou deixe em branco

   ```
   ┌─────────────────────────────────┐
   │ O que deve estar escrito?       │
   │ ┌───────────────────────────┐   │
   │ │ Maria - 3 anos│           │   │
   │ └───────────────────────────┘   │
   └─────────────────────────────────┘
   ```

4. **Clique em "Gerar Arte para Impressão"**
   - Clique no botão roxo grande
   - Você verá uma mensagem:
     ```
     📝 "Gerando sua arte..."
     ```
   - Uma barra de carregamento aparecerá

5. **Aguarde o Processamento**
   - A IA está gerando a arte
   - Tempo: 10-30 segundos (dependendo da imagem)
   - ⚠️ Não feche o app!
   - ⚠️ Não pressione botão voltar!

   ```
   ┌─────────────────────────────────┐
   │                                 │
   │     ⏳ Gerando sua arte...      │
   │                                 │
   │     ○ ○ ○ (loading)             │
   │                                 │
   │     Aguarde...                  │
   │                                 │
   └─────────────────────────────────┘
   ```

6. **Resultado Aparecerá!**
   - Você verá a tela de resultados:
     ```
     ┌──────────────────────────────┐
     │ Sua Arte Gerada              │
     │                              │
     │ RESULTADO DA IA:             │
     │ ┌────────────────────────┐   │
     │ │ [Descrição da arte     │   │
     │ │  gerada pela IA]       │   │
     │ └────────────────────────┘   │
     │                              │
     │ IMAGEM ORIGINAL:             │
     │ ┌────────────────────────┐   │
     │ │ [Sua imagem original]  │   │
     │ └────────────────────────┘   │
     │                              │
     │ [⬇️ Baixar] [📄 PDF] [🏠]    │
     └──────────────────────────────┘
     ```

7. **Teste os Botões**
   - **[⬇️ Baixar em Alta Resolução]**
     - Clique para testar
     - Deve mostrar: "Imagem salva com sucesso!"
   
   - **[📄 Salvar como PDF A4]**
     - Clique para testar
     - Deve mostrar: "PDF salvo como A4!"
   
   - **[🏠 Voltar ao Início]**
     - Volta para tela inicial
     - Pode fazer nova arte!

8. **Teste Novamente (Opcional)**
   - Clique em [Voltar ao Início]
   - Selecione outra imagem
   - Digite outro texto
   - Clique em [Gerar Arte]
   - Veja outro resultado!

**✅ Passo 5 Completo!** ⏱️ ~2-5 minutos

---

## 🎉 Parabéns!

Você conseguiu! Seu app está rodando! 🚀

```
┌────────────────────────────────────────┐
│                                        │
│  ✅ API Key obtida                    │
│  ✅ Projeto configurado                │
│  ✅ Dependências instaladas            │
│  ✅ App executando                     │
│  ✅ Testado e funcionando              │
│                                        │
│  🎉 SUCESSO! 🎉                       │
│                                        │
│  Tempo total: ~5-10 minutos ⏱️         │
│                                        │
└────────────────────────────────────────┘
```

---

## ⚙️ Próximas Ações

### Desenvolvimento (Esta Semana)
- [ ] Implementar download de imagem
- [ ] Implementar PDF A4
- [ ] Customizar prompt para seu caso
- [ ] Testar em device real

👉 Guia: `docs/IMPLEMENTATION_GUIDE.md`

### Publicação (Este Mês)
- [ ] Build APK para release
- [ ] Criar conta Play Store
- [ ] Publicar app

👉 Guia: `docs/BUILD_AND_TEST.md`

---

## 🆘 Problemas?

### ❌ "API Key inválida"
```
Solução:
1. Verificar se copiou corretamente (sem espaços)
2. Em Google AI Studio, copie novamente
3. Substitua em constants.dart
4. Salve (Ctrl+S)
5. No terminal, pressione 'r' para hot reload
```

### ❌ "Permissão negada para câmera"
```
Solução:
1. Vai em Configurações → Permissões
2. Procure por seu app ("Papelaria Personalizada")
3. Clique em Câmera → Permita
4. Clique em Galeria → Permita
5. Abra o app novamente
```

### ❌ "Imagem muito grande"
```
Solução:
1. Use uma imagem menor (máx 5MB)
2. Ou tire foto com câmera (menor resolução)
3. Reduza qualidade em settings
```

### ❌ "App crashou"
```
Solução:
1. Volte ao terminal
2. Pressione 'R' (hot restart)
3. Aguarde app reiniciar
4. Tente novamente
```

Mais informações: `docs/SETUP.md`

---

## 📚 Próximos Documentos

Depois de testar com sucesso:

1. **docs/IMPLEMENTATION_GUIDE.md**
   - Como implementar download e PDF

2. **docs/PROMPT_GUIDE.md**
   - Como customizar a IA para seu caso

3. **docs/BUILD_AND_TEST.md**
   - Como publicar na Play Store

4. **PROGRESSO.md**
   - Acompanhe suas fases de desenvolvimento

---

## ✨ Dicas Finais

✅ **Hot Reload é seu amigo!**
   - Mude código → Pressione 'r' no terminal
   - App atualiza em 1 segundo!

✅ **Debug no terminal**
   - Veja logs enquanto testa
   - Ajuda a encontrar problemas

✅ **Testar no device real**
   - Emulador pode ter limitações
   - Device real mostra true performance

✅ **Não desista se errar!**
   - Erros são normais
   - Consult a documentação
   - Tudo está documentado aqui

---

**🎊 Aproveite o desenvolvimento! 🚀**

Qualquer dúvida, consulte os documentos inclusos.

Data: 28 de dezembro de 2025
