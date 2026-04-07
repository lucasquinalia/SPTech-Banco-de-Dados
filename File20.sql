create database if not exists sprint2;

use sprint2;

create table cliente(
id  int not null auto_increment,
nome   varchar(100),
primary key(id));

create table produto(
id int not null auto_increment,
nome   varchar(100),
preco_unitario  decimal(10,2),
data_fabricacao   date,
primary key(id));

create table pedido(
id   int not null auto_increment,
data_pedido   date,
fkcliente     int,
primary key(id),
foreign key (fkcliente) references cliente(id)) auto_increment=1000;

create table pedido_item(
fkpedido    int not null,
fkproduto   int not null,
quantidade  decimal(10,3),
valor_unitario  decimal(10,2),
primary key(fkpedido, fkproduto),
foreign key(fkpedido) references pedido(id),
foreign key(fkproduto) references produto(id));


INSERT INTO cliente (nome) VALUES
		('Empresa ABC LTDA'),
		('Companhia XYZ S.A.'),
		('Serviços de Tecnologia EFG Ltda.'),
		('Comércio de Alimentos GHI Ltda.'),
		('Transportadora JKL S.A.'),
		('Consultoria MNO LTDA'),
		('Fabricação de Produtos PQR S.A.'),
		('Agropecuária STU LTDA'),
		('Indústria de Cosméticos VWX S.A.'),
		('Construtora YZ Ltda.');
        
INSERT INTO produto (nome, preco_unitario, data_fabricacao) VALUES
	('Tênis de Skate', 129.99, '2026-03-01'),
	('Camiseta Estampada', 49.99, '2026-01-01'),
	('Boné de Marca', 39.99, '2026-01-01'),
	('Celular Gamer', 999.99, '2026-02-01'),
	('Fone de Ouvido Bluetooth', 79.99, '2026-01-01'),
	('Mochila Escolar com Estampa', 69.99, '2026-03-01'),
	('Skate Completo', 149.99, '2026-02-01'),
	('Calça Jeans Rasgada', 79.99, '2026-03-01'),
	('Sneakers de Marca', 89.99, '2026-01-11'),
	('Pulseira Inteligente', 59.99, '2026-03-01');     
  
INSERT INTO pedido (data_pedido, fkcliente) VALUES
	('2024-04-01', 1),
	('2024-04-02', 2),
	('2024-04-03', 3),
	('2024-04-04', 4),
	('2024-04-05', 5),
	('2024-04-06', 6);    

INSERT INTO pedido_item (fkpedido, fkproduto, quantidade, valor_unitario) VALUES
		(1000, 1, 2, 129.99), 
		(1000, 2, 1, 49.99),  
		(1001, 4, 1, 999.99), 
		(1001, 5, 1, 79.99),  
		(1002, 7, 1, 149.99),
		(1002, 8, 1, 79.99),
		(1003, 9, 1, 89.99),
		(1003, 10, 1, 59.99),
		(1004, 2, 2, 49.99),
		(1004, 6, 1, 69.99),
		(1005, 1, 1, 129.99),
		(1005, 4, 1, 999.99);
        
alter table cliente add fkMatriz int;

alter table cliente add constraint fk_cliente foreign key (fkMatriz)
     references cliente(id);
     
update cliente set fkMatriz = 4 where id = 5;
update cliente set fkMatriz = 2 where id >= 8;

/*
1º) Listar o nome do cliente, nro do pedido, data do pedido, nome do produto, quantidade, 
valor unitário e valor total do item, valor total exibido com 2 casas decimais apenas
*/
select cl.nome, pd.id, pd.data_pedido, pr.nome, pi.quantidade, pi.valor_unitario, round((pi.quantidade * pi.valor_unitario), 2) as valor_total,
case
	when (datediff(current_date(), pr.data_fabricacao) - 30) > 0 then concat('Produto está vencido há ', datediff(current_date(), pr.data_fabricacao) - 30, ' dias')
    else 'Produto dentro da validade!'
end as 'Validade'
from pedido pd
inner join cliente cl on pd.fkcliente = cl.id
inner join pedido_item pi on pi.fkpedido = pd.id
inner join produto pr on pi.fkproduto = pr.id;

/*
2º) Listar todos os clientes que não fizeram compras
*/
select c.nome, p.id from cliente c left join pedido p on p.fkcliente = c.id where p.fkcliente is null;

/*
3º) Listar produtos que não foram vendidos, ordenados por valor unitário do maior para o menor
*/
select p.id, p.nome, p.preco_unitario 
from produto p left join pedido_item pi on p.id = pi.fkproduto 
where pi.fkproduto is null 
order by p.preco_unitario desc;

/*
4º) Listar todos os clientes, mesmo que não tenham realizado compras e para os que compraram informar os produtos, com valor total do item
*/
select cl.nome, pr.nome, round((pi.valor_unitario * pi.quantidade), 2) as valor_total 
from cliente cl 
left join pedido pd on pd.fkcliente = cl.id
left join pedido_item pi on pi.fkpedido = pd.id
left join produto pr on pr.id = pi.fkproduto;

/*
5º) Listar de todos os clientes e de todos os produtos e retornar ordenado pelos nomes
*/
select nome, 'Cliente' as 'origem' from cliente
union
select nome, 'Produto' as 'origem' from produto
order by 1;

/*
6º) Consultar as filiais que tem pedido de compra
*/
select * from cliente c inner join pedido p on p.fkcliente = c.id where c.fkMatriz is not null;