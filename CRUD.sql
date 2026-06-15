-- =====================================================
-- EXEMPLOS DE CRUD
-- Sistema de Delivery de Alimentos
-- =====================================================

-- =============== CREATE (INSERT) ===============
-- Exemplo 1: Inserir um novo cliente
INSERT INTO CLIENTE VALUES ('99999999999', 'Novo Cliente', '11999999999', 'Rua Nova', 9999, 'Bairro Novo');

-- Exemplo 2: Inserir um novo entregador
INSERT INTO ENTREGADOR VALUES ('99988877766', 'Novo Entregador', 'Moto Suzuki');

-- Exemplo 3: Inserir um novo restaurante
INSERT INTO RESTAURANTE VALUES ('99999999000001', 'Novo Restaurante', '1199999999', 'Avenida Nova', 5000, 'Centro');

-- Exemplo 4: Inserir um novo fornecedor
INSERT INTO FORNECEDOR VALUES ('99999999000002', 'Produtos Novos', 99.99);

-- Exemplo 5: Inserir um novo pedido
INSERT INTO PEDIDOS VALUES (999, 'Prato Novo', 75.00, 'Sem alho', '2026-06-14', DEFAULT, '99999999999', '99988877766', '99999999000001');

-- =============== READ (SELECT) ===============
-- Exemplo 1: Selecionar todos os clientes
SELECT * FROM CLIENTE;

-- Exemplo 2: Selecionar cliente específico por CPF
SELECT * FROM CLIENTE WHERE CPF = '12345678901';

-- Exemplo 3: Selecionar todos os pedidos ordenados por preço
SELECT * FROM PEDIDOS ORDER BY Preco DESC;

-- Exemplo 4: Selecionar restaurantes de um bairro específico
SELECT * FROM RESTAURANTE WHERE End_Bairro = 'Pinheiros';

-- Exemplo 5: Selecionar entregadores com moto
SELECT * FROM ENTREGADOR WHERE Veiculo LIKE '%Moto%';

-- Exemplo 6: JOIN - Selecionar pedidos com dados do cliente
SELECT P.ID_Pedido, P.Nome, P.Preco, C.Nome AS Cliente, C.Telefone
FROM PEDIDOS P
JOIN CLIENTE C ON P.CPF_Cliente = C.CPF
ORDER BY P.ID_Pedido;

-- Exemplo 7: JOIN - Selecionar pedidos com dados do restaurante
SELECT P.ID_Pedido, P.Nome, R.Nome AS Restaurante, P.Preco
FROM PEDIDOS P
JOIN RESTAURANTE R ON P.CNPJ_Restaurante = R.CNPJ
WHERE P.Preco > 50
ORDER BY P.Preco DESC;

-- Exemplo 8: Contar quantos pedidos cada cliente fez
SELECT C.Nome, COUNT(P.ID_Pedido) AS Total_Pedidos
FROM CLIENTE C
LEFT JOIN PEDIDOS P ON C.CPF = P.CPF_Cliente
GROUP BY C.CPF, C.Nome
ORDER BY Total_Pedidos DESC;

-- =============== UPDATE ===============
-- Exemplo 1: Atualizar telefone de um cliente
UPDATE CLIENTE SET Telefone = '11987654999' WHERE CPF = '99999999999';

-- Exemplo 2: Atualizar restrição de um pedido
UPDATE PEDIDOS SET Restricao = 'Sem cebola, sem alho' WHERE ID_Pedido = 999;

-- Exemplo 3: Atualizar endereço de um restaurante
UPDATE RESTAURANTE SET End_Rua = 'Avenida Atualizada', End_Numero = 7777 WHERE CNPJ = '99999999000001';

-- Exemplo 4: Atualizar veículo de um entregador
UPDATE ENTREGADOR SET Veiculo = 'Bike Elétrica Nova' WHERE CNH = '99988877766';

-- Exemplo 5: Atualizar preço de um produto no fornecedor
UPDATE FORNECEDOR SET Precos = 120.50 WHERE CNPJ = '99999999000002';

-- =============== DELETE ===============
-- Exemplo 1: Deletar um pedido (precisa remover as referências primeiro)
DELETE FROM PEDIDOS WHERE ID_Pedido = 999;

-- Exemplo 2: Deletar um cliente (remover pedidos associados primeiro)
DELETE FROM PEDIDOS WHERE CPF_Cliente = '99999999999';
DELETE FROM CLIENTE WHERE CPF = '99999999999';

-- Exemplo 3: Deletar um entregador
DELETE FROM ENTREGADOR WHERE CNH = '99988877766';

-- Exemplo 4: Deletar um fornecedor (remover relacionamentos N:N primeiro)
DELETE FROM FORNECE WHERE CNPJ_Fornecedor = '99999999000002';
DELETE FROM FORNECEDOR WHERE CNPJ = '99999999000002';

-- Exemplo 5: Deletar um restaurante (remover pedidos e relacionamentos primeiro)
DELETE FROM PEDIDOS WHERE CNPJ_Restaurante = '99999999000001';
DELETE FROM FORNECE WHERE CNPJ_Restaurante = '99999999000001';
DELETE FROM RESTAURANTE WHERE CNPJ = '99999999000001';
