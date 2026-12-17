-- England & Wales Residential Property Market Analysis (2020–2025)
-- 03: Cleaning and validation

-- The cleaned table is created once from the raw data.

USE EW_Residential_Property_Market;
GO

-- 1. Cleaned table: Category A, residential types and positive prices.
-- Decode categorical codes and derive calendar fields.
SELECT
    TransactionID,
    Price,
    CAST(TransferDate AS DATE) AS TransferDate,

    YEAR(TransferDate) AS TransactionYear,
    DATEPART(QUARTER, TransferDate) AS TransactionQuarter,
    MONTH(TransferDate) AS TransactionMonth,

    NULLIF(LTRIM(RTRIM(Postcode)), '') AS Postcode,

    CASE PropertyType
        WHEN 'D' THEN 'Detached'
        WHEN 'S' THEN 'Semi-detached'
        WHEN 'T' THEN 'Terraced'
        WHEN 'F' THEN 'Flat/Maisonette'
    END AS PropertyType,

    CASE OldNew
        WHEN 'Y' THEN 'New Build'
        WHEN 'N' THEN 'Existing'
    END AS PropertyAge,

    CASE Duration
        WHEN 'F' THEN 'Freehold'
        WHEN 'L' THEN 'Leasehold'
    END AS Tenure,
    PAON,
    SAON,
    Street,
    Locality,
    TownCity,
    District,
    County,
    PPDCategory

INTO dbo.PropertyTransactions_Clean

FROM dbo.PropertyTransactions_Raw

WHERE
    PPDCategory = 'A'
    AND PropertyType IN ('D', 'S', 'T', 'F')
    AND Price > 0;
GO

-- 2. Cleaned year coverage (validation queries)
SELECT
    TransactionYear,
    COUNT_BIG(*) AS Transactions
FROM dbo.PropertyTransactions_Clean
GROUP BY TransactionYear
ORDER BY TransactionYear;

-- 3. Cleaned data preview
SELECT TOP 20 *
FROM dbo.PropertyTransactions_Clean;

-- 4. Missing values
SELECT
    COUNT_BIG(*) AS TotalRecords,
    SUM(CASE WHEN TransactionID IS NULL THEN 1 ELSE 0 END)
        AS MissingTransactionID,
    SUM(CASE WHEN Price IS NULL THEN 1 ELSE 0 END)
        AS MissingPrice,
    SUM(CASE WHEN TransferDate IS NULL THEN 1 ELSE 0 END)
        AS MissingTransferDate,
    SUM(CASE WHEN PropertyType IS NULL THEN 1 ELSE 0 END)
        AS MissingPropertyType,
    SUM(CASE WHEN District IS NULL THEN 1 ELSE 0 END)
        AS MissingDistrict,
    SUM(CASE WHEN County IS NULL THEN 1 ELSE 0 END)
        AS MissingCounty,
    SUM(CASE WHEN Postcode IS NULL THEN 1 ELSE 0 END)
        AS MissingPostcode,
    COUNT_BIG(CASE WHEN PropertyAge IS NULL THEN 1 END) AS MissingPropertyAge,
    COUNT_BIG(CASE WHEN Tenure IS NULL THEN 1 END) AS MissingTenure

FROM dbo.PropertyTransactions_Clean;

-- 5. Duplicate non-null IDs
SELECT
    COUNT_BIG(*) AS TotalRecords,
    COUNT_BIG(DISTINCT TransactionID) AS UniqueTransactions,
    COUNT_BIG(TransactionID) - COUNT_BIG(DISTINCT TransactionID) AS DuplicateTransactions,
    COUNT_BIG(*) - COUNT_BIG(TransactionID) AS MissingIDs
FROM dbo.PropertyTransactions_Clean;

-- 6. Decoded property type, age and tenure
SELECT
    PropertyType,
    PropertyAge,
    Tenure,
    COUNT_BIG(*) AS Transactions
FROM dbo.PropertyTransactions_Clean
GROUP BY
    PropertyType,
    PropertyAge,
    Tenure
ORDER BY
    PropertyType,
    PropertyAge,
    Tenure;

-- 7. Eligible raw vs cleaned row counts; expected difference = 0.
-- Count equality is not a row-by-row comparison.
WITH Eligible AS (
    SELECT COUNT_BIG(*) AS ExpectedRecords
    FROM dbo.PropertyTransactions_Raw
    WHERE PPDCategory = 'A' AND PropertyType IN ('D', 'S', 'T', 'F') AND Price > 0
),
Cleaned AS (
    SELECT COUNT_BIG(*) AS ActualRecords
    FROM dbo.PropertyTransactions_Clean
)
SELECT ExpectedRecords, ActualRecords, ExpectedRecords - ActualRecords AS Difference
FROM Eligible CROSS JOIN Cleaned;

-- 8. Derived date field checks; expected mismatches = 0.
SELECT
    SUM(CASE
        WHEN TransactionYear <> YEAR(TransferDate)
        THEN 1 ELSE 0
    END) AS IncorrectYear,
    SUM(CASE
        WHEN TransactionQuarter <> DATEPART(QUARTER, TransferDate)
        THEN 1 ELSE 0
    END) AS IncorrectQuarter,
    SUM(CASE
        WHEN TransactionMonth <> MONTH(TransferDate)
        THEN 1 ELSE 0
    END) AS IncorrectMonth

FROM dbo.PropertyTransactions_Clean;
