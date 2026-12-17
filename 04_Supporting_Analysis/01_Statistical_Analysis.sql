-- England & Wales Residential Property Market Analysis (2020–2025)
-- 06: Statistical analysis

USE EW_Residential_Property_Market;
GO

-- 1. Descriptive statistics and quartiles for the cleaned population.
DROP TABLE IF EXISTS #PriceStatistics;
WITH PriceStats AS (
    SELECT CAST(Price AS DECIMAL(19,2)) AS Price,
        PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY Price) OVER () AS Q1,
        PERCENTILE_CONT(0.50) WITHIN GROUP (ORDER BY Price) OVER () AS MedianPrice,
        PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY Price) OVER () AS Q3
    FROM dbo.PropertyTransactions_Clean
)
SELECT COUNT_BIG(*) AS TransactionCount, AVG(Price) AS MeanPrice,
       MAX(MedianPrice) AS MedianPrice, MIN(Price) AS MinimumPrice, MAX(Price) AS MaximumPrice,
       STDEV(Price) AS SampleStdDev, MAX(Q1) AS Q1, MAX(Q3) AS Q3,
       SUM(CAST(Price AS DECIMAL(28,2))) AS TotalTransactionValue
INTO #PriceStatistics
FROM PriceStats;

-- STDEV returns sample standard deviation.
SELECT TransactionCount, CAST(MeanPrice AS DECIMAL(19,2)) AS MeanPrice,
       CAST(MedianPrice AS DECIMAL(19,2)) AS MedianPrice, MinimumPrice, MaximumPrice,
       CAST(SampleStdDev AS DECIMAL(19,2)) AS SampleStdDev,
       CAST(Q1 AS DECIMAL(19,2)) AS Q1, CAST(Q3 AS DECIMAL(19,2)) AS Q3,
       TotalTransactionValue
FROM #PriceStatistics;
GO

-- 2. Price bands, shares and transaction value
-- Shares use the full cleaned population.
WITH Banded AS (
    SELECT Price,
        CASE
            WHEN Price < 10000 THEN 1 WHEN Price < 50000 THEN 2
            WHEN Price < 100000 THEN 3 WHEN Price < 250000 THEN 4
            WHEN Price < 500000 THEN 5 WHEN Price < 1000000 THEN 6
            WHEN Price < 5000000 THEN 7 ELSE 8
        END AS BandOrder
    FROM dbo.PropertyTransactions_Clean
),
Grouped AS (
    SELECT BandOrder, COUNT_BIG(*) AS Transactions,
           SUM(CAST(Price AS DECIMAL(28,2))) AS TotalValue
    FROM Banded GROUP BY BandOrder
)
SELECT CASE BandOrder
           WHEN 1 THEN 'Under £10k' WHEN 2 THEN '£10k–£50k'
           WHEN 3 THEN '£50k–£100k' WHEN 4 THEN '£100k–£250k'
           WHEN 5 THEN '£250k–£500k' WHEN 6 THEN '£500k–£1m'
           WHEN 7 THEN '£1m–£5m' ELSE '£5m+'
       END AS PriceBand,
       Transactions,
       CAST(100.0 * Transactions / NULLIF(SUM(Transactions) OVER (), 0) AS DECIMAL(9,2)) AS SharePct,
       TotalValue
FROM Grouped
ORDER BY BandOrder;
GO

-- 3. IQR outlier flags using the saved quartiles
-- Flags are descriptive; valid high-price sales are retained.
WITH Flags AS (
    SELECT s.Q1, s.Q3,
        CASE WHEN c.Price < s.Q1 - 1.5 * (s.Q3 - s.Q1) THEN 1 ELSE 0 END AS BelowFence,
        CASE WHEN c.Price > s.Q3 + 1.5 * (s.Q3 - s.Q1) THEN 1 ELSE 0 END AS AboveFence
    FROM dbo.PropertyTransactions_Clean AS c
    CROSS JOIN #PriceStatistics AS s
)
SELECT
    CAST(MAX(Q1) AS DECIMAL(19,2)) AS Q1,
    CAST(MAX(Q3) AS DECIMAL(19,2)) AS Q3,
    CAST(MAX(Q3-Q1) AS DECIMAL(19,2)) AS IQR,
    CAST(MAX(Q1-1.5*(Q3-Q1)) AS DECIMAL(19,2)) AS LowerFence,
    CAST(MAX(Q3+1.5*(Q3-Q1)) AS DECIMAL(19,2)) AS UpperFence,
    SUM(CAST(BelowFence AS BIGINT)) AS BelowLowerFence,
    SUM(CAST(AboveFence AS BIGINT)) AS AboveUpperFence,
    SUM(CAST(BelowFence AS BIGINT) + CAST(AboveFence AS BIGINT)) AS TotalFlagged,
    CAST(100.0 * SUM(CAST(BelowFence AS BIGINT) + CAST(AboveFence AS BIGINT)) / NULLIF(COUNT_BIG(*),0) AS DECIMAL(9,2)) AS FlaggedSharePct
FROM Flags;
GO

DROP TABLE IF EXISTS #PriceStatistics;
GO
