CREATE TABLE dbo.dim_customer (
    customer_key INT NOT NULL,
    customer_id INT NOT NULL,
    customer_name VARCHAR(200),
    city VARCHAR(100),
    state VARCHAR(2),
    registration_date DATE,
    customer_age_days INT
);

--INSERT

INSERT INTO dbo.dim_customer (
    customer_key,
    customer_id,
    customer_name,
    city,
    state,
    registration_date,
    customer_age_days
)
SELECT
    ROW_NUMBER() OVER (ORDER BY customer_id),
    customer_id,
    customer_name,
    city,
    state,
    registration_date,
    DATEDIFF(DAY, registration_date, CAST(GETDATE() AS DATE))
FROM [LH_RETAIL_ANALYTICS].[dbo].[silver_customers];


--VALIDAÇÃO

SELECT
    COUNT(*) AS total,
    COUNT(DISTINCT customer_key) AS chaves_unicas,
    COUNT(DISTINCT customer_id) AS clientes_unicos
FROM dbo.dim_customer;