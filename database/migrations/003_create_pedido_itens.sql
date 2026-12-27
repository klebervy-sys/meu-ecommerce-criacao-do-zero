
-- =====================================================
-- 003 - PEDIDO E ITENS_PEDIDO
-- =====================================================

-- -----------------------------------------------------
-- TABELA PEDIDO
-- CLIENTE 1:N PEDIDO
-- ENDERECO 0:N PEDIDO
-- -----------------------------------------------------

CREATE TABLE pedido (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    cliente_id BIGINT NOT NULL,
    endereco_id BIGINT,

    data_pedido TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    status VARCHAR(30) NOT NULL DEFAULT 'pendente',

    valor_total NUMERIC(10,2) NOT NULL DEFAULT 0
        CHECK (valor_total >= 0),

    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (cliente_id)
        REFERENCES cliente(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_pedido_endereco
        FOREIGN KEY (endereco_id)
        REFERENCES endereco(id)
        ON DELETE RESTRICT,

    CONSTRAINT ck_pedido_status
        CHECK (
            status IN (
                'pendente',
                'pago',
                'enviado',
                'entregue',
                'cancelado'
            )
        )
);

CREATE INDEX idx_pedido_cliente
ON pedido(cliente_id);

CREATE INDEX idx_pedido_endereco
ON pedido(endereco_id);


-- -----------------------------------------------------
-- TABELA ITENS_PEDIDO
-- PEDIDO 1:N ITENS_PEDIDO
-- PRODUTO 1:N ITENS_PEDIDO
-- -----------------------------------------------------

CREATE TABLE itens_pedido (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    pedido_id BIGINT NOT NULL,
    produto_id BIGINT NOT NULL,

    quantidade INTEGER NOT NULL
        CHECK (quantidade > 0),

    valor_unitario NUMERIC(10,2) NOT NULL
        CHECK (valor_unitario >= 0),

    CONSTRAINT fk_itens_pedido
        FOREIGN KEY (pedido_id)
        REFERENCES pedido(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_itens_produto
        FOREIGN KEY (produto_id)
        REFERENCES produto(id)
        ON DELETE RESTRICT,

    CONSTRAINT uq_pedido_produto
        UNIQUE (pedido_id, produto_id)
);

CREATE INDEX idx_itens_pedido
ON itens_pedido(pedido_id);

CREATE INDEX idx_itens_produto
ON itens_pedido(produto_id);
