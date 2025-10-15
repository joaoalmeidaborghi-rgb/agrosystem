# 🚀 Instruções de Deploy - Sistema de Gestão Agro

Este documento contém instruções detalhadas para fazer o deploy do Sistema de Gestão Agro em diferentes plataformas de hospedagem.

## 📋 Pré-requisitos

- Conta no GitHub (para versionamento do código)
- Conta na plataforma de hospedagem escolhida (Netlify ou Vercel)
- Código fonte do projeto

## 🌐 Opções de Hospedagem

### 1. 🟢 Netlify (Recomendado)

O Netlify é ideal para este projeto pois oferece:
- Deploy automático via Git
- Funções serverless gratuitas
- CDN global
- SSL automático

#### Passos para Deploy no Netlify:

1. **Preparar o Repositório**
   ```bash
   git init
   git add .
   git commit -m "Initial commit - Sistema Agro"
   git branch -M main
   git remote add origin https://github.com/seu-usuario/agro-sistema.git
   git push -u origin main
   ```

2. **Conectar ao Netlify**
   - Acesse [netlify.com](https://netlify.com)
   - Clique em "New site from Git"
   - Conecte sua conta GitHub
   - Selecione o repositório do projeto

3. **Configurações de Build**
   - **Build command**: `echo 'Build completed'`
   - **Publish directory**: `public`
   - **Functions directory**: `netlify/functions`

4. **Variáveis de Ambiente** (se necessário)
   - Vá em Site settings > Environment variables
   - Adicione as variáveis necessárias

5. **Deploy**
   - Clique em "Deploy site"
   - O site será disponibilizado em uma URL como: `https://nome-do-site.netlify.app`

#### Configuração Automática:
O arquivo `netlify.toml` já está configurado com:
- Redirecionamentos para API
- Configurações de build
- Diretório de funções

### 2. 🔵 Vercel

O Vercel oferece excelente performance e integração com Node.js:

#### Passos para Deploy no Vercel:

1. **Preparar o Repositório** (mesmo processo do Netlify)

2. **Conectar ao Vercel**
   - Acesse [vercel.com](https://vercel.com)
   - Clique em "New Project"
   - Importe o repositório do GitHub

3. **Configurações Automáticas**
   - O Vercel detectará automaticamente o projeto Node.js
   - As configurações do `vercel.json` serão aplicadas automaticamente

4. **Deploy**
   - Clique em "Deploy"
   - O site será disponibilizado em uma URL como: `https://nome-do-projeto.vercel.app`

#### Configuração Automática:
O arquivo `vercel.json` já está configurado com:
- Build do servidor Node.js
- Roteamento para API
- Servir arquivos estáticos

### 3. 🟡 Outras Plataformas

#### Railway
- Suporte nativo ao Node.js
- Deploy via Git
- Banco de dados PostgreSQL gratuito

#### Render
- Deploy gratuito
- SSL automático
- Suporte a Node.js

## 🔧 Configurações Específicas

### Banco de Dados
O sistema utiliza SQLite em memória para compatibilidade com hospedagem serverless:
- **Netlify**: Dados são reinicializados a cada função
- **Vercel**: Dados são reinicializados a cada request
- **Para produção**: Considere migrar para PostgreSQL ou MongoDB

### APIs e Endpoints
Todos os endpoints estão configurados em `/api/*`:
- `GET /api/produtos` - Listar produtos
- `POST /api/produtos` - Criar produto
- `PUT /api/produtos/:id` - Atualizar produto
- `DELETE /api/produtos/:id` - Deletar produto
- `GET /api/propriedades` - Listar propriedades
- `POST /api/propriedades` - Criar propriedade
- `PUT /api/propriedades/:id` - Atualizar propriedade
- `DELETE /api/propriedades/:id` - Deletar propriedade
- `GET /api/centros-custo` - Listar centros de custo
- `POST /api/centros-custo` - Criar centro de custo
- `PUT /api/centros-custo/:id` - Atualizar centro de custo
- `DELETE /api/centros-custo/:id` - Deletar centro de custo
- `GET /api/dashboard` - Dados do dashboard

## 🚨 Troubleshooting

### Problemas Comuns:

1. **Função não encontrada**
   - Verifique se o arquivo está em `netlify/functions/` (Netlify)
   - Verifique se o `vercel.json` está configurado corretamente (Vercel)

2. **CORS Error**
   - O middleware CORS já está configurado no servidor
   - Verifique se as URLs estão corretas

3. **Build Failed**
   - Verifique se todas as dependências estão no `package.json`
   - Verifique se a versão do Node.js é compatível (>=18.0.0)

4. **Database Error**
   - O banco em memória é reinicializado a cada deploy
   - Para dados persistentes, migre para um banco externo

## 📊 Monitoramento

### Netlify:
- Acesse o dashboard do Netlify
- Vá em Functions > View logs
- Monitore erros e performance

### Vercel:
- Acesse o dashboard do Vercel
- Vá em Functions > View logs
- Monitore métricas de performance

## 🔄 Atualizações

Para atualizar o sistema:
1. Faça as alterações no código
2. Commit e push para o repositório
3. O deploy será automático (tanto Netlify quanto Vercel)

## 📞 Suporte

Para problemas específicos:
- **Netlify**: [docs.netlify.com](https://docs.netlify.com)
- **Vercel**: [vercel.com/docs](https://vercel.com/docs)

---

## 🎯 URLs de Exemplo

Após o deploy, seu sistema estará disponível em:
- **Netlify**: `https://agro-sistema-[hash].netlify.app`
- **Vercel**: `https://agro-sistema-[hash].vercel.app`

## ✅ Checklist de Deploy

- [ ] Código commitado no GitHub
- [ ] Plataforma de hospedagem escolhida
- [ ] Repositório conectado
- [ ] Configurações de build verificadas
- [ ] Deploy realizado com sucesso
- [ ] Funcionalidades testadas em produção
- [ ] URLs documentadas

---

**Desenvolvido por João Borghi**  
**Sistema de Gestão Agro v1.0**

## Estrutura do Projeto

```
Agro/
├── public/           # Frontend (HTML, CSS, JS)
├── netlify/
│   └── functions/    # Serverless functions
├── netlify.toml      # Configuração Netlify
├── package.json      # Dependências
└── README.md
```

## Funcionalidades Implementadas

- ✅ Dashboard com estatísticas
- ✅ Gestão de Produtos (CRUD)
- ✅ Gestão de Propriedades (CRUD)
- ✅ Seções/Talhões por propriedade
- ✅ Atividades (Cultivo, Plantio, Colheita)
- ✅ Interface responsiva
- ✅ API serverless funcional

## Após o Deploy

1. **URL será gerada automaticamente** (ex: `https://seu-site.netlify.app`)
2. **Teste todas as funcionalidades**
3. **Configure domínio personalizado** (opcional)

## Suporte

- Documentação Netlify: https://docs.netlify.com
- Suporte: https://netlify.com/support