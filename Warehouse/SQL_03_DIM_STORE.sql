CREATE TABLE dbo.dim_store (
    store_key INT NOT NULL,
    store_id INT NOT NULL,
    store_name VARCHAR(200),

    region VARCHAR(100),
    state VARCHAR(2),
    has_missing_region BIT
);

--INSERT

INSERT INTO dbo.dim_store (
    store_key, store_id, store_name,
    region, state, has_missing_region
)
SELECT
    ROW_NUMBER() OVER (ORDER BY store_id),
    store_id,
    store_name,
    region,
    state,
    CASE WHEN region IS NULL OR LTRIM(RTRIM(region)) = ''
         THEN 1 ELSE 0 END
FROM [LH_RETAIL_ANALYTICS].[dbo].[silver_stores];

--VALIDAÇÃO

SELECT COUNT(*) AS total_registros
FROM dbo.dim_store;