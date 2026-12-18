CREATE TABLE dbo.dim_product (
    product_key INT NOT NULL,
    product_id INT NOT NULL,
    product_name VARCHAR(200),
    category VARCHAR(100),
    cost_price DECIMAL(18,2),
    sale_price DECIMAL(18,2),
    profit_amount DECIMAL(18,2),
    profit_margin DECIMAL(18,4)
);

--insert

INSERT INTO dbo.dim_product (
    product_key,
    product_id,
    product_name,
    category,
    cost_price,
    sale_price,
    profit_amount,
    profit_margin
)
SELECT
    ROW_NUMBER() OVER (ORDER BY product_id),
    product_id,
    product_name,
    category,
    cost_price,
    sale_price,
    sale_price - cost_price,
    CASE
        WHEN sale_price <> 0
        THEN (sale_price - cost_price) / sale_price
        ELSE NULL
    END
FROM [LH_RETAIL_ANALYTICS].[dbo].[silver_products];


--VALIDAÇÃO
 SELECT product_id, COUNT(*) AS quantidade
FROM dbo.dim_product
GROUP BY product_id
HAVING COUNT(*) > 1;