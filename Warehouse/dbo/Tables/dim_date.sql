CREATE TABLE [dbo].[dim_date] (
    [date_key]    INT          NOT NULL,
    [full_date]   DATE         NULL,
    [year]        INT          NULL,
    [quarter]     INT          NULL,
    [month]       INT          NULL,
    [month_name]  VARCHAR (20) NULL,
    [year_month]  VARCHAR (7)  NULL,
    [day]         INT          NULL,
    [day_of_week] INT          NULL,
    [day_name]    VARCHAR (20) NULL,
    [is_weekend]  BIT          NULL
);


GO

ALTER TABLE [dbo].[dim_date]
    ADD CONSTRAINT [PK_dim_date] PRIMARY KEY NONCLUSTERED ([date_key] ASC) NOT ENFORCED;


GO