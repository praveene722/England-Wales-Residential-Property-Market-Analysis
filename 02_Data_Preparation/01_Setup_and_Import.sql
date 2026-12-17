-- England & Wales Residential Property Market Analysis (2020–2025)
-- 01: Setup and import

-- Initial setup only; repeated imports append duplicate rows.

-- Headerless Land Registry CSVs use FIRSTROW = 1.
-- Import paths are local to SQL Server.
-- 1. Database creation
CREATE DATABASE EW_Residential_Property_Market;
GO

USE EW_Residential_Property_Market;
GO

-- 2. Raw table schema in source CSV order
CREATE TABLE dbo.PropertyTransactions_Raw
(
    TransactionID VARCHAR(50),
    Price INT,
    TransferDate DATETIME2,
    Postcode VARCHAR(10),
    PropertyType CHAR(1),
    OldNew CHAR(1),
    Duration CHAR(1),
    PAON NVARCHAR(100),
    SAON NVARCHAR(100),
    Street NVARCHAR(200),
    Locality NVARCHAR(100),
    TownCity NVARCHAR(100),
    District NVARCHAR(100),
    County NVARCHAR(100),
    PPDCategory CHAR(1),
    RecordStatus CHAR(1)
);
GO

-- 3. Schema check
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo' AND TABLE_NAME = 'PropertyTransactions_Raw'
ORDER BY ORDINAL_POSITION;

-- 4. Initial 2020 import
BULK INSERT dbo.PropertyTransactions_Raw
FROM 'C:\PropertyMarketData\pp-2020.csv'
WITH (
    FORMAT = 'CSV', FIELDQUOTE = '"', FIRSTROW = 1,
    FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', CODEPAGE = '65001', TABLOCK
);
GO

-- 2020 import check, before loading the remaining years.
SELECT COUNT_BIG(*) AS TotalRecords
FROM dbo.PropertyTransactions_Raw;

SELECT TOP 10 *
FROM dbo.PropertyTransactions_Raw;

-- 5. Remaining annual imports
-- 2021
BULK INSERT dbo.PropertyTransactions_Raw
FROM 'C:\PropertyMarketData\pp-2021.csv'
WITH (
    FORMAT = 'CSV', FIELDQUOTE = '"', FIRSTROW = 1,
    FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', CODEPAGE = '65001', TABLOCK
);

-- 2022
BULK INSERT dbo.PropertyTransactions_Raw
FROM 'C:\PropertyMarketData\pp-2022.csv'
WITH (
    FORMAT = 'CSV', FIELDQUOTE = '"', FIRSTROW = 1,
    FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', CODEPAGE = '65001', TABLOCK
);

-- 2023
BULK INSERT dbo.PropertyTransactions_Raw
FROM 'C:\PropertyMarketData\pp-2023.csv'
WITH (
    FORMAT = 'CSV', FIELDQUOTE = '"', FIRSTROW = 1,
    FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', CODEPAGE = '65001', TABLOCK
);

-- 2024
BULK INSERT dbo.PropertyTransactions_Raw
FROM 'C:\PropertyMarketData\pp-2024.csv'
WITH (
    FORMAT = 'CSV', FIELDQUOTE = '"', FIRSTROW = 1,
    FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', CODEPAGE = '65001', TABLOCK
);

-- 2025
BULK INSERT dbo.PropertyTransactions_Raw
FROM 'C:\PropertyMarketData\pp-2025.csv'
WITH (
    FORMAT = 'CSV', FIELDQUOTE = '"', FIRSTROW = 1,
    FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', CODEPAGE = '65001', TABLOCK
);
GO
