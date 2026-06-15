-- =====================================================
-- MODELAGEM FÍSICA - SCRIPT DE CRIAÇÃO
-- Sistema de Delivery de Alimentos
-- =====================================================

-- Criação da tabela CLIENTE
CREATE TABLE CLIENTE (
    CPF VARCHAR(11) PRIMARY KEY NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Telefone VARCHAR(20) NOT NULL,
    End_Rua VARCHAR(100) NOT NULL,
    End_Numero INT NOT NULL,
    End_Bairro VARCHAR(50) NOT NULL
);

-- Criação da tabela ENTREGADOR
CREATE TABLE ENTREGADOR (
    CNH VARCHAR(11) PRIMARY KEY NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Veiculo VARCHAR(100) NOT NULL
);

-- Criação da tabela RESTAURANTE
CREATE TABLE RESTAURANTE (
    CNPJ VARCHAR(14) PRIMARY KEY NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Telefone VARCHAR(20) NOT NULL,
    End_Rua VARCHAR(100) NOT NULL,
    End_Numero INT NOT NULL,
    End_Bairro VARCHAR(50) NOT NULL
);

-- Criação da tabela FORNECEDOR
CREATE TABLE FORNECEDOR (
    CNPJ VARCHAR(14) PRIMARY KEY NOT NULL,
    Produtos VARCHAR(255) NOT NULL,
    Precos DECIMAL(10, 2) NOT NULL
);

-- Criação da tabela PEDIDOS
CREATE TABLE PEDIDOS (
    ID_Pedido INT PRIMARY KEY NOT NULL,
    Nome VARCHAR(100) NOT NULL,
    Preco DECIMAL(10, 2) NOT NULL,
    Restricao VARCHAR(255),
    Data_Producao DATE NOT NULL,
    Total DECIMAL(10, 2) GENERATED ALWAYS AS (Preco * 1.1) STORED,
    CPF_Cliente VARCHAR(11) NOT NULL,
    CNH_Entregador VARCHAR(11),
    CNPJ_Restaurante VARCHAR(14) NOT NULL,
    FOREIGN KEY (CPF_Cliente) REFERENCES CLIENTE(CPF),
    FOREIGN KEY (CNH_Entregador) REFERENCES ENTREGADOR(CNH),
    FOREIGN KEY (CNPJ_Restaurante) REFERENCES RESTAURANTE(CNPJ)
);

-- Criação da tabela FORNECE (Relacionamento N:N)
CREATE TABLE FORNECE (
    CNPJ_Fornecedor VARCHAR(14) NOT NULL,
    CNPJ_Restaurante VARCHAR(14) NOT NULL,
    PRIMARY KEY (CNPJ_Fornecedor, CNPJ_Restaurante),
    FOREIGN KEY (CNPJ_Fornecedor) REFERENCES FORNECEDOR(CNPJ),
    FOREIGN KEY (CNPJ_Restaurante) REFERENCES RESTAURANTE(CNPJ)
);

-- Criação de índices para otimização
CREATE INDEX idx_cliente_nome ON CLIENTE(Nome);
CREATE INDEX idx_restaurante_nome ON RESTAURANTE(Nome);
CREATE INDEX idx_pedidos_cliente ON PEDIDOS(CPF_Cliente);
CREATE INDEX idx_pedidos_entregador ON PEDIDOS(CNH_Entregador);
CREATE INDEX idx_pedidos_restaurante ON PEDIDOS(CNPJ_Restaurante);
CREATE INDEX idx_pedidos_data ON PEDIDOS(Data_Producao);

COMMIT;