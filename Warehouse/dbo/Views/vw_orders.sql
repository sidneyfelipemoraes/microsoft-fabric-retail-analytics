CREATE VIEW dbo.vw_orders AS
SELECT
    order_id,
    customer_key,
    store_key,
    date_key,
    order_status,
    sales_channel,
    COUNT(*) AS total_itens,
    SUM(quantity) AS total_quantidade,
    SUM(gross_amount) AS faturamento_bruto,
    SUM(net_amount) AS faturamento_liquido,
    SUM(cost_amount) AS custo_total,
    SUM(profit_amount) AS lucro_total,
    CASE
        WHEN SUM(net_amount) <> 0
        THEN SUM(profit_amount) / SUM(net_amount)
        ELSE NULL
    END AS margem_lucro
FROM dbo.fact_sales
GROUP BY
    order_id,
    customer_key,
    store_key,
    date_key,
    order_status,
    sales_channel;

GO