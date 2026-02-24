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


INSERT FROM cliente
(
