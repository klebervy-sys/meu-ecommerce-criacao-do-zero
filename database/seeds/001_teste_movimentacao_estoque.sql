
-- 1. Criar um produto de teste
INSERT INTO produto (
    nome,
    descricao,
    tamanho,
    cor,
    valor_unitario
)
VALUES (
    'Camiseta Teste',
    'Produto utilizado para testar o estoque',
    'M',
    'Preta',
    59.90
);

-- 2. Criar um registro de estoque para o produto
INSERT INTO estoque (
    produto_id,
    local,
    quantidade
)
SELECT
    id,
    'Matriz',
    0
FROM produto
WHERE nome = 'Camiseta Teste';

-- 3. Registrar entrada de 10 unidades
INSERT INTO movimentacao_estoque (
    estoque_id,
    tipo,
    quantidade
)
SELECT
    id,
    'entrada',
    10
FROM estoque
WHERE local = 'Matriz'
AND produto_id = (
    SELECT id
    FROM produto
    WHERE nome = 'Camiseta Teste'
);

-- 4. Registrar saída de 3 unidades
INSERT INTO movimentacao_estoque (
    estoque_id,
    tipo,
    quantidade
)
SELECT
    id,
    'saida',
    3
FROM estoque
WHERE local = 'Matriz'
AND produto_id = (
    SELECT id
    FROM produto
    WHERE nome = 'Camiseta Teste'
);

-- 5. Consultar o saldo final
SELECT
    p.nome,
    e.local,
    e.quantidade AS saldo_atual
FROM estoque e
INNER JOIN produto p
    ON p.id = e.produto_id
WHERE p.nome = 'Camiseta Teste';
