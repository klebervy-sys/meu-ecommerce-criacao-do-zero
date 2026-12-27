CREATE TABLE movimentacao_estoque (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    estoque_id BIGINT NOT NULL,

    tipo VARCHAR(10) NOT NULL,

    quantidade INTEGER NOT NULL
        CHECK (quantidade > 0),

    data_movimentacao TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_movimentacao_estoque
        FOREIGN KEY (estoque_id)
        REFERENCES estoque(id)
        ON DELETE RESTRICT,

    CONSTRAINT ck_movimentacao_tipo
        CHECK (tipo IN ('entrada', 'saida'))
);

CREATE INDEX idx_movimentacao_estoque
ON movimentacao_estoque(estoque_id);