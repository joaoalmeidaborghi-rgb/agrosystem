# Sistema Gerencial Agro

Sistema de gestão para agronegócio com funcionalidades de CRUD para produtos e propriedades rurais.

## 🌾 Funcionalidades

- **Dashboard** com estatísticas em tempo real
- **Gestão de Produtos** (CRUD completo)
- **Gestão de Propriedades** (CRUD completo)
- **Seções/Talhões** por propriedade
- **Atividades Agrícolas** (Cultivo, Plantio, Colheita)
- **Interface responsiva** e moderna
- **API serverless** com Netlify Functions

## 🚀 Deploy Permanente na Web

### Acesso Online
O sistema está configurado para deploy permanente no **Netlify**. 

### Como fazer o deploy:

1. **Via Git (Recomendado):**
   ```bash
   git init
   git add .
   git commit -m "Sistema Gerencial Agro"
   git remote add origin [SEU_REPOSITORIO]
   git push -u origin main
   ```

2. **No Netlify:**
   - Acesse [netlify.com](https://netlify.com)
   - Conecte seu repositório
   - Deploy automático será feito

3. **URL será gerada automaticamente:**
   - Exemplo: `https://seu-sistema-agro.netlify.app`

## 💻 Execução Local

### Servidor HTTP simples:
```bash
cd public
python -m http.server 8000
```
Acesse: http://localhost:8000

## 📁 Estrutura do Projeto

```
Agro/
├── public/              # Frontend (HTML, CSS, JS)
│   ├── index.html      # Interface principal
│   ├── script.js       # Lógica do frontend
│   └── styles.css      # Estilos responsivos
├── netlify/
│   └── functions/      # Serverless functions
│       └── server.js   # API backend
├── netlify.toml        # Configuração Netlify
├── package.json        # Dependências
├── DEPLOY_INSTRUCTIONS.md  # Guia de deploy
└── README.md
```

## 🛠️ Tecnologias Utilizadas

- **Frontend**: HTML5, CSS3, JavaScript (Vanilla)
- **Backend**: Node.js serverless (Netlify Functions)
- **Banco de Dados**: SQLite (em memória)
- **Deploy**: Netlify
- **Estilo**: CSS responsivo moderno

## 📊 Dados de Demonstração

O sistema inclui dados de exemplo:
- 4 produtos agrícolas
- 4 propriedades rurais com seções e atividades
- Dashboard com estatísticas automáticas

## 🌐 Acesso Permanente

Após o deploy, o sistema ficará disponível 24/7 na web com:
- ✅ URL permanente
- ✅ HTTPS automático
- ✅ CDN global
- ✅ Backup automático
- ✅ Escalabilidade automática

## 📊 Estrutura do Banco de Dados

### Tabela: produtos
- `id` (INTEGER PRIMARY KEY)
- `nome` (TEXT NOT NULL)
- `categoria` (TEXT NOT NULL)
- `preco` (REAL NOT NULL)
- `estoque` (INTEGER NOT NULL)
- `data_cadastro` (DATETIME)

### Tabela: clientes
- `id` (INTEGER PRIMARY KEY)
- `nome` (TEXT NOT NULL)
- `email` (TEXT)
- `telefone` (TEXT)
- `endereco` (TEXT)
- `data_cadastro` (DATETIME)

### Tabela: vendas
- `id` (INTEGER PRIMARY KEY)
- `cliente_id` (INTEGER)
- `produto_id` (INTEGER)
- `quantidade` (INTEGER NOT NULL)
- `valor_total` (REAL NOT NULL)
- `data_venda` (DATETIME)

## 🎯 Como Usar

### Dashboard
- Visualize estatísticas gerais do seu negócio
- Acompanhe total de produtos, clientes, vendas e receita

### Produtos
- Cadastre novos produtos com categoria, preço e estoque
- Edite informações de produtos existentes
- Remova produtos do sistema

### Clientes
- Registre informações completas dos clientes
- Mantenha histórico de contatos
- Gerencie base de clientes

### Vendas
- Registre vendas selecionando cliente e produto
- Controle automático de estoque
- Cálculo automático do valor total

## 🔧 API Endpoints

### Produtos
- `GET /api/produtos` - Listar todos os produtos
- `POST /api/produtos` - Criar novo produto
- `PUT /api/produtos/:id` - Atualizar produto
- `DELETE /api/produtos/:id` - Deletar produto

### Clientes
- `GET /api/clientes` - Listar todos os clientes
- `POST /api/clientes` - Criar novo cliente
- `PUT /api/clientes/:id` - Atualizar cliente
- `DELETE /api/clientes/:id` - Deletar cliente

### Vendas
- `GET /api/vendas` - Listar todas as vendas
- `POST /api/vendas` - Registrar nova venda

### Dashboard
- `GET /api/dashboard` - Obter estatísticas gerais

## 🎨 Características do Design

- **Cores**: Paleta verde/azul profissional
- **Tipografia**: Segoe UI para melhor legibilidade
- **Layout**: Grid responsivo e flexível
- **Animações**: Transições suaves e feedback visual
- **Ícones**: Font Awesome para consistência visual

## 📱 Responsividade

O sistema é totalmente responsivo e funciona perfeitamente em:
- Desktop (1200px+)
- Tablet (768px - 1199px)
- Mobile (até 767px)

## 🔒 Segurança

- Validação de dados no frontend e backend
- Sanitização de inputs
- Tratamento de erros adequado
- Headers de segurança configurados

## 📈 Melhorias Futuras

- [ ] Autenticação de usuários
- [ ] Relatórios em PDF
- [ ] Gráficos e dashboards avançados
- [ ] Backup automático do banco
- [ ] Integração com APIs de pagamento
- [ ] Sistema de notificações
- [ ] Controle de permissões

## 🤝 Contribuição

1. Faça um fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## 👨‍💻 Autor

**João Borghi**
- Sistema desenvolvido para gestão de agronegócio
- Foco em simplicidade e eficiência

## 📞 Suporte

Para suporte ou dúvidas sobre o sistema, entre em contato através dos canais disponíveis no projeto.

---

⭐ Se este projeto foi útil para você, considere dar uma estrela no repositório!