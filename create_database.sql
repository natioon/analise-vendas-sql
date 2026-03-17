USE MASTER
CREATE DATABASE vendas_db;
USE vendas_db

CREATE TABLE Clientes( 
	idCliente INT IDENTITY(1,1 )PRIMARY KEY,
	Nome VARCHAR (100) NOT NULL,
	Cidade VARCHAR (100) NOT NULL,
	Estado VARCHAR  (2) NOT NULL);
CREATE TABLE Produtos( 
	idProduto INT IDENTITY(1,1) PRIMARY KEY, 
	NomeProduto VARCHAR (150) NOT NULL,
	Categoria VARCHAR (100) NOT NULL,
	PrecoProduto DECIMAL (10,2) NOT NULL CHECK (PrecoProduto >= 0)
	);
CREATE TABLE Pedidos( 
	idPedido INT IDENTITY (1,1) PRIMARY KEY,
	idCliente INT NOT NULL,
	DataPedido DATE NOT NULL,
	CONSTRAINT FK_Pedidos_Cliente FOREIGN KEY (idCliente) REFERENCES Clientes(idCliente)
	);
USE vendas_db
CREATE TABLE Itens_Pedido(  
    idItens INT IDENTITY (1,1) PRIMARY KEY,
    idPedido INT NOT NULL,
    idProduto INT NOT NULL,
    Quantidade INT NOT NULL CHECK (Quantidade >= 0),
    PrecoUnitario DECIMAL(10,2) NOT NULL CHECK (PrecoUnitario >= 0),

    CONSTRAINT FK_itens_pedido_pedidos 
        FOREIGN KEY (idPedido) 
        REFERENCES Pedidos(idPedido),

    CONSTRAINT FK_itens_pedido_produtos 
        FOREIGN KEY (idProduto) 
        REFERENCES Produtos(idProduto)
);



	
	