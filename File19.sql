CREATE TABLE IF NOT EXISTS categoria (
  id INT auto_increment NOT NULL,
  nome VARCHAR(45) NOT NULL,
  fk_categoria INT,
  PRIMARY KEY (id),
  CONSTRAINT fk_categoria_categoria FOREIGN KEY (fk_categoria) REFERENCES categoria (id)
);

insert into  categoria (nome, fk_categoria) values
	('Eletrônicos', null),
    ('Computadores', 1),
    ('Laptops', 2),
    ('Gamers', 3)
;

