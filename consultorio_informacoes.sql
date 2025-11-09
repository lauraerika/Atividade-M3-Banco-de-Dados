use consultorio;

-- tabela especialidade (cardiologia, oftamologia, pediatria)
INSERT INTO especialidade (nome) VALUES
('cardiologia'),
('oftamologia'),
('pediatria');

-- tabela médicos
INSERT INTO medico (id_especialidade, nome, celular) VALUES
(1, 'Beatriz', '(47) 99999-9999'),
(3, 'José', '(47) 99999-9898'),
(1, 'Ana', '(47) 99999-9797'),
(2, 'Gustavo', '(47) 99999-9696'),
(1, 'Paulo', '(47) 99999-8787'),
(3, 'Carlos', '(47) 99999-9595');

-- Marina, Marcos, Maicon, Roberta, Joaquim, Bianca e Pedro.
INSERT INTO paciente (nome, celular) VALUES
('Marina', '(47) 99999-9494'),
('Marcos', '(47) 99999-9393'),
('Maicon', '(47) 99999-9292'),
('Roberta', '(47) 99999-9191'),
('Joaquim', '(47) 99999-9090'),
('Bianca', '(47) 99999-8989'),
('Pedro', '(47) 99999-8888');

INSERT INTO consulta (id_medico, id_paciente, data_hora_inicio, data_hora_fim) VALUES
(1, 4, '2024-12-08 10:00:00', '2024-12-08 11:30:00'),
(1, 5, '2024-12-08 11:30:00', '2024-12-08 12:00:00'),
(1, 6, '2024-12-08 13:30:00', '2024-12-08 14:30:00'), -- beatriz bianca
(2, 2, '2024-12-08 08:00:00', '2024-12-08 10:00:00'),
(2, 3, '2024-12-08 10:00:00', '2024-12-08 11:00:00'),
(2, 1, '2024-12-08 11:00:00', '2024-12-08 12:00:00'),
(5, 7, '2024-12-09 08:30:00', '2024-12-09 09:00:00'),
(4, 7, '2024-12-09 09:00:00', '2024-12-09 10:00:00'),
(4, 5, '2024-12-09 11:00:00', '2024-12-09 12:00:00'),
(4, 6, '2024-12-09 13:30:00', '2024-12-09 14:30:00'),
(4, 2, '2024-12-09 14:30:00', '2024-12-09 15:00:00');