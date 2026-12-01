# Exercícios de PHP

Repositório com exercícios introdutórios de PHP e dois projetos práticos de autenticação e gerenciamento de usuários integrados com banco de dados MySQL (`mysqli`).

---

## Estrutura dos Arquivos

### 1. Exemplos básicos (`exemplo00.php` a `exemplo20.php`)

| Arquivo | Conteúdo abordado |
| :--- | :--- |
| `exemplo00.php` | Primeiro script em PHP (`Hello world` com `echo`) |
| `exemplo01.php` | Declaração de variáveis (`int`, `float`, `string`, `boolean`) |
| `exemplo02.php` | Diferença entre aspas simples e aspas duplas (interpolação de variáveis) |
| `exemplo03.php` | PHP integrado ao HTML exibindo data e hora (`date()` e `time()`) |
| `exemplo04.php` | Execução de comandos do sistema Windows com crases e concatenação (`.`) |
| `exemplo05.php` | Conversão implícita de tipos em operações entre número e string |
| `exemplo06.php` | Conversão explícita de tipos (*type casting* com `(int)`) |
| `exemplo07.php` | Variáveis variáveis (`$$identificador`) |
| `exemplo08.php` | Estrutura condicional `if / else` (verificação de par ou ímpar) |
| `exemplo09.php` | Operadores de atribuição composta (`+=`, `-=`, `*=`, `.=`) |
| `exemplo10.php` | Operadores lógicos (`AND`) em condicionais |
| `exemplo11.php` | Precedência de operadores e pré-incremento (`++$b`) |
| `exemplo12.php` | Condicional encadeada (`if / elseif / else`) com cálculo de média ponderada |
| `exemplo13.php` | Estrutura de seleção múltipla (`switch / case / default`) |
| `exemplo14.php` | Laço de repetição `while` |
| `exemplo15.php` | Laço de repetição `do / while` |
| `exemplo16.php` | Laço de repetição `for` e exibição literal de variável (`\$`) |
| `exemplo17.php` | Laço `for` com decremento (contagem regressiva de 10 a 0) |
| `exemplo18.php` | Vetor (array indexado) percorrido com `foreach` |
| `exemplo19.php` | Array associativo (`chave => valor`) percorrido com `foreach` |
| `exemplo20.php` | Interrupção de laço `while` com `break` |

---

### 2. Projetos com Banco de Dados

#### `website/` — Sistema de Login
Tela de login estilizada com CSS e validação de usuário no MySQL:
- `index.php`: formulário de login
- `conecta.php`: conexão com o banco `login`
- `entrar.php`: validação de usuário e senha
- `principal.html`: página exibida após o login
- `usuarios.sql`: script da tabela `usuarios` com dados iniciais

#### `fatec/` — Login e CRUD de Usuários
Sistema de acesso com cadastro, alteração de senha e remoção de usuários no MySQL:
- `index.php`: tela inicial de acesso restrito
- `conecta.php`: conexão com o banco `fatec`
- `entrar.php`: validação de login
- `registrar.html` e `incluir.php`: cadastro de novos usuários
- `esqueci.html` e `alterar.php`: atualização de usuário/senha
- `remover.html` e `deletar.php`: exclusão de usuário
- `principal.html`: página principal
- `usuarios.sql`: script da tabela `usuarios` com dados iniciais

---

## Como Rodar

### Pré-requisitos
- [XAMPP](https://www.apachefriends.org/) instalado (Apache + PHP + MySQL/MariaDB + phpMyAdmin).

### 1. Colocar os arquivos no XAMPP
1. Copie ou mova a pasta `PHP` para dentro de `C:\xampp\htdocs\`.
2. Abra o **XAMPP Control Panel** e inicie os módulos **Apache** e **MySQL** (**Start**).

### 2. Rodar os exemplos básicos
Com o Apache ligado, acesse pelo navegador:
- `http://localhost/PHP/exemplo00.php` (substitua pelo número do exemplo desejado, até `exemplo20.php`).

### 3. Importar os bancos de dados e rodar os projetos
Os arquivos `conecta.php` usam a configuração padrão do XAMPP (`host: localhost`, `usuário: root`, `senha: ""`).

1. Acesse `http://localhost/phpmyadmin`.
2. **Para o projeto `website/`:**
   - Crie um banco de dados chamado **`login`**.
   - Selecione o banco `login`, vá na aba **Importar**, escolha o arquivo `PHP/website/usuarios.sql` e clique em **Importar**.
   - Acesse `http://localhost/PHP/website/` no navegador.
   - Usuários cadastrados para teste: `admin` (senha `123`) ou `teste` (senha `321`).
3. **Para o projeto `fatec/`:**
   - Crie um banco de dados chamado **`fatec`**.
   - Selecione o banco `fatec`, vá na aba **Importar**, escolha o arquivo `PHP/fatec/usuarios.sql` e clique em **Importar**.
   - Acesse `http://localhost/PHP/fatec/` no navegador.
   - Usuário cadastrado para teste: `admin` (senha `123`).