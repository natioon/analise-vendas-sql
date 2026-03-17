USE vendas_db;

-- =========================================
-- 0. Visualização das tabelas (debug / apoio)
-- =========================================

SELECT * FROM Clientes;
SELECT * FROM Produtos;
SELECT * FROM Pedidos;
SELECT * FROM Itens_Pedido;

-- =========================================
-- 1. Pedidos com nome do cliente
-- =========================================

SELECT 
    p.idPedido,
    p.DataPedido,
    c.Nome
FROM Pedidos p
JOIN Clientes c
    ON p.idCliente = c.idCliente
ORDER BY p.DataPedido;

-- =========================================
-- 2. Itens por pedido com produto
-- =========================================

SELECT 
    p.NomeProduto,
    ip.Quantidade,
    ip.PrecoUnitario,
    ip.idPedido
FROM Itens_Pedido ip
JOIN Produtos p
    ON ip.idProduto = p.idProduto
ORDER BY ip.idPedido;

-- =========================================
-- 3. Faturamento total por pedido
-- =========================================

SELECT 
    idPedido,
    SUM(Quantidade * PrecoUnitario) AS TotalPedido
FROM Itens_Pedido
GROUP BY idPedido
ORDER BY idPedido;

-- =========================================
-- 4. Total gasto por cliente
-- =========================================

SELECT 
    c.Nome,
    SUM(ip.Quantidade * ip.PrecoUnitario) AS Total
FROM Itens_Pedido ip
JOIN Pedidos p
    ON ip.idPedido = p.idPedido
JOIN Clientes c
    ON p.idCliente = c.idCliente
GROUP BY c.idCliente, c.Nome
ORDER BY c.Nome;

-- =========================================
-- 5. Produtos mais vendidos (quantidade)
-- =========================================

SELECT 
    p.NomeProduto,
    SUM(ip.Quantidade) AS TotalQuantidadeVendida
FROM Itens_Pedido ip
JOIN Produtos p 
    ON p.idProduto = ip.idProduto
GROUP BY p.idProduto, p.NomeProduto  
ORDER BY TotalQuantidadeVendida DESC;

-- =========================================
-- 6. Ticket médio dos pedidos
-- =========================================

SELECT 
    AVG(TotalPedidos) AS TicketMedio
FROM (
    SELECT 
        idPedido,
        SUM(Quantidade * PrecoUnitario) AS TotalPedidos
    FROM Itens_Pedido
    GROUP BY idPedido
) AS Total;

-- =========================================
-- 7. Pedidos por cidade
-- =========================================

SELECT 
    c.Cidade,
    COUNT(p.idPedido) AS QuantidadePedidos
FROM Clientes c
JOIN Pedidos p
    ON c.idCliente = p.idCliente
GROUP BY c.Cidade
ORDER BY c.Cidade;

-- =========================================
-- 8. Produto que mais faturou
-- =========================================

SELECT TOP 1 
    p.NomeProduto,
    SUM(ip.Quantidade * ip.PrecoUnitario) AS FaturamentoTotal
FROM Produtos p
JOIN Itens_Pedido ip 
    ON p.idProduto = ip.idProduto
GROUP BY p.idProduto, p.NomeProduto
ORDER BY FaturamentoTotal DESC;
