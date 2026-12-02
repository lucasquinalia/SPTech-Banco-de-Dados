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
