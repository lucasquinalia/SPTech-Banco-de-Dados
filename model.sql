CREATE DATABASE valorant;

USE valorant;

CREATE TABLE tipo_agente (
  id_tipo_agente INT NOT NULL PRIMARY KEY,
  nome_tipo VARCHAR(45) NULL
);

CREATE TABLE agente (
  id_agentes INT NOT NULL PRIMARY KEY,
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
  id_habilidades INT NOT NULL PRIMARY KEY,
  nome_habilidade VARCHAR(45) NULL,
  tempo_recarga VARCHAR(45) NULL,
  agentes_id_agentes INT NOT NULL,
  descricao_habilidade VARCHAR(45) NULL,
  tipo_habilidade_id_tipo_habilidade INT NOT NULL,
  CONSTRAINT fk_habilidades_agentes1
    FOREIGN KEY (agentes_id_agentes)
    REFERENCES agente (id_agentes),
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
  nome_usuario VARCHAR(45) NULL,
  PRIMARY KEY (id_usuario)
);

CREATE TABLE partida (
  equipamento_id INT NOT NULL PRIMARY KEY,
  saldo DECIMAL(4,2) NULL,
  partida_id INT NOT NULL AUTO_INCREMENT,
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
    REFERENCES agente (id_agentes),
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