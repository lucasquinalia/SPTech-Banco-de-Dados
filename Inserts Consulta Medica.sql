
-- 1. Inserindo Pacientes
INSERT INTO Paciente (nome) VALUES 
('Ana Silva'), ('Bruno Costa'), ('Carla Souza'), ('Daniel Oliveira'), ('Elaine Santos'),
('Fabio Lima'), ('Gisele Rocha'), ('Helio Neves'), ('Iara Martins'), ('Joao Pereira');

-- 2. Inserindo Médicos
INSERT INTO Medico (nome, especialidade, salario) VALUES 
('Dr. Arnaldo', 'Cardiologia', 15000.00),
('Dra. Beatriz', 'Pediatria', 12000.00),
('Dr. Carlos', 'Ortopedia', 13500.00),
('Dra. Denise', 'Dermatologia', 11000.00),
('Dr. Eduardo', 'Clínica Geral', 9500.00);

-- 3. Inserindo Medicamentos
INSERT INTO medicamento (nome) VALUES 
('Amoxicilina'), ('Paracetamol'), ('Ibuprofeno'), ('Omeprazol'), ('Loratadina');

-- 4. Inserindo Consultas Médicas
INSERT INTO consulta_medica (fkMedico, fkPaciente, idConsulta, dtConsulta) VALUES 
(1, 1, 1, '2026-05-01 09:00:00'), 
(5, 1, 1, '2026-05-04 14:30:00'), 
(2, 2, 1, '2026-05-02 10:00:00'), 
(3, 3, 1, '2026-05-03 11:15:00'), 
(5, 4, 1, '2026-05-04 16:00:00'), 
(4, 5, 1, '2026-05-04 08:00:00'); 

-- 5. Inserindo Receitas Médicas
INSERT INTO receita_medica (fkPaciente, fkMedico, fkidConsulta, fkmedicamento, forma_use) VALUES 
(1, 1, 1, 4, 'Tomar 1 comprimido em jejum por 30 dias.'), 
(2, 2, 1, 1, '5ml de 8 em 8 horas por 7 dias.'),
(3, 3, 1, 3, '1 comprimido se houver dor intensa.'),
(4, 5, 1, 2, '1 comprimido de 6 em 6 horas se febre.'),
(1, 5, 1, 5, '1 comprimido à noite se houver alergia');
