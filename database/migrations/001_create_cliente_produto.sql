
-- =========================================
-- 001 - CLIENTE E PRODUTO
-- =========================================

CREATE TABLE cliente (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE produto (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    descricao TEXT,
    tamanho VARCHAR(30),
    cor VARCHAR(50),
    imagem_url TEXT,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    valor_unitario NUMERIC(10,2) NOT NULL
        CHECK (valor_unitario >= 0)
);
