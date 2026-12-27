
-- =====================================================
-- 002 - ENDERECO E ESTOQUE
-- =====================================================

-- -----------------------------------------------------
-- TABELA ENDERECO
-- Relacionamento: CLIENTE 1:N ENDERECO
-- -----------------------------------------------------

CREATE TABLE endereco (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    cliente_id BIGINT NOT NULL,

    cep VARCHAR(10) NOT NULL,
    logradouro VARCHAR(150) NOT NULL,
    numero VARCHAR(20) NOT NULL,
    complemento VARCHAR(100),
    bairro VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    estado VARCHAR(50) NOT NULL,

    CONSTRAINT fk_endereco_cliente
        FOREIGN KEY (cliente_id)
        REFERENCES cliente(id)
        ON DELETE RESTRICT
);

-- Índice para facilitar consultas de endereços por cliente
CREATE INDEX idx_endereco_cliente
ON endereco(cliente_id);


-- -----------------------------------------------------
-- TABELA ESTOQUE
-- Relacionamento: PRODUTO 1:N ESTOQUE
-- -----------------------------------------------------

CREATE TABLE estoque (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    produto_id BIGINT NOT NULL,

    local VARCHAR(100) NOT NULL,

    quantidade INTEGER NOT NULL DEFAULT 0
        CHECK (quantidade >= 0),

    CONSTRAINT fk_estoque_produto
        FOREIGN KEY (produto_id)
        REFERENCES produto(id)
        ON DELETE RESTRICT,

    CONSTRAINT uq_estoque_produto_local
        UNIQUE (produto_id, local)
);

-- Índice para facilitar consultas de estoque por produto
CREATE INDEX idx_estoque_produto
ON estoque(produto_id);
