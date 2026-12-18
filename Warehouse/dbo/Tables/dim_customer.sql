CREATE TABLE [dbo].[dim_customer] (
    [customer_key]      INT           NOT NULL,
    [customer_id]       INT           NOT NULL,
    [customer_name]     VARCHAR (200) NULL,
    [city]              VARCHAR (100) NULL,
    [state]             VARCHAR (2)   NULL,
    [registration_date] DATE          NULL,
    [customer_age_days] INT           NULL
);


GO

ALTER TABLE [dbo].[dim_customer]
    ADD CONSTRAINT [PK_dim_customer] PRIMARY KEY NONCLUSTERED ([customer_key] ASC) NOT ENFORCED;


GO