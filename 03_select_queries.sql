-- 1. Listar pacientes por ordem alfabética
SELECT Nome, Telefone, Email
FROM Paciente
ORDER BY Nome ASC;

-- 2. Consultas com JOIN nos profissionais
SELECT C.ConsultaID, P.Nome AS Paciente, PR.Nome AS Profissional, C.DataHora
FROM Consulta C
JOIN Paciente P ON C.PacienteID = P.PacienteID
JOIN Profissional PR ON C.ProfissionalID = PR.ProfissionalID;

-- 3. Diagnósticos com gravidade alta ou moderada
SELECT * FROM Diagnostico
WHERE Gravidade IN ('Alto', 'Moderado');

-- 4. Procedimentos realizados no mês
SELECT TipoProcedimento, DataRealizacao
FROM Procedimento
WHERE MONTH(DataRealizacao) = 2;

-- 5. Produtos associados a tratamentos
SELECT TP.TratamentoID, Pr.Nome AS Produto, TP.Dosagem
FROM TratamentoProduto TP
JOIN Produto Pr ON TP.ProdutoID = Pr.ProdutoID;
