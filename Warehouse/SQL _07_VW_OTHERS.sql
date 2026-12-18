--VENDAS POR DIA
CREATE VIEW dbo.vw_sales_daily AS
SELECT
    date_key,
    SUM(net_amount) AS revenue,
    SUM(profit_amount) AS profit,
    SUM(cost_amount) AS cost,
    COUNT(*) AS total_items,
    SUM(quantity) AS total_quantity
FROM dbo.fact_sales
WHERE order_status = 'COMPLETED'
GROUP BY date_key;

--VENDAS POR CANAL
CREATE VIEW dbo.vw_sales_by_channel AS
SELECT
    sales_channel,
    SUM(net_amount) AS revenue,
    SUM(profit_amount) AS profit,
    COUNT(*) AS total_items
FROM dbo.fact_sales
WHERE order_status = 'COMPLETED'
GROUP BY sales_channel;

--VENDAS POR CATEGORIA
CREATE VIEW dbo.vw_sales_by_category AS
SELECT
    p.category,
    SUM(f.net_amount) AS revenue,
    SUM(f.profit_amount) AS profit,
    SUM(f.quantity) AS total_quantity
FROM dbo.fact_sales f
INNER JOIN dbo.dim_product p
    ON f.product_key = p.product_key
WHERE f.order_status = 'COMPLETED'
GROUP BY p.category;


--VENDAS POR LOJA
CREATE VIEW dbo.vw_sales_by_store AS
SELECT
    s.store_id,
    s.store_name,
    s.region,
    s.state,
    SUM(f.net_amount) AS revenue,
    SUM(f.profit_amount) AS profit
FROM dbo.fact_sales f
INNER JOIN dbo.dim_store s
    ON f.store_key = s.store_key
WHERE f.order_status = 'COMPLETED'
GROUP BY
    s.store_id,
    s.store_name,
    s.region,
    s.state;