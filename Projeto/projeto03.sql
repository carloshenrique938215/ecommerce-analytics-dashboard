-- ==============================
--          Tabela Base
-- ==============================

WITH tb_base AS(
    SELECT
        *,
        date(substr(Order_Date, -4) || '-' ||
        printF('%02d', substr(Order_Date, 1,
        instr(Order_Date, '/') - 1)) || '-' ||
        printF('%02d',
        substr(Order_Date, instr(Order_Date, '/') + 1,
        instr(substr(Order_Date,
        instr(Order_Date, '/') + 1), '/') - 1))) AS Data_Pedido,
        date(substr(Ship_Date, -4) || '-' ||
        printF('%02d', substr(Ship_Date, 1,
        instr(Ship_Date, '/') - 1)) || '-' ||
        printF('%02d',
        substr(Ship_Date, instr(Ship_Date, '/') + 1,
        instr(substr(Ship_Date,
        instr(Ship_Date, '/') + 1), '/') - 1))) AS Data_Envio

    FROM projeto03
),

-- ==============================
--       Faturamento Total
-- ==============================

tb_Faturamento_Total AS (
    SELECT
        round(sum(sales),2) AS Faturamento_Total

    FROM tb_base
),

-- ==============================
--         Ticket Médio
-- ==============================

tb_Ticket_Medio AS (
    SELECT
        strFtime('%Y-%m', Data_Pedido) AS MesAno,
        round(sum(sales) / 
        count(DISTINCT Order_ID), 2) AS Ticket_Medio

    FROM tb_base
    GROUP BY MesAno
),

-- ==============================
--     Quantidade de Clientes
-- ==============================

tb_Quantidade_Clientes AS (
    SELECT
        count( DISTINCT Customer_ID) AS qtd_clientes

    FROM tb_base
),

-- ============================================
--   Quanto gasto por clientes e Ticket Medio
-- ============================================

tb_Clientes AS (
    SELECT
        Customer_ID,
        Customer_Name,
        round(sum(sales), 2) AS Faturamento_Clientes,
        round(sum(Sales) / count(DISTINCT Order_ID), 2) AS Ticket_Medio

    FROM tb_base
    GROUP BY Customer_ID, Customer_Name
),

-- ==============================
--    Segmento que mais compra
-- ==============================

tb_Faturamento_Segmento AS (
    SELECT
        Segment,
        round(sum(sales), 2) AS Faturamento_Segmento

    FROM tb_base
    GROUP BY Segment
    ORDER BY Faturamento_Segmento DESC
),

-- ======================================================
--   Produtos que mais vendem e Faturam e dar Prejuizo
-- ======================================================

tb_Produtos AS (
    SELECT
        Product_ID,
        Product_Name,
        sum(Quantity) AS QuantidadeTotal,
        round(sum(Sales), 2) AS FaturamentoProduto,
        round(sum(Profit), 2) AS LucroProduto

    FROM tb_base
    GROUP BY Product_ID, Product_Name
    ORDER BY FaturamentoProduto DESC
),

-- ==============================
--   Faturamento por Categoria
-- ==============================

tb_Categoria AS (
    SELECT
        strFtime('%Y-%m', Data_Pedido) AS MesAno,
        Category,
        round(sum(Sales), 2) AS FaturamentoCategoria,
        round(sum(Profit), 2) AS LucroCategoria

    FROM tb_base
    GROUP BY MesAno, Category
),

-- ==================================
--   Faturamento por SubCategoria
-- ==================================

tb_Faturamento_subCategoria AS (
    SELECT
        Sub_Category,
        round(sum(Sales),2) AS FaturamentoSubcategoria

    FROM tb_base
    GROUP BY Sub_Category
),

-- ==============================
--  Evolução ao Longo do tempo
-- ==============================

tb_Faturamento_Anual AS (
    SELECT 
        strFtime('%Y', Data_Pedido) AS Ano,
        round(sum(Sales), 2) AS FaturamentoAnual

    FROM tb_base
    GROUP BY Ano
    ORDER BY Ano
),

-- ==============================
--         Sazonalidade
-- ==============================

tb_Sazonalidade AS (
    SELECT
        strFtime('%Y-%m', Data_Pedido) AS MesAno,
        round(sum(Sales), 2) AS Faturamentomensal

    FROM tb_base
    GROUP BY MesAno
    ORDER BY MesAno
),

-- ==============================
--         Desconto Médio
-- ==============================

tb_DescontoMedio AS (
    SELECT
        round(avg(Discount), 2) AS DescontoMedio

    FROM tb_base
),

-- ==============================
--   Relação Desconto x Lucro
-- ==============================

tb_Relacao_Desconto_Lucro AS (
    SELECT
        Discount,
        round(avg(Profit), 2) AS Lucro_Medio,
        round(avg(Sales), 2) AS Vendas_Media

    FROM tb_base
    GROUP BY Discount
),

-- ==============================
--       Vendas por Região
-- ==============================

tb_Regiao AS (
    SELECT 
        Region,
        count(DISTINCT Order_ID) AS Qtd_Pedidos,
        round(sum(sales), 2) AS Faturamento

    FROM tb_base
    GROUP BY Region
),

-- ==============================
--        Vendas por estado
-- ==============================

tb_Estados AS (
    SELECT 
        strFtime('%Y-%m', Data_Pedido) AS MesAno,
        State,
        count(DISTINCT Order_ID) AS Qtd_Pedidos,
        round(sum(sales), 2) AS Faturamento

    FROM tb_base
    GROUP BY State
),

-- ==============================
--    Tempo medio de entrega
-- ==============================

tb_Tempo_medio_entrega AS (

    SELECT
        round(avg(julianday(Data_Envio) - 
        julianday(Data_Pedido)), 2) AS TempoMedio_Entrega
    
    FROM tb_base
    ),

-- ==============================
--   Ship_Mode mais utilizado
-- ==============================

tb_Ship_Mode_mais_utilizado AS (
SELECT
    Ship_Mode,
    count(DISTINCT Order_ID) AS Total_Utilizado

FROM tb_base
GROUP BY Ship_Mode
ORDER BY Total_Utilizado DESC
)
