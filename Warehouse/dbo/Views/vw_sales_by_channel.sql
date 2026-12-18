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

GO