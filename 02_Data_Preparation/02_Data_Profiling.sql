-- England & Wales Residential Property Market Analysis (2020–2025)
-- 02: Pre-cleaning profiling

-- Raw data quality checks.

USE EW_Residential_Property_Market;
GO

-- 1. Year coverage from transfer dates
SELECT
    YEAR(TransferDate) AS TransactionYear,
    COUNT_BIG(*) AS TotalTransactions
FROM dbo.PropertyTransactions_Raw
GROUP BY YEAR(TransferDate)
ORDER BY TransactionYear;

-- 2. Missing fields, record counts and price limits
SELECT
    COUNT_BIG(*) AS TotalRecords,
    SUM(CASE WHEN TransactionID IS NULL
        THEN 1 ELSE 0 END) AS MissingTransactionID,
    SUM(CASE WHEN Price IS NULL
        THEN 1 ELSE 0 END) AS MissingPrice,
    SUM(CASE WHEN TransferDate IS NULL
        THEN 1 ELSE 0 END) AS MissingDate,
    SUM(CASE WHEN Postcode IS NULL
        OR LTRIM(RTRIM(Postcode)) = ''
        THEN 1 ELSE 0 END) AS MissingPostcode,
    SUM(CASE WHEN PropertyType IS NULL
        THEN 1 ELSE 0 END) AS MissingPropertyType,
    SUM(CASE WHEN District IS NULL
        THEN 1 ELSE 0 END) AS MissingDistrict,
    SUM(CASE WHEN County IS NULL
        THEN 1 ELSE 0 END) AS MissingCounty,
    MIN(Price) AS MinimumPrice,
    MAX(Price) AS MaximumPrice,
    AVG(CAST(Price AS DECIMAL(18,2))) AS AveragePrice,
    COUNT_BIG(CASE WHEN Price <= 0 THEN 1 END) AS InvalidPrices

FROM dbo.PropertyTransactions_Raw;

-- 3. Property type codes
SELECT
    PropertyType,
    COUNT_BIG(*) AS Transactions
FROM dbo.PropertyTransactions_Raw
GROUP BY PropertyType
ORDER BY Transactions DESC;

-- 4. Duplicate ID check (no rows removed)
SELECT
    TransactionID,
    COUNT_BIG(*) AS Occurrences
FROM dbo.PropertyTransactions_Raw
GROUP BY TransactionID
HAVING COUNT_BIG(*) > 1
ORDER BY Occurrences DESC;

-- 5. Record status codes
SELECT
    RecordStatus,
    COUNT_BIG(*) AS Transactions
FROM dbo.PropertyTransactions_Raw
GROUP BY RecordStatus
ORDER BY Transactions DESC;

-- 6. Raw price bands, including Category B and missing prices
WITH Banded AS (
    SELECT Price,
        CASE
            WHEN Price IS NULL THEN 'Missing price'
            WHEN Price < 10000 THEN 'Under £10k'
            WHEN Price < 50000 THEN '£10k–£50k'
            WHEN Price < 100000 THEN '£50k–£100k'
            WHEN Price < 250000 THEN '£100k–£250k'
            WHEN Price < 500000 THEN '£250k–£500k'
            WHEN Price < 1000000 THEN '£500k–£1m'
            WHEN Price < 5000000 THEN '£1m–£5m'
            ELSE '£5m+'
        END AS PriceBand
    FROM dbo.PropertyTransactions_Raw
)
SELECT PriceBand, COUNT_BIG(*) AS Transactions
FROM Banded
GROUP BY PriceBand
ORDER BY MIN(Price);

-- 7. Highest-priced transactions
SELECT TOP 20
    Price,
    TransferDate,
    PropertyType,
    TownCity,
    District,
    County,
    PPDCategory
FROM dbo.PropertyTransactions_Raw
ORDER BY Price DESC;

-- 8. Lowest-priced transactions
SELECT TOP 20
    Price,
    TransferDate,
    PropertyType,
    TownCity,
    District,
    County,
    PPDCategory
FROM dbo.PropertyTransactions_Raw
ORDER BY Price ASC;

-- 9. Transaction categories
SELECT
    PPDCategory,
    COUNT_BIG(*) AS Transactions
FROM dbo.PropertyTransactions_Raw
GROUP BY PPDCategory
ORDER BY Transactions DESC;

-- 10. Category and property type combinations
SELECT
    PPDCategory,
    PropertyType,
    COUNT_BIG(*) AS Transactions,
    MIN(Price) AS MinimumPrice,
    MAX(Price) AS MaximumPrice
FROM dbo.PropertyTransactions_Raw
GROUP BY
    PPDCategory,
    PropertyType
ORDER BY
    PPDCategory,
    PropertyType;
