-- 1. Apagar procedimento (permitido)
DELETE FROM Procedimento
WHERE ProcedimentoID = 2;

-- 2. Apagar produto (apenas se não estiver em uso)
DELETE FROM Produto
WHERE ProdutoID = 1;

-- 3. Excluir consulta SEM diagnóstico associado
DELETE FROM Consulta
WHERE ConsultaID = 1;
