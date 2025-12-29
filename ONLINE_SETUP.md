# 🌐 Guia - Rodar Online (Sem Instalar Nada!)

Seu projeto está pronto para rodar 100% **online no navegador**! ✨

---

## 🚀 OPÇÃO 1: GitHub Codespaces (Recomendado)

### Passo 1: Coloque no GitHub
1. Crie repositório no GitHub: https://github.com/new
2. Nome: `papelaria-ia` (ou outro)
3. Clique "Create repository"
4. Siga as instruções para fazer push do código

### Passo 2: Abra no Codespaces
1. Vá ao seu repositório no GitHub
2. Clique em "Code" (botão verde)
3. Clique em "Codespaces"
4. Clique em "Create codespace on main"
5. Aguarde carregar (~2 minutos)

### Passo 3: Configure e Rode
No terminal do Codespaces:
```bash
cd flutter_app
flutter pub get
flutter run -d web
```

**Pronto!** App roda no navegador! 🎉

---

## 🌐 OPÇÃO 2: Gitpod (Sem GitHub, Mais Rápido)

### Passo 1: Prepare o Código
Já preparei os arquivos:
- `.gitpod.yml` ✅ (já existe)
- Extensões Flutter ✅

### Passo 2: Coloque no GitHub
1. Crie repositório no GitHub
2. Coloque seu código

### Passo 3: Clique no Link
Vá para:
```
https://gitpod.io/#https://github.com/seu_usuario/seu_repositorio
```

Substitua:
- `seu_usuario` → seu usuário GitHub
- `seu_repositorio` → nome do repositório

**Exemplo:**
```
https://gitpod.io/#https://github.com/joao/papelaria-ia
```

### Passo 4: Aguarde Carregar
1. Gitpod abre automaticamente
2. Instala Flutter
3. Instala dependências
4. Pronto para usar!

### Passo 5: Rode o App
No terminal:
```bash
cd flutter_app
flutter run -d web
```

---

## 📱 OPÇÃO 3: Replit (Mais Fácil, Sem GitHub)

### Passo 1: Vá para Replit
https://replit.com

### Passo 2: Crie um Novo Projeto
1. Clique "Create"
2. Busque por "Flutter"
3. Clique "Flutter"

### Passo 3: Coloque Seu Código
Copie os arquivos da pasta `flutter_app/` para:
- `lib/main.dart`
- `lib/screens/` etc

### Passo 4: Configure `.env`
1. Crie arquivo `.env` 
2. Coloque: `GEMINI_API_KEY=sua_chave`

### Passo 5: Rode
Clique "Run"

---

## 🎯 Qual Escolher?

| Plataforma | Facilidade | Necessita GitHub | Tempo Setup |
|-----------|-----------|------------------|-------------|
| **Codespaces** | ⭐⭐⭐ | Sim | 2 min |
| **Gitpod** | ⭐⭐⭐⭐ | Sim | 1 min |
| **Replit** | ⭐⭐⭐⭐⭐ | Não | 5 min |

**Minha recomendação:** **Codespaces** (melhor VSCode experience)

---

## 🔐 Configurar `.env` Online

Em qualquer plataforma online:

### No Codespaces/Gitpod:
1. Crie arquivo `.env` na raiz de `flutter_app/`
2. Coloque:
   ```
   GEMINI_API_KEY=sua_chave_aqui
   ```
3. Salve

### No Replit:
1. Clique em "Secrets" (ícone de chave 🔑)
2. Adicione:
   - Key: `GEMINI_API_KEY`
   - Value: `sua_chave`
3. Replit injeta automaticamente

---

## 🚀 Comandos Úteis

Depois de configurar, no terminal:

```bash
# Instalar dependências
cd flutter_app
flutter pub get

# Rodar na web
flutter run -d web

# Rodar em modo release (mais rápido)
flutter run -d web --release

# Parar (Ctrl + C)
```

---

## ⚠️ Limitações Online

- ❌ Câmera não funciona (questão de segurança)
- ❌ Galeria limitada (segurança do browser)
- ✅ Upload de arquivos funciona
- ✅ API Gemini funciona normal

---

## ✅ Checklist Rápido

```
[ ] Repositório criado no GitHub
[ ] Código fazer push
[ ] Abrir em Codespaces/Gitpod
[ ] Arquivo .env criado
[ ] flutter pub get rodado
[ ] flutter run -d web funcionando
[ ] App aparece no navegador
[ ] Testar com upload de imagem
```

---

## 📚 Próximos Passos

Após rodar online:

1. **Testar as funcionalidades**
   - Upload de imagem
   - Gerar arte com Gemini
   - Ver resultados

2. **Implementar features**
   - Download
   - PDF
   - Histórico

3. **Fazer build para release**
   - `flutter build web --release`
   - Deploy no Firebase Hosting / Vercel

---

**Qual opção você quer usar?**

A. **Codespaces** (melhor para desenvolvimento)
B. **Gitpod** (mais rápido)
C. **Replit** (mais fácil)

Me diz qual, que dou passo a passo completo! 🚀
