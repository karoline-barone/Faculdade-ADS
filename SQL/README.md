# Banco de Dados Relacional - SQL

Repositório dedicado aos scripts de aulas e listas de exercícios desenvolvidos na disciplina de **Banco de Dados** do curso de **Análise e Desenvolvimento de Sistemas (ADS)** na **Fatec Mogi Mirim**.

## 📂 Estrutura do Repositório

* `aulas_fatec.sql`: Script prático utilizado durante as aulas (banco `Fatec2sem2026`), contendo exemplos de criação de tabelas, manipulação de dados, consultas avançadas, normalização, *views* e *stored procedures*.
* `lista_exercicios.sql`: Resolução completa da lista de 29 exercícios práticos (banco `listaexercicios`) baseada em um sistema acadêmico (`alunos`, `disciplina`, `professor` e `historico`).
* `enunciado_lista_exercicios.pdf`: Documento original com a modelagem física e a descrição das questões propostas.

## 🛠️ Tecnologias Utilizadas

* **SGBD:** Microsoft SQL Server
* **Ferramenta / IDE:** SQL Server Management Studio (SSMS)
* **Linguagem:** T-SQL (Transact-SQL)

## 📌 Conteúdos Praticados

* **DDL (Data Definition Language):** Criação e alteração de bancos e tabelas (`CREATE`, `ALTER`, `DROP`), configuração de chaves primárias (`PRIMARY KEY` com `IDENTITY`) e chaves estrangeiras (`FOREIGN KEY`).
* **DML (Data Manipulation Language):** Inserção, atualização e exclusão de registros (`INSERT`, `UPDATE`, `DELETE`), incluindo `INSERT INTO ... SELECT` e `UPDATE` condicional com `CASE`.
* **DQL (Data Query Language):**
  * Filtros (`WHERE`, `LIKE`, operadores lógicos e relacionais) e ordenação (`ORDER BY`).
  * Junções entre múltiplas tabelas (`INNER JOIN`, `FULL JOIN`).
  * Funções de agregação (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`), agrupamento (`GROUP BY`) e filtros de grupo (`HAVING`).
* **Normalização de Dados:** Refatoração de tabelas para atendimento às Formas Normais (criação de tabelas auxiliares, migração de chaves e remoção de redundâncias).
* **Objetos Programáveis:** Criação de visões (`VIEW`) e procedimentos armazenados (`STORED PROCEDURE`) com variáveis, estruturas condicionais (`IF/ELSE`) e laços de repetição (`WHILE`).

## 🚀 Como Executar

1. Abra o **SQL Server Management Studio (SSMS)** ou o **Azure Data Studio**.
2. Conecte-se à sua instância local do SQL Server.
3. Abra o arquivo `.sql` desejado (`aulas_fatec.sql` ou `lista_exercicios.sql`).
4. Execute o script por blocos (selecionando os comandos) para acompanhar a criação do banco, a inserção dos dados e o resultado de cada consulta.
