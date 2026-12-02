-- EXERCÍCIO 1: TABELA ATLETA

create database sprint1;

use sprint1;

create table Atleta(
	idAtleta int not null primary key,
    nome varchar(40),
    modalidade varchar(40),
    qtdMedalha int
);

insert into Atleta (idAtleta, nome, modalidade, qtdMedalha) 
values 
	(1, "Lucas", "Natação", 0), 
	(2, "Guilherme", "Basquete", 3), 
	(3, "Luiz", "Tiro ao alvo", 1),
    (4, "Marcos", "Basquete", 6),
    (5, "Antônio", "Natação", 2),
    (6, "Samantha", "Natação", 3),
    (7, "Lara", "Tiro ao alvo", 0)
;

select * from Atleta;

select nome, qtdMedalha from Atleta;

select * from Atleta where modalidade = "Basquete";

select * from Atleta order by modalidade;

select * from Atleta order by qtdMedalha desc;

select * from Atleta where nome like "%s%";

select * from Atleta where nome like "l%";

select * from Atleta where nome like "%o";

select * from Atleta where nome like "%r_";

drop table Atleta;

-- EXERCÍCIO 2: TABELA MUSICA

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

-- b) Exibir apenas os títulos e os artistas das músicas:
select titulo, artista from Musica;

-- c) Exibir apenas os dados das músicas de um determinado gênero:
select * from Musica where genero = 'Rock';

-- d) Exibir apenas os dados das músicas de um determinado artista:
select * from Musica where artista = 'Ed Sheeran';

-- e) Exibir os dados da tabela ordenados pelo título da música:
select * from Musica order by titulo asc;

-- f) Exibir os dados da tabela ordenados pelo artista em ordem decrescente:
select * from Musica order by artista desc;

-- g) Exibir os dados da tabela das músicas cujo título comece com uma determinada letra:
select * from Musica where titulo like 'S%';

-- h) Exibir os dados da tabela das músicas cujo artista termine com uma determinada letra:
select * from Musica where artista like '%k';

-- i) Exibir os dados da tabela das músicas cujo gênero tenha como segunda letra uma determinada letra:
select * from Musica where genero like '_o%';

-- j) Exibir os dados da tabela das músicas cujo título tenha como penúltima letra uma determinada letra:
select * from Musica where titulo like '%e_';

-- k) Elimine a tabela:
drop table Musica;

-- EXERCÍCIO 3: TABELA FILME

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

-- • Exibir apenas os títulos e os diretores dos filmes:
select titulo, diretor from Filme;

-- • Exibir apenas os dados dos filmes de um determinado gênero:
select * from Filme where genero = 'Ficção Científica';

-- • Exibir apenas os dados dos filmes de um determinado diretor:
select * from Filme where diretor = 'Quentin Tarantino';

-- • Exibir os dados da tabela ordenados pelo título do filme:
select * from Filme order by titulo asc;

-- • Exibir os dados da tabela ordenados pelo diretor em ordem decrescente:
select * from Filme order by diretor desc;

-- • Exibir os dados da tabela dos filmes cujo título comece com uma determinada letra:
select * from Filme where titulo like 'I%';

-- • Exibir os dados da tabela dos filmes cujo diretor termine com uma determinada letra:
select * from Filme where diretor like '%n';

-- • Exibir os dados da tabela dos filmes cujo gênero tenha como segunda letra uma determinada letra:
select * from Filme where genero like '_u%';

-- • Exibir os dados da tabela dos filmes cujo título tenha como penúltima letra uma determinada letra:
select * from Filme where titulo like '%d_';

-- • Elimine a tabela:
drop table Filme;

-- EXERCÍCIO 4: TABELA PROFESSOR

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

-- b) Exibir apenas as especialidades dos professores:
select especialidade from Professor;

-- c) Exibir apenas os dados dos professores de uma determinada especialidade:
select * from Professor where especialidade = 'Banco de Dados';

-- d) Exibir os dados da tabela ordenados pelo nome do professor:
select * from Professor order by nome asc;

-- e) Exibir os dados da tabela ordenados pela data de nascimento do professor em ordem decrescente:
select * from Professor order by dtNasc desc;

-- f) Exibir os dados da tabela dos professores cujo nome comece com uma determinada letra:
select * from Professor where nome like 'C%';

-- g) Exibir os dados da tabela dos professores cujo nome termine com uma determinada letra:
select * from Professor where nome like '%a';

-- h) Exibir os dados da tabela dos professores cujo nome tenha como segunda letra uma determinada letra:
select * from Professor where nome like '_a%';

-- i) Exibir os dados da tabela dos professores cujo nome tenha como penúltima letra uma determinada letra:
select * from Professor where nome like '%a_';

-- j) Elimine a tabela:
drop table Professor;

-- EXERCÍCIO 5: TABELA JOGO

use sprint1;

create table Jogo (
    idJogo int primary key auto_increment,
    nome varchar(50),
    comentario varchar(200),
    ranking int
);

insert into Jogo (nome, comentario, ranking) values
    ('Minecraft', 'Jogo sandbox focado em criatividade e sobrevivência', 1),
    ('The Witcher 3', 'RPG de mundo aberto com história envolvente', 2),
    ('God of War', 'Excelente narrativa mitológica e combate dinâmico', 3),
    ('Valorant', 'Jogo de tiro tático em primeira pessoa competitivo', 4),
    ('Elden Ring', 'Desafiador e com exploração profunda', 5);

-- a) Exibir todos os dados da tabela:
select * from Jogo;

-- b) Exibir apenas os nomes dos jogos:
select nome from Jogo;

-- c) Exibir apenas o comentário de um determinado jogo:
select comentario from Jogo where nome = 'God of War';

-- d) Exibir os dados da tabela ordenados pelo nome do jogo:
select * from Jogo order by nome asc;

-- e) Exibir os dados da tabela ordenados pelo ranking em ordem decrescente:
select * from Jogo order by ranking desc;

-- f) Exibir os dados da tabela dos jogos cujo nome comece com uma determinada letra:
select * from Jogo where nome like 'M%';

-- g) Exibir os dados da tabela dos jogos cujo nome termine com uma determinada letra:
select * from Jogo where nome like '%t';

-- h) Exibir os dados da tabela dos jogos cujo nome tenha como segunda letra uma determinada letra:
select * from Jogo where nome like '_i%';

-- i) Exibir os dados da tabela dos jogos cujo nome tenha como penúltima letra uma determinada letra:
select * from Jogo where nome like '%f_';

-- j) Exibir os dados da tabela dos jogos cujo nome seja diferente de Minecraft:
select * from Jogo where nome != 'Minecraft';

-- k) Elimine a tabela:
drop table Jogo;