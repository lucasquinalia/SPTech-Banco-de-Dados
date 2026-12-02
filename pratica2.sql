create database sprint1;

use sprint1;

-- 1. TABELA ATLETA

-- • Criar a tabela chamada Atleta para conter os dados: idAtleta (int e chave primária da tabela), nome (varchar, tamanho 40), modalidade (varchar, tamanho 40), qtdMedalha (int, representando a quantidade de medalhas que o atleta possui)
create table Atleta (
	idAtleta int primary key auto_increment,
    nome varchar(40),
    modalidade varchar(40),
    qtdMedalha int
);

-- • Inserir dados na tabela, procurando colocar mais de um atleta para cada modalidade e pelo menos 5 atletas.
insert into Atleta (nome, modalidade, qtdMedatlha) values (
	("Lucas", "Natação", 3),
    ("Marcos", "Basquete", 0),
    ("João", "Natação", 2),
    ("Murilo", "Skate", 6),
    ("Yuri", "Basquete", 1)
);

-- Escreva e execute os comandos para:
-- • Exibir todos os dados da tabela.
select * from Atleta;

-- • Atualizar a quantidade de medalhas do atleta com id=1;
update Atleta set qtdMedalha = 4 where idAtleta = 1;

-- • Atualizar a quantidade de medalhas do atleta com id=2 e com o id=3;
update Atleta set qtdMedalha = 2 where idAtleta in (2,3);

-- • Atualizar o nome do atleta com o id=4;
update Atleta set nome = "Joana" where idAtleta = 4;

-- • Adicionar o campo dtNasc na tabela, com a data de nascimento dos atletas, tipo date;
alter table Atleta add column dtNasc date;

-- • Atualizar a data de nascimento de todos os atletas;
update Atleta set dtNasc = current_date();

-- • Excluir o atleta com o id=5;
delete from Atleta where idAtleta = 5;

-- • Exibir os atletas onde a modalidade é diferente de natação;
select * from Atleta where modalidade != "Natação";

-- Exibir os dados dos atletas que têm a quantidade de medalhas maior ou igual a 3:
select * from Atleta where qtdMedalha >= 3;

-- Modificar o campo modalidade do tamanho 40 para o tamanho 60:
alter table Atleta modify column modalidade varchar(60);

-- Descrever os campos da tabela mostrando a atualização do campo modalidade:
describe Atleta;

-- Limpar os dados da tabela:
truncate table Atleta;

-- 2. TABELA MUSICA

use sprint1;

create table Musica (
    idMusica int primary key auto_increment,
    titulo varchar(40),
    artista varchar(40),
    genero varchar(40)
);

insert into Musica (titulo, artista, genero) values
    ('Shape of You', 'Ed Sheeran', 'Pop'),
    ('Perfect', 'Ed Sheeran', 'Pop'),
    ('Photograph', 'Ed Sheeran', 'Pop'),
    ('Numb', 'Linkin Park', 'Rock'),
    ('In the End', 'Linkin Park', 'Rock'),
    ('Faded', 'Alan Walker', 'Eletrônica'),
    ('Alone', 'Alan Walker', 'Eletrônica');

-- a) Exibir todos os dados da tabela:
select * from Musica;

-- b) Adicionar o campo curtidas do tipo int na tabela:
alter table Musica add column curtidas int;

-- c) Atualizar o campo curtidas de todas as músicas inseridas:
update Musica set curtidas = 15 where idMusica in (1, 4);
update Musica set curtidas = 25 where idMusica in (2, 3, 5);
update Musica set curtidas = 30 where idMusica in (6, 7);

-- d) Modificar o campo artista do tamanho 40 para o tamanho 80:
alter table Musica modify column artista varchar(80);

-- e) Atualizar a quantidade de curtidas da música com id=1:
update Musica set curtidas = 50 where idMusica = 1;

-- f) Atualizar a quantidade de curtidas das músicas com id=2 e com o id=3:
update Musica set curtidas = 45 where idMusica in (2, 3);

-- g) Atualizar o nome da música com o id=5:
update Musica set titulo = 'Castle of Glass' where idMusica = 5;

-- h) Excluir a música com o id=4:
delete from Musica where idMusica = 4;

-- i) Exibir as músicas onde o gênero é diferente de funk:
select * from Musica where genero != 'Funk';

-- j) Exibir os dados das músicas que têm curtidas maior ou igual a 20:
select * from Musica where curtidas >= 20;

-- k) Descrever os campos da tabela mostrando a atualização do campo artista:
describe Musica;

-- l) Limpar os dados da tabela:
truncate table Musica;

-- 3. TABELA FILME

use sprint1;

create table Filme (
    idFilme int primary key auto_increment,
    titulo varchar(50),
    genero varchar(40),
    diretor varchar(40)
);

insert into Filme (titulo, genero, diretor) values
    ('A Origem', 'Ficção Científica', 'Christopher Nolan'),
    ('Interestelar', 'Ficção Científica', 'Christopher Nolan'),
    ('O Cavaleiro das Trevas', 'Ação', 'Christopher Nolan'),
    ('Pulp Fiction', 'Crime', 'Quentin Tarantino'),
    ('Kill Bill', 'Ação', 'Quentin Tarantino'),
    ('Ilha do Medo', 'Suspense', 'Martin Scorsese'),
    ('Os Infiltrados', 'Suspense', 'Martin Scorsese');

-- • Exibir todos os dados da tabela:
select * from Filme;

-- • Adicionar o campo protagonista do tipo varchar(50) na tabela:
alter table Filme add column protagonista varchar(50);

-- • Atualizar o campo protagonista de todos os filmes inseridos:
update Filme set protagonista = 'Leonardo DiCaprio' where idFilme in (1, 6, 7);
update Filme set protagonista = 'Matthew McConaughey' where idFilme = 2;
update Filme set protagonista = 'Christian Bale' where idFilme = 3;
update Filme set protagonista = 'John Travolta' where idFilme = 4;
update Filme set protagonista = 'Uma Thurman' where idFilme = 5;

-- • Modificar o campo diretor do tamanho 40 para o tamanho 150:
alter table Filme modify column diretor varchar(150);

-- • Atualizar o diretor do filme com id=5:
update Filme set diretor = 'Quentin J. Tarantino' where idFilme = 5;

-- • Atualizar o diretor dos filmes com id=2 e com o id=7:
update Filme set diretor = 'Diretor Atualizado' where idFilme in (2, 7);

-- • Atualizar o título do filme com o id=6:
update Filme set titulo = 'Shutter Island' where idFilme = 6;

-- • Excluir o filme com o id=3:
delete from Filme where idFilme = 3;

-- • Exibir os filmes em que o gênero é diferente de drama:
select * from Filme where genero != 'Drama';

-- • Exibir os dados dos filmes que o gênero é igual a ‘suspense’:
select * from Filme where genero = 'Suspense';

-- • Descrever os campos da tabela mostrando a atualização do campo protagonista e diretor:
describe Filme;

-- • Limpar os dados da tabela:
truncate table Filme;

-- 4. TABELA PROFESSOR

use sprint1;

create table Professor (
    idProfessor int primary key auto_increment,
    nome varchar(50),
    especialidade varchar(40),
    dtNasc date
);

insert into Professor (nome, especialidade, dtNasc) values
    ('Carlos Silva', 'Banco de Dados', '1980-05-12'),
    ('Ana Souza', 'Banco de Dados', '1985-08-23'),
    ('Marcos Lima', 'Algoritmos', '1979-11-30'),
    ('Fernanda Rocha', 'Algoritmos', '1990-02-14'),
    ('Roberto Dias', 'Redes', '1975-07-09'),
    ('Juliana Mendes', 'Engenharia de Software', '1988-12-01');

-- a) Exibir todos os dados da tabela:
select * from Professor;

-- b) Adicionar o campo funcao com validação dos valores permitidos:
alter table Professor add column funcao varchar(50) 
check (funcao in ('monitor', 'assistente', 'titular'));

-- c) Atualizar os professores inseridos e suas respectivas funções:
update Professor set funcao = 'titular' where idProfessor in (1, 3);
update Professor set funcao = 'assistente' where idProfessor in (2, 5);
update Professor set funcao = 'monitor' where idProfessor in (4, 6);

-- d) Inserir um novo professor:
insert into Professor (nome, especialidade, dtNasc, funcao) 
values ('Patrícia Abravanel', 'Design Gráfico', '1992-04-18', 'assistente');

-- e) Excluir o professor onde o idProfessor é igual a 5:
delete from Professor where idProfessor = 5;

-- f) Exibir apenas os nomes dos professores titulares:
select nome from Professor where funcao = 'titular';

-- g) Exibir apenas as especialidades e as datas de nascimento dos professores monitores:
select especialidade, dtNasc from Professor where funcao = 'monitor';

-- h) Atualizar a data de nascimento do idProfessor igual a 3:
update Professor set dtNasc = '1982-01-15' where idProfessor = 3;

-- i) Limpar a tabela Professor:
truncate table Professor;

-- 5. TABELA CURSO

use sprint1;

create table Curso (
    idCurso int primary key auto_increment,
    nome varchar(50),
    sigla varchar(3),
    coordenador varchar(50)
);

insert into Curso (nome, sigla, coordenador) values
    ('Análise e Desenvolvimento de Sistemas', 'ADS', 'Gerson'),
    ('Ciência da Computação', 'CCO', 'Alexandre'),
    ('Sistemas de Informação', 'SIS', 'Célia');

-- a) Exibir todos os dados da tabela:
select * from Curso;

-- b) Exibir apenas os coordenadores dos cursos:
select coordenador from Curso;

-- c) Exibir apenas os dados dos cursos de uma determinada sigla:
select * from Curso where sigla = 'ADS';

-- d) Exibir os dados da tabela ordenados pelo nome do curso:
select * from Curso order by nome asc;

-- e) Exibir os dados da tabela ordenados pelo nome do coordenador em ordem decrescente:
select * from Curso order by coordenador desc;

-- f) Exibir os dados da tabela dos cursos cujo nome comece com uma determinada letra:
select * from Curso where nome like 'A%';

-- g) Exibir os dados da tabela dos cursos cujo nome termine com uma determinada letra:
select * from Curso where nome like '%s';

-- h) Exibir os dados da tabela dos cursos cujo nome tenha como segunda letra uma determinada letra:
select * from Curso where nome like '_n%';

-- i) Exibir os dados da tabela dos cursos cujo nome tenha como penúltima letra uma determinada letra:
select * from Curso where nome like '%a_';

-- j) Elimine a tabela:
drop table Curso;

-- 6. TABELA REVISTA

use sprint1;

create table Revista (
    idRevista int primary key auto_increment,
    nome varchar(40),
    categoria varchar(30)
) auto_increment = 1;

-- • Inserir 4 registros na tabela sem informar a categoria:
insert into Revista (nome) values
    ('Veja'),
    ('Isto É'),
    ('Época'),
    ('Quatro Rodas');

-- • Exibir todos os dados da tabela:
select * from Revista;

-- • Atualize os dados das categorias das 3 primeiras revistas:
update Revista set categoria = 'Notícias' where idRevista = 1;
update Revista set categoria = 'Informação' where idRevista = 2;
update Revista set categoria = 'Atualidades' where idRevista = 3;

-- Exibir os dados para verificar a atualização:
select * from Revista;

-- • Insira mais 3 registros completos:
insert into Revista (nome, categoria) values
    ('Claudia', 'Moda e Estilo'),
    ('Superinteressante', 'Ciência e Cultura'),
    ('Autoesporte', 'Automobilismo');

-- • Exibir novamente os dados da tabela:
select * from Revista;

-- • Exibir a descrição da estrutura da tabela:
describe Revista;

-- • Alterar a tabela para que a coluna categoria possa ter no máximo 40 caracteres:
alter table Revista modify column categoria varchar(40);

-- • Exibir novamente a descrição da estrutura da tabela:
describe Revista;

-- • Acrescentar a coluna periodicidade à tabela:
alter table Revista add column periodicidade varchar(15);

-- • Exibir os dados da tabela:
select * from Revista;

-- • Excluir a coluna periodicidade da tabela:
alter table Revista drop column periodicidade;

-- 7. TABELA CARRO

use sprint1;

create table Carro (
    idCarro int primary key auto_increment,
    nome varchar(40),
    placa char(7)
) auto_increment = 1000;

-- • Inserir 4 registros na tabela:
insert into Carro (nome, placa) values
    ('Gol', 'ABC1D23'),
    ('Fusca', 'XYZ9A87'),
    ('Onix', 'BRA2E19'),
    ('HB20', 'KLP4F56');

-- • Exibir todos os dados da tabela:
select * from Carro;

-- • Insira mais 3 registros sem a placa dos carros:
insert into Carro (nome) values
    ('Corolla'),
    ('Civic'),
    ('Cruze');

-- • Exibir novamente os dados da tabela:
select * from Carro;

-- • Exibir a descrição da estrutura da tabela:
describe Carro;

-- • Alterar a tabela para que a coluna nome possa ter no máximo 28 caracteres:
alter table Carro modify column nome varchar(28);

-- • Exibir novamente a descrição da estrutura da tabela:
describe Carro;

-- • Acrescentar a coluna ano à tabela, que é char(4):
alter table Carro add column ano char(4);

-- • Atualizar todos os dados nulos da tabela:
update Carro set placa = 'ZZZ9999' where placa is null;
update Carro set ano = '2024' where ano is null;