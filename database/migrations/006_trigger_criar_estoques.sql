
-- 1. Função para criar estoques automaticamente
CREATE OR REPLACE FUNCTION criar_estoques_produto()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    INSERT INTO estoque (
        produto_id,
        local,
        quantidade
    )
    VALUES
        (NEW.id, 'Matriz', 0),
        (NEW.id, 'Filial', 0);

    RETURN NEW;

END;
$$;


-- 2. Trigger executado após cadastrar um produto
CREATE TRIGGER trg_criar_estoques_produto
AFTER INSERT ON produto
FOR EACH ROW
EXECUTE FUNCTION criar_estoques_produto();
