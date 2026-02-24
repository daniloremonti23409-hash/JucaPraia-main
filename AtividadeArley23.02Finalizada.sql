SHOW TABLES

SELECT * FROM cliente

ALTER TABLE cliente
ADD email VARCHAR(20) NOT NULL,
ADD cidade VARCHAR(30)NOT NULL,
ADD estado CHAR(2)NOT NULL,
ADD tipoLogradouro VARCHAR(30)null,
ADD numero char(5)null,
ADD nomeLogradouro VARCHAR (100) null,
ADD complemento VARCHAR(20)null;


INSERT INTO cliente 
(nomeCliente,cpf,email,cidade,estado,tipoLogradouro,numero,nomeLogradouro,complemento)
VALUES
('Donald','','donaldFerreira@uol.com','santos','SP','','','','Mora em casa'),
('Margarida','','Margarida@uol.br','florianopolis','SC','Mora em casa','house','house','house')

DELETE FROM cliente
WHERE idCliente = 1

INSERT INTO cliente
(nomeCliente,cpf,email,cidade,estado,tipoLogradouro,numero,nomeLogradouro,complemento)
VALUES 
('Donald' , '11125223354' , 'Donald@uol.br','Santos','SP','casa','44','Mora em casa','sem'),
('Margarida' , '11144523354' , 'Margarida@uol.br','Sao vicente','SP','casa','33','Mora em casa','sem'),
('Patinhas' , '13344523354' , 'Patinhas@uol.br','florianopolis','SC','casa','23','Mora em casa','sem'),
('Huguinho' , '11144526354' , 'Huguinho@gmail.br','Santos','SP','','','',''),
('Luizinho' , '11147523354' , 'Luizinho@gmail.br','Praia Grande','SP','','','',''),
('Zezinho' , '12144523354' , 'Zezinho@gmail.br','Sao vicente','SP','casa','87','Mora em casa','sem'),
('Pardal' , '11144923354' , 'Pardal@uol.br','Santos','SP','casa','54','Mora em casa','sem'),
('Ze carioca' , '11143723354' , '','Rio de Janeiro','RJ','casa','998','Mora em casa','sem'),
('Mickey' , '11144523994' , 'Mickey@hotmail.br','Sao vicente','SP','casa','33','Mora em casa','sem')


INSERT INTO cliente
(nomeCliente,cpf,email,cidade,estado,tipoLogradouro,numero,nomeLogradouro,complemento)
VALUES 
('Minie','23454352344','minie@gmail.com','Recife','PE',NULL,NULL,NULL,NULL),
('Pateta','112432255687', 'Patetagmail.com','sao paulo','SP',NULL,NULL,NULL,NULL), 
('Branca de Neve','88755422167', 'Brancadeneve@hotmail', 'São Joaquim', 'SC',NULL,NULL,NULL,NULL),  
('Aladin', '33566711245','Aladin@gmail.com', 'Belém', 'PA',NULL,NULL,NULL,NULL),  
('Cinderela','34556788512', 'Cinderela@hotmail.com', 'Goiania','GO',NULL,NULL,'mora em casa',NULL),
('Mulan' ,'44463322267', 'Mulan@gmail.com', 'Rio das Ostras', 'RJ',NULL,NULL,NULL,NULL),  
('Moana' ,'77655542221', 'Moana@gmail.com', 'Parati', 'RJ',NULL,NULL,NULL,NULL),  
('Asnésio','45577411245', 'Asnesio2@uol.com', 'Belo Horizonte', 'MG', NULL,NULL,NULL,NULL),  
('Maga Patalógica','22234411111','MagaPatalogica@gmail.com', 'Cubatão',' SP',NULL,NULL,NULL,NULL),  
('Capitão Boeing','99866542541','CapitaoBoeing@uol.com',' Manaus','AM',NULL,NULL,' mora em casa',NULL),
('Pão Duro Mac Money','49943346643','PaoDuro@ig.com', 'Osasco','SP',NULL,NULL,NULL,NULL)


SELECT * FROM funcionario

INSERT INTO funcionario
(nomeFuncionario,cpf,celular)
VALUES
('Cebolinha','23345567723','13944233212'),
('Cascão','33312245565','13977663311'),
('Chico Bento','12221145321','13988775543')

SELECT * FROM equipamento

INSERT INTO equipamento
(nomeEquipamento,qtd,valorHora)
VALUES
('Cadeiras 02 Posições','50','2'),
('Cadeiras 04 Posições','100','3,5'),
('Guarda Sol P','40','2'),
('Guarda Sol G','60','3'),
('Mesinha','30','1,5')

SELECT * FROM aluguel

ALTER TABLE aluguel
ADD idEquipamentos VARCHAR(250) NOT NULL 

INSERT INTO aluguel
(idCliente,idFuncionario,dataHoraRetirada,dataHoraDevolucao,valorAPagar,valorPago,pago,formaPagamento,qtVezes,idEquipamentos)
VALUES 
('11','1','08/12/24 15:00','08/12/24 16:00','2','2','1','dinheiro','0','1')

UPDATE equipamento
SET qtd = 49
WHERE idEquipamento = 1;

SELECT * FROM equipamento

UPDATE aluguel
SET dataHoraRetirada = '24/12/08 15:00'
WHERE idCliente = 11;

UPDATE aluguel
SET dataHoraDevolucao = '24/12/08 16:00'
WHERE idCliente = 11;


INSERT INTO aluguel
(idCliente,idFuncionario,dataHoraRetirada,dataHoraDevolucao,valorAPagar,valorPago,pago,formaPagamento,qtVezes,idEquipamentos)
VALUES 
('9','3','24/12/10 14:00','24/12/20 15:00','7','7','1','dinheiro',null,'1')

UPDATE equipamento
SET qtd = 98
WHERE idEquipamento = 2;

SELECT * FROM equipamento

SELECT * FROM aluguel

update aluguel
SET idEquipamentos = 2
WHERE idCliente = 9;

INSERT INTO aluguel
(idCliente,idFuncionario,dataHoraRetirada,dataHoraDevolucao,valorAPagar,valorPago,pago,formaPagamento,qtVezes,idEquipamentos)
VALUES 
('6','1','24/12/27 8:00','24/12/27 9:00','7','7','1','Pix',NULL,'3')

UPDATE equipamento
SET qtd = 39
WHERE idEquipamento = 3;

INSERT INTO aluguel
(idCliente,idFuncionario,dataHoraRetirada,dataHoraDevolucao,valorAPagar,valorPago,pago,formaPagamento,qtVezes,idEquipamentos)
VALUES 
('6','1','24/12/28 10:00','24/12/28 13:00','9','9','1','Pix',NULL,'4'),
('6','1','24/12/28 10:00','24/12/28 13:00','9','9','1','Pix',NULL,'2')

SELECT * FROM aluguel

SELECT * FROM equipamento

UPDATE aluguel
SET valorPago = 6
WHERE idCliente = 6;

UPDATE aluguel
SET valorAPagar = 6
WHERE idCliente = 6;

UPDATE equipamento
SET qtd = 59
WHERE idEquipamento = 4;

UPDATE equipamento
SET qtd = 96
WHERE idEquipamento = 2;

SELECT * FROM cliente
ORDER BY nomeCliente;

SELECT * FROM funcionario
ORDER BY nomeFuncionario;

SELECT * FROM aluguel
ORDER BY dataHoraRetirada;

SELECT * FROM cliente
WHERE cidade = 'santos';

SELECT * FROM equipamento
ORDER BY qtd;

SELECT * FROM cliente
WHERE nomeLogradouro = 'Mora em casa'
ORDER BY nomeCliente;

SELECT * FROM cliente
WHERE estado <> 'SP';

UPDATE cliente
SET estado = 'SP'
WHERE idCliente = 18;

UPDATE cliente
SET estado = 'AM'
WHERE idCliente = 19;

SELECT * FROM cliente

SELECT * FROM cliente
WHERE nomeCliente LIKE  'A%';

SELECT * FROM cliente
WHERE nomeCliente LIKE 'M%' AND estado = 'PE';



SELECT * FROM equipamento
WHERE nomeEquipamento LIKE 'Cadeiras%'
ORDER BY qtd DESC ;

SELECT * FROM Aluguel

SELECT * FROM aluguel
WHERE dataHoraRetirada BETWEEN '24/12/25' AND '24/12/31';