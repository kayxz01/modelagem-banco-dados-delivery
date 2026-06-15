-- =====================================================
-- RELATÓRIOS - 10 CONSULTAS SQL
-- Sistema de Delivery de Alimentos
-- =====================================================

-- RELATÓRIO 1: Listar todos os pedidos com dados do cliente e restaurante
-- Descrição: Exibe informações completas de cada pedido com nome do cliente e restaurante
SELECT 
    P.ID_Pedido,
    P.Nome AS Prato,
    P.Preco,
    P.Total,
    P.Restricao,
    P.Data_Producao,
    C.Nome AS Cliente,
    C.Telefone AS Telefone_Cliente,
    R.Nome AS Restaurante,
    E.Nome AS Entregador
FROM PEDIDOS P
JOIN CLIENTE C ON P.CPF_Cliente = C.CPF
JOIN RESTAURANTE R ON P.CNPJ_Restaurante = R.CNPJ
LEFT JOIN ENTREGADOR E ON P.CNH_Entregador = E.CNH
ORDER BY P.Data_Producao DESC;

-- RELATÓRIO 2: Contar pedidos por entregador com valor total
-- Descrição: Mostra quantos pedidos cada entregador fez e o faturamento total
SELECT 
    E.CNH,
    E.Nome,
    E.Veiculo,
    COUNT(P.ID_Pedido) AS Total_Pedidos,
    SUM(P.Total) AS Faturamento_Total
FROM ENTREGADOR E
LEFT JOIN PEDIDOS P ON E.CNH = P.CNH_Entregador
GROUP BY E.CNH, E.Nome, E.Veiculo
ORDER BY Total_Pedidos DESC;

-- RELATÓRIO 3: Pedidos por cliente ordenados por valor (maior para menor)
-- Descrição: Exibe todos os pedidos de cada cliente com o valor total
SELECT 
    C.CPF,
    C.Nome,
    COUNT(P.ID_Pedido) AS Total_Pedidos,
    SUM(P.Total) AS Gasto_Total,
    AVG(P.Preco) AS Ticket_Medio
FROM CLIENTE C
LEFT JOIN PEDIDOS P ON C.CPF = P.CPF_Cliente
GROUP BY C.CPF, C.Nome
HAVING COUNT(P.ID_Pedido) > 0
ORDER BY Gasto_Total DESC;

-- RELATÓRIO 4: Restaurantes com maior valor em pedidos (TOP 10)
-- Descrição: Ranking dos restaurantes pelo faturamento total
SELECT 
    R.CNPJ,
    R.Nome,
    R.End_Bairro,
    COUNT(P.ID_Pedido) AS Total_Pedidos,
    SUM(P.Total) AS Faturamento_Total,
    AVG(P.Preco) AS Ticket_Medio
FROM RESTAURANTE R
LEFT JOIN PEDIDOS P ON R.CNPJ = P.CNPJ_Restaurante
GROUP BY R.CNPJ, R.Nome, R.End_Bairro
HAVING COUNT(P.ID_Pedido) > 0
ORDER BY Faturamento_Total DESC
LIMIT 10;

-- RELATÓRIO 5: Clientes que fizeram pedidos em uma data específica
-- Descrição: Filtrar pedidos de um período específico com detalhes do cliente
SELECT 
    P.Data_Producao,
    C.Nome AS Cliente,
    C.Telefone,
    P.ID_Pedido,
    P.Nome AS Prato,
    P.Preco,
    P.Total
FROM PEDIDOS P
JOIN CLIENTE C ON P.CPF_Cliente = C.CPF
WHERE P.Data_Producao BETWEEN '2026-06-10' AND '2026-06-14'
ORDER BY P.Data_Producao, P.ID_Pedido;

-- RELATÓRIO 6: Entregadores e seus veículos com dados de contact
-- Descrição: Lista completa de entregadores disponíveis
SELECT 
    E.CNH,
    E.Nome,
    E.Veiculo,
    COUNT(P.ID_Pedido) AS Entregas_Realizadas
FROM ENTREGADOR E
LEFT JOIN PEDIDOS P ON E.CNH = P.CNH_Entregador
GROUP BY E.CNH, E.Nome, E.Veiculo
ORDER BY E.Nome;

-- RELATÓRIO 7: Fornecedores e restaurantes que abastecem (N:N)
-- Descrição: Mostra a rede de fornecimento entre fornecedores e restaurantes
SELECT 
    F.CNPJ AS Fornecedor_CNPJ,
    F.Produtos,
    F.Precos,
    R.CNPJ AS Restaurante_CNPJ,
    R.Nome AS Restaurante,
    R.End_Bairro
FROM FORNECEDOR F
JOIN FORNECE FN ON F.CNPJ = FN.CNPJ_Fornecedor
JOIN RESTAURANTE R ON FN.CNPJ_Restaurante = R.CNPJ
ORDER BY F.Produtos, R.Nome;

-- RELATÓRIO 8: Pedidos com restrição alimentar
-- Descrição: Filtra pedidos com restrições para melhor atendimento
SELECT 
    P.ID_Pedido,
    P.Nome AS Prato,
    P.Restricao,
    C.Nome AS Cliente,
    C.Telefone,
    R.Nome AS Restaurante,
    P.Data_Producao
FROM PEDIDOS P
JOIN CLIENTE C ON P.CPF_Cliente = C.CPF
JOIN RESTAURANTE R ON P.CNPJ_Restaurante = R.CNPJ
WHERE P.Restricao IS NOT NULL
ORDER BY P.Data_Producao, P.ID_Pedido;

-- RELATÓRIO 9: Total de vendas por restaurante com endereço
-- Descrição: Resumo de desempenho de cada restaurante
SELECT 
    R.Nome,
    R.End_Rua || ', ' || R.End_Numero || ', ' || R.End_Bairro AS Endereco_Completo,
    R.Telefone,
    COUNT(P.ID_Pedido) AS Total_Vendas,
    SUM(P.Preco) AS Receita_Bruta,
    SUM(P.Total) AS Receita_Liquida,
    ROUND(AVG(P.Preco), 2) AS Ticket_Medio
FROM RESTAURANTE R
LEFT JOIN PEDIDOS P ON R.CNPJ = P.CNPJ_Restaurante
GROUP BY R.CNPJ, R.Nome, R.End_Rua, R.End_Numero, R.End_Bairro, R.Telefone
ORDER BY Receita_Liquida DESC;

-- RELATÓRIO 10: Clientes mais frequentes (TOP 5)
-- Descrição: Identificar clientes VIP com maior número de pedidos
SELECT 
    C.CPF,
    C.Nome,
    C.Telefone,
    C.End_Rua || ', ' || C.End_Numero || ', ' || C.End_Bairro AS Endereco_Completo,
    COUNT(P.ID_Pedido) AS Total_Pedidos,
    SUM(P.Total) AS Gasto_Total,
    MAX(P.Data_Producao) AS Ultimo_Pedido,
    ROUND(AVG(P.Preco), 2) AS Ticket_Medio
FROM CLIENTE C
JOIN PEDIDOS P ON C.CPF = P.CPF_Cliente
GROUP BY C.CPF, C.Nome, C.Telefone, C.End_Rua, C.End_Numero, C.End_Bairro
ORDER BY Total_Pedidos DESC
LIMIT 5;