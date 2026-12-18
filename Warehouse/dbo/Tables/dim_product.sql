CREATE TABLE [dbo].[dim_product] (
    [product_key]   INT             NOT NULL,
    [product_id]    INT             NOT NULL,
    [product_name]  VARCHAR (200)   NULL,
    [category]      VARCHAR (100)   NULL,
    [cost_price]    DECIMAL (18, 2) NULL,
    [sale_price]    DECIMAL (18, 2) NULL,
    [profit_amount] DECIMAL (18, 2) NULL,
    [profit_margin] DECIMAL (18, 4) NULL
);


GO

ALTER TABLE [dbo].[dim_product]
    ADD CONSTRAINT [PK_dim_product] PRIMARY KEY NONCLUSTERED ([product_key] ASC) NOT ENFORCED;


GO