
-- Função responsável por atualizar a quantidade do estoque
CREATE OR REPLACE FUNCTION atualizar_quantidade_estoque()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    IF NEW.tipo = 'entrada' THEN

        UPDATE estoque
        SET quantidade = quantidade + NEW.quantidade
        WHERE id = NEW.estoque_id;

    ELSIF NEW.tipo = 'saida' THEN

        UPDATE estoque
        SET quantidade = quantidade - NEW.quantidade
        WHERE id = NEW.estoque_id
          AND quantidade >= NEW.quantidade;

        IF NOT FOUND THEN
            RAISE EXCEPTION 'Estoque insuficiente para realizar a saída.';
        END IF;

    END IF;

    RETURN NEW;

END;
$$;


-- Trigger que executa a função automaticamente
CREATE TRIGGER trg_atualizar_estoque
AFTER INSERT ON movimentacao_estoque
FOR EACH ROW
EXECUTE FUNCTION atualizar_quantidade_estoque();
