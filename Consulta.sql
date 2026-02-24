CREATE TABLE Cliente (

idCliente INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nomeCliente VARCHAR(50) NOT NULL,
cpf CHAR(11) NOT NULL

)

CREATE TABLE Funcionario (

idFuncionario  INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nomeFuncionario VARCHAR(50) NOT NULL,
cpf CHAR(11) NOT NULL,
celular CHAR (11) NOT NULL

)

CREATE TABLE Equipamento(
idEquipamento INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nomeEquipamento VARCHAR(50) NOT NULL,
qtd INT NOT NULL,
valorHora DECIMAL(5,2)

)

CREATE TABLE Aluguel (
idAluguel INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
idCliente INT NOT NULL,
idFuncionario INT NOT NULL,
dataHoraRetirada DATETIME NOT NULL,
dataHoraDevolucao DATETIME,
valorAPagar DECIMAL(10,2),
valorPago DECIMAL(10,2),
pago BIT,
formaPagamento VARCHAR(50),
qtVezes INT,
CONSTRAINT fk_AluguelCliente FOREIGN KEY (idCliente) REFERENCES Cliente (idCliente),
CONSTRAINT fk_AluguelFuncionario FOREIGN KEY (idFuncionario) REFERENCES Funcionario (idFuncionario)


)


CREATE TABLE AluguelEquipamento (

idAluguelEquipamento INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
idEquipamento INT NOT NULL,
idAluguel INT NOT NULL,
valorItem DECIMAL(10,2),
valorUnitario DECIMAL(10,2),
qtd INT,
CONSTRAINT fk_equipamento_AluguelEquipamento FOREIGN KEY (idEquipamento) REFERENCES equipamento (idEquipamento),
CONSTRAINT fk_Aluguel_AluguelEquipamento FOREIGN KEY (idAluguel) REFERENCES aluguel(idAluguel)
)

DROP DATABASE jucapraia

CREATE DATABASE jucapraia

USE jucapraia

CREATE TABLE Cliente (

idCliente INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nomeCliente VARCHAR(50) NOT NULL,
cpf CHAR(11) NOT NULL UNIQUE 

)

CREATE TABLE Funcionario (

idFuncionario  INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nomeFuncionario VARCHAR(50) NOT NULL,
cpf CHAR(11) NOT NULL UNIQUE ,
celular CHAR (11) NOT NULL

)

CREATE TABLE Equipamento(
idEquipamento INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
nomeEquipamento VARCHAR(50) NOT NULL,
qtd INT NOT NULL,
valorHora DECIMAL(5,2)

)

CREATE TABLE Aluguel (
idAluguel INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
idCliente INT NOT NULL,
idFuncionario INT NOT NULL,
dataHoraRetirada DATETIME NOT NULL,
dataHoraDevolucao DATETIME,
valorAPagar DECIMAL(10,2),
valorPago DECIMAL(10,2),
pago BIT,
formaPagamento VARCHAR(50),
qtVezes INT,
CONSTRAINT fk_AluguelCliente FOREIGN KEY (idCliente) REFERENCES Cliente (idCliente),
CONSTRAINT fk_AluguelFuncionario FOREIGN KEY (idFuncionario) REFERENCES Funcionario (idFuncionario)


)


CREATE TABLE AluguelEquipamento (

idAluguelEquipamento INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
idEquipamento INT NOT NULL,
idAluguel INT NOT NULL,
valorItem DECIMAL(10,2),
valorUnitario DECIMAL(10,2),
qtd INT,
CONSTRAINT fk_equipamento_AluguelEquipamento FOREIGN KEY (idEquipamento) REFERENCES equipamento (idEquipamento),
CONSTRAINT fk_Aluguel_AluguelEquipamento FOREIGN KEY (idAluguel) REFERENCES aluguel(idAluguel)
)






