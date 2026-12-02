create database Fatec2sem2026

use Fatec2sem2026
-- criar tabela campos codigo tipo inteiro, identity começa em 1 e acrescenta de 1 em 1 e departamento tipo varchar
create table departamento (codigo int not null identity(1,1),
							departamento varchar(30))

-- select mostra conteúdo da tabela
select * from departamento
-- insert cadastra na tabela (escrever campo) e o que quer inserir
insert into departamento (departamento) values ('TI')

insert into departamento values ('Financeiro'), ('Administrativo'),
								('Engenharia'), ('Compras'),
								('Marketing')
-- definindo chave primária
alter table departamento add constraint pk_departamento 
										primary key (codigo)

insert into departamento values ('Patio')

select * from departamento
-- update corrige um valor errado
update departamento set departamento = 'Fiscal'
										where codigo = 7

delete departamento where codigo = 7

create table funcionario (matricula int not null identity(1,1),
							nome varchar(30), salario float,
							codigodepartamento int,
							constraint pk_funcionario primary key (matricula))

select * from funcionario
-- adicionar chave secundária
alter table funcionario add constraint fk_depto_funcionario
foreign key (codigodepartamento) references departamento(codigo)

insert into funcionario values ('Maria',2100,2),('Pedro',1500,1),
								('Jose',4300,2),('Carlos',3000,4)

select * from departamento
select * from funcionario

insert into funcionario values ('Marcia',5000,5)

insert into departamento values ('Diretoria')
-- não é possível excluir departamento que tenha funcionario cadastrado
delete from departamento where codigo = 1

update funcionario set salario = 1680 where matricula = 2
--acrescimo de salario 10% em todos funcionarios, se executar mais de uma vez impacta nos valores atuais do banco
update funcionario set salario = (salario*1.10)

select * from funcionario

select nome, salario from funcionario
order by salario desc
--aparece na ordem que colocar, e podemos mudar o nome da coluna somente para visualização
select salario as 'R$', nome as 'Funcionário' from funcionario
order by nome
-- sem usar constraint ao criar pk e fk, é nomeado automaticamente
create table venda (codigovenda int not null identity(1,1),
					produto varchar(50), valorunitario float,
					qtd int, total float, desconto float,
					valordesconto float, totalpagar float,
					matricula int,
					primary key (codigovenda),
					foreign key (matricula) references funcionario(matricula))

insert into venda values ('caneta',10,2,20,10,2,18,2)

select * from venda

INSERT INTO venda VALUES ('Caneta Azul',10,2,20,10,2,18,1);
INSERT INTO venda VALUES ('Caneta Preta',12,3,36,5,1.8,34.2,2);
INSERT INTO venda VALUES ('Lápis HB',5,10,50,8,4,46,3);
INSERT INTO venda VALUES ('Borracha',3,5,15,0,0,15,4);
INSERT INTO venda VALUES ('Caderno 100 Folhas',25,2,50,10,5,45,5);
INSERT INTO venda VALUES ('Caderno Universitário',35,1,35,15,5.25,29.75,6);
INSERT INTO venda VALUES ('Régua 30cm',8,4,32,5,1.6,30.4,1);
INSERT INTO venda VALUES ('Apontador',4,8,32,0,0,32,2);
INSERT INTO venda VALUES ('Marca Texto',9,6,54,10,5.4,48.6,3);
INSERT INTO venda VALUES ('Cola Bastão',7,3,21,5,1.05,19.95,4);
INSERT INTO venda VALUES ('Tesoura Escolar',15,2,30,10,3,27,5);
INSERT INTO venda VALUES ('Papel Sulfite A4',45,1,45,5,2.25,42.75,6);
INSERT INTO venda VALUES ('Grampeador',30,2,60,12,7.2,52.8,1);
INSERT INTO venda VALUES ('Clips Caixa',6,10,60,0,0,60,2);
INSERT INTO venda VALUES ('Pasta Catálogo',18,3,54,10,5.4,48.6,3);
INSERT INTO venda VALUES ('Envelope Ofício',2,20,40,0,0,40,4);
INSERT INTO venda VALUES ('Calculadora',50,1,50,20,10,40,5);
INSERT INTO venda VALUES ('Agenda',22,2,44,15,6.6,37.4,6);
INSERT INTO venda VALUES ('Corretivo',8,5,40,5,2,38,1);
INSERT INTO venda VALUES ('Estojo',20,2,40,10,4,36,2);
INSERT INTO venda VALUES ('Caneta Azul',10,4,40,10,4,36,3);
INSERT INTO venda VALUES ('Caneta Preta',12,5,60,5,3,57,4);
INSERT INTO venda VALUES ('Lápis HB',5,6,30,0,0,30,5);
INSERT INTO venda VALUES ('Borracha',3,7,21,5,1.05,19.95,6);
INSERT INTO venda VALUES ('Caderno 100 Folhas',25,3,75,10,7.5,67.5,1);
INSERT INTO venda VALUES ('Caderno Universitário',35,2,70,12,8.4,61.6,2);
INSERT INTO venda VALUES ('Régua 30cm',8,5,40,0,0,40,3);
INSERT INTO venda VALUES ('Apontador',4,9,36,5,1.8,34.2,4);
INSERT INTO venda VALUES ('Marca Texto',9,4,36,10,3.6,32.4,5);
INSERT INTO venda VALUES ('Cola Bastão',7,6,42,0,0,42,6);
INSERT INTO venda VALUES ('Tesoura Escolar',15,3,45,10,4.5,40.5,1);
INSERT INTO venda VALUES ('Papel Sulfite A4',45,2,90,15,13.5,76.5,2);
INSERT INTO venda VALUES ('Grampeador',30,1,30,5,1.5,28.5,3);
INSERT INTO venda VALUES ('Clips Caixa',6,15,90,0,0,90,4);
INSERT INTO venda VALUES ('Pasta Catálogo',18,4,72,10,7.2,64.8,5);
INSERT INTO venda VALUES ('Envelope Ofício',2,30,60,0,0,60,6);
INSERT INTO venda VALUES ('Calculadora',50,2,100,20,20,80,1);
INSERT INTO venda VALUES ('Agenda',22,3,66,10,6.6,59.4,2);
INSERT INTO venda VALUES ('Corretivo',8,3,24,5,1.2,22.8,3);
INSERT INTO venda VALUES ('Estojo',20,1,20,0,0,20,4);
INSERT INTO venda VALUES ('Caneta Azul',10,8,80,10,8,72,5);
INSERT INTO venda VALUES ('Caneta Preta',12,2,24,0,0,24,6);
INSERT INTO venda VALUES ('Lápis HB',5,12,60,5,3,57,1);
INSERT INTO venda VALUES ('Borracha',3,10,30,0,0,30,2);
INSERT INTO venda VALUES ('Caderno 100 Folhas',25,4,100,12,12,88,3);
INSERT INTO venda VALUES ('Caderno Universitário',35,3,105,15,15.75,89.25,4);
INSERT INTO venda VALUES ('Régua 30cm',8,7,56,8,4.48,51.52,5);
INSERT INTO venda VALUES ('Apontador',4,12,48,0,0,48,6);
INSERT INTO venda VALUES ('Marca Texto',9,8,72,10,7.2,64.8,1);
INSERT INTO venda VALUES ('Cola Bastão',7,5,35,5,1.75,33.25,2);
INSERT INTO venda VALUES ('Tesoura Escolar',15,4,60,0,0,60,3);
INSERT INTO venda VALUES ('Papel Sulfite A4',45,3,135,10,13.5,121.5,4);
INSERT INTO venda VALUES ('Grampeador',30,3,90,10,9,81,5);
INSERT INTO venda VALUES ('Clips Caixa',6,20,120,5,6,114,6);
INSERT INTO venda VALUES ('Pasta Catálogo',18,5,90,10,9,81,1);
INSERT INTO venda VALUES ('Envelope Ofício',2,40,80,0,0,80,2);
INSERT INTO venda VALUES ('Calculadora',50,1,50,10,5,45,3);
INSERT INTO venda VALUES ('Agenda',22,4,88,12,10.56,77.44,4);
INSERT INTO venda VALUES ('Corretivo',8,6,48,5,2.4,45.6,5);
INSERT INTO venda VALUES ('Estojo',20,3,60,10,6,54,6);
INSERT INTO venda VALUES ('Caneta Azul',10,3,30,0,0,30,1);
INSERT INTO venda VALUES ('Caneta Preta',12,4,48,10,4.8,43.2,2);
INSERT INTO venda VALUES ('Lápis HB',5,14,70,5,3.5,66.5,3);
INSERT INTO venda VALUES ('Borracha',3,8,24,0,0,24,4);
INSERT INTO venda VALUES ('Caderno 100 Folhas',25,5,125,10,12.5,112.5,5);
INSERT INTO venda VALUES ('Caderno Universitário',35,2,70,5,3.5,66.5,6);
INSERT INTO venda VALUES ('Régua 30cm',8,10,80,10,8,72,1);
INSERT INTO venda VALUES ('Apontador',4,14,56,0,0,56,2);
INSERT INTO venda VALUES ('Marca Texto',9,3,27,5,1.35,25.65,3);
INSERT INTO venda VALUES ('Cola Bastão',7,8,56,10,5.6,50.4,4);
INSERT INTO venda VALUES ('Tesoura Escolar',15,5,75,12,9,66,5);
INSERT INTO venda VALUES ('Papel Sulfite A4',45,2,90,5,4.5,85.5,6);
INSERT INTO venda VALUES ('Grampeador',30,4,120,15,18,102,1);
INSERT INTO venda VALUES ('Clips Caixa',6,12,72,0,0,72,2);
INSERT INTO venda VALUES ('Pasta Catálogo',18,6,108,10,10.8,97.2,3);
INSERT INTO venda VALUES ('Envelope Ofício',2,25,50,0,0,50,4);
INSERT INTO venda VALUES ('Calculadora',50,2,100,15,15,85,5);
INSERT INTO venda VALUES ('Agenda',22,5,110,10,11,99,6);
INSERT INTO venda VALUES ('Corretivo',8,4,32,5,1.6,30.4,1);
INSERT INTO venda VALUES ('Estojo',20,4,80,10,8,72,2);
INSERT INTO venda VALUES ('Caneta Azul',10,5,50,10,5,45,3);
INSERT INTO venda VALUES ('Caneta Preta',12,6,72,5,3.6,68.4,4);
INSERT INTO venda VALUES ('Lápis HB',5,9,45,0,0,45,5);
INSERT INTO venda VALUES ('Borracha',3,15,45,5,2.25,42.75,6);
INSERT INTO venda VALUES ('Caderno 100 Folhas',25,2,50,10,5,45,1);
INSERT INTO venda VALUES ('Caderno Universitário',35,4,140,15,21,119,2);
INSERT INTO venda VALUES ('Régua 30cm',8,6,48,8,3.84,44.16,3);
INSERT INTO venda VALUES ('Apontador',4,11,44,0,0,44,4);
INSERT INTO venda VALUES ('Marca Texto',9,7,63,10,6.3,56.7,5);
INSERT INTO venda VALUES ('Cola Bastão',7,7,49,5,2.45,46.55,6);
INSERT INTO venda VALUES ('Tesoura Escolar',15,2,30,0,0,30,1);
INSERT INTO venda VALUES ('Papel Sulfite A4',45,4,180,10,18,162,2);
INSERT INTO venda VALUES ('Grampeador',30,2,60,5,3,57,3);
INSERT INTO venda VALUES ('Clips Caixa',6,18,108,0,0,108,4);
INSERT INTO venda VALUES ('Pasta Catálogo',18,7,126,10,12.6,113.4,5);
INSERT INTO venda VALUES ('Envelope Ofício',2,35,70,0,0,70,6);
INSERT INTO venda VALUES ('Calculadora',50,3,150,20,30,120,1);
INSERT INTO venda VALUES ('Agenda',22,2,44,10,4.4,39.6,2);
INSERT INTO venda VALUES ('Corretivo',8,8,64,5,3.2,60.8,3);
INSERT INTO venda VALUES ('Estojo',20,5,100,10,10,90,4);

select * from departamento 
select * from funcionario 
select * from venda

-- quantidade de linhas de cada tabela
select count(*) as 'qtd' from departamento
select count(*) from funcionario
select count(*) from venda

/*-exercicio
1-criar uma tabela função com o campo código(pk) e nome da função
2-definir a chave primaria para o campo codigo
3-inserir 4 funcoes para a tabela
4-selecionar e apresentar os registros cadastrados
5-alterar uma função escolhida*/

create table funcao (codigo int not null identity(1,1), nomefuncao varchar(50),
					 constraint pk_funcao primary key (codigo))

insert into funcao values ('soma'), ('subtração'), ('divisão'), ('multiplicação')

select * from funcao
--alter altera tabela, update altera registro
update funcao set nomefuncao = 'potência' where codigo = 3

update funcao set nomefuncao = 'analista' where codigo = 1
update funcao set nomefuncao = 'ajudante' where codigo = 2
update funcao set nomefuncao = 'supervisor' where codigo = 3
update funcao set nomefuncao = 'auxiliar' where codigo = 4

update funcao set nomefuncao = 'estagiario' where codigo = 2

-------------------------------------------------------------------------

/*select - pesquisar informações de um bd relacional

sintaxe:

SELECT  campos separados por vírgula, funções ou sub-query
FROM  a(s) tabela(s) a serem consultadas, relacionamento entre as tabelas JOIN
WHERE  filtro de dados, relacionamento campos e sub-query
GROUP BY  agrupar campos ou resultados - separar campos por vírgula
ORDER BY  ordenar o resultado por campo separado por virgula

*/
-- funciona sem tabela, imprimindo o texto colocado
select 'fatec mogi'
-- order by lista em ordem crescente 'asc' não precisa colocar, somente se quiser decrescente 'desc'
select nome, salario from funcionario order by salario desc
select nome, salario from funcionario order by nome asc

-- colocar outra coluna para visualização
select f.nome, 'criatividade' as coluna, f.salario as 'R$' 
from funcionario f
where f.salario > 3000
order by f.nome

-- ordenar venda do mesmo produto junto e por ordem crescente A-Z
select produto, valorunitario
from venda
group by produto, valorunitario
order by produto

-- maiores 3 salários, pode colocar top 1, top 2, etc.
select top 3 nome, salario
from funcionario
order by salario desc

-- > (maior), < (menor), >= (maior igual), <= (menor igual), <> (diferente) , = (igual), and, or
select nome, salario
from funcionario
where salario >= 3000 and salario <= 4000
order by salario

select nome, salario
from funcionario
where nome = 'maria'

-- filtrar por parte do texto: %m terminado por m, m% comecado por m, %m% m em qualquer parte
select nome, salario
from funcionario
where nome like 'm%'

--na clausula do select pode fazer calculos
select salario, (salario*0.08) as 'imposto', (salario*0.92) as 'salario liquido'
from funcionario

-- funcionalidade min, max e avg (media)
select min(salario)
from funcionario

select min(salario) as 'menor salario', max(salario) as 'maior salario', avg(salario) as 'media dos salarios'
from funcionario

--filtrando em duas tabelas, no where colocar chave de relacionamento das tabelas
select departamento.departamento, funcionario.nome
from departamento, funcionario
where departamento.codigo = funcionario.codigodepartamento
order by departamento.departamento

-- usando apelidos
select d.departamento, f.nome
from departamento d, funcionario f
where d.codigo = f.codigodepartamento and f.salario > 1000
order by d.departamento, f.nome

-- se não coloca where com chave de relacionamento ocorre multiplicacao das tuplas
select d.departamento, f.nome
from departamento d, funcionario f
order by d.departamento


select d.departamento, f.nome, v.produto, v.qtd
from departamento d, funcionario f, venda v
where d.codigo = f.codigodepartamento and f.matricula = v.matricula
order by f.nome, v.produto

/* 1 - consultar o nome dos funcionarios, seu salario e o nome dos departamentos apenas dos funcionarios com nome 
iniciado com A e o salario maior que 2000, ordenar o resultado por nome do departamento
2 - consultar o nome do funcionario, produto que ele vendeu, quantidade vendida e valor do produto, filtrar apenas 
os produtos que possuem venda maior que 2 itens. ordenar o resultado por nome do funcionario */

select f.nome, f.salario,d.departamento
from funcionario f, departamento d
where d.codigo = f.codigodepartamento and f.salario > 2000 and f.nome like 'a%'
order by d.departamento

select f.nome, v.produto, v.qtd, v.valorunitario
from funcionario f, venda v
where f.matricula = v.matricula and v.qtd > 2
order by f.nome

--------------------------------------

/* FULL JOIN é para trazer todas as informações, mesmo quando não tem 
correspondente em outra tabela, sendo preenchido por "NULL"
WHERE 1 = 1 significa "traga tudo", pois 1 é sempre igual a 1. É um truque de programação
para ativar ou desativar filtros reais sem precisar apagar ou reescrever a palavra where
*/
select f.nome, d.departamento, v.produto 
from departamento d 
full join funcionario f on d.codigo = f.codigodepartamento  
full join venda v on f.matricula = v.matricula 
where 1 = 1
order by f.nome 

--------------------------------------
--INNER JOIN só traz linha se tiver correspondente nas duas tabelas
-- sum = soma
-- sum trabalha junto com o group by para somar os salarios de cada departamento

select d.departamento, sum(f.salario) as 'R$'
from departamento d 
inner join funcionario f on d.codigo = f.codigodepartamento 
group by d.departamento 

-------------------------------------
-- SELECT ... INTO (nome nova tabela) = cria nova tabela e joga o resultado da consulta dentro dela
select d.departamento, f.nome
into listafuncionario
from departamento d full join funcionario f on d.codigo = f.codigodepartamento 
order by d.departamento 

select * from listafuncionario

-------------------------------------

select f.nome, f.salario, 
		case when (f.salario) <= 2000 then 'Mínimo'
	else
		case when (f.salario) > 5000 then 'Máximo'
		else
			'Médio'
		END
	END 
from funcionario f

/* Exercício 
1 - Qual o total de itens vendidos?
2 - Qual o total de desconto (em R$) oferecido. 
3 - Qual o total pago por todas as vendas de mercadoria. 
4 - Apresentar o total (R$) de vendas por produto. 
5 - Qual a quantidade de vendas realizadas por cada funcionario?
6 - Qual o total de produtos vendido por cada funcionario?
7 - contar qtd de funcionarios por departamento
*/



--inner join nao aparece funcionario sem departamento, full join aparece, left join
select 'Janeiro' as 'Mes','2026' as 'Ano',
f.matricula, f.nome, d.departamento, f.salario,
(f.salario*0.03) as 'ticket',
case when (f.salario) <= 2000 then 0
else
	case when (f.salario) > 5000 then (f.salario*0.08)
	else
		(f.salario*0.04)
	end
end as 'Imposto',
case when (f.salario) <= 2000 then (f.salario)
else
	case when (f.salario) > 5000 then (f.salario*0.92)
	else
		(f.salario*0.96)
	end
end as 'Liquido'
into folha from funcionario f inner join departamento d --into folha para armazenar em tabela, se nao existir cria ela
	on f.codigodepartamento=d.codigo

select * from folha

insert into folha (Mes,Ano,matricula,nome,departamento,salario,ticket,imposto,Liquido)
select 'Fev','2026',
f.matricula, f.nome, d.departamento, f.salario,
(f.salario*0.03) as 'ticket',
case when (f.salario) <= 2000 then 0
else
	case when (f.salario) > 5000 then (f.salario*0.08)
	else
		(f.salario*0.04)
	end
end as 'Imposto',
case when (f.salario) <= 2000 then (f.salario)
else
	case when (f.salario) > 5000 then (f.salario*0.92)
	else
		(f.salario*0.96)
	end
end as 'Liquido'
from funcionario f inner join departamento d 
	on f.codigodepartamento=d.codigo

	-- normalizacao
	-- validar o banco de dados e verificar se algum campo de tabelas não atende os requisitos de formas normais
	-- ex: o campo produto da tabela venda não está normalizado
	-- para normalizar precisamos criar uma tabela produtos
	-- para atuar nesse objetivo vamos utilizar 5 passos
	-- 1. separar as informações do campo em uma nova tabela e jogar para uma nova (into produtos)
	-- distinct para nao deixar repetir
select distinct produto into produtos from venda order by produto
	--2. criar chave primária para a nova tabela
alter table produtos add codigo int not null identity(1,1), primary key (codigo)

	--3.criar chave secundaria na tabela venda
alter table venda add codigoproduto int, foreign key (codigoproduto) references produtos(codigo)
	--4. preencher o novo campo da tabela de venda com o codigo da tabela produto utilizando o campo da tabela
	-- venda como referencia
update venda set codigoproduto = (select codigo from produtos where produtos.produto = venda.produto)
	--5. excluir campo produto da tabela venda
alter table venda drop column produto

/*exercicio
- criar um campo municipio na tabela funcionario
- definir as cidades de residencia de todos os funcionarios
- normalizar o campo municipio
*/

ALTER TABLE funcionario ADD municipio VARCHAR(100);

UPDATE funcionario SET municipio = 'São Paulo' WHERE matricula = 1;
UPDATE funcionario SET municipio = 'Campinas' WHERE matricula = 2;
UPDATE funcionario SET municipio = 'Santos' WHERE matricula = 3;
UPDATE funcionario SET municipio = 'Sorocaba' WHERE matricula = 4;
UPDATE funcionario SET municipio = 'Jundiaí' WHERE matricula = 6;

select *from funcionario

-- 1. separar as informações do campo em uma nova tabela e jogar para uma nova
select distinct municipio into municipios from funcionario order by municipio

select *from municipios
select *from funcionario

--2. criar chave primária para a nova tabela
alter table municipios add codigo int not null identity(1,1), primary key (codigo)

--3.criar chave secundaria na tabela funcionario
alter table funcionario add codigomunicipio int, foreign key (codigomunicipio) references municipios(codigo)

--4. preencher o novo campo da tabela de venda com o codigo da tabela produto utilizando o campo da tabela
	-- funcionario como referencia
update funcionario set codigomunicipio = (select codigo from municipios where municipios.municipio = funcionario.municipio)

--5. excluir campo produto da tabela funcionario
alter table funcionario drop column municipio

-- modificar o bloco de codigo que gera dados para a tabela folha de pagamento considerando mais uma faixa de imposto
-- a nova tabela: <1800 não paga imposto, de 1801 até 4500 paga 3% imposto, 
-- de 4501 até 6000 paga 5% de imposto e acima de 6000 paga 9%





--
select mes, nome, departamento, liquido
from folha
where 1=1
order by mes

--views - visões de tabelas (salva objeto dentro do banco de dados)
-- não pode usar order, dá erro
create view listafolhapagamento
as
	select mes, nome, departamento from folha

select * from listafolhapagamento

alter view listafolhapagamento
as
	select ano, mes, nome, departamento from folha
-- fim da view

-- procedures
-- procedimentos / bloco de codigo que tem uma regra de negocio e fica armazenado dentro do BD
-- pode ser utilizado em uma procedure todos os recursos de uma linguagem de programação
-- (variáveis, if, for, case, else...)
-- create procedure e se precisar alterar = alter procedure
alter procedure calculo
	@valor1 float,
	@valor2 float,
	@operacao varchar(1)
as begin
	declare @resultado float

	if @operacao = '+' set @resultado = @valor1 + @valor2
	else if @operacao = '-' set @resultado = @valor2 - @valor1
	else if @operacao = '*' set @resultado = @valor1 * @valor2
	else if @operacao = '/' set @resultado = @valor2 / @valor1
	if @operacao = ''
		print('Operação inválida')
	else
	begin
		print('O resultado é '+convert(varchar(10),@resultado))
		insert into auditoria values (getdate(), 'realizado '+@operacao)
	end
end
------------------------------------------------------------------

exec calculo 2,3,'+'

------------------------------------------------------------------
drop table auditoria
create table auditoria (id int not null identity(1,1), momento datetime,
						ocorrencia varchar(255))

select * from auditoria
-------------------------------------------------------------------
alter procedure sequencia
	@emprestimo float, @qtdparcela int
as begin
	delete from emprestimo
	declare @mes int = month(getdate())
	declare @ano int = year(getdate())
	set @mes += 1
	declare @valorparcela float = (@emprestimo/@qtdparcela)
	declare @qtd int = @qtdparcela
	declare @numparc int = 1
	while @qtd > 0
	begin
		insert into emprestimo values (@ano, @mes, @numparc, convert(numeric(10,2), @valorparcela))
		set @numparc +=1
		set @mes +=1
		if @mes > 12 begin set @mes = 1 set @ano +=1 end
		set @qtd -=1
		set @valorparcela = (@valorparcela * 1.0008)
	end
	select * from emprestimo
end

exec sequencia 50000, 48

create table emprestimo (ano int, mes int, parcela int, valorparcela float)
select * from emprestimo
