# 📊 Análise de Vendas com SQL Server

## 🎯 Objetivo

Este projeto foi desenvolvido para praticar SQL com foco em análise de dados de vendas.
Foram utilizadas consultas envolvendo JOIN, agregações e cálculos de faturamento.

---

## 🗄️ Estrutura do Banco

O banco de dados é composto por 4 tabelas:

* **Clientes** → dados dos clientes
* **Produtos** → catálogo de produtos
* **Pedidos** → registros de compras
* **Itens_Pedido** → itens de cada pedido

---

## 📊 Consultas Realizadas

* Pedidos com nome do cliente
* Itens por pedido com produtos
* Faturamento total por pedido
* Total gasto por cliente
* Produtos mais vendidos
* Produto que mais faturou
* Ticket médio dos pedidos
* Pedidos por cidade

---

## 🔎 Insights

* Produto que mais faturou: **Notebook Dell**
* Ticket médio: **R$ 1571,11**
* Total faturado aproximado: **R$ 14.140**

---

## 🛠️ Tecnologias Utilizadas

* SQL Server
* Docker
* DBeaver

---

## ▶️ Como Executar

1. Executar o script `create_database.sql`
2. Executar o script `load_data.sql`
3. Executar o script `queries.sql`

---

## 📁 Estrutura do Projeto

```
analise-vendas-sql/
├── README.md
├── create_database.sql
├── load_data.sql
├── queries.sql
└── dados/
```
