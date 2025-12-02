-- Pacientes
INSERT INTO Paciente (Nome, CPF, DataNascimento, Sexo, Telefone, Email, Endereco)
VALUES
('Ana Souza', '12345678900', '1995-03-15', 'F', '11988887777', 'ana@gmail.com', 'Rua A, 123'),
('Carlos Lima', '98765432100', '1988-11-02', 'M', '11977778888', 'carlos@gmail.com', 'Rua B, 456');

-- Profissionais
INSERT INTO Profissional (Nome, RegistroProfissional, Especialidade, Telefone, Email)
VALUES
('Dra Marina', 'CRH123', 'Tricologia', '11944445555', 'marina@clinic.com'),
('Dr Rafael', 'CRH456', 'Dermatologista', '11955554444', 'rafael@clinic.com');

-- Consultas
INSERT INTO Consulta (PacienteID, ProfissionalID, DataHora, Status, Motivo)
VALUES
(1, 1, '2025-02-15 14:00:00', 'Concluída', 'Queda de cabelo'),
(2, 2, '2025-02-18 10:30:00', 'Concluída', 'Alopecia');

-- Diagnósticos
INSERT INTO Diagnostico (ConsultaID, Tipo, Descricao, Gravidade)
VALUES
(1, 'Eflúvio Telógeno', 'Queda ocasionada por estresse', 'Moderado'),
(2, 'Alopecia Androgenética', 'Início de rarefação capilar', 'Baixa');

-- Tratamentos
INSERT INTO Tratamento (DiagnosticoID, DataInicio, Frequencia, Observacoes)
VALUES
(1, '2025-02-20', 'Semanal', 'Acompanhamento mensal'),
(2, '2025-02-25', 'Diário', 'Uso contínuo');

-- Procedimentos
INSERT INTO Procedimento (TratamentoID, TipoProcedimento, DataRealizacao, Resultado)
VALUES
(1, 'Laser Terapia', '2025-02-22', 'Boa resposta inicial'),
(2, 'Microagulhamento', '2025-02-27', 'Redução de irritação');

-- Produtos
INSERT INTO Produto (Nome, Marca, Concentracao, InstrucoesUso)
VALUES
('Tônico Capilar', 'HairPlus', '5%', 'Aplicar à noite'),
('Suplemento Capilar', 'NutriHair', 'Biotina 10mg', 'Tomar pela manhã');

-- Associação Tratamento x Produto
INSERT INTO TratamentoProduto (TratamentoID, ProdutoID, Dosagem, Frequencia)
VALUES
(1, 1, '3ml', 'Diário'),
(2, 2, '1 cápsula', 'Diário');
