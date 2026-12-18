CREATE TABLE dbo.dim_date (
    date_key INT NOT NULL,
    full_date DATE,
    year INT,
    quarter INT,
    month INT,
    month_name VARCHAR(20),
    year_month VARCHAR(7),
    day INT,
    day_of_week INT,
    day_name VARCHAR(20),
    is_weekend BIT
);


--INSERT

INSERT INTO dbo.dim_date (
    date_key, full_date, year, quarter,
    month, month_name, year_month,
    day, day_of_week, day_name, is_weekend
)
SELECT
    YEAR(d) * 10000 + MONTH(d) * 100 + DAY(d),
    d,
    YEAR(d),
    DATEPART(QUARTER, d),
    MONTH(d),
    DATENAME(MONTH, d),
    FORMAT(d, 'yyyy-MM'),
    DAY(d),
    DATEPART(WEEKDAY, d),
    DATENAME(WEEKDAY, d),
    CASE
        WHEN DATEDIFF(DAY, '19000101', d) % 7 IN (5, 6)
        THEN 1 ELSE 0
    END
FROM (
    SELECT DATEADD(DAY, value, CAST('2024-01-01' AS DATE)) AS d
    FROM GENERATE_SERIES(0, 942)
) AS calendario;