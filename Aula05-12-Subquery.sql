create database subquerie;

use subquerie;

create table cliente
(
	id int not null,
    nome varchar(100) not null,
    idade int,
	primary key(id)
);

insert into cliente(id, nome, idade)
values (1,'João', 30),
       (2, 'Maria', 35),
       (3, 'Pedro', 28),
       (4, 'Ana', 42),
       (5, 'Luiza', 25),
	   (6, 'Joaquin', 55);
       
create table produto
(
	id int not null,
    nome varchar(100) not null,
    tipo  varchar(20) not null,
    preco decimal(10,2),
	primary key(id)
);
       
insert into produto(id, nome,tipo, preco)       
values (1, 'Camiseta', 'Roupa', 29.99),
		(2, 'Calça', 'Roupa', 59.99),
		(3, 'Sapato', 'Calcado', 99.99),
		(4, 'Bolsa', 'Acessorio', 39.99),
		(5, 'Relógio', 'Acessorio', 199.99),
		(6, 'Boné', 'Acessorio',19.99),
		(7, 'Vestido','Roupa', 79.99),
		(8, 'Meia', 'Calcado', 9.99),
		(9, 'Óculos', 'Acessorio', 49.99),
		(10, 'Jaqueta', 'Roupa', 89.99),
        (11, 'Camisa Social', 'Roupa', 289.00);


create table vendas
(
	id int not null,
    fkcliente  int not null,
    fkproduto  int not null,
    quantidade  decimal(10,3) not null,
	primary key(id),
    constraint ven_cli foreign key (fkcliente) references cliente(id),
    constraint ven_pro foreign key (fkproduto) references produto(id)
);

insert into vendas(id, fkcliente, fkproduto, quantidade)
values (1, 1  , 2  , 1),
		(2, 3  , 5  , 2),
		(3, 2  , 9  , 3),
		(4, 5  , 7  , 1),
		(5, 4  , 1  , 2),
		(6, 1  , 3  , 1),
		(7, 3  , 4  , 2),
		(8, 2  , 8  , 1),
		(9, 5  , 6  , 3),
		(10 , 4  , 10 , 1);
	
set @vl_medio = (select round(avg(preco),2) from produto);

select @vl_medio;
        
select * from produto where preco > @vl_medio;
select * from produto where preco > (select round((avg(preco)),2) from produto);

insert into produto(id, nome,tipo, preco)       
values (15, 'Camiseta-1', 'Roupa', 129.99),
		(16, 'Calça-1', 'Roupa', 159.99),
		(17, 'Sapato-1', 'Calcado', 199.99);
        
select * from produto where id > (select max(fkproduto) from vendas);
select * from produto where id not in (select fkproduto from vendas group by fkproduto);

select * from produto PRO where exists (select fkproduto from vendas VEN where VEN.fkproduto = PRO.id);
select PRO.* from produto PRO inner join vendas VEN on VEN.fkproduto = PRO.id;

select * from produto PRO where not exists (select fkproduto from vendas VEN where VEN.fkproduto = PRO.id);

select * from produto PRO where exists (select 1 from vendas VEN where VEN.fkproduto = PRO.id);

select PRO.id, PRO.nome,
	case 
		when VEN.fkproduto is not null then 1
		else null 
	end fkproduto
from produto PRO
left join vendas VEN on VEN.fkproduto = PRO.id;

select id, nome, preco, (select round(avg(preco),2) from produto) preco_médio from produto;

create view vw_produto as select id, nome, preco, (select round(sum(quantidade * vl_unitario),2) from vendas) valor_venda from produto;

alter table vendas add vl_unitario decimal(15,2);

update vendas VEN inner join produto PRO on PRO.id = VEN.fkproduto set VEN.vl_unitario = PRO.preco;

select fkproduto,
	(quantidade * vl_unitario) venda_produto,
    (select round(sum(quantidade * vl_unitario),2) 
    from vendas VEN1 
    inner join produto PRO1 on PRO1.id = VEN1.fkproduto
    where PRO1.tipo = PRO.tipo) venda_total_tipo
from vendas VEN
inner join produto PRO on PRO.id = VEN.fkproduto;

select * from vw_produto;

create view vw_vendas as select PRO.id, nome, 
	round(((VEN.quantidade * VEN.vl_unitario) / valor_venda),4) p 
    from vw_produto PRO
    inner join vendas VEN on VEN.fkproduto = PRO.id;
    
select * from vw_vendas;

select id,
	nome,
	tipo,
	preco,
	(select avg(preco)
from produto med
where med.tipo = pro.tipo) preco_médio
from produto pro;

select med.id,
	med.nome,
	med.preco,
	case 
		when med.preco - med.preco_medio > 0 then 'Acima da Media'
		else 'Abaixo da Media'
	end as comparativo
from (select id,
	nome,
	preco,
	(select avg(preco) from produto) preco_medio
from produto ) as med;

select pro.id,
	pro.nome,
	pro.preco,
	ven.vendas
from produto pro
inner join (select prod.id as id_produto,
	sum(prod.preco * vend.quantidade) vendas
from produto prod
inner join vendas vend on vend.fkproduto = prod.id
group by prod.id
order by vendas desc limit 2) ven
on ven.id_produto = pro.id;

select tipo, sum(preco) soma_valor_tipo
from produto
group by tipo
having sum(preco) > (select avg(preco) from produto);