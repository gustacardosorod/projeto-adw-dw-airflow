CREATE SCHEMA IF NOT EXISTS dw;

-- Tabelas do modelo multidimensional proposto (simulado)
CREATE TABLE dw.dim_cliente (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100),
    genero VARCHAR(10),
    cidade VARCHAR(100),
    estado VARCHAR(100),
    pais VARCHAR(100)
);

CREATE TABLE dw.dim_produto (
    id_produto SERIAL PRIMARY KEY,
    nome_produto VARCHAR(100),
    categoria VARCHAR(100),
    subcategoria VARCHAR(100)
);

CREATE TABLE dw.dim_tempo (
    id_tempo SERIAL PRIMARY KEY,
    data DATE,
    ano INT,
    mes INT,
    dia INT
);

CREATE TABLE dw.fato_vendas (
    id_fato SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES dw.dim_cliente(id_cliente),
    id_produto INT REFERENCES dw.dim_produto(id_produto),
    id_tempo INT REFERENCES dw.dim_tempo(id_tempo),
    quantidade INT,
    valor_unitario NUMERIC(10,2),
    valor_total NUMERIC(10,2)
);
