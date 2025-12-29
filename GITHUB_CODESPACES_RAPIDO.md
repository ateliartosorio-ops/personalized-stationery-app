# 🚀 Guia Rápido - GitHub + Codespaces

Complete os passos abaixo para rodar seu app 100% **online**!

---

## PASSO 1: Criar Repositório no GitHub

1. Vá para: https://github.com/new
2. Nome: `papelaria-personalizada-ia` 
3. Descrição: "App de papelaria com IA Gemini"
4. Visibilidade: **Public** (recomendado para gratuito)
5. Clique "Create repository"

**✅ Repositório criado!**

---

## PASSO 2: Fazer Upload do Código

No GitHub, após criar repositório:

```bash
# No seu computador, abra PowerShell na pasta do projeto
cd c:\Users\Usuário\Iartesã\personalized_stationery_app

# Configure Git (primeira vez)
git config --global user.name "Seu Nome"
git config --global user.email "seu@email.com"

# Prepare repositório
git init
git add .
git commit -m "Initial commit - Papelaria IA MVP"

# Envie para GitHub
git branch -M main
git remote add origin https://github.com/SEU_USUARIO/papelaria-personalizada-ia.git
git push -u origin main
```

**✅ Código enviado para GitHub!**

---

## PASSO 3: Abrir no GitHub Codespaces

1. Vá ao seu repositório no GitHub
2. Clique em "Code" (botão verde)
3. Clique em "Codespaces" 
4. Clique em "Create codespace on main"
5. Aguarde ~2 minutos para carregar

**✅ VSCode aberto online!**

---

## PASSO 4: Instalar e Rodar

No terminal do Codespaces:

```bash
# Ir para pasta Flutter
cd flutter_app

# Instalar dependências
flutter pub get

# Rodar na web
flutter run -d web
```

**Aguarde 1-2 minutos...**

**✅ App rodando no navegador!** 🎉

---

## PASSO 5: Adicionar Sua Chave de API

No Codespaces:

1. Clique em "Explorer" (📁) na esquerda
2. Clique com botão direito em `flutter_app`
3. "New File"
4. Nome: `.env`
5. Conteúdo:
   ```
   GEMINI_API_KEY=sua_chave_aqui
   ```
6. Salve (Ctrl + S)

**✅ Arquivo .env criado!**

---

## PASSO 6: Testar o App

Abra o link do browser que apareceu.

Você verá:
```
┌─────────────────────────────┐
│ Papelaria Personalizada     │
│                             │
│ [Escolher Imagem]           │
│ [Digite texto...]           │
│ [Gerar Arte]                │
└─────────────────────────────┘
```

**Teste:**
1. Clique em "Escolher Imagem"
2. Escolha uma imagem
3. Digite um texto (opcional)
4. Clique "Gerar Arte"
5. Aguarde resposta da IA

**✅ App funcionando!** 🚀

---

## 📝 Resumo

```
GitHub Repositório criado    ✅
Código enviado               ✅
Codespaces aberto            ✅
Flutter instalado            ✅
Dependências instaladas      ✅
.env configurado             ✅
App rodando                  ✅
```

---

## 🎁 Bônus: Compartilhar seu App

Depois que tudo funcionar, você pode:

1. **Fazer build web**
   ```bash
   flutter build web --release
   ```

2. **Deploy gratuito em:**
   - Firebase Hosting
   - Vercel
   - Netlify
   - GitHub Pages

---

**Pronto! Seu app está online! 🌐✨**

Qualquer dúvida, consulte `ONLINE_SETUP.md` ou `docs/SETUP.md`
