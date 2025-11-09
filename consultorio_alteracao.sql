USE consultorio;

-- add um novo campo a tabela medico nomeado is_ativo do tipo booleano
ALTER TABLE medico
ADD COLUMN is_ativo BOOLEAN NOT NULL DEFAULT TRUE;

-- modofique o campo cell na tabela medico e paciente para aceitar ate 25 caracteres
ALTER TABLE medico
MODIFY COLUMN celular VARCHAR(25);

ALTER TABLE paciente
MODIFY COLUMN celular VARCHAR(25);

-- modifique o nome da coluna cell para telefone na tabela medico e paciente
ALTER TABLE medico
RENAME COLUMN celular to telefone;

ALTER TABLE paciente
RENAME COLUMN celular to telefone;

-- add uma restricao de unicidade ao campo telefone na tabela paciente para garantir q n haja duplicatas
ALTER TABLE medico
ADD CONSTRAINT unique_medico_telefone UNIQUE (telefone);

ALTER TABLE paciente
ADD CONSTRAINT unique_paciente_telefone UNIQUE (telefone);

-- remover o campo complemento is_ativo da tabela medico
ALTER TABLE medico
DROP COLUMN is_ativo;

-- na tabela medico criar uma chave estrangeira id_endereco que referencia a tabela medico_endereco
ALTER TABLE medico
ADD COLUMN id_endereco INT;

ALTER TABLE medico
ADD CONSTRAINT fk_medico_endereco
FOREIGN KEY (id_endereco)
REFERENCES medico_endereco(id);

-- modifique o campo especialidade na tabela medico para tornalo obrigatorio e em seguida faça o mesmo com o campo cep e o numero na tabela medico_endereco
ALTER TABLE medico
MODIFY COLUMN id_especialidade INT NOT NULL;

ALTER TABLE medico_endereco
MODIFY COLUMN cep VARCHAR(10) NOT NULL;

ALTER TABLE medico_endereco
MODIFY COLUMN numero VARCHAR(10) NOT NULL;