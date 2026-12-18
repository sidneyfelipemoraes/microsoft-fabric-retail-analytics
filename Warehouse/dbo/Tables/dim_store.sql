CREATE TABLE [dbo].[dim_store] (
    [store_key]          INT           NOT NULL,
    [store_id]           INT           NOT NULL,
    [store_name]         VARCHAR (200) NULL,
    [region]             VARCHAR (100) NULL,
    [state]              VARCHAR (2)   NULL,
    [has_missing_region] BIT           NULL
);


GO

ALTER TABLE [dbo].[dim_store]
    ADD CONSTRAINT [PK_dim_store] PRIMARY KEY NONCLUSTERED ([store_key] ASC) NOT ENFORCED;


GO