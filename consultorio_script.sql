USE consultorio;
SET SQL_SAFE_UPDATES = 0;

-- Altere apenas o celular dos pacientes Bianca e Marcos

SELECT * FROM paciente;

UPDATE paciente 
	SET celular = '(47) 88888-8888'
    WHERE nome = 'Bianca';

UPDATE paciente
-- marcos
	SET celular = '(47) 77777-7777'
    WHERE nome = 'Marcos';

-- Exclua apenas a consulta do dia 08/12 da médica Beatriz com a paciente Bianca.

DELETE FROM consulta where ID = 3;

SELECT * FROM consulta;

-- mostre o nome, em ordem alfabética, e a quantidade de consultas que cada médico irá realizar

SELECT
    m.nome,
    COUNT(c.id_medico) AS quantidade_de_consultas
FROM
    medico m
LEFT JOIN
    consulta c ON m.id = c.id_medico
GROUP BY
    m.nome
ORDER BY
    m.nome ASC;
    
-- mostre o nome e a quantidade de consultas de cada especialidade

SELECT
    e.nome AS especialidade,
    COUNT(c.id_medico) AS quantidade_de_consultas
FROM
    especialidade e
LEFT JOIN
    medico m ON e.id = m.id_especialidade
LEFT JOIN
    consulta c ON m.id = c.id_medico
GROUP BY
    e.nome;
    
-- mostre o dia e o mes e a maior duração nas consultas de cada dia

SELECT
    DATE_FORMAT(data_hora_inicio, '%d-%M') AS dia_mes,
    MAX(TIMEDIFF(data_hora_fim, data_hora_inicio)) AS maior_duracao
FROM
    consulta
GROUP BY
    dia_mes 
ORDER BY
    MIN(data_hora_inicio); 
    
-- mostre a quantidade, o nome da especialidade e o nome do médico q realizou mais consultas
SELECT
	e.nome AS especialidade,
    m.nome AS medico,
    COUNT(c.id_medico) AS quantidade
FROM
	consulta c
JOIN
    medico m ON c.id_medico = m.id
JOIN
    especialidade e ON m.id_especialidade = e.id
GROUP BY
    m.nome, e.nome
ORDER BY
    quantidade DESC
LIMIT 1;

-- exiba os dados das consultas agendadas para o dia 08/12, incluindo nome do medico e do paciente, ordenado por horario de inicio
SELECT
	p.nome AS paciente,
    m.nome AS medico,
    c.data_hora_inicio
FROM
	consulta c
JOIN 
	medico m ON c.id_medico = m.id
JOIN
	paciente p ON c.id_paciente = p.id
WHERE 
	day(c.data_hora_inicio) = 08
    and month(c.data_hora_inicio) = 12
ORDER BY
	c.data_hora_inicio;
    
-- para as consultas q ocorrem no dia 09/12/2024, calcule e exiba a duracao de cada uma em minutos
SELECT
	m.nome AS medico,
    p.nome AS paciente,
	c.data_hora_inicio,
	TIMESTAMPDIFF(MINUTE, c.data_hora_inicio, c.data_hora_fim) AS duracao_em_minutos
FROM
	consulta c
JOIN
    medico m ON c.id_medico = m.id
JOIN
    paciente p ON c.id_paciente = p.id
WHERE
    DATE(c.data_hora_inicio) = '2024-12-09'
ORDER BY
    c.data_hora_inicio;

-- mostre os dados das consultas (com nomes dos pacientes) realizadas pelo gustavo ordenada por horario de inicio
SELECT
	m.nome AS medico,
    p.nome AS paciente,
    c.data_hora_inicio
FROM 
	consulta c
JOIN
	medico m ON c.id_medico = m.id
JOIN
	paciente p ON c.id_paciente = p.id
WHERE
	m.nome = 'Gustavo'
ORDER BY
	c.data_hora_inicio;
    
-- exiba a quantidade de consultas q cada medico realizou por dia (data de consulta) agrupando por nome do medico e data
SELECT
	m.nome AS medico,
    DATE(c.data_hora_inicio) AS data_da_consulta,
    COUNT(*) AS quantidade
FROM
	consulta c
JOIN
    medico m ON c.id_medico = m.id
GROUP BY
    m.nome,
    DATE(c.data_hora_inicio)
ORDER BY
    m.nome,
    data_da_consulta;
    
-- liste as consultas cuja data_hora_inicio ocorre dps das 13:00 em qualquer um dos dias registrados
SELECT
    m.nome AS medico,
    p.nome AS paciente,
    c.data_hora_inicio,
    c.data_hora_fim
FROM
    consulta c
JOIN
    medico m ON c.id_medico = m.id
JOIN
    paciente p ON c.id_paciente = p.id
WHERE
    TIME(c.data_hora_inicio) > '13:00:00'
ORDER BY
    c.data_hora_inicio;

-- liste as consultas do paciente pedro e verifique se há mais de uma no mesmo dia com horarios sobrepostos

SELECT
    m.nome AS nome_medico,
    c.data_hora_inicio,
    c.data_hora_fim
FROM
    consulta c
JOIN
    paciente p ON c.id_paciente = p.id
JOIN
    medico m ON c.id_medico = m.id
WHERE
    p.nome = 'Pedro'
ORDER BY
    c.data_hora_inicio;

-- exiba o nome de cada paciente e o total de caracteres 
SELECT 
	nome,
    CHAR_LENGTH(nome) as comprimento_nome
FROM
	paciente;
    
-- liste todos os medicos cujo nome comeca com a letra p
SELECT * FROM medico WHERE nome LIKE 'P%';
    
-- exiba o nome dos medicos em conjunto sua especialidade
SELECT 
	m.nome AS medico,
    e.nome AS especialidade
FROM
	medico m
JOIN 
	especialidade e ON m.id_especialidade = e.id;

-- simule uma att de visualizacao trocando o termo nos nomes q possam estar registrado como cardiologista
SELECT
    m.nome AS nome_medico,
    CASE
        WHEN e.nome = 'cardiologia' THEN 'Cardiologia'
        ELSE e.nome
    END AS especialidade_simulada
FROM
    medico m
JOIN
    especialidade e ON m.id_especialidade = e.id;
    
