CREATE DATABASE oficina2;

USE oficina2;
CREATE TABLE clientes2 (
	id INT AUTO_INCREMENT PRIMARY KEY, 
    nome VARCHAR(100),
    telefone VARCHAR(20)
);

INSERT INTO clientes2 (nome, telefone)
VALUES
('João', '199999999'),
('Maria', '19999888'),
('Pedro', '19997777');

CREATE DATABASE oficina_nova;

CREATE TABLE oficina_nova.clientes2;

CREATE TABLE oficina_nova.clientes2 LIKE oficina2.clientes2;

INSERT INTO oficina_nova.clientes2
SELECT * FROM oficina2.clientes2;

SELECT * FROM oficina_nova.clientes2;

