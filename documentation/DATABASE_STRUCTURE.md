# Database evidence
Emp_tbl fields from code: Id, Name, Email, Password, Gender, City, Mobile, Image. README provides the following two DDL statements; not live schema.

```sql
CREATE TABLE [dbo].[company_table] (
    [com_id ]     INT            IDENTITY (1, 1) NOT NULL,
    [com_name]    NVARCHAR (MAX) NOT NULL,
    [com_email]   NVARCHAR (MAX) NOT NULL,
    [com_address] NVARCHAR (MAX) NOT NULL,
    [com_mobile]  NVARCHAR (MAX) NOT NULL,
    [com_image]   NVARCHAR (MAX) NOT NULL,
    PRIMARY KEY CLUSTERED ([com_id ] ASC)
);

CREATE TABLE [dbo].[product_table] (
    [pro_id]      INT            IDENTITY (1, 1) NOT NULL,
    [comp_id]     INT            NOT NULL,
    [pro_name]    NVARCHAR (MAX) NOT NULL,
    [pro_code]    NVARCHAR (MAX) NOT NULL,
    [pro_price]   NVARCHAR (MAX) NOT NULL,
    [pro_weight ] NVARCHAR (MAX) NOT NULL,
    [pro_color ]  NVARCHAR (MAX) NOT NULL,
    [pro_descr ]  NVARCHAR (MAX) NOT NULL,
    [pro_image]   NVARCHAR (MAX) NULL,
    PRIMARY KEY CLUSTERED ([pro_id] ASC)
);
```
No physical database available. Preserve trailing spaces.
