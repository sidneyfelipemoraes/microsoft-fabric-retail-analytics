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

GO