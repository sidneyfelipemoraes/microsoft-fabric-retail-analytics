CREATE TABLE dbo.fact_sales (
    sales_key BIGINT NOT NULL,
    order_item_id INT,
    order_id INT,
    customer_key INT,
    product_key INT,
    store_key INT,
    date_key INT,
    quantity INT,
    unit_price DECIMAL(18,2),
    discount_pct DECIMAL(18,4),
    gross_amount DECIMAL(18,2),
    net_amount DECIMAL(18,2),
    cost_amount DECIMAL(18,2),
    profit_amount DECIMAL(18,2),
    profit_margin DECIMAL(18,4),
    order_status VARCHAR(30),
    sales_channel VARCHAR(50)
);

--insert
INSERT INTO dbo.fact_sales (
    sales_key,
    order_item_id,
    order_id,
    customer_key,
    product_key,
    store_key,
    date_key,
    quantity,
    unit_price,
    discount_pct,
    gross_amount,
    net_amount,
    cost_amount,
    profit_amount,
    profit_margin,
    order_status,
    sales_channel
)
SELECT
    ROW_NUMBER() OVER (ORDER BY oi.order_id, oi.order_item_id),
    oi.order_item_id,
    oi.order_id,
    dc.customer_key,
    dp.product_key,
    ds.store_key,
    dd.date_key,
    oi.quantity,
    oi.unit_price,
    oi.discount_pct,
    oi.gross_amount,
    oi.net_amount,
    oi.cost_amount,
    oi.profit_amount,
    oi.profit_margin,
    o.order_status,
    o.sales_channel
FROM [LH_RETAIL_ANALYTICS].[dbo].[silver_order_items_financial] oi
INNER JOIN [LH_RETAIL_ANALYTICS].[dbo].[silver_orders] o
    ON oi.order_id = o.order_id
INNER JOIN dbo.dim_customer dc
    ON o.customer_id = dc.customer_id
INNER JOIN dbo.dim_product dp
    ON oi.product_id = dp.product_id
INNER JOIN dbo.dim_store ds
    ON o.store_id = ds.store_id
INNER JOIN dbo.dim_date dd
    ON CAST(o.order_date AS DATE) = dd.full_date;


--VALIDAÇÃO
    SELECT
    COUNT(*) AS total_itens,
    SUM(gross_amount) AS faturamento_bruto,
    SUM(net_amount) AS faturamento_liquido,
    SUM(profit_amount) AS lucro
FROM dbo.fact_sales;