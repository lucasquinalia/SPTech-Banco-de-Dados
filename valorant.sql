-- ====================================================================
-- CRIAÇÃO DAS TABELAS
-- ====================================================================

CREATE DATABASE valorant;

USE valorant;

CREATE TABLE tipo_agente (
  id_tipo_agente INT NOT NULL PRIMARY KEY,
  nome_tipo VARCHAR(45) NULL
);

CREATE TABLE agente (
  id_agente INT NOT NULL PRIMARY KEY,
  nome VARCHAR(45) NOT NULL,
  pais_origem VARCHAR(45) NOT NULL,
  fk_tipo_agente INT NOT NULL,
  CONSTRAINT fk_agentes_tipo_agente
    FOREIGN KEY (fk_tipo_agente)
    REFERENCES tipo_agente (id_tipo_agente)
);

CREATE TABLE tipo_habilidade (
  id_tipo_habilidade INT NOT NULL PRIMARY KEY,
  tipo_habilidade VARCHAR(45) NULL
);

CREATE TABLE habilidades (
  id_habilidade INT NOT NULL PRIMARY KEY,
  nome_habilidade VARCHAR(45) NULL,
  tempo_recarga VARCHAR(45) NULL,
  agentes_id_agente INT NOT NULL,
  descricao_habilidade VARCHAR(150) NULL,
  tipo_habilidade_id_tipo_habilidade INT NOT NULL,
  CONSTRAINT fk_habilidades_agente1
    FOREIGN KEY (agentes_id_agente)
    REFERENCES agente (id_agente),
  CONSTRAINT fk_habilidades_tipo_habilidade1
    FOREIGN KEY (tipo_habilidade_id_tipo_habilidade)
    REFERENCES tipo_habilidade (id_tipo_habilidade)
);

CREATE TABLE equipamento (
  id_equipamento INT NOT NULL PRIMARY KEY,
  nome_equipamento VARCHAR(45) NULL,
  preco_equipamento DECIMAL(4,2) NULL
);

CREATE TABLE time (
  id_time INT NOT NULL PRIMARY KEY,
  funcao VARCHAR(45) NULL
);

CREATE TABLE usuario (
  id_usuario INT NOT NULL PRIMARY KEY,
  nome_usuario VARCHAR(45) NULL
);

CREATE TABLE partida (
  partida_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  equipamento_id INT NOT NULL,
  saldo DECIMAL(4,2) NULL,
  CONSTRAINT fk_partida_equipamento1
    FOREIGN KEY (equipamento_id)
    REFERENCES equipamento (id_equipamento)
);

CREATE TABLE agente_do_usuario (
  agente_id INT NOT NULL,
  usuario_id INT NOT NULL,
  PRIMARY KEY (agente_id, usuario_id),
  CONSTRAINT fk_agente_has_usuario_agente1
    FOREIGN KEY (agente_id)
    REFERENCES agente (id_agente),
  CONSTRAINT fk_agente_has_usuario_usuario1
    FOREIGN KEY (usuario_id)
    REFERENCES usuario (id_usuario)
);

CREATE TABLE partida_andamento (
  agente_do_usuario_id INT NOT NULL,
  usuario_id INT NOT NULL,
  partida_id INT NOT NULL,
  PRIMARY KEY (agente_do_usuario_id, usuario_id, partida_id),
  CONSTRAINT fk_agente_do_usuario_has_partida_agente_do_usuario1
    FOREIGN KEY (agente_do_usuario_id, usuario_id)
    REFERENCES agente_do_usuario (agente_id, usuario_id),
  CONSTRAINT fk_agente_do_usuario_has_partida_partida1
    FOREIGN KEY (partida_id)
    REFERENCES partida (partida_id)
);

CREATE TABLE time_partida (
  partida_id INT NOT NULL,
  time_id INT NOT NULL,
  PRIMARY KEY (partida_id, time_id),
  CONSTRAINT fk_partida_has_time_partida1
    FOREIGN KEY (partida_id)
    REFERENCES partida (partida_id),
  CONSTRAINT fk_partida_has_time_time1
    FOREIGN KEY (time_id)
    REFERENCES time (id_time)
);

-- ====================================================================
-- INSERTS
-- ====================================================================

-- TIPO DE AGENTE
INSERT INTO tipo_agente (id_tipo_agente, nome_tipo) VALUES
(1, 'Duelista'),
(2, 'Iniciador'),
(3, 'Controlador'),
(4, 'Sentinela');

-- AGENTE
INSERT INTO agente (id_agente, nome, pais_origem, fk_tipo_agente) VALUES
(1, 'Jett', 'Coreia do Sul', 1),
(2, 'Sova', 'Rússia', 2),
(3, 'Omen', 'Desconhecido', 3),
(4, 'Sage', 'China', 4),
(5, 'Reyna', 'México', 1),
(6, 'Raze', 'Brasil', 1),
(7, 'Fade', 'Turquia', 2),
(8, 'Brimstone', 'EUA', 3),
(9, 'Killjoy', 'Alemanha', 4),
(10, 'Cypher', 'Marrocos', 4);


-- TIPO DE HABILIDADE
INSERT INTO tipo_habilidade (id_tipo_habilidade, tipo_habilidade) VALUES
(1, 'Básica'),
(2, 'Assinatura'),
(3, 'Ultimato');

-- HABILIDADES
INSERT INTO habilidades (id_habilidade, nome_habilidade, tempo_recarga, agentes_id_agente, descricao_habilidade, tipo_habilidade_id_tipo_habilidade) VALUES
(1, 'Correnteza', 'Imediato', 1, 'Impulsiona Jett na direção do movimento', 2),
(2, 'Flecha Rastreadora', '40s', 2, 'Dispara uma flecha que revela inimigos', 2),
(3, 'Manto Sombrio', '30s', 3, 'Dispara uma esfera de fumaça escura', 2),
(4, 'Ressurreição', 'Pontos de Ult', 4, 'Revive um aliado caído com vida cheia', 3),
(5, 'Olhar Voraz', 'Imediato', 5, 'Dispara um olho etéreo que cega inimigos', 1),
(6, 'Imperatriz', 'Pontos de Ult', 5, 'Entra em estado de frenesi e cura ao abater', 3),
(7, 'Cartuchos de Tinta', '40s ou 2 Kills', 6, 'Dispara uma granada de fragmentação', 2),
(8, 'Estraga-prazeres', 'Pontos de Ult', 6, 'Dispara um lança foguetes de dano massivo', 3),
(9, 'Assombrar', '40s', 7, 'Dispara uma entidade que revela e prende', 2),
(10, 'Fumaça Incendiária', 'Imediato', 8, 'Dispara cortinas de fumaça do céu', 2),
(11, 'Incendiário', 'Imediato', 8, 'Dispara uma granada que cria uma poça de fogo', 1),
(12, 'Robô de Alarme', '20s se recolhido', 9, 'Dispara um robô caçador que causa vulnerável', 1),
(13, 'Lockdown', 'Pontos de Ult', 9, 'Dispara dispositivo que retém inimigos na área', 3),
(14, 'Fio-armadilha', 'Imediato', 10, 'Cria uma armadilha que revela e atordoa', 2);

-- EQUIPAMENTO
INSERT INTO equipamento (id_equipamento, nome_equipamento, preco_equipamento) VALUES
(1, 'Vandal', 29.00),
(2, 'Phantom', 29.00),
(3, 'Operator', 47.00),
(4, 'Sheriff', 8.00),
(5, 'Spectre', 16.00),
(6, 'Ghost', 5.00),
(7, 'Guardian', 22.00),
(8, 'Odin', 32.00),
(9, 'Shorty', 3.00);

-- TIME
INSERT INTO time (id_time, funcao) VALUES
(1, 'Ataque'),
(2, 'Defesa');

-- USUARIO
INSERT INTO usuario (id_usuario, nome_usuario) VALUES
(1, 'AspasOnFire'),
(2, 'TenZ_Fanboy'),
(3, 'RadiantPlayer'),
(4, 'SacyCareca'),
(5, 'MwzeraGod'),
(6, 'FallenDaMassa'),
(7, 'NoobMaster99'),
(8, 'SmurfDominant'),
(9, 'IronHardstuck');

-- PARTIDA
INSERT INTO partida (partida_id, equipamento_id, saldo) VALUES
(1, 1, 50.00),
(2, 2, 40.00),
(3, 3, 90.00),
(4, 5, 25.00), 
(5, 6, 45.00),  
(6, 1, 12.00),  
(7, 8, 85.00),  
(8, 4, 90.00),  
(9, 3, 15.00),  
(10, 7, 33.00), 
(11, 1, 62.00), 
(12, 2, 55.00), 
(13, 9, 88.00), 
(14, 1, 41.00), 
(15, 3, 20.00);

-- AGENTE DO USUARIO
INSERT INTO agente_do_usuario (agente_id, usuario_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 1),
(5, 4),  
(6, 5),  
(7, 6),  
(8, 7),  
(9, 8),  
(10, 9), 
(1, 4),  
(3, 5),  
(6, 1),  
(2, 6);  

-- PARTIDA ANDAMENTO
INSERT INTO partida_andamento (agente_do_usuario_id, usuario_id, partida_id) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(5, 4, 4),   
(6, 5, 5),   
(7, 6, 6),   
(8, 7, 7),   
(9, 8, 8),   
(10, 9, 9),  
(1, 4, 10),  
(3, 5, 11),  
(6, 1, 12),  
(2, 6, 13),  
(1, 1, 14),  
(4, 1, 15);  

-- TIME PARTIDA
INSERT INTO time_partida (partida_id, time_id) VALUES
(1, 1), 
(2, 2), 
(3, 1),
(4, 1),  
(5, 2),  
(6, 1),  
(7, 2),  
(8, 1),  
(9, 2),  
(10, 1), 
(11, 2), 
(12, 1), 
(13, 2), 
(14, 1), 
(15, 2);

-- ====================================================================
-- SELECTS NÍVEL FÁCIL
-- ====================================================================

-- Selecionar todos os equipamentos ordenados do maior para o menor preço.
SELECT * FROM equipamento ORDER BY preco_equipamento DESC;

-- Filtrar todos os equipamentos que custam mais do que 20 créditos.
SELECT * FROM equipamento WHERE preco_equipamento > 20;

-- Buscar todos os equipamentos cujo nome começa com a letra 'S'.
SELECT * FROM equipamento WHERE nome_equipamento LIKE 'S%';

-- Listar os agentes cujo país de origem NÃO começa com a letra 'A'.
SELECT * FROM agente WHERE pais_origem NOT LIKE 'A%';

-- Selecionar os agentes que pertencem aos tipos de agente com ID 1 ou 2.
SELECT * FROM agente WHERE fk_tipo_agente IN (1,2);

-- Buscar as habilidades cuja descrição começa com a palavra 'Dispara'.
SELECT * FROM habilidades WHERE descricao_habilidade LIKE 'DISPARA%';

-- Filtrar as habilidades que possuem o tempo de recarga definido como 'Imediato'.
SELECT * FROM habilidades WHERE tempo_recarga = 'IMEDIATO';

-- Listar as habilidades cujo tempo de recarga NÃO seja 'Imediato' e nem 'Pontos de Ult'.
SELECT * FROM habilidades WHERE tempo_recarga NOT IN ('IMEDIATO','PONTOS DE ULT');

-- Selecionar todas as habilidades que são do tipo ID 2 (Habilidades Assinaturas).
SELECT * FROM habilidades WHERE tipo_habilidade_id_tipo_habilidade = 2;

-- Buscar usuários que começam com a letra 'N' e que o penúltimo caracter seja o número 9.
SELECT * FROM usuario WHERE nome_usuario LIKE '%9_' AND nome_usuario LIKE 'N%';

-- Filtrar usuários com ID entre 1 e 5 que contenham a letra 'O'.
SELECT * FROM usuario WHERE id_usuario BETWEEN 1 AND 5 AND nome_usuario LIKE '%O%';

-- Buscar tipos de agente que contenham as letras 'do' como penúltimos caracteres.
SELECT * FROM tipo_agente WHERE nome_tipo LIKE '%DO_';

-- Listar todos os tipos de agente ordenados em ordem decrescente.
SELECT * FROM tipo_agente ORDER BY nome_tipo DESC;

-- Selecionar partidas onde o ID do equipamento utilizado NÃO seja 1, 2, 3 ou 4.
SELECT * FROM partida WHERE equipamento_id NOT IN (1,2,3,4);

-- Filtrar as partidas onde o saldo final do jogador ficou entre 20 e 50 créditos.
SELECT * FROM partida WHERE saldo BETWEEN 20 AND 50;

-- ====================================================================
-- SELECTS NÍVEL MÉDIO
-- ====================================================================

-- Lembro-me de usar muito um argente, mas não lembro de seu nome, apenas que continha a letra "a" e era um iniciador.
 
SELECT a.nome,
       t.nome_tipo
FROM agente a
JOIN tipo_agente t
ON a.fk_tipo_agente = t.id_tipo_agente
WHERE a.nome LIKE '%a%'
AND t.nome_tipo = 'Iniciador';


-- Acabei de iniciar a partida, quero ver os equipamentos começando pelos menores preços nessa partida.

SELECT p.partida_id,
       e.nome_equipamento,
       e.preco_equipamento
FROM partida p
JOIN equipamento e
ON p.equipamento_id = e.id_equipamento
ORDER BY e.preco_equipamento ASC;

-- Aproveitando, tive curiosidade para saber a media dos valores do equipamento.

SELECT AVG(e.preco_equipamento) AS media_preco
FROM partida p
JOIN equipamento e
ON p.equipamento_id = e.id_equipamento;

-- Acabei de ver que tenho amigos jogando. Deixa eu dar uma olhada neles, ver quais personagens estão usando nas partidas que estão jogando agora.

SELECT u.nome_usuario,
       a.nome,
       pa.partida_id
FROM usuario u
JOIN partida_andamento pa
ON u.id_usuario = pa.usuario_id
JOIN agente a
ON pa.agente_do_usuario_id = a.id_agente;

-- Quantas partidas em andamentos estão tendo no momento?

SELECT COUNT(partida_id) AS total_partidas
FROM partida_andamento;

-- Quero ver quais agentes são de cada tipo.

SELECT a.nome,
       t.nome_tipo
FROM agente a
JOIN tipo_agente t
ON a.fk_tipo_agente = t.id_tipo_agente
ORDER BY a.nome ASC;

-- Quero descobrir quais equipamentos custam mais de 20 créditos.

SELECT p.partida_id,
       e.nome_equipamento,
       e.preco_equipamento
FROM partida p
JOIN equipamento e
ON p.equipamento_id = e.id_equipamento
WHERE e.preco_equipamento > 20.00; 

-- Quero saber qual é o maior saldo entre as partidas.

SELECT MAX(saldo) AS maior_saldo
FROM partida;

-- Quero ver quais habilidades pertencem aos agentes.

SELECT h.nome_habilidade,
       a.nome
FROM habilidades h
JOIN agente a
ON h.agentes_id_agente = a.id_agente;


-- Quantas partidas estão cadastradas no sistema?

SELECT COUNT(partida_id) AS total_partidas
FROM partida;

-- ====================================================================
-- SELECTS NÍVEL DIFÍCIL
-- ====================================================================

-- Me mostre o nome dos agentes, o tipo do agente, suas habilidades e quantas habilidades cada agente possui.

SELECT t.nome_tipo, a.nome, h.nome_habilidade,
        (SELECT COUNT(*) FROM habilidades h2 WHERE h2.agentes_id_agente = a.id_agente) AS quantidade_habilidades
FROM agente a LEFT JOIN tipo_agente t ON a.fk_tipo_agente = t.id_tipo_agente
JOIN habilidades h ON h.agentes_id_agente = a.id_agente;

-- Mostre todos os usuários, os agentes que possuem e quantas partidas cada usuário participou. Mesmo usuários sem partidas devem aparecer.

SELECT u.nome_usuario, a.nome, COUNT(pa.partida_id) partidas FROM usuario u LEFT JOIN agente_do_usuario au ON au.usuario_id = u.id_usuario
LEFT JOIN agente a ON au.agente_id = id_agente
LEFT JOIN partida_andamento pa ON pa.usuario_id = u.id_usuario AND pa.agente_do_usuario_id = a.id_agente 
GROUP BY u.id_usuario, a.id_agente;

-- Mostre os equipamentos mais caros que a média de preço dos equipamentos e quantas partidas utilizaram cada equipamento.

SELECT e.nome_equipamento, e.preco_equipamento, COUNT(p.partida_id) AS total_partidas FROM partida p
RIGHT JOIN equipamento e ON p.equipamento_id = e.id_equipamento
WHERE e.preco_equipamento > (SELECT AVG(preco_equipamento)FROM equipamento) 
GROUP BY e.id_equipamento;

-- Mostre os tipos de habilidade, quantas habilidades existem em cada tipo, o tempo médio de recarga arredondado.

SELECT th.tipo_habilidade, COUNT(h.id_habilidade) AS total_habilidades,
ROUND(AVG(h.tempo_recarga)) AS media_recarga
FROM tipo_habilidade th
LEFT JOIN habilidades h ON h.tipo_habilidade_id_tipo_habilidade = th.id_tipo_habilidade
GROUP BY th.id_tipo_habilidade;

-- Mostre o nome dos usuários e os agentes que eles possuem, incluindo usuários que possuem agentes nulos.

SELECT u.nome_usuario, a.nome AS agente FROM usuario u
LEFT JOIN agente_do_usuario au ON au.usuario_id = u.id_usuario
LEFT JOIN agente a ON a.id_agente = au.agente_id;

-- ====================================================================
-- SELECTS NÍVEL DESAFIO
-- ====================================================================

-- Descubra quais armas são mais populares no ataque ou na defesa e como fica o saldo do jogador em média após a compra.

SELECT 
    t.funcao lado_da_partida,
    e.nome_equipamento arma_utilizada,
    COUNT(p.partida_id) quantidade_vezes_comprada,
    ROUND(AVG(p.saldo), 2) media_saldo_restante
FROM time t
INNER JOIN time_partida tp 
    ON t.id_time = tp.time_id
INNER JOIN partida p 
    ON tp.partida_id = p.partida_id
INNER JOIN equipamento e 
    ON p.equipamento_id = e.id_equipamento
GROUP BY t.funcao, e.nome_equipamento
ORDER BY lado_da_partida, quantidade_vezes_comprada DESC;

-- A Riot Games precisa de um relatório que entregue as seguintes informações sobre os agentes: 
-- 1. Classe 
-- 2. A quantidade de habilidades cadastradas 
-- 3. O total de jogadores que usam o agente 
-- 4. O total de partidas com o agente 
-- 5. A média de saldo que o agente tem nas partidas 
-- 6. O máximo de investimento que aquele agente já teve em uma partida.

SELECT 
    a.nome AS nome_do_agente,
    ta.nome_tipo AS classe_agente,
    COUNT(DISTINCT h.id_habilidade) qtd_habilidades_cadastradas,
    COUNT(DISTINCT adu.usuario_id) total_jogadores_que_usam,
    COUNT(DISTINCT pa.partida_id) total_partidas_com_o_agente,
    IFNULL(ROUND(AVG(p.saldo), 2), 0.00) media_saldo_nas_partidas,
    IFNULL(MAX(e.preco_equipamento), 0.00) maximo_investimento_arma
FROM habilidades h
RIGHT JOIN agente a 
    ON h.agentes_id_agente = a.id_agente
INNER JOIN tipo_agente ta 
    ON a.fk_tipo_agente = ta.id_tipo_agente
LEFT JOIN agente_do_usuario adu 
    ON a.id_agente = adu.agente_id
LEFT JOIN partida_andamento pa 
    ON adu.agente_id = pa.agente_do_usuario_id AND adu.usuario_id = pa.usuario_id
LEFT JOIN partida p 
    ON pa.partida_id = p.partida_id
LEFT JOIN equipamento e 
    ON p.equipamento_id = e.id_equipamento
GROUP BY a.nome, ta.nome_tipo
ORDER BY total_partidas_com_o_agente DESC, total_jogadores_que_usam DESC;