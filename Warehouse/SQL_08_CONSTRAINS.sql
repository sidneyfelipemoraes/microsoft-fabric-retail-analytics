ALTER TABLE dbo.dim_customer
ADD CONSTRAINT PK_dim_customer
PRIMARY KEY NONCLUSTERED (customer_key)
NOT ENFORCED;

ALTER TABLE dbo.dim_product
ADD CONSTRAINT PK_dim_product
PRIMARY KEY NONCLUSTERED (product_key)
NOT ENFORCED;

ALTER TABLE dbo.dim_store
ADD CONSTRAINT PK_dim_store
PRIMARY KEY NONCLUSTERED (store_key)
NOT ENFORCED;

ALTER TABLE dbo.dim_date
ADD CONSTRAINT PK_dim_date
PRIMARY KEY NONCLUSTERED (date_key)
NOT ENFORCED;

ALTER TABLE dbo.fact_sales
ADD CONSTRAINT FK_fact_sales_customer
FOREIGN KEY (customer_key)
REFERENCES dbo.dim_customer(customer_key)
NOT ENFORCED;

ALTER TABLE dbo.fact_sales
ADD CONSTRAINT FK_fact_sales_product
FOREIGN KEY (product_key)
REFERENCES dbo.dim_product(product_key)
NOT ENFORCED;

ALTER TABLE dbo.fact_sales
ADD CONSTRAINT FK_fact_sales_store
FOREIGN KEY (store_key)
REFERENCES dbo.dim_store(store_key)
NOT ENFORCED;

ALTER TABLE dbo.fact_sales
ADD CONSTRAINT FK_fact_sales_date
FOREIGN KEY (date_key)
REFERENCES dbo.dim_date(date_key)
NOT ENFORCED;



SELECT
    'Clientes' AS dimensao,
    COUNT(*) AS registros_orfaos
FROM dbo.fact_sales f
LEFT JOIN dbo.dim_customer d
    ON f.customer_key = d.customer_key
WHERE d.customer_key IS NULL

UNION ALL

SELECT
    'Produtos',
    COUNT(*)
FROM dbo.fact_sales f
LEFT JOIN dbo.dim_product d
    ON f.product_key = d.product_key
WHERE d.product_key IS NULL

UNION ALL

SELECT
    'Lojas',
    COUNT(*)
FROM dbo.fact_sales f
LEFT JOIN dbo.dim_store d
    ON f.store_key = d.store_key
WHERE d.store_key IS NULL

UNION ALL

SELECT
    'Datas',
    COUNT(*)
FROM dbo.fact_sales f
LEFT JOIN dbo.dim_date d
    ON f.date_key = d.date_key
WHERE d.date_key IS NULL;