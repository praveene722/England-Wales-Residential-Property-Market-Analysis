-- England & Wales Residential Property Market Analysis (2020–2025)
-- 07: Market trends and growth

USE EW_Residential_Property_Market;
GO

-- Monthly totals and comparisons shared by Queries 1–3.
-- The series covers 72 calendar months.
DROP TABLE IF EXISTS #MonthlyVolume;
DROP TABLE IF EXISTS #MonthlyComparison;
SELECT TransactionYear, TransactionMonth, COUNT_BIG(*) AS TransactionVolume
INTO #MonthlyVolume
FROM dbo.vw_Excel_Reporting
GROUP BY TransactionYear, TransactionMonth;

SELECT *,
    LAG(TransactionVolume) OVER (ORDER BY TransactionYear, TransactionMonth) AS PreviousMonthVolume,
    LAG(TransactionVolume) OVER (PARTITION BY TransactionMonth ORDER BY TransactionYear) AS PreviousYearVolume
INTO #MonthlyComparison
FROM #MonthlyVolume;

-- 1. Monthly volume changes and volume rank
-- NULL indicates no prior observation.
SELECT
    TransactionYear,
    TransactionMonth,
    TransactionVolume,
    PreviousMonthVolume,
    PreviousYearVolume,
    CAST(
        100.0 * (TransactionVolume - PreviousMonthVolume)
        / NULLIF(PreviousMonthVolume, 0)
        AS DECIMAL(10,2)
    ) AS MoMGrowthPct,
    CAST(
        100.0 * (TransactionVolume - PreviousYearVolume)
        / NULLIF(PreviousYearVolume, 0)
        AS DECIMAL(10,2)
    ) AS YoYGrowthPct,
    RANK() OVER (
        ORDER BY TransactionVolume DESC
    ) AS VolumeRank
FROM #MonthlyComparison
ORDER BY TransactionYear, TransactionMonth;
GO

-- 2. Monthly contribution to annual growth and exclusion sensitivity
-- Contributions can exceed 100% when other months offset growth.

WITH MonthlyChange AS (
    SELECT *,
        TransactionVolume - PreviousYearVolume AS VolumeChange
    FROM #MonthlyComparison
    WHERE PreviousYearVolume IS NOT NULL
),
AnnualComparison AS (
    SELECT *,
        SUM(TransactionVolume) OVER (
            PARTITION BY TransactionYear
        ) AS AnnualVolume,
        SUM(PreviousYearVolume) OVER (
            PARTITION BY TransactionYear
        ) AS PreviousAnnualVolume,
        SUM(VolumeChange) OVER (
            PARTITION BY TransactionYear
        ) AS AnnualVolumeChange
    FROM MonthlyChange
)
SELECT
    TransactionYear,
    TransactionMonth,
    PreviousYearVolume,
    TransactionVolume,
    VolumeChange,
    AnnualVolumeChange,
    CAST(
        100.0 * VolumeChange
        / NULLIF(AnnualVolumeChange, 0)
        AS DECIMAL(10,2)
    ) AS ContributionToAnnualChangePct,
    CAST(
        100.0 * AnnualVolumeChange
        / NULLIF(PreviousAnnualVolume, 0)
        AS DECIMAL(10,2)
    ) AS AnnualGrowthPct,
    CAST(
        100.0 * (AnnualVolumeChange - VolumeChange)
        / NULLIF(
            PreviousAnnualVolume - PreviousYearVolume, 0
        )
        AS DECIMAL(10,2)
    ) AS AnnualGrowthExcludingMonthPct,

    RANK() OVER (
        PARTITION BY TransactionYear
        ORDER BY ABS(VolumeChange) DESC
    ) AS ImpactRank

FROM AnnualComparison
ORDER BY TransactionYear, ImpactRank;
GO

-- 3. March 2025 sensitivity summary

-- March is excluded from both years for a like-for-like comparison.
WITH AnnualVolume AS (
    SELECT TransactionYear, SUM(TransactionVolume) AS TotalVolume,
           SUM(CASE WHEN TransactionMonth = 3 THEN TransactionVolume ELSE 0 END) AS MarchVolume,
           SUM(CASE WHEN TransactionMonth <> 3 THEN TransactionVolume ELSE 0 END) AS ExcludingMarchVolume
    FROM #MonthlyVolume
    WHERE TransactionYear IN (2024, 2025)
    GROUP BY TransactionYear
)
SELECT
    v.Comparison,
    v.Volume2024,
    v.Volume2025,
    CAST(
        100.0 * (v.Volume2025 - v.Volume2024)
        / NULLIF(v.Volume2024, 0)
        AS DECIMAL(10,2)
    ) AS YoYGrowthPct
FROM AnnualVolume AS a
INNER JOIN AnnualVolume AS b
    ON a.TransactionYear = 2024
    AND b.TransactionYear = 2025
CROSS APPLY (
    VALUES
        (1, 'All months', a.TotalVolume, b.TotalVolume),
        (2, 'March only', a.MarchVolume, b.MarchVolume),
        (3, 'Excluding March',
            a.ExcludingMarchVolume, b.ExcludingMarchVolume)
) AS v(SortOrder, Comparison, Volume2024, Volume2025)
ORDER BY v.SortOrder;
GO

-- 4. Market growth across expansion, contraction and recovery
-- Transaction value = volume × mean price, not median price.

DROP TABLE IF EXISTS #AnnualMetrics;
WITH PriceStatistics AS (
    SELECT
        TransactionYear,
        Price,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (PARTITION BY TransactionYear) AS MedianPrice
    FROM dbo.vw_Excel_Reporting
)

SELECT
    TransactionYear,
    MAX(MedianPrice) AS MedianPrice,
    COUNT_BIG(*) AS TransactionVolume,
    SUM(CAST(Price AS DECIMAL(28,2))) AS TransactionValue,
    AVG(CAST(Price AS DECIMAL(19,2))) AS MeanPrice
INTO #AnnualMetrics
FROM PriceStatistics
GROUP BY TransactionYear;

SELECT
    p.StartYear,
    p.EndYear,
    CAST(100.0 * (b.MedianPrice - a.MedianPrice)
        / NULLIF(a.MedianPrice, 0) AS DECIMAL(10,2)) AS MedianPriceGrowthPct,
    CAST(100.0 * (b.TransactionVolume - a.TransactionVolume)
        / NULLIF(a.TransactionVolume, 0) AS DECIMAL(10,2)) AS VolumeGrowthPct,
    CAST(100.0 * (b.TransactionValue - a.TransactionValue)
        / NULLIF(a.TransactionValue, 0) AS DECIMAL(10,2)) AS ValueGrowthPct,
    CAST(a.MeanPrice AS DECIMAL(19,2)) AS StartMeanPrice,
    CAST(b.MeanPrice AS DECIMAL(19,2)) AS EndMeanPrice,
    CAST(100.0 * (b.MeanPrice - a.MeanPrice)
        / NULLIF(a.MeanPrice, 0) AS DECIMAL(10,2)) AS MeanPriceGrowthPct

FROM (VALUES
    (2020, 2021),  -- Market expansion
    (2021, 2023),  -- Market contraction
    (2023, 2025),  -- Market recovery
    (2021, 2025),  -- Recovery relative to peak
    (2020, 2025)   -- Overall performance
) AS p(StartYear, EndYear)

INNER JOIN #AnnualMetrics AS a
    ON p.StartYear = a.TransactionYear

INNER JOIN #AnnualMetrics AS b
    ON p.EndYear = b.TransactionYear

ORDER BY p.StartYear, p.EndYear;
GO

-- 5. Property mix during exceptional median price changes
-- Mix and within-type price changes show association, not causation.

WITH PriceAnalysis AS (
    SELECT
        TransactionYear,
        TransactionMonth,
        PropertyType,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (
                PARTITION BY TransactionYear, TransactionMonth
            ) AS MarketMedianPrice,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (
                PARTITION BY TransactionYear,
                             TransactionMonth,
                             PropertyType
            ) AS TypeMedianPrice

    FROM dbo.vw_Excel_Reporting
    WHERE
        (TransactionYear = 2021
            AND TransactionMonth IN (6, 7))
        OR
        (TransactionYear = 2025
            AND TransactionMonth IN (3, 4))
)
SELECT
    TransactionYear,
    TransactionMonth,
    CAST(MAX(MarketMedianPrice) AS DECIMAL(19,2)) AS MarketMedianPrice,
    CAST(
        100.0 * COUNT_BIG(
            CASE WHEN PropertyType = 'Detached' THEN 1 END
        ) / NULLIF(COUNT_BIG(*), 0)
        AS DECIMAL(10,2)
    ) AS DetachedSharePct,
    MAX(CASE WHEN PropertyType = 'Detached' THEN TypeMedianPrice END) AS DetachedMedian,
    MAX(CASE WHEN PropertyType = 'Semi-detached' THEN TypeMedianPrice END) AS SemiDetachedMedian,
    MAX(CASE WHEN PropertyType = 'Terraced' THEN TypeMedianPrice END) AS TerracedMedian,
    MAX(CASE WHEN PropertyType = 'Flat/Maisonette' THEN TypeMedianPrice END) AS FlatMedian

FROM PriceAnalysis
GROUP BY TransactionYear, TransactionMonth
ORDER BY TransactionYear, TransactionMonth;
GO
DROP TABLE IF EXISTS #MonthlyComparison, #MonthlyVolume, #AnnualMetrics;
GO
