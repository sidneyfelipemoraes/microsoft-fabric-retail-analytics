CREATE TABLE [dbo].[fact_sales] (
    [sales_key]     BIGINT          NOT NULL,
    [order_item_id] INT             NULL,
    [order_id]      INT             NULL,
    [customer_key]  INT             NULL,
    [product_key]   INT             NULL,
    [store_key]     INT             NULL,
    [date_key]      INT             NULL,
    [quantity]      INT             NULL,
    [unit_price]    DECIMAL (18, 2) NULL,
    [discount_pct]  DECIMAL (18, 4) NULL,
    [gross_amount]  DECIMAL (18, 2) NULL,
    [net_amount]    DECIMAL (18, 2) NULL,
    [cost_amount]   DECIMAL (18, 2) NULL,
    [profit_amount] DECIMAL (18, 2) NULL,
    [profit_margin] DECIMAL (18, 4) NULL,
    [order_status]  VARCHAR (30)    NULL,
    [sales_channel] VARCHAR (50)    NULL
);


GO

ALTER TABLE [dbo].[fact_sales]
    ADD CONSTRAINT [FK_fact_sales_customer] FOREIGN KEY ([customer_key]) REFERENCES [dbo].[dim_customer] ([customer_key]) NOT ENFORCED;


GO

ALTER TABLE [dbo].[fact_sales]
    ADD CONSTRAINT [FK_fact_sales_date] FOREIGN KEY ([date_key]) REFERENCES [dbo].[dim_date] ([date_key]) NOT ENFORCED;


GO

ALTER TABLE [dbo].[fact_sales]
    ADD CONSTRAINT [FK_fact_sales_product] FOREIGN KEY ([product_key]) REFERENCES [dbo].[dim_product] ([product_key]) NOT ENFORCED;


GO

ALTER TABLE [dbo].[fact_sales]
    ADD CONSTRAINT [FK_fact_sales_store] FOREIGN KEY ([store_key]) REFERENCES [dbo].[dim_store] ([store_key]) NOT ENFORCED;


GO