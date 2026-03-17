USE vendas_db
CREATE TABLE stg_clientes (
    nome VARCHAR(100),
    cidade VARCHAR(100),
    estado CHAR(2)
);

CREATE TABLE stg_produtos (
    nome_produto VARCHAR(100),
    categoria VARCHAR(50),
    preco DECIMAL(10, 2)
);

CREATE TABLE stg_pedidos (
    cliente_id INT,
    data_pedido DATE
);

CREATE TABLE stg_itens_pedido (
    pedido_id INT,
    produto_id INT,
    quantidade INT,
    preco_unitario DECIMAL(10, 2)
);

BULK
INSERT
	stg_clientes
FROM
	'/tmp/clientes.csv'
WITH (
    FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n'
);

BULK
INSERT
	stg_produtos
FROM
	'/tmp/produtos.csv'
WITH (
    FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n'
);

BULK
INSERT
	stg_pedidos
FROM
	'/tmp/pedidos.csv'
WITH (
    FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n'
);

BULK
INSERT
	stg_itens_pedido
FROM
	'/tmp/itens_pedido.csv'
WITH (
    FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n'
);

INSERT
	INTO
	clientes (nome,
	cidade,
	estado)
SELECT
	nome,
	cidade,
	estado
FROM
	stg_clientes;

INSERT
	INTO
	Produtos (NomeProduto,
	Categoria,
	PrecoProduto)
SELECT
	nome_produto,
	categoria,
	preco
FROM
	stg_produtos;

INSERT
	INTO
	Pedidos (idCliente,
	DataPedido)
SELECT
	cliente_id,
	data_pedido
FROM
	stg_pedidos;

INSERT
	INTO
	Itens_Pedido (idPedido,
	idProduto,
	Quantidade,
	PrecoUnitario)
SELECT
	pedido_id,
	produto_id,
	quantidade,
	preco_unitario
FROM
	stg_itens_pedido;
SELECT *  FROM Pedidos
