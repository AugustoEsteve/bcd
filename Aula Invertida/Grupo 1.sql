CREATE DATABASE MercadoDoBairro;
USE MercadoDoBairro;

CREATE TABLE produtos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    estoque INT
);

INSERT INTO produtos (nome, estoque) VALUES
('Arroz 5kg', 20),
('Feijao 1kg', 15),
('Oleo de Soja', 30),
('Acucar 1kg', 25);

-- Exemplo 1: COMMIT

START TRANSACTION;

UPDATE produtos
SET estoque = estoque - 1
WHERE id = 1;

COMMIT;

SELECT * FROM produtos;

-- Exemplo 2: ROLLBACK

START TRANSACTION;

UPDATE produtos
SET estoque = estoque - 1
WHERE id = 1;

ROLLBACK;

SELECT * FROM produtos;

-- Exemplo 3: SAVEPOINT
START TRANSACTION;
UPDATE produtos
SET estoque = estoque - 1
WHERE id = 1;

SAVEPOINT ponto1;

UPDATE produtos
SET estoque = estoque - 5
WHERE id = 2;

ROLLBACK TO ponto1;
COMMIT;

SELECT * FROM produtos;

-- DROP DATABASE MercadoDoBairro;