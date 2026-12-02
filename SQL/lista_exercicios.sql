--Lista de exercicios Banco de dados

-- 1. Criar o banco um novo banco de dados e elaborar as tabelas, definindo chave primária, chave secundária e relacionamentos.
-- Para os campos chave primária de cada tabela definir como identity (autonumeração)
create database listaexercicios

use listaexercicios


create table alunos (ra int not null identity (1,1), nome varchar(100), cidade varchar(40))

alter table alunos add constraint pk_alunos primary key (ra)

create table disciplina (codigodisciplina int not null identity (1,1), disciplina varchar(100),
						 cargahoraria float, constraint pk_disciplina primary key (codigodisciplina))

create table professor (codigoprofessor int not null identity (1,1), nome varchar(100),
						cidade varchar(40), constraint pk_professor primary key (codigoprofessor))

create table historico (codigohistorico int not null identity(1,1),
						ra int, codigodisciplina int, codigoprofessor int,
						semestre int, faltas int, nota float,
						constraint pk_historico primary key (codigohistorico),
						constraint fk_historico_alunos foreign key (ra) references alunos(ra),
						constraint fk_historico_disciplina foreign key (codigodisciplina) references disciplina(codigodisciplina),
						constraint fk_historico_professor foreign key (codigoprofessor) references professor(codigoprofessor))

select *from alunos
select *from historico
select *from professor
select *from disciplina

--2. Inserir informações em todas as tabelas (10 alunos, 4 disciplinas - Banco de dados, Sistemas Operacionais,
-- Rede de computadores e Estrutura de dados, 3 professores, e 15 históricos)

-- 10 alunos
INSERT INTO alunos (nome, cidade) VALUES
('Ana Silva', 'Mogi Mirim'),
('Bruno Souza', 'Mogi Guaçu'),
('Camila Costa', 'Itapira'),
('Diego Oliveira', 'Mogi Mirim'),
('Eduarda Lima', 'Campinas'),
('Felipe Pereira', 'Conchal'),
('Gabriela Santos', 'Mogi Mirim'),
('Henrique Alves', 'Artur Nogueira'),
('Isabela Rocha', 'Mogi Guaçu'),
('João Martins', 'Itapira');

-- 4 disciplinas
INSERT INTO disciplina (disciplina, cargahoraria) VALUES
('Banco de dados', 80),
('Sistemas Operacionais', 80),
('Rede de computadores', 40),
('Estrutura de dados', 60);

-- 3 professores
INSERT INTO professor (nome, cidade) VALUES
('Sandro Armelin', 'Mogi Mirim'),
('Mariana Prado', 'Campinas'),
('Carlos Mendes', 'Mogi Guaçu');

-- 15 históricos
INSERT INTO historico (ra, codigodisciplina, codigoprofessor, semestre, faltas, nota) VALUES
(1, 1, 1, 2, 4, 4.0),
(2, 1, 1, 2, 2, 3.5),
(3, 1, 1, 2, 0, 7.5),
(4, 1, 1, 1, 6, 4.5),
(5, 2, 2, 2, 2, 8.0),
(6, 2, 2, 2, 8, 4.2),
(7, 2, 2, 1, 0, 9.0),
(8, 3, 3, 2, 4, 6.5),
(9, 3, 3, 2, 2, 8.5),
(10, 3, 3, 1, 0, 7.0),
(1, 4, 1, 2, 2, 6.0),
(2, 4, 2, 2, 4, 5.5),
(4, 2, 2, 2, 0, 8.8),
(5, 3, 3, 1, 2, 9.2),
(7, 4, 1, 2, 4, 7.8);

-- 3.Encontre o nome e RA dos alunos com nota na disciplina de Banco de dados no 2ºsemestre menor que 5

select a.nome, a.ra
from alunos a 
inner join historico h on a.ra = h.ra
inner join disciplina d on h.codigodisciplina = d.codigodisciplina
where d.disciplina = 'Banco de dados' and h.semestre = 2 and h.nota < 5

-- 4.Alterar a tabela historico e incluir um campo inteiro chamado ano, com objetivo de armazenar o ano e
-- semestre do registro do histórico de alunos

alter table historico add ano int

-- 5.Alterar a tabela de histórico definindo o ano para cada um dos registros de histórico de tabela

UPDATE historico SET ano = 2020 WHERE codigohistorico = 1;
UPDATE historico SET ano = 2020 WHERE codigohistorico = 2;
UPDATE historico SET ano = 2021 WHERE codigohistorico = 3;
UPDATE historico SET ano = 2020 WHERE codigohistorico = 4;
UPDATE historico SET ano = 2022 WHERE codigohistorico = 5;
UPDATE historico SET ano = 2023 WHERE codigohistorico = 6;
UPDATE historico SET ano = 2023 WHERE codigohistorico = 7;
UPDATE historico SET ano = 2024 WHERE codigohistorico = 8;
UPDATE historico SET ano = 2024 WHERE codigohistorico = 9;
UPDATE historico SET ano = 2024 WHERE codigohistorico = 10;
UPDATE historico SET ano = 2025 WHERE codigohistorico = 11;
UPDATE historico SET ano = 2025 WHERE codigohistorico = 12;
UPDATE historico SET ano = 2026 WHERE codigohistorico = 13;
UPDATE historico SET ano = 2026 WHERE codigohistorico = 14;
UPDATE historico SET ano = 2026 WHERE codigohistorico = 15;

select * from historico

--6.Apresente o nome dos professores de banco de dados que ministraram aulas em 2020

select distinct p.nome
from professor p
inner join historico h on h.codigoprofessor = p.codigoprofessor
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
where d.disciplina = 'Banco de dados' and h.ano = 2020

--7.Apresente a quantidade e nome das disciplinas que cada professor ministrou em 2020

select p.nome, d.disciplina, count(*) as 'quantidade'
from professor p
inner join historico h on h.codigoprofessor = p.codigoprofessor
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
where h.ano = 2020
group by p.nome, d.disciplina

--8.Encontre o nome, cidade dos alunos, código das disciplinas e nome da disciplina onde os alunos tiveram nota
--menor que 5 no 1ºsemestre de 2020

select a.nome, a.cidade, d.codigodisciplina, d.disciplina
from alunos a
inner join historico h on h.ra = a.ra
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
where h.nota < 5 and h.semestre = 1 and h.ano = 2020

--9.Apresente o nome e RA dos alunos que frequentaram a disciplina de Estrutura de dados com o professor Marcos em 2019

select a.nome, a.ra
from alunos a
inner join historico h on a.ra = h.ra
inner join disciplina d on h.codigodisciplina = d.codigodisciplina
inner join professor p on h.codigoprofessor = p.codigoprofessor
where d.disciplina = 'Estrutura de dados' and p.nome = 'Marcos' and h.ano = 2019

--10.Apresentar o histórico escolar do aluno Alex com informações do seu RA, nome, disciplinas, faltas, nota,
--ano e semestre

select h.ra, a.nome, d.disciplina, h.faltas, h.nota, h.ano, h.semestre
from historico h
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
inner join alunos a on a.ra = h.ra
where a.nome = 'Alex'

--11.Encontre o nome dos professores que reside em Mogi Mirim

select p.nome
from professor p
where p.cidade = 'Mogi Mirim'

--12.Forneça o nome dos alunos e nome das disciplinas com carga horária menor que 60 horas.
--Apresentar nesta consulta o nome dos respectivos professores responsáveis pelas disciplinas

select a.nome, d.disciplina, p.nome
from alunos a
inner join historico h on a.ra = h.ra
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
inner join professor p on p.codigoprofessor = h.codigoprofessor
where d.cargahoraria < 60

--13.Localize o nome dos professores que lecionaram matérias no qual o aluno "Pedro Paulo Cunha" foi
--reprovado com nota inferior a <5

select p.nome
from professor p
inner join historico h on p.codigoprofessor = h.codigoprofessor
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
inner join alunos a on a.ra = h.ra
where a.nome = 'Pedro Paulo Cunha' and h.nota < 5

--14.Apresente o RA e nome dos alunos que frequentaram disciplinas lecionadas pelo prof. Sandro

select distinct a.ra, a.nome
from alunos a
inner join historico h on a.ra = h.ra
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
inner join professor p on p.codigoprofessor = h.codigoprofessor
where p.nome like 'Sandro%'

--15.Encontre o RA, nome e média das notas dos alunos que cursaram todas as matérias lecionadas por
--professores de Mogi Mirim

select a.ra, a.nome, avg(h.nota) as 'Media'
from alunos a
inner join historico h on a.ra = h.ra
inner join professor p on p.codigoprofessor = h.codigoprofessor
where p.cidade = 'Mogi Mirim'
group by a.ra, a.nome

--16.Apresente o número de alunos que fizeram Banco de dados e Estrutura de dados em 2020 no primeiro semestre

select count(distinct h.ra)
from historico h
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
where (d.disciplina = 'Banco de dados' or d.disciplina = 'Estrutura de dados') and 
h.ano = 2020 and semestre = 1

--17.Apresente a média de notas por disciplina. Ordenar o resultado por média decrescente

select d.disciplina, avg(h.nota) as 'Media'
from disciplina d
inner join historico h on h.codigodisciplina = d.codigodisciplina
group by d.disciplina
order by Media desc

--18.Apresentar o nome do aluno, cidade, código das disciplinas e nome da disciplina onde os alunos tiveram nota
--superior a 5 no 1º semestre de 2020. Ordenar o resultado por nome da disciplina.

select a.nome, a.cidade, d.codigodisciplina, d.disciplina
from alunos a
inner join historico h on h.ra = a.ra
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
where h.nota > 5 and h.semestre = 1 and h.ano = 2020
order by d.disciplina

--19. Apresente o histórico escolar do aluno de nome Alex. A consulta deve apresentar seu RA, nome, a lista de 
--disciplinas que ele já cursou contendo código e nome da disciplina, faltas, nota, ano e semestre 

select a.ra, a.nome, d.codigodisciplina, d.disciplina, h.faltas, h.nota, h.ano, h.semestre
from alunos a
inner join historico h on h.ra = a.ra
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
where a.nome = 'Alex'

--20.Apresente a quantidade semestre que o aluno "José da Silva" cursou a disciplina Banco de dados

select count(h.semestre)
from historico h
inner join alunos a on a.ra = h.ra
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
where a.nome = 'José da Silva' and d.disciplina = 'Banco de dados'

--21.Apresentar a quantidade de alunos que cursaram a disciplina de Banco de dados em 2024 e 2025

select count(distinct a.ra)
from alunos a
inner join historico h on h.ra = a.ra
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
where d.disciplina = 'Banco de dados' and (h.ano = 2024 or h.ano = 2025)

--22.Insira todos os alunos da disciplina Banco de dados em 2025 que tiveram nota > 5, cursando a disciplina
--Tópicos em Banco de dados em 2026 com o mesmo professor, mas com frequência e notas desconhecidas (nulo)

insert into historico (ra, codigodisciplina, codigoprofessor, semestre, faltas, nota, ano)
select 
	h.ra, 
	(select codigodisciplina from disciplina where disciplina = 'Tópicos em Banco de dados'),
	h.codigoprofessor, 
	1, 
	null, 
	null, 
	2026
from historico h
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
where d.disciplina = 'Banco de dados' and h.ano = 2025 and h.nota > 5;

--23.Altere as notas dos alunos de Banco de dados em 2020 com o professor Sandro através da seguinte regra:
--A: notas entre 4.0 e 5.0 devem ser alteradas para 4.0
--B: notas entre 5.0 e 9.0 terão acréscimo de 0.5
--C: notas acima de 9.5, inclusive, ficarão com 10.0

update h set h.nota = case
		when (h.nota) >4.0 and (h.nota) <5.0 then 4.0
		when (h.nota) >5.0 and (h.nota) <9.0 then h.nota + 0.5
		when (h.nota) >=9.5 then 10.0
		else h.nota
		end
from historico h
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
inner join professor p on p.codigoprofessor = h.codigoprofessor
where d.disciplina = 'Banco de dados' and h.ano = 2020 and p.nome = 'Sandro'

--24.Apresente uma consulta com o nome do aluno, nome da disciplina, faltas, notas e uma informação de "reprovado"
--ou "aprovado" com base em sua nota. Nota superior ou igual a 7.0 deve considerar o resultado de "aprovado" e
--caso contrário, "reprovado"

select a.nome, d.disciplina, h.faltas, h.nota,
	case when (h.nota) >=7.0 then 'Aprovado'
		else 'Reprovado'
		end as 'Situacao'
from historico h
inner join alunos a on a.ra = h.ra
inner join disciplina d on d.codigodisciplina = h.codigodisciplina

--25.Apresente como resultado a média dos alunos por disciplina somente dos alunos que foram reprovados, ou seja,
--apresentem média inferior a 5.0

select a.nome, d.disciplina, avg(h.nota) as 'Media'
from historico h
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
inner join alunos a on a.ra = h.ra
group by a.nome, d.disciplina
having avg(h.nota) < 5.0

--26.Apresente o comando SQL necessário para acrescentar 0.5 pontos a todas as notas da disciplina de banco
--de dados cadastrado no banco, independente do aluno

update h set h.nota = 
	case when (h.nota + 0.5) > 10.0 then 10.0
	else h.nota + 0.5
	end
from historico h
inner join disciplina d on d.codigodisciplina = h.codigodisciplina
where d.disciplina = 'Banco de dados'


--27.Considere a necessidade de normalizar o banco de dados. Observa-se que o campo "cidade" na tabela ALUNOS
--não atende às formas normais. Desta forma, apresentar quais comandos Sql devem ser apresentados na sequência
--com objetivo de:
--a)Criar uma tabela nova denominada CIDADE e transferir o campo "cidade" da tabela Alunos para esta nova
--tabela sem repetir as informações dos registros
select distinct cidade into cidade
from alunos

select * from cidade

--b)Criar uma chave primária identity para esta nova tabela
alter table cidade add codigocidade int not null identity(1,1), primary key (codigocidade)

--c)Criar um campo chave estrangeira na tabela Alunos e relacionar com a chave primária da tabela CIDADE
alter table alunos add codigocidade int, foreign key (codigocidade) references cidade(codigocidade)

--d)Preencher o campo de chave estrangeira da tabela Alunos com o código novo da tabela de CIDADE levando
--em consideração o conteúdo das informações do campo cidade da tabela Alunos
update alunos set codigocidade = (select codigocidade from cidade where cidade.cidade = alunos.cidade)

--e)Excluir o campo cidade da tabela aluno
alter table alunos drop column cidade

select * from alunos

--28.Criar uma view com objetivo de apresentar o nome do aluno, disciplina que ele esta matriculado, nome do
--professor, nota, quantidade de falta e uma coluna com o status aprovado ou reprovado dependendo da sua
--nota. Para nota superior a 6.0, aprovado, se não reprovado.

create view apresentacao as
	select a.nome as 'Aluno', d.disciplina, p.nome as 'Professor', h.nota, h.faltas,
		case when h.nota > 6.0 then 'Aprovado' else 'Reprovado'
		end as 'Status'
	from alunos a
	inner join historico h on h.ra = a.ra
	inner join disciplina d on d.codigodisciplina = h.codigodisciplina
	inner join professor p on p.codigoprofessor = h.codigoprofessor

select * from apresentacao

--29.Elaborar uma procedure implementando while com objetivo de inserir registros em uma tabela de projeção
--(tabela deve ser criada com os campos seq(identity), ano, mes, valor). A procedure deverá receber os
--parâmetros do mes e ano atual e fazer uma projeção de valores futuros levando em consideração a média de
--faltas dos alunos para todas as disciplinas. Para isso deve inserir os registros na tabela criada, utilizar
--para o cálculo da projeção um valor médio acrescido de 2% ao mês.

create table projecao (seq int not null identity(1,1), ano int, mes int, valor float)

create procedure calculo
	@mes int,
	@ano int
as begin
	declare @media float
	declare @contador int

	select @media = avg(faltas * 1.0) from historico
	set @contador = 1

	while @contador <= 12
	begin
		set @mes = @mes + 1
		if @mes > 12
		begin
			set @mes = 1
			set @ano = @ano + 1
		end

		set @media = @media * 1.02
		insert into projecao values (@ano, @mes, @media)

		set @contador = @contador + 1
	end
end

exec calculo 11, 2026

select * from projecao
