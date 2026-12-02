create database campanha;

use campanha;

CREATE TABLE IF NOT EXISTS `organizador` (
  `id_organizador` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NULL,
  `rua` VARCHAR(45) NULL,
  `bairro` VARCHAR(45) NULL,
  `email` VARCHAR(45) NULL,
  `fk_orientador` INT NULL,
  PRIMARY KEY (`id_organizador`),
  INDEX `fk_organizador_organizador1_idx` (`fk_orientador` ASC) VISIBLE,
  CONSTRAINT `fk_organizador_organizador1`
    FOREIGN KEY (`fk_orientador`)
    REFERENCES `organizador` (`id_organizador`)
    ) AUTO_INCREMENT = 30;

-- -----------------------------------------------------
-- Table `mydb`.`instituicao`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `instituicao` (
  `id_instituicao` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NULL,
  PRIMARY KEY (`id_instituicao`))
;

-- -----------------------------------------------------
-- Table `mydb`.`campanha`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `campanha` (
  `id_campanha` INT NOT NULL AUTO_INCREMENT,
  `fk_organizador` INT NOT NULL,
  `categoria_doacao` VARCHAR(45) NULL,
  `fk_instituicao` INT NOT NULL,
  `data_final` DATE NULL,
  PRIMARY KEY (`id_campanha`),
  INDEX `fk_campanha_organizador1_idx` (`fk_organizador` ASC) VISIBLE,
  INDEX `fk_campanha_instituicao1_idx` (`fk_instituicao` ASC) VISIBLE,
  CONSTRAINT `fk_campanha_organizador1`
    FOREIGN KEY (`fk_organizador`)
    REFERENCES `organizador` (`id_organizador`),
  CONSTRAINT `fk_campanha_instituicao1`
    FOREIGN KEY (`fk_instituicao`)
    REFERENCES `instituicao` (`id_instituicao`)
	) AUTO_INCREMENT = 500;

INSERT INTO organizador (nome, rua, bairro, email, fk_orientador) VALUES 
    ('Carlos', 'Rua das Oliveiras', 'Centro', 'carlos@email.com', NULL),
    ('Ana', 'Av. Brasil', 'Jardins', 'ana@email.com', 30),
    ('Bruno', 'Rua 7 de Setembro', 'Alvorada', 'bruno@email.com', 30);

INSERT INTO instituicao (id_instituicao, nome) VALUES 
    (10, 'Abrigo Esperança'),
    (11, 'Banco de Alimentos'),
    (12, 'ONG Patas Felizes');

INSERT INTO campanha (fk_organizador, categoria_doacao, fk_instituicao, data_final) VALUES 
    (30, 'Alimentos', 11, '2026-12-20'),
    (30, 'Roupas', 10, '2026-12-25'),
    (31, 'Brinquedos', 10, '2026-10-12');
;

select * from organizador;
select * from instituicao;
select * from campanha;