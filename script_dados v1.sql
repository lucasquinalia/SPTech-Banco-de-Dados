create database venda;
use venda;

create table cliente(
	idcliente int auto_increment,
	nome varchar(45),
	Email varchar(55),
	endereco varchar(45),
	fkindicacao int,
	primary key(idcliente),
	constraint fkindicacao foreign key (fkindicacao) 
    references cliente(idcliente)
 );

create table Produto(
	 idProduto int not null auto_increment,
	 Nome varchar(45),
	 descricao varchar(45),
	 Preco decimal(10,2),
     primary key(idProduto)
)auto_increment=100;
 
create table venda(
	idVenda int auto_increment,
	dtVenda datetime null default now(),
	Total   decimal(10,2),    
	fkcliente int,
    primary key(idVenda),
	constraint fkcliente foreign key (fkcliente) 
        references cliente(idcliente)
 )auto_increment=10;
  
CREATE TABLE Quantidade_Venda (
	fkVenda int ,
	fkProduto int,
	Qtd int,
	precoUnitario decimal(10,2),
	Desconto decimal(10,2),
	constraint pkComposta primary key (fkVenda, fkProduto),
	constraint fkVenda foreign key (fkVenda) 
          references venda(idVenda),
	constraint fkProduto foreign key (fkProduto) references Produto(idProduto)
);
 
insert into cliente (nome, Email, endereco, fkindicacao) 
values ('Marcos','marcos,atlas@sptech.school','Paulista',null),
       ('Rafael','rafa.el@sptech.school','Tatuape',1),
	   ('Sara','sara.silva@sptech.school','Carrão',2),
	   ('Andreia','andreia.santos@sptech.school','Dom Bosco',1);

select * from cliente;

insert into Produto (Nome, descricao, Preco)
values ('dogtown','rodas',129.90),
   	   ('Freedom','truck',219.90),
	   ('Element','shape',119.90);
 
select * from produto;

insert into venda (dtVenda, Total, fkcliente)
values (default, 2, 1), 
	(default, 1, 2),
	(default, 3, 3),
	(default, 1, 4);

select * from venda;

insert into Quantidade_Venda (fkVenda, fkProduto, Qtd, precoUnitario, Desconto)
values (10, 100, 10, 129.90, 0),
       (10, 101, 12, 219.90, 10),
       (11, 102, 14, 119.9, 15.5),
       (12, 101, 16, 219.90, 0),
       (12, 100, 18, 129.90, 10),
       (13, 100, 10, 129.90, 1),
       (13, 101, 12, 219.90, 5),
       (13, 102, 14, 119.9, 0); 
       
-- Tira o negativo de todos os números -> Número absoluto
select abs(-1);

select ceil(4.3);

select floor(4.3);

select round(4.5);

select floor(precoUnitario * Qtd) from Quantidade_Venda;

select round(1.5555555555, 1), round((precoUnitario * Qtd), 0) from Quantidade_Venda;

select round(ceil(floor(abs(-67.67))));

select truncate(123.4567,2);

select sqrt(81);

select round(round(truncate(sqrt(precoUnitario),4),2),1) from Quantidade_Venda;

select power(9,2);

select mod(11,5);

select 11 / 5;

select 0.2 * 5;

select sum(precoUnitario * Qtd) from Quantidade_Venda;

select sum(q.Qtd) from Quantidade_Venda q inner join Produto p on p.idProduto = q.fkProduto where p.Nome = 'dogtown';

select sum(precoUnitario * Qtd) from Quantidade_venda group by fkProduto;

select fkProduto, sum(precoUnitario * Qtd) from Quantidade_venda group by fkProduto;

select p.Nome as Produto, round(sum(q.precoUnitario * q.Qtd)) as Total_venda 
from Quantidade_venda q inner join Produto p on p.idProduto = q.fkProduto group by fkProduto;

select fkvenda, sum(precoUnitario * Qtd) from Quantidade_Venda where fkvenda in (11, 13) group by fkvenda;

insert into venda (dtVenda, Total, fkcliente) values 
	('2026-03-01', 2, 1),
    ('2026-03-01', 1, 2),
    ('2026-03-01', 3, 3),
    ('2026-03-01', 1, 4),
    ('2026-04-01', 2, 1),
    ('2026-04-01', 1, 2),
    ('2026-04-01', 3, 3),
    ('2026-04-01', 1, 4);

select * from Quantidade_Venda;

insert into Quantidade_Venda (fkVenda, fkProduto, Qtd, precoUnitario, Desconto)
select 16 fkVenda, fkProduto, Qtd, precoUnitario, Desconto
from Quantidade_venda
where fkVenda = 10
union
select 20 fkVenda, fkProduto, Qtd, precoUnitario, Desconto
from Quantidade_venda
where fkVenda = 10;

insert into venda (idVenda, dtVenda, Total, fkcliente)
values (10, '2026-04-27 16:19:48', 1, 2.00),
		(11, '2026-04-27 16:19:48', 2, 1.00),
		(12, '2026-04-27 16:19:48', 3, 3.00),
		(13, '2026-04-27 16:19:48', 4, 1.00),
		(14, '2026-03-01 00:00:00', 1, 2.00),
		(15, '2026-03-01 00:00:00', 2, 1.00),
		(16, '2026-03-01 00:00:00', 3, 3.00),
		(17, '2026-03-01 00:00:00', 4, 1.00),
		(18, '2026-02-01 00:00:00', 1, 2.00),
		(19, '2026-02-01 00:00:00', 2, 1.00),
		(20, '2026-02-01 00:00:00', 3, 3.00),
		(21, '2026-02-01 00:00:00', 4, 1.00),
		(25, '2026-04-27 16:19:48', 2, 1.00),
		(26, '2026-04-27 16:19:48', 1, 2.00),
		(27, '2026-04-27 16:19:48', 3, 3.00),
		(28, '2026-04-27 16:19:48', 1, 4.00),
		(29, '2026-03-01 00:00:00', 2, 1.00),
		(30, '2026-03-01 00:00:00', 1, 2.00),
		(31, '2026-03-01 00:00:00', 3, 3.00),
		(32, '2026-03-01 00:00:00', 1, 4.00),
		(33, '2026-02-01 00:00:00', 2, 1.00),
		(34, '2026-02-01 00:00:00', 1, 2.00),
		(35, '2026-02-01 00:00:00', 3, 3.00),
		(36, '2026-02-01 00:00:00', 1, 4.00);
    
insert into quantidade_venda (fkVenda, fkProduto, Qtd, precoUnitario, Desconto)
values (10, 100, 10.000, 129.90, 0.00),
		(10, 101, 12.000, 219.90, 10.00),
		(11, 102, 14.000, 119.90, 15.50),
		(12, 100, 18.000, 129.90, 10.00),
		(12, 101, 16.000, 219.90, 0.00),
		(13, 100, 10.000, 129.90, 1.00),
		(13, 101, 12.000, 219.90, 5.00),
		(13, 102, 14.000, 119.90, 0.00),
		(14, 100, 10.000, 129.90, 0.00),
		(14, 101, 12.000, 219.90, 10.00),
		(15, 102, 14.000, 119.90, 15.50),
		(16, 100, 18.000, 129.90, 10.00),
		(16, 101, 16.000, 219.90, 0.00),
		(17, 100, 10.000, 129.90, 1.00),
		(17, 101, 12.000, 219.90, 5.00),
		(17, 102, 14.000, 119.90, 0.00),
		(18, 100, 10.000, 129.90, 0.00),
		(18, 101, 12.000, 219.90, 10.00),
		(19, 102, 14.000, 119.90, 15.50),
		(20, 100, 18.000, 129.90, 10.00),
		(20, 101, 16.000, 219.90, 0.00),
		(21, 100, 10.000, 129.90, 1.00),
		(21, 101, 12.000, 219.90, 5.00),
		(21, 102, 14.000, 119.90, 0.00),
		(25, 100, 10.000, 129.90, 0.00),
		(25, 101, 12.000, 219.90, 10.00),
		(26, 102, 14.000, 119.90, 15.50),
		(27, 100, 18.000, 129.90, 10.00),
		(27, 101, 16.000, 219.90, 0.00),
		(28, 100, 10.000, 129.90, 1.00),
		(28, 101, 12.000, 219.90, 5.00),
		(28, 102, 14.000, 119.90, 0.00),
		(29, 100, 10.000, 129.90, 0.00),
		(29, 101, 12.000, 219.90, 10.00),
		(30, 102, 14.000, 119.90, 15.50),
		(31, 100, 18.000, 129.90, 10.00),
		(31, 101, 16.000, 219.90, 0.00),
		(32, 100, 10.000, 129.90, 1.00),
		(32, 101, 12.000, 219.90, 5.00),
		(32, 102, 14.000, 119.90, 0.00),
		(33, 100, 10.000, 129.90, 0.00),
		(33, 101, 12.000, 219.90, 10.00),
		(34, 102, 14.000, 119.90, 15.50),
		(35, 100, 18.000, 129.90, 10.00),
		(35, 101, 16.000, 219.90, 0.00),
		(36, 100, 10.000, 129.90, 1.00),
		(36, 101, 12.000, 219.90, 5.00),
		(36, 102, 14.000, 119.90, 0.00);

select count(*) from quantidade_venda;

select month(dtVenda) from venda group by month(dtVenda);

select year(dtVenda) ano, month(dtVenda) mes, sum((Qtd * precoUnitario) - Desconto) total_venda, count(*) qtde
from venda ve
join quantidade_venda qv on qv.fkVenda = ve.idVenda
group by ano, mes
order by ano, mes;

select year(dtVenda) ano, month(dtVenda) mes, avg((Qtd * precoUnitario) - Desconto) total_venda, count(*) qtde
from venda ve
join quantidade_venda qv on qv.fkVenda = ve.idVenda
group by ano, mes
order by ano, mes;

select avg(precoUnitario) from quantidade_venda;

select count(distinct fkProduto) from quantidade_venda;

select fkVenda, 
	avg((Qtd * precoUnitario) - Desconto) venda_media,
    sum((Qtd * precoUnitario) - Desconto) venda_total,
    min((Qtd * precoUnitario) - Desconto) menor_venda,
    max((Qtd * precoUnitario) - Desconto) maior_venda,
    count(*) itens
from quantidade_venda
group by fkVenda;

select min(precoUnitario), max(precoUnitario) from quantidade_venda;

select fkProduto, count(fkproduto) from quantidade_venda group by fkProduto;

select c.nome,
	sum((qv.precoUnitario * qtd) - Desconto) total_venda
from venda v join quantidade_venda qv on v.idVenda = qv.fkVenda 
join cliente c on c.idcliente = v.fkcliente 
where qv.fkProduto in (100, 101)
group by c.nome
having sum((Qtd * precoUnitario) - Desconto) > 33000;

-- where filtra por linhas, por isso having permite funções de grupo

select c.nome,
	sum((qv.precoUnitario * qtd) - Desconto) total_venda
from venda v join quantidade_venda qv on v.idVenda = qv.fkVenda 
join cliente c on c.idcliente = v.fkcliente 
where qv.fkProduto in (100, 101)
group by c.nome
having sum((Qtd * precoUnitario) - Desconto) > 1000
order by total_venda desc limit 2;

select * from venda where dtVenda like '2026-04%';

select * from venda where dtVenda between '2026-04-27' and '2026-04-28';

-- 1. Exiba o total de clientes cadastrados na tabela cliente.


-- 2. Exiba a soma de todos os valores da coluna Total na tabela venda.


-- 3. Exiba a média dos preços unitários de todos os produtos na tabela Produto.


-- 4. Exiba o maior preço encontrado na tabela Produto.


-- 5. Exiba o menor preço encontrado na tabela Produto.


-- 6. Exiba a quantidade total de itens vendidos na tabela Quantidade_Venda.


-- 7. Exiba o maior desconto já aplicado em um item de venda.


-- 8. Exiba a média de descontos concedidos nas vendas.


-- 9. Conte quantos produtos diferentes possuem a palavra 'rodas' na descrição.


-- 10. Exiba a data da venda mais antiga registrada.


-- 11. Exiba o cliente e o valor total gasto por cada um.


-- 12. Exiba o produto e a quantidade total vendida de cada um.


-- 13. Exiba o ID da venda e quantos itens diferentes (produtos) existem em cada venda.


-- 14. Exiba a média de preço unitário cobrado por cada produto vendido.


-- 15. Exiba o total vendido agrupado pelo ano das vendas.


-- 16. Exiba o total vendido agrupado pelo mês das vendas.


-- 17. Exiba quantos clientes foram indicados por cada "padrinho".


-- 18. Exiba o cliente e a maior compra realizada por ele.


-- 19. Exiba o valor total de descontos concedidos por cada produto.


-- 20. Exiba a média de quantidade (Qtd) vendida por cada ID de venda.


-- 21. Exiba o cliente e o total gasto, mas apenas para clientes que gastaram mais de 5.00 no total.


-- 22. Exiba o produto e a quantidade total vendida, apenas para produtos que venderam mais de 30 unidades no total.


-- 23. Exiba o ID da venda e a soma da quantidade de itens, apenas para vendas que possuem mais de 20 itens.


-- 24. Exiba os meses que tiveram um faturamento total superior a 3.00.


-- 25. Exiba o produto e a média de desconto, apenas para produtos onde a média de desconto seja superior a 5.00.


-- 26. Vendas por Mês e Cliente: Exiba o mês da venda, o cliente e o valor total gasto por cada cliente em cada mês.


-- 27. Faturamento Líquido por Venda: Para cada venda, exiba o ID da venda e o valor total líquido.


-- 28. Média de Itens por Produto e Preço: Exiba o nome do produto e o preço unitário médio cobrado por produto.


-- 29. Desconto Acumulado por Ano e Produto: Exiba o ano das vendas, o produto e a soma total de descontos aplicados para aquele produto naquele ano.


-- 30. Ticket Médio por Cliente: Exiba o cliente e a média do valor total das suas vendas, mas apenas para vendas realizadas no ano de 2026.


-- 31. Volume de Vendas por Dia e Cliente: Exiba a data da venda (apenas dia/mês/ano), o cliente e a quantidade total de produtos comprados naquele dia.


-- 32. Impacto do Desconto: Exiba o produto e o percentual médio de desconto aplicado sobre o preço unitário.


-- 33. Resumo de Pedido: Exiba o ID da venda, a quantidade de itens distintos na venda e o valor do item mais caro daquela venda específica.


-- 34. Análise de Indicação: Para cada cliente que indicou outro, exiba o padrinho e a soma total de compras realizadas por todos os seus indicados somados.


-- 35. Desempenho de Produto com Filtro: Exiba o produto e a receita total gerada por ele, mas apenas para os produtos que geraram mais de 500.00 em receita.
