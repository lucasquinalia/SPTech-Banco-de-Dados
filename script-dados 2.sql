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

-- Error Code: 3948. Loading local data is disabled; this must be enabled on both the client and server sides

drop temporary table if exists dado_bruto.venda_sem_dupl;

create temporary table dado_bruto.venda_sem_dupl select distinct * from dado_bruto.vendas;

select regiao from dado_bruto.vendas group by regiao;

-- Verifica se as regiões existem na tabela e, se existe, não adiicona

insert into vendas.regiao (descricao) select regiao from dado_bruto.vendas tmp where not exists (select 1 from vendas.regiao ve where ve.descricao = tmp.regiao);

insert into vendas.regiao (descricao) select regiao from dado_bruto.vendas tmp group by regiao having not exists (select 1 from vendas.regiao ve where ve.descricao = tmp.regiao);

insert into vendas.regiao (descricao) select regiao from (select 1 from dado_bruto.vendas group by regiao) as tmp where not exists (select 1 from vendas.regiao ve where ve.descricao = tmp.regiao);

select str_to_date(data_venda, '%Y-%m-%d') as data_venda from dado_bruto.venda_sem_dupl;

select * from dado_bruto.venda_sem_dupl;

DELIMITER $$

CREATE FUNCTION remover_acentos_upper(texto VARCHAR(255))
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

mysql -u aluno -p -h localhost dado_bruto < dump_dados.csv

*/

