# TodoAppElixir

Uma aplicação web de gerenciamento de tarefas (To-Do List) desenvolvida com Elixir e Phoenix Framework como projeto de aprendizado para a disciplina de **Programação Funcional** na UFMA, ministrada pelo professor **Sergio Souza**.

## 🛠️ Tecnologias Utilizadas

| Tecnologia | Descrição |
|------------|-----------|
| **Elixir** | Linguagem de programação funcional, concorrente e tolerante a falhas |
| **Phoenix Framework 1.8** | Framework web moderno e de alta performance para Elixir |
| **Phoenix LiveView** | Biblioteca para interfaces reativas em tempo real sem JavaScript |
| **Ecto** | Toolkit para mapeamento de dados e linguagem de consulta |
| **SQLite** | Banco de dados leve e embarcado |
| **Tailwind CSS 4** | Framework CSS utilitário para estilização |

## 📋 Pré-requisitos

- **Elixir** 1.15 ou superior
- **Erlang/OTP** 26 ou superior

## 🚀 Como Executar

### 1. Clonar o repositório

```bash
git clone https://github.com/israel-bsi/todo_app_elixir
cd todo_app_elixir
```

### 2. Instalar dependências e configurar o projeto

```bash
mix setup
```

Este comando irá:
- Baixar as dependências do projeto
- Configurar os assets (Tailwind CSS e esbuild)
- Compilar os assets

### 3. Iniciar o servidor Phoenix

```bash
mix phx.server
```

Ou para iniciar dentro do IEx (shell interativo do Elixir):

```bash
iex -S mix phx.server
```

### 4. Acessar a aplicação

Abra o navegador e acesse: [http://localhost:4000](http://localhost:4000)

## 📁 Estrutura do Projeto

```
todo_app_elixir/
├── assets/          # Assets frontend (JS, CSS)
├── config/          # Configurações da aplicação
├── lib/
│   ├── todo_app_elixir/       # Lógica de negócio (contextos)
│   └── todo_app_elixir_web/   # Camada web (controllers, views, templates)
├── priv/            # Arquivos privados (migrations, assets estáticos)
└── test/            # Testes automatizados
```

## 🔧 Comandos Úteis

| Comando | Descrição |
|---------|-----------|
| `mix deps.get` | Baixa as dependências |
| `mix ecto.create` | Cria o banco de dados |
| `mix ecto.migrate` | Executa as migrations |
| `mix phx.server` | Inicia o servidor |
| `mix test` | Executa os testes |
| `mix format` | Formata o código |
| `mix precommit` | Verifica erros, formata e executa testes |

## 📚 Sobre Programação Funcional

Este projeto demonstra conceitos fundamentais de programação funcional:

- **Imutabilidade**: Dados não são modificados, novas versões são criadas
- **Funções puras**: Funções que sempre retornam o mesmo resultado para os mesmos argumentos
- **Pattern matching**: Correspondência de padrões para controle de fluxo
- **Pipe operator (`|>`)**: Composição de funções de forma legível
- **Recursão**: Iteração através de chamadas recursivas
- **Processos leves**: Concorrência através do modelo de atores

## 👨‍🏫 Informações Acadêmicas

- **Instituição**: Universidade Federal do Maranhão (UFMA)
- **Disciplina**: Programação Funcional
- **Professor**: Sergio Souza

## 📖 Referências

- [Tutorial criado pelo professor Sergio Souza](https://profsergiocosta.notion.site/Como-Criar-um-App-Todo-List-com-Elixir-e-LiveView-do-Zero-2a8cce97509380eba53fc82bbeb08435)