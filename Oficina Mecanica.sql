CREATE DATABASE oficina_mecanica;
USE oficina_mecanica;

CREATE TABLE clientes (
    id_clientes INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    telefone VARCHAR(20),
    cidade VARCHAR(100),
    data_cadastro DATE
);

CREATE TABLE veiculos (
    id_veiculos INT PRIMARY KEY AUTO_INCREMENT,

    id_clientes INT NOT NULL,
    FOREIGN KEY (id_clientes) REFERENCES clientes(id_clientes),

    modelo VARCHAR(100),
    placa VARCHAR(10),
    ano INT
);

CREATE TABLE servicos (
    id_servicos INT PRIMARY KEY AUTO_INCREMENT,
    descricao VARCHAR(50),
    categoria VARCHAR(100),
    preco DECIMAL(10, 2)
);

CREATE TABLE ordens_servicos (
    id_ordens_servicos INT PRIMARY KEY AUTO_INCREMENT,

    id_clientes INT NOT NULL,
    FOREIGN KEY (id_clientes) REFERENCES clientes(id_clientes),

    id_veiculos INT NOT NULL,
    FOREIGN KEY (id_veiculos) REFERENCES veiculos(id_veiculos),

    id_servicos INT NOT NULL,
    FOREIGN KEY (id_servicos) REFERENCES servicos(id_servicos),

    data_os DATE,
    quantidade INT
);

INSERT INTO clientes (nome, telefone, cidade, data_cadastro) VALUES
    ('Joao Silva', '(11) 98877-6655', 'Sao Paulo', '2025-01-10'),
    ('Maria Souza', '(21) 97766-5544', 'Rio de Janeiro', '2025-01-15'),
    ('Carlos Oliveira', '(31) 96655-4433', 'Belo Horizonte', '2025-02-03'),
    ('Ana Pereira', '(41) 95544-3322', 'Curitiba', '2025-02-20'),
    ('Paulo Santos', '(51) 94433-2211', 'Porto Alegre', '2025-03-08');

INSERT INTO veiculos (id_clientes, modelo, placa, ano) VALUES
    (1, 'Chevrolet Onix', 'ABC1D23', 2022),
    (2, 'Fiat Argo', 'EFG4H56', 2021),
    (3, 'Volkswagen Gol', 'IJK7L89', 2020),
    (4, 'Toyota Corolla', 'MNO2P34', 2023),
    (5, 'Honda Civic', 'QRS5T67', 2019);

INSERT INTO servicos (descricao, categoria, preco) VALUES
    ('Troca de oleo', 'Manutencao preventiva', 180.00),
    ('Alinhamento', 'Suspensao', 120.00),
    ('Balanceamento', 'Suspensao', 100.00),
    ('Revisao de freios', 'Freios', 250.00),
    ('Diagnostico eletrico', 'Eletrica', 150.00),
    ('Revisao geral', 'Manutencao preventiva', 400.00);

INSERT INTO ordens_servicos (id_clientes, id_veiculos, id_servicos, data_os, quantidade) VALUES
    (1, 1, 1, '2026-03-10', 1),
    (2, 2, 2, '2025-04-12', 1),
    (3, 3, 3, '2026-02-15', 2),
    (4, 4, 4, '2026-08-18', 1),
    (5, 5, 5, '2026-12-20', 1),
    (1, 1, 6, '2026-03-15', 1);

SELECT nome FROM clientes;

SELECT * FROM ordens_servicos
WHERE data_os > '2026-07-27';

SELECT cidade, COUNT(*) AS total_clientes
FROM clientes
GROUP BY cidade;

SELECT categoria, COUNT(*) AS total_servicos
FROM servicos
GROUP BY categoria;

SELECT id_clientes, total_ordens
FROM (
    SELECT id_clientes, COUNT(*) AS total_ordens
    FROM ordens_servicos
    GROUP BY id_clientes
) AS ordens_por_cliente
WHERE total_ordens > 1;

UPDATE servicos
SET preco = 450.00
WHERE descricao = 'Revisao geral';

DELETE FROM ordens_servicos
WHERE id_veiculos = 5;

DELETE FROM veiculos
WHERE id_veiculos = 5;

-- DROP DATABASE oficina_mecanica;