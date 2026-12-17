-- England & Wales Residential Property Market Analysis (2020–2025)
-- 04: Category sensitivity analysis

USE EW_Residential_Property_Market;
GO

-- 1. Compare three overlapping populations, not additive segments.
-- Dashboard scope: Category A, D/S/T/F and positive prices.

WITH ComparisonData AS
(
    -- Population 1: Category A
    SELECT
        '1. Category A' AS Population,
        CAST(Price AS BIGINT) AS Price
    FROM dbo.PropertyTransactions_Raw
    WHERE PPDCategory = 'A'
      AND PropertyType IN ('D', 'S', 'T', 'F')
      AND Price > 0

    UNION ALL

    -- Population 2: A+B, residential property types
    SELECT
        '2. A+B Residential Types' AS Population,
        CAST(Price AS BIGINT) AS Price
    FROM dbo.PropertyTransactions_Raw
    WHERE PPDCategory IN ('A', 'B')
      AND PropertyType IN ('D', 'S', 'T', 'F')
      AND Price > 0

    UNION ALL

    -- Population 3: A+B, all property types
    SELECT
        '3. A+B All Types' AS Population,
        CAST(Price AS BIGINT) AS Price
    FROM dbo.PropertyTransactions_Raw
    WHERE PPDCategory IN ('A', 'B')
      AND Price > 0
),

-- 2. Transaction-level median by population
Metrics AS
(
    SELECT
        Population,
        Price,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (PARTITION BY Population)
            AS MedianPrice

    FROM ComparisonData
)

-- 3. North Star metrics by population
SELECT
    Population,
    COUNT_BIG(*) AS TransactionVolume,
    CAST(MAX(MedianPrice) AS DECIMAL(18,2))
        AS MedianPropertyPrice,
    SUM(Price) AS TotalTransactionValue

FROM Metrics

GROUP BY Population
ORDER BY Population;
