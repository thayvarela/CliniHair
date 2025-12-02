CREATE TABLE Paciente (
  PacienteID INT PRIMARY KEY AUTO_INCREMENT,
  Nome VARCHAR(100),
  CPF CHAR(11) UNIQUE NOT NULL,
  DataNascimento DATE,
  Sexo CHAR(1),
  Telefone VARCHAR(20),
  Email VARCHAR(100),
  Endereco VARCHAR(200),
  Foto LONGBLOB
);

CREATE TABLE Profissional (
  ProfissionalID INT PRIMARY KEY AUTO_INCREMENT,
  Nome VARCHAR(100),
  RegistroProfissional VARCHAR(50) UNIQUE,
  Especialidade VARCHAR(80),
  Telefone VARCHAR(20),
  Email VARCHAR(100)
);

CREATE TABLE Consulta (
  ConsultaID INT PRIMARY KEY AUTO_INCREMENT,
  PacienteID INT,
  ProfissionalID INT,
  DataHora DATETIME,
  Status VARCHAR(20),
  Motivo TEXT,
  Observacoes TEXT,
  FOREIGN KEY (PacienteID) REFERENCES Paciente(PacienteID),
  FOREIGN KEY (ProfissionalID) REFERENCES Profissional(ProfissionalID)
);

CREATE TABLE Diagnostico (
  DiagnosticoID INT PRIMARY KEY AUTO_INCREMENT,
  ConsultaID INT UNIQUE,
  Tipo VARCHAR(100),
  Descricao TEXT,
  Gravidade VARCHAR(30),
  FOREIGN KEY (ConsultaID) REFERENCES Consulta(ConsultaID)
);

CREATE TABLE Tratamento (
  TratamentoID INT PRIMARY KEY AUTO_INCREMENT,
  DiagnosticoID INT,
  DataInicio DATE,
  DataFim DATE,
  Frequencia VARCHAR(50),
  Observacoes TEXT,
  FOREIGN KEY (DiagnosticoID) REFERENCES Diagnostico(DiagnosticoID)
);

CREATE TABLE Procedimento (
  ProcedimentoID INT PRIMARY KEY AUTO_INCREMENT,
  TratamentoID INT,
  TipoProcedimento VARCHAR(100),
  DataRealizacao DATE,
  Resultado TEXT,
  FOREIGN KEY (TratamentoID) REFERENCES Tratamento(TratamentoID)
);

CREATE TABLE Produto (
  ProdutoID INT PRIMARY KEY AUTO_INCREMENT,
  Nome VARCHAR(100),
  Marca VARCHAR(80),
  Concentracao VARCHAR(50),
  InstrucoesUso TEXT
);

CREATE TABLE TratamentoProduto (
  TratamentoProdutoID INT PRIMARY KEY AUTO_INCREMENT,
  TratamentoID INT,
  ProdutoID INT,
  Dosagem VARCHAR(100),
  Frequencia VARCHAR(50),
  FOREIGN KEY (TratamentoID) REFERENCES Tratamento(TratamentoID),
  FOREIGN KEY (ProdutoID) REFERENCES Produto(ProdutoID)
);
