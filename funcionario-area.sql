create database exercicio1;

use exercicio1;

CREATE TABLE area (
	id INT PRIMARY KEY AUTO_INCREMENT, 
	nome VARCHAR(100)
);

CREATE TABLE funcionario (
	id INT PRIMARY KEY AUTO_INCREMENT, 
	nome VARCHAR(100), 
	area_id INT, 
	supervisor_id INT, 
	CONSTRAINT fk_area FOREIGN KEY (area_id) REFERENCES area(id), 
	CONSTRAINT fk_supervisor FOREIGN KEY (supervisor_id) REFERENCES funcionario(id)
);

INSERT INTO area (nome) VALUES 
	("Marketing"), 
	("Financeiro"), 
	("TI")
;

INSERT INTO funcionario (nome, area_id, supervisor_id) VALUES 
	("Carla",3,1), 
	("Diego",3,1), 
	("Lia",3,1), 
	("Ana",1,1), 
	("Bruno",1,4), 
	("Paulo",2,1), 
	("Rita",2,6)
;

SELECT f.nome, a.nome, s.nome 
FROM funcionario f JOIN funcionario s ON f.supervisor_id = s.id 
JOIN area a ON f.area_id = a.id;

SELECT f.nome, s.nome 
FROM funcionario f JOIN funcionario s ON f.supervisor_id = s.id 
WHERE s.id = 4;

SELECT DISTINCT f.nome, a.nome, 
	CASE 
		WHEN s.supervisor_id = s.id THEN "Chefia"
        ELSE "Equipe"
        END AS papel
FROM funcionario f INNER JOIN funcionario s ON s.id = f.supervisor_id 
JOIN area a ON f.area_id = a.id;