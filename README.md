# Modelagem de Banco de Dados - Sistema de Delivery

## 📋 Índice
1. [Cenário](#cenário)
2. [Modelagem Conceitual](#modelagem-conceitual)
3. [Modelagem Lógica](#modelagem-lógica)
4. [Modelagem Física](#modelagem-física)
5. [CRUD](#crud)
6. [Relatórios](#relatórios)

---

## Cenário

### Descrição do Sistema
Sistema de **Delivery de Alimentos** que gerencia pedidos entre clientes, restaurantes e entregadores. O sistema controla o fluxo completo: desde o cadastro do cliente até a entrega do pedido.

### Entidades Principais

**1. Cliente**
- Identifica pessoas que fazem pedidos
- Atributos simples: Nome, Telefone
- Atributos compostos: Endereço (Rua, Número, Bairro)
- Chave primária: CPF

**2. Restaurante**
- Fornecedores de refeições
- Atributos simples: Nome, Telefone
- Atributos compostos: Endereço (Rua, Número, Bairro)
- Chave primária: CNPJ

**3. Pedidos**
- Representa as encomendas feitas pelos clientes
- Atributos simples: Preço, Restrição
- Atributo derivado: Total (calculado)
- Atributo simples: Data_Producao
- Chaves estrangeiras: CPF_Cliente, CNH_Entregador, CNPJ_Restaurante

**4. Entregador**
- Profissionais responsáveis pela entrega
- Atributos simples: Nome, Veículo
- Chave primária: CNH

**5. Fornecedor**
- Fornecedores de produtos para restaurantes
- Atributos simples: Produtos, Preços
- Chave primária: CNPJ

### Relacionamentos

| Relacionamento | Cardinalidade | Descrição |
|---|---|---|
| Cliente - Pedidos | 1:N | Um cliente pode fazer vários pedidos |
| Restaurante - Pedidos | 1:N | Um restaurante atende vários pedidos |
| Entregador - Pedidos | 1:1 | Um entregador entrega um pedido por vez |
| Entregador - Veículo | 1:1 | Um entregador tem um veículo |
| Fornecedor - Restaurante | N:N | Um fornecedor abastece vários restaurantes e vice-versa |

### Tipos de Atributos Utilizados
✅ **Simples**: Nome, Preço, Telefone  
✅ **Compostos**: Endereço (Rua, Número, Bairro)  
✅ **Multivalorados**: Telefone (Cliente e Restaurante podem ter múltiplos)  
✅ **Derivados**: Total, Validade  
✅ **Chave**: CPF, CNPJ, CNH, ID_Pedido

---

## Modelagem Conceitual

### Diagrama Entidade-Relacionamento (DER)

O DER apresenta as 5 entidades principais com seus atributos e relacionamentos:
- **Retângulos**: Entidades (Cliente, Restaurante, Pedidos, Entregador, Fornecedor)
- **Óvalos**: Atributos
- **Losangos**: Relacionamentos
- **Cardinalidades**: 1:1, 1:N, N:N conforme especificado acima

---

## Modelagem Lógica

### Estrutura das Tabelas

```
CLIENTE (CPF_PK, Nome, Telefone, End_Rua, End_Numero, End_Bairro)

PEDIDOS (ID_Pedido_PK, Nome, Preço, Restrição, Data_Produção, 
         CPF_Cliente_FK, CNH_Entregador_FK, CNPJ_Restaurante_FK)

ENTREGADOR (CNH_PK, Nome, Veículo)

RESTAURANTE (CNPJ_PK, Nome, Telefone, End_Rua, End_Numero, End_Bairro)

FORNECEDOR (CNPJ_PK, Produtos, Preços)

FORNECE (CNPJ_Fornecedor_FK, CNPJ_Restaurante_FK)
```

### Chaves
- **PK (Primary Key)**: CPF, CNPJ, CNH, ID_Pedido
- **FK (Foreign Key)**: CPF_Cliente, CNH_Entregador, CNPJ_Restaurante (em PEDIDOS); CNPJ_Fornecedor, CNPJ_Restaurante (em FORNECE)

---

## Modelagem Física

### Script SQL Completo

Ver arquivo `script_criacao.sql` com:
- CREATE TABLE para todas as entidades
- Tipos de dados (VARCHAR, INT, DATE, DECIMAL)
- Constraints (PK, FK, NOT NULL, UNIQUE)
- Índices para otimização

---

## CRUD

### CREATE (INSERT)
Exemplo inserindo um novo cliente:
```sql
INSERT INTO CLIENTE VALUES ('12345678901', 'João Silva', '11987654321', 'Rua A', 123, 'Centro');
```

### READ (SELECT)
Exemplo consultando um cliente:
```sql
SELECT * FROM CLIENTE WHERE CPF = '12345678901';
```

### UPDATE
Exemplo atualizando telefone:
```sql
UPDATE CLIENTE SET Telefone = '11987654320' WHERE CPF = '12345678901';
```

### DELETE
Exemplo deletando um cliente:
```sql
DELETE FROM CLIENTE WHERE CPF = '12345678901';
```

Ver arquivo `crud_exemplos.sql` para exemplos completos.

---

## Relatórios

### 10 Consultas SQL de Relatório

1. **Listar todos os pedidos com dados do cliente e restaurante** - JOIN entre PEDIDOS, CLIENTE, RESTAURANTE
2. **Contar pedidos por entregador** - GROUP BY com COUNT
3. **Pedidos por cliente ordenados por valor** - ORDER BY DESC
4. **Restaurantes com maior valor em pedidos** - SUM com GROUP BY
5. **Clientes que fizeram pedidos em uma data específica** - WHERE com DATE
6. **Entregadores e seus veículos** - SELECT com dados de ENTREGADOR
7. **Fornecedores e restaurantes que abastecem** - JOIN N:N via FORNECE
8. **Pedidos com restrição alimentar** - WHERE com LIKE
9. **Total de vendas por restaurante** - SUM com JOIN
10. **Clientes mais frequentes (TOP 5)** - ORDER BY LIMIT 5

Ver arquivo `relatorios.sql` para todas as consultas com detalhes.

---

## 📁 Estrutura do Repositório

```
modelagem-banco-dados-delivery/
├── README.md (este arquivo)
├── script_criacao.sql (CREATE TABLE com todas as tabelas)
├── inserts_dados.sql (Mínimo 50 registros por tabela)
├── crud_exemplos.sql (Exemplos de INSERT, SELECT, UPDATE, DELETE)
└── relatorios.sql (10 consultas SQL de relatório)
```

---

## 🛠️ Como Usar

1. **Crie o banco de dados** (Supabase, PostgreSQL ou local):
   ```bash
   psql -U seu_usuario < script_criacao.sql
   ```

2. **Insira os dados**:
   ```bash
   psql -U seu_usuario < inserts_dados.sql
   ```

3. **Execute as consultas de CRUD**:
   ```bash
   psql -U seu_usuario < crud_exemplos.sql
   ```

4. **Execute os relatórios**:
   ```bash
   psql -U seu_usuario < relatorios.sql
   ```

---

**Trabalho completo de Modelagem de Banco de Dados**  
Data: Junho de 2026