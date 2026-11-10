# Projeto — Laboratório de Ruby on Rails

Criei este repositório para colocar em prática o que estava aprendendo no início dos meus estudos em **Ruby on Rails** e durante meu **estágio em TI**.

A proposta foi aprender construindo: testar recursos, entender o funcionamento do framework e experimentar soluções conforme surgiam novas dúvidas e conhecimentos. O código registra diferentes etapas desse aprendizado.

## Sobre a aplicação

A aplicação utiliza um cadastro de produtos como base para explorar o desenvolvimento web com Rails. Cada produto possui nome, descrição e status, sendo exibido em um painel com cartões agrupados por estado.

O projeto tem caráter educacional e experimental, com foco na prática dos fundamentos e na integração de diferentes recursos.

## Funcionalidades

- Cadastro, consulta, edição e exclusão de produtos (CRUD).
- Validação de presença e tamanho mínimo do nome e da descrição.
- Organização dos produtos em colunas conforme o status.
- Alteração do status diretamente nos cartões do painel.
- Exportação para Excel em dois formatos: uma planilha com os produtos agrupados e um gráfico de distribuição por status, ou uma aba para cada status.
- Experimentos com visitas guiadas à interface usando Intro.js.

Os estados definidos no código são `Activo`, `Inactivo`, `Espera` e `Parcial`.

## Tecnologias utilizadas

| Área | Tecnologias |
| --- | --- |
| Linguagem | Ruby 4.0.1, conforme `.ruby-version` |
| Framework | Ruby on Rails 8.1.2, conforme `Gemfile.lock` |
| Banco de dados | PostgreSQL |
| Interface | ERB, Bootstrap 5, Sass e Simple Form |
| JavaScript | Hotwire (Turbo e Stimulus), Importmap e Intro.js |
| Exportação de dados | Caxlsx e Caxlsx Rails |
| Testes | Minitest |

## Aprendizados trabalhados

- Fluxo de uma requisição e organização da arquitetura MVC.
- Rotas REST e ações de controllers.
- Persistência com Active Record, migrations e dados de exemplo.
- Validações, enums e scopes nos models.
- Formulários, partials, helpers e mensagens de retorno.
- Integração entre interface, JavaScript e operações no servidor.
- Geração de relatórios em planilhas.
- Versionamento com Git e GitHub.

Também há experimentos com paginação usando Kaminari no model e em trechos comentados. A listagem atual utiliza o agrupamento por status.

## Como executar localmente

### Pré-requisitos

- Ruby 4.0.1 e Bundler (o lockfile foi gerado com Bundler 4.0.6).
- PostgreSQL em execução, com um usuário que possa criar os bancos locais.
- Node.js e Yarn para instalar as dependências da interface e compilar os estilos.
- Git.

Os comandos abaixo consideram um terminal Linux, macOS ou WSL.

### 1. Clonar o repositório e instalar as dependências

```bash
git clone https://github.com/yoelastudillo/projeto.git
cd projeto
bundle install
yarn install
```

### 2. Configurar o banco de dados

Confira a conexão em `config/database.yml` e ajuste usuário, senha e host conforme seu ambiente local, se necessário. Os bancos configurados são `myapp_development` e `myapp_test`.

```bash
bin/rails db:prepare
```

Em um banco novo, a preparação também carrega os produtos de exemplo definidos em `db/seeds.rb`.

### 3. Compilar os estilos e iniciar o servidor

```bash
yarn build:css
bin/rails server
```

Acesse [http://localhost:3000](http://localhost:3000).

Ao modificar os arquivos de estilo, execute novamente `yarn build:css` para atualizar o CSS compilado.

## Testes

Os testes iniciais estão no diretório `test/` e podem ser executados com:

```bash
bin/rails test
```

A suíte ainda precisa ser revisada para acompanhar as validações atuais do produto, especialmente os dados usados no teste de criação.

## Autor

Desenvolvido por [Yoel Astudillo](https://github.com/yoelastudillo) como parte do aprendizado em Ruby on Rails e da experiência de estágio em TI.
