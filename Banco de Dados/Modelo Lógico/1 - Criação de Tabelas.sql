CREATE TABLE especie (
	id_especie serial primary key,
	nome varchar(30) not null,
	descricao varchar(255)
);

CREATE TABLE ala (
	id_ala serial PRIMARY KEY,
	nome varchar(45) NOT NULL
);

CREATE TABLE cargo (
	id_cargo serial PRIMARY KEY,
	nome varchar(45) NOT NULL,
	salario_base decimal(10,2)
);

CREATE TABLE espaco (
	id_espaco serial PRIMARY KEY,
	cod_interno int NOT NULL UNIQUE,
	tipo varchar(20) NOT NULL,
	capacidade int NOT NULL,
	id_ala int NOT NULL,
FOREIGN KEY (id_ala) REFERENCES ala(id_ala)
);

CREATE TABLE funcionario ( 
	id_funcionario serial PRIMARY KEY,
	nome VARCHAR(45) NOT NULL,
	data_nascimento date,
	cpf varchar(14) NOT NULL UNIQUE,
	rg varchar(15) NOT NULL UNIQUE,
	cep char(9) NOT NULL,
	estado varchar(30) NOT NULL,
	cidade varchar(45) NOT NULL,
	bairro varchar(45) NOT NULL,
	rua varchar(45) NOT NULL,
	id_cargo int NOT NULL,
FOREIGN KEY (id_cargo) REFERENCES cargo(id_cargo)
);

CREATE TABLE animal (
	id_animal serial PRIMARY KEY,
	nome varchar(40) NOT NULL,
	cor varchar(30) NOT NULL,
	altura_m NUMERIC(4,2) NOT NULL,  --- escrever em metros
	id_especie INT NOT NULL,
	id_espaco INT NOT NULL,
FOREIGN KEY (id_especie) REFERENCES especie(id_especie),
FOREIGN KEY (id_espaco) REFERENCES espaco(id_espaco)
);

CREATE TABLE consulta (
	id_consulta serial PRIMARY KEY,
	data_hora timestamp NOT NULL,
	diagnostico varchar(255),
	observacoes text,
	id_funcionario int NOT NULL,
	id_animal int NOT NULL,
	data_retorno date,
FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario),
FOREIGN KEY (id_animal) REFERENCES animal(id_animal)
);



--- Validação dos veterinários antes de inserir dados no banco
CREATE FUNCTION valida_veterinario()RETURNS TRIGGER AS $$
BEGIN
    IF (SELECT nome 
	FROM cargo 
	WHERE id_cargo = (SELECT id_cargo FROM funcionario WHERE id_funcionario = NEW.id_funcionario)) != 'Veterinário' 
	THEN
        RAISE EXCEPTION 'SOMENTE VETERINÁRIOS REALIZAM CONSULTAS!';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER tg_consulta_vet
BEFORE
INSERT
ON consulta
FOR EACH ROW
EXECUTE PROCEDURE valida_veterinario();

