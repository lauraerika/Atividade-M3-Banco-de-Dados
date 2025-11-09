CREATE SCHEMA consultorio;
USE consultorio;

-- especialidade (id INT, nome VARCHAR(50))
CREATE TABLE especialidade
(
	id integer PRIMARY KEY auto_increment,
    nome varchar(50)
);

-- medico (id INT, id_especialidade INT, nome VARCHAR(100), celular VARCHAR(15))
CREATE TABLE medico
(
	id integer primary key auto_increment,
    id_especialidade integer,
    nome varchar(100),
    celular varchar(15),
    id_medico_endereco integer
);

-- paciente (id INT, nome VARCHAR(100), celular VARCHAR(15)
CREATE TABLE paciente
(
	id integer primary key auto_increment,
    nome varchar(100),
    celular VARCHAR(15)
);

-- consulta (id INT, id_medico INT, id_paciente INT, data_hora_inicio DATETIME, data_hora_fim)
CREATE TABLE consulta
(
	id integer primary key auto_increment,
    id_medico integer,
    id_paciente integer,
    data_hora_inicio datetime,
    data_hora_fim datetime
);

-- crie uma tabela medico_endereco com os campos id, cep, numero e complemento
CREATE TABLE medico_endereco (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cep VARCHAR(10),
    numero VARCHAR(10),
    complemento VARCHAR(100)
);

    
