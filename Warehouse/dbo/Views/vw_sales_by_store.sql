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

GO