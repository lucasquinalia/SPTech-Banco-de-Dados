create database aula1703;

use aula1703;

create table empresa (
	id int primary key,
    nome varchar(45)
);

create table aluno (
	ra int primary key,
    nome varchar(45),
    email varchar(45),
	fkempresa int,
    constraint fkempresa_aluno foreign key (fkempresa) references empresa(id)
);

create table representante1 (
	id int primary key,
    nome varchar(45),
    fkempresa int unique,
    constraint fkempresa_representante1 foreign key (fkempresa) references empresa(id)
);

create table representante2 (
    nome varchar(45),
    fkempresa int primary key,
    constraint fkempresa_representante2 foreign key (fkempresa) references empresa(id)
);

create table representante3 (
	contador int,
    nome varchar(45),
    fkempresa int,
    constraint fkempresa_representante3 foreign key (fkempresa) references empresa(id),
    primary key (fkempresa, contador)
);