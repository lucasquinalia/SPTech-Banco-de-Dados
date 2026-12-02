-- controle de transação
use sprint3;

create table conta_corrente(
id int not null auto_increment,
conta   varchar(40),
nome_correntista  varchar(100),
primary key (id));

create table saldo_cc(
fkconta_corrente   int not null,
saldo_inicial      decimal(15,2),
debito             decimal(15,2),
credito            decimal(15,2),
primary key (fkconta_corrente));

create table lancamento(
fkconta_corrente   int not null,
data_hora          datetime not null,
descricao          varchar(100),
valor              decimal(15,2),
operacao           char(01) check (operacao in('D','C')),
primary key(fkconta_corrente, data_hora));


START TRANSACTION; 
insert into conta_corrente(conta, nome_correntista)
values ('1234567', 'joaozinho'),
       ('3333333', 'zezinho'),
       ('4444444', 'luizinho');

select * from conta_corrente;
       
SAVEPOINT lancamentos;
insert into lancamento(fkconta_corrente, data_hora, descricao, valor, operacao)
values (1, '2025-05-21 10:00:00', 'pix enviado-cc 3333333 ', 100.00, 'D'),
       (2, '2025-05-21 10:00:00', 'pix enviado - 1234567', 100.00, 'C');

select * from lancamento;

SAVEPOINT atualiza_saldo;
insert into saldo_cc(fkconta_corrente, saldo_inicial, debito, credito)
select fkconta_corrente, 0 saldo_inicial, valor as debito, 0 credito
from lancamento
where operacao = 'D';

insert into saldo_cc(fkconta_corrente, saldo_inicial, debito, credito)
select fkconta_corrente, 0 as saldo_inicial , 0 as debito, valor as credito
from lancamento
where operacao = 'C';

select * from saldo_cc;
select * from lancamento;
select * from conta_corrente;
--  simular que deu erro na atualização do saldo
rollback to savepoint atualiza_saldo;
rollback to savepoint lancamentos;

select * from saldo_cc;
select * from lancamento;
select * from conta_corrente;
-- rollback;
-- executar do savepoint atualiza_saldo mas agora simulando que deu certo
RELEASE SAVEPOINT atualiza_saldo; -- liberar recursos
commit;
rollback;
select * from saldo_cc;
select * from lancamento;

set @@global.autocommit = off;
show variables where variable_name like '%commit%';
rollback;