create database dado_bruto;
create database vendas;


create table dado_bruto.vendas(
data_venda                varchar(20),
canal_venda               varchar(200),
regiao                    varchar(200),
categoria_produto         varchar(200),
quantidade                varchar(200),
preco_unitario            varchar(200),
valor_total               varchar(200),
custo_total               varchar(200),
campanha                  varchar(200),
satisfacao_cliente        varchar(200));

/*
SHOW VARIABLES LIKE 'local_infile';

SET GLOBAL local_infile = 1;

mysql -u aluno -p -h localhost --local-infile=1


*/

LOAD DATA LOCAL INFILE '/Users/lucasquinalia/Downloads/vendas_rede_varejo.csv'
 INTO TABLE dado_bruto.vendas
 CHARACTER SET UTF8
 FIELDS TERMINATED BY ';'
 ENCLOSED BY '"'
 LINES TERMINATED BY '\n'
 IGNORE 1 lines;

select * from dado_bruto.vendas;

TRUNCATE TABLE dado_bruto.vendas;


DELIMITER $$

CREATE FUNCTION dado_bruto.remover_acentos_upper(texto VARCHAR(255))
RETURNS VARCHAR(255)
DETERMINISTIC
BEGIN
    -- 1. Transforma todo o texto para CAIXA ALTA primeiro
    SET texto = UPPER(texto);

    -- 2. Substitui os blocos de acentos correspondentes (Apenas os Maiúsculos)
    SET texto = REPLACE(texto, 'Á', 'A');
    SET texto = REPLACE(texto, 'À', 'A');
    SET texto = REPLACE(texto, 'Â', 'A');
    SET texto = REPLACE(texto, 'Ã', 'A');
    SET texto = REPLACE(texto, 'É', 'E');
    SET texto = REPLACE(texto, 'È', 'E');
    SET texto = REPLACE(texto, 'Ê', 'E');
    SET texto = REPLACE(texto, 'Í', 'I');
    SET texto = REPLACE(texto, 'Ì', 'I');
    SET texto = REPLACE(texto, 'Î', 'I');
    SET texto = REPLACE(texto, 'Ó', 'O');
    SET texto = REPLACE(texto, 'Ò', 'O');
    SET texto = REPLACE(texto, 'Ô', 'O');
    SET texto = REPLACE(texto, 'Õ', 'O');
    SET texto = REPLACE(texto, 'Ú', 'U');
    SET texto = REPLACE(texto, 'Ù', 'U');
    SET texto = REPLACE(texto, 'Û', 'U');
    SET texto = REPLACE(texto, 'Ç', 'C');

    RETURN texto;
END$$

DELIMITER ;


/*

mysqldump --column-statistics=0 -u aluno -h localhost -p --single-transaction --no-autocommit dado_bruto > dump_dados.csv

mysql -u aluno -p -h localhost dado_bruto < c:/aula/dump_dados.sql

*/

select * from dado_bruto.vendas;

-- retirar as duplicidades de linhas
drop temporary table if exists dado_bruto.venda_sem_dupl;

create temporary table dado_bruto.venda_sem_dupl
select distinct * from dado_bruto.vendas;

select str_to_date(data_venda, '%Y-%m-%d') as data_venda
from dado_bruto.venda_sem_dupl;

-- -----------------------------------------------------
-- Table vendas.canal_venda
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS vendas.canal_venda (
  id INT NOT NULL AUTO_INCREMENT,
  descricao VARCHAR(100) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE INDEX descricao_UNIQUE (descricao))
;


-- -----------------------------------------------------
-- Table vendas.regiao
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS vendas.regiao (
  id INT NOT NULL AUTO_INCREMENT,
  descricao VARCHAR(45) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE INDEX descricao_UNIQUE (descricao))
;
insert into vendas.regiao(descricao)
select regiao
from dado_bruto.tmp_venda tmp
where not exists (select 1 from vendas.regiao ve 
                  where ve.descricao = tmp.regiao)
group by regiao;

insert into vendas.regiao(descricao)
select regiao
from dado_bruto.tmp_venda tmp
group by regiao
having not exists (select 1 from vendas.regiao ve 
                  where ve.descricao = tmp.regiao);

insert into vendas.regiao(descricao)
select regiao
from (select regiao from dado_bruto.tmp_venda 
      group by regiao) as tmp
where not exists (select 1 from vendas.regiao ve 
                  where ve.descricao = tmp.regiao);


-- -----------------------------------------------------
-- Table vendas.categoria_produto
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS vendas.categoria_produto (
  id INT NOT NULL AUTO_INCREMENT,
  categoria VARCHAR(100) NOT NULL,
  PRIMARY KEY (id))
;


-- -----------------------------------------------------
-- Table vendas.campanha
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS vendas.campanha (
  id INT NOT NULL AUTO_INCREMENT,
  camapnha VARCHAR(100) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE INDEX camapnha_UNIQUE (camapnha))
;


-- -----------------------------------------------------
-- Table vendas.satisfacao_cliente
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS vendas.satisfacao_cliente (
  id INT NOT NULL AUTO_INCREMENT,
  satisfacao VARCHAR(45) NOT NULL,
  valor_inicial DECIMAL(6,2) NOT NULL,
  valor_final DECIMAL(6,2) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE INDEX satisfacao_UNIQUE (satisfacao))
;


-- -----------------------------------------------------
-- Table vendas.venda
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS vendas.venda (
  id INT NOT NULL AUTO_INCREMENT,
  data_venda DATE NULL,
  canal_venda_id INT NOT NULL,
  regiao_id INT NOT NULL,
  categoria_produto_id INT NOT NULL,
  campanha_id INT NOT NULL,
  satisfacao_cliente_id INT NOT NULL,
  quantidade DECIMAL(15,3) NULL,
  preco_unitario DECIMAL(15,3) NULL,
  custo_unitario DECIMAL(15,3) NULL,
  PRIMARY KEY (id),
  INDEX fk_venda_canal_venda_idx (canal_venda_id),
  INDEX fk_venda_regiao1_idx (regiao_id),
  INDEX fk_venda_categoria_produto1_idx (categoria_produto_id),
  INDEX fk_venda_campanha1_idx (campanha_id),
  INDEX fk_venda_satisfacao_cliente1_idx (satisfacao_cliente_id),
  CONSTRAINT fk_venda_canal_venda
    FOREIGN KEY (canal_venda_id)
    REFERENCES vendas.canal_venda (id),
  CONSTRAINT fk_venda_regiao1
    FOREIGN KEY (regiao_id)
    REFERENCES vendas.regiao (id),
  CONSTRAINT fk_venda_categoria_produto1
    FOREIGN KEY (categoria_produto_id)
    REFERENCES vendas.categoria_produto (id),
  CONSTRAINT fk_venda_campanha1
    FOREIGN KEY (campanha_id)
    REFERENCES vendas.campanha (id),
  CONSTRAINT fk_venda_satisfacao_cliente1
    FOREIGN KEY (satisfacao_cliente_id)
    REFERENCES vendas.satisfacao_cliente (id))
;

create temporary table dado_bruto.tmp_venda
select str_to_date(data_venda, '%Y-%m-%d') as data_venda,
dado_bruto.remover_acentos_upper(canal_venda) as canal,
dado_bruto.remover_acentos_upper(regiao) as regiao,
dado_bruto.remover_acentos_upper(categoria_produto) as categoria_produto,
cast(quantidade as signed) as quantidade,
cast(replace(preco_unitario, ',', '.') as decimal(10, 2)) as preco_unitario,
cast(replace(valor_total, ',', '.') as decimal(10, 2)) as valor_total,
cast(replace(custo_total, ',', '.') as decimal(10, 2)) as custo_total,
dado_bruto.remover_acentos_upper(campanha) as campanha,
cast(replace(satisfacao_cliente, ',', '.') as decimal(10, 2)) as satisfacao_cliente,
case 
	when cast(replace(satisfacao_cliente, ',', '.') as decimal(10, 2)) < 5 then 'RUIM'
    when cast(replace(satisfacao_cliente, ',', '.') as decimal(10, 2)) <= 7 then 'BOA'
    when cast(replace(satisfacao_cliente, ',', '.') as decimal(10, 2)) <= 9 then 'OTIMA'
    else 'EXCELENTE'
end as satisfacao_classificacao
from dado_bruto.venda_sem_dupl;

select * from dado_bruto.tmp_venda;

select * from vendas.regiao;

-- Exemplo
insert into vendas.canal_venda(descricao)
select canal
from (select canal from dado_bruto.tmp_venda 
      group by canal) as tmp
where not exists (select 1 from vendas.canal_venda cv 
                  where cv.descricao = tmp.canal);
                  
select * from vendas.canal_venda;
                  
select tmp.data_venda, cv.id canal_venda_id
from dado_bruto.tmp_venda tmp
join vendas.canal_venda cv on cv.descricao = tmp.canal;