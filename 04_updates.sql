-- 1. Atualizar telefone do paciente
UPDATE Paciente
SET Telefone = '11999998888'
WHERE PacienteID = 1;

-- 2. Atualizar status da consulta
UPDATE Consulta
SET Status = 'Em andamento'
WHERE ConsultaID = 2;

-- 3. Atualizar frequência de um tratamento
UPDATE Tratamento
SET Frequencia = '2x por semana'
WHERE TratamentoID = 1;
