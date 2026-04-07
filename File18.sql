create database aula_2403;

use aula_2403;

create table funcionario (
  id int not null auto_increment primary key,
  cargo varchar(45) not null,
  nome varchar(45) not null,
  data_nascimento date not null,
  fk_chefe int,
  constraint fk_funcionario_funcionario foreign key (fk_chefe) references funcionario(id)
);

insert into funcionario (cargo, nome, data_nascimento, fk_chefe) values
	('Presidente','Alessandro','1980-01-01', null),
    ('Diretor','Vera','1980-01-01', 1),
    ('Diretor','Gerson','1980-01-01', 2),
    ('Coordenador','Alex','1980-01-01', 3),
    ('Professor','Marcelo','1980-01-01', 4)
;

select * from funcionario;

-- INNER JOIN
select f.nome as 'Nome do Funcionário', f.cargo as 'Cargo do Funcionário', c.nome as 'Nome do Chefe do Funcionário' 
from funcionario f inner join funcionario c on f.fk_chefe = c.id;

-- LEFT JOIN
select f.nome as 'Nome do Funcionário', f.cargo as 'Cargo do Funcionário', c.nome as 'Nome do Chefe do Funcionário' 
from funcionario f left join funcionario c on f.fk_chefe = c.id;

select f.nome as 'Nome do Funcionário', f.cargo as 'Cargo do Funcionário', c.nome as 'Nome do Chefe do Funcionário' 
from funcionario f left join funcionario c on f.fk_chefe = c.id where c.id is null;

-- RIGHT JOIN
select f.nome as 'Nome do Funcionário', f.cargo as 'Cargo do Funcionário', c.nome as 'Nome do Chefe do Funcionário' 
from funcionario f right join funcionario c on f.fk_chefe = c.id;

select f.nome as 'Nome do Funcionário', f.cargo as 'Cargo do Funcionário', c.nome as 'Nome do Chefe do Funcionário' 
from funcionario f right join funcionario c on f.fk_chefe = c.id where f.id is null;

-- FULL OUTER JOIN
select f.nome as 'Nome do Funcionário', f.cargo as 'Cargo do Funcionário', c.nome as 'Nome do Chefe do Funcionário' 
from funcionario f left join funcionario c on f.fk_chefe = c.id is null
union
select f.nome as 'Nome do Funcionário', f.cargo as 'Cargo do Funcionário', c.nome as 'Nome do Chefe do Funcionário' 
from funcionario f right join funcionario c on f.fk_chefe = c.id is null;
