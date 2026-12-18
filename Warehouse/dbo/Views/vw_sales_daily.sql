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

GO