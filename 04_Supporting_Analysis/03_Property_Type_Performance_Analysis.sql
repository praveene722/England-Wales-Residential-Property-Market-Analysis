-- England & Wales Residential Property Market Analysis (2020–2025)
-- 08: Property type performance

USE EW_Residential_Property_Market;
GO

-- 1. Historical growth and market shares by property type
-- Shares cover 2020–2025.

-- Annual type summary reused by Query 2.
DROP TABLE IF EXISTS #TypeAnnualMetrics;
WITH PriceStatistics AS (
    SELECT
        TransactionYear,
        PropertyType,
        Price,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (
                PARTITION BY TransactionYear, PropertyType
            ) AS MedianPrice
    FROM dbo.vw_Excel_Reporting
)

SELECT
    TransactionYear,
    PropertyType,
    MAX(MedianPrice) AS MedianPrice,
    COUNT_BIG(*) AS Volume,
    SUM(CAST(Price AS DECIMAL(28,2))) AS TotalValue
INTO #TypeAnnualMetrics
FROM PriceStatistics
GROUP BY TransactionYear, PropertyType;

WITH TypeSummary AS (
    SELECT
        PropertyType,
        SUM(Volume) AS TotalVolume,
        SUM(TotalValue) AS TransactionValue,
        MAX(CASE WHEN TransactionYear = 2020 THEN MedianPrice END) AS Median2020,
        MAX(CASE WHEN TransactionYear = 2025 THEN MedianPrice END) AS Median2025,
        MAX(CASE WHEN TransactionYear = 2020 THEN Volume END) AS Volume2020,
        MAX(CASE WHEN TransactionYear = 2021 THEN Volume END) AS Volume2021,
        MAX(CASE WHEN TransactionYear = 2023 THEN Volume END) AS Volume2023,
        MAX(CASE WHEN TransactionYear = 2025 THEN Volume END) AS Volume2025,
        MAX(CASE WHEN TransactionYear = 2023 THEN TotalValue END) AS Value2023,
        MAX(CASE WHEN TransactionYear = 2025 THEN TotalValue END) AS Value2025
    FROM #TypeAnnualMetrics
    GROUP BY PropertyType
)
SELECT
    PropertyType,
    Median2020,
    Median2025,
    CAST(100.0 * (Median2025 - Median2020)
        / NULLIF(Median2020, 0) AS DECIMAL(10,2)) AS MedianGrowth_2020_2025_Pct,
    CAST(100.0 * TotalVolume
        / NULLIF(SUM(TotalVolume) OVER (), 0) AS DECIMAL(10,2)) AS VolumeSharePct,
    CAST(100.0 * TransactionValue
        / NULLIF(SUM(TransactionValue) OVER (), 0) AS DECIMAL(10,2)) AS ValueSharePct,
    CAST(100.0 * (Volume2021 - Volume2020)
        / NULLIF(Volume2020, 0) AS DECIMAL(10,2)) AS VolumeGrowth_2021_Pct,
    CAST(100.0 * (Volume2025 - Volume2023)
        / NULLIF(Volume2023, 0) AS DECIMAL(10,2)) AS VolumeGrowth_2023_2025_Pct,
    CAST(100.0 * (Value2025 - Value2023)
        / NULLIF(Value2023, 0) AS DECIMAL(10,2)) AS ValueGrowth_2023_2025_Pct

FROM TypeSummary
ORDER BY TotalVolume DESC;
GO

-- 2. Property type contributions to contraction and recovery

-- Decline = baseline minus end; recovery = end minus baseline.
-- The combined house row overlaps its component rows.
WITH Changes AS (
    SELECT
        PropertyType,
        MAX(CASE WHEN TransactionYear = 2021 THEN Volume END)
        - MAX(CASE WHEN TransactionYear = 2023 THEN Volume END) AS VolumeDecline,
        MAX(CASE WHEN TransactionYear = 2021 THEN TotalValue END)
        - MAX(CASE WHEN TransactionYear = 2023 THEN TotalValue END) AS ValueDecline,
        MAX(CASE WHEN TransactionYear = 2025 THEN Volume END)
        - MAX(CASE WHEN TransactionYear = 2023 THEN Volume END) AS VolumeRecovery

    FROM #TypeAnnualMetrics
    GROUP BY PropertyType
),
MarketTotals AS (
    SELECT
        SUM(VolumeDecline) AS MarketVolumeDecline,
        SUM(ValueDecline) AS MarketValueDecline,
        SUM(VolumeRecovery) AS MarketVolumeRecovery
    FROM Changes
),
Results AS (
    SELECT *
    FROM Changes

    UNION ALL

    SELECT
        'Semi-detached and Terraced (combined)',
        SUM(VolumeDecline),
        SUM(ValueDecline),
        SUM(VolumeRecovery)
    FROM Changes
    WHERE PropertyType IN ('Semi-detached', 'Terraced')
)
SELECT
    r.PropertyType,
    r.VolumeDecline,
    CAST(100.0 * r.VolumeDecline
        / NULLIF(m.MarketVolumeDecline, 0) AS DECIMAL(10,2)) AS VolumeDeclineContributionPct,

    r.ValueDecline,
    CAST(100.0 * r.ValueDecline
        / NULLIF(m.MarketValueDecline, 0) AS DECIMAL(10,2)) AS ValueDeclineContributionPct,

    r.VolumeRecovery,
    CAST(100.0 * r.VolumeRecovery
        / NULLIF(m.MarketVolumeRecovery, 0) AS DECIMAL(10,2)) AS VolumeRecoveryContributionPct

FROM Results AS r
CROSS JOIN MarketTotals AS m
ORDER BY r.VolumeRecovery DESC;
GO

-- 3. Regional property type performance
-- Flat decline contributions use the national net change.

WITH PriceStatistics AS (
    SELECT
        Region,
        PropertyType,
        TransactionYear,
        Price,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (
                PARTITION BY Region, PropertyType, TransactionYear
            ) AS MedianPrice
    FROM dbo.vw_Excel_Reporting
    WHERE TransactionYear IN (2020, 2021, 2023, 2025)
),
AnnualMetrics AS (
    SELECT
        Region,
        PropertyType,
        TransactionYear,
        MAX(MedianPrice) AS MedianPrice,
        COUNT_BIG(*) AS Volume,
        SUM(CAST(Price AS DECIMAL(28,2))) AS TotalValue
    FROM PriceStatistics
    GROUP BY Region, PropertyType, TransactionYear
),
Comparison AS (
    SELECT
        Region,
        PropertyType,
        MAX(CASE WHEN TransactionYear = 2020 THEN MedianPrice END) AS Median2020,
        MAX(CASE WHEN TransactionYear = 2025 THEN MedianPrice END) AS Median2025,
        MAX(CASE WHEN TransactionYear = 2023 THEN Volume END) AS Volume2023,
        MAX(CASE WHEN TransactionYear = 2025 THEN Volume END) AS Volume2025,
        MAX(CASE WHEN TransactionYear = 2021 THEN TotalValue END) AS Value2021,
        MAX(CASE WHEN TransactionYear = 2023 THEN TotalValue END) AS Value2023,
        MAX(CASE WHEN TransactionYear = 2025 THEN TotalValue END) AS Value2025
    FROM AnnualMetrics
    GROUP BY Region, PropertyType
),
Changes AS (
    SELECT *,
        CAST(100.0 * (Median2025 - Median2020)
            / NULLIF(Median2020, 0) AS DECIMAL(10,2)) AS PriceGrowthPct,
        CAST(100.0 * (Volume2025 - Volume2023)
            / NULLIF(Volume2023, 0) AS DECIMAL(10,2)) AS VolumeGrowthPct,
        CAST(100.0 * (Value2025 - Value2023)
            / NULLIF(Value2023, 0) AS DECIMAL(10,2)) AS ValueGrowthPct,

        Volume2025 - Volume2023 AS VolumeChange,
        Value2025 - Value2023 AS ValueChange,
        Value2021 - Value2023 AS ValueDecline

    FROM Comparison
),
RegionalSummary AS (
    SELECT
        Region,
        MAX(CASE WHEN PropertyType = 'Detached' THEN PriceGrowthPct END) AS DetachedPriceGrowthPct,
        MAX(CASE WHEN PropertyType = 'Semi-detached' THEN PriceGrowthPct END) AS SemiDetachedPriceGrowthPct,
        MAX(CASE WHEN PropertyType = 'Terraced' THEN PriceGrowthPct END) AS TerracedPriceGrowthPct,
        MAX(CASE WHEN PropertyType = 'Flat/Maisonette' THEN PriceGrowthPct END) AS FlatPriceGrowthPct,
        MAX(CASE WHEN PropertyType = 'Flat/Maisonette' THEN VolumeGrowthPct END) AS FlatVolumeGrowthPct,
        MAX(CASE WHEN PropertyType = 'Flat/Maisonette' THEN ValueGrowthPct END) AS FlatValueGrowthPct,
        MAX(CASE WHEN PropertyType = 'Flat/Maisonette' THEN ValueChange END) AS FlatValueChange,
        SUM(CASE WHEN PropertyType IN ('Semi-detached', 'Terraced')
            THEN VolumeChange ELSE 0 END) AS CombinedHouseVolumeRecovery,
        MAX(CASE WHEN PropertyType = 'Detached' THEN ValueDecline END) AS DetachedValueDecline

    FROM Changes
    GROUP BY Region
)
SELECT *,
    CAST(
        100.0 * FlatValueChange
        / NULLIF(SUM(FlatValueChange) OVER (), 0)
        AS DECIMAL(10,2)
    ) AS FlatValueDeclineContributionPct
FROM RegionalSummary
ORDER BY CombinedHouseVolumeRecovery DESC;
GO
DROP TABLE IF EXISTS #TypeAnnualMetrics;
GO
