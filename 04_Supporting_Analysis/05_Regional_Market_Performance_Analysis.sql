-- England & Wales Residential Property Market Analysis (2020–2025)
-- 10: Regional market performance

USE EW_Residential_Property_Market;
GO

-- 1. Regional growth and transaction value drivers
-- Mean price is used for the value identity; medians describe typical sales.

WITH PriceStatistics AS (
    SELECT
        Region,
        TransactionYear,
        Price,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (
                PARTITION BY Region, TransactionYear
            ) AS MedianPrice

    FROM dbo.vw_Excel_Reporting
),
AnnualMetrics AS (
    SELECT
        Region,
        TransactionYear,
        MAX(MedianPrice) AS MedianPrice,
        COUNT_BIG(*) AS Volume,
        SUM(CAST(Price AS DECIMAL(28,2))) AS TotalValue,
        AVG(CAST(Price AS DECIMAL(19,2))) AS MeanPrice
    FROM PriceStatistics
    GROUP BY Region, TransactionYear
),
Comparison AS (
    SELECT
        Region,
        MAX(CASE WHEN TransactionYear = 2020 THEN MedianPrice END) AS Median2020,
        MAX(CASE WHEN TransactionYear = 2025 THEN MedianPrice END) AS Median2025,
        MAX(CASE WHEN TransactionYear = 2021 THEN Volume END) AS Volume2021,
        MAX(CASE WHEN TransactionYear = 2023 THEN Volume END) AS Volume2023,
        MAX(CASE WHEN TransactionYear = 2025 THEN Volume END) AS Volume2025,
        MAX(CASE WHEN TransactionYear = 2023 THEN TotalValue END) AS Value2023,
        MAX(CASE WHEN TransactionYear = 2024 THEN TotalValue END) AS Value2024,
        MAX(CASE WHEN TransactionYear = 2025 THEN TotalValue END) AS Value2025,
        MAX(CASE WHEN TransactionYear = 2023 THEN MeanPrice END) AS Mean2023,
        MAX(CASE WHEN TransactionYear = 2025 THEN MeanPrice END) AS Mean2025

    FROM AnnualMetrics
    GROUP BY Region
)
SELECT
    Region,
    Median2020,
    Median2025,
    CAST(100.0 * (Median2025 - Median2020)
        / NULLIF(Median2020, 0) AS DECIMAL(10,2)) AS MedianGrowth2020_2025Pct,
    CAST(100.0 * (Volume2025 - Volume2023)
        / NULLIF(Volume2023, 0) AS DECIMAL(10,2)) AS VolumeGrowth2023_2025Pct,
    CAST(100.0 * (Mean2025 - Mean2023)
        / NULLIF(Mean2023, 0) AS DECIMAL(10,2)) AS MeanPriceGrowth2023_2025Pct,

    Value2025 - Value2023 AS ValueRecovery,
    CAST(100.0 * (Value2025 - Value2023)
        / NULLIF(Value2023, 0) AS DECIMAL(10,2)) AS ValueGrowth2023_2025Pct,
    CAST(100.0 * (Value2025 - Value2024)
        / NULLIF(Value2024, 0) AS DECIMAL(10,2)) AS ValueYoY2025Pct,
    CAST(100.0 * (Volume2025 - Volume2021)
        / NULLIF(Volume2021, 0) AS DECIMAL(10,2)) AS VolumeGrowth2021_2025Pct

FROM Comparison
ORDER BY MedianGrowth2020_2025Pct DESC;
GO

-- 2. Regional shares and contributions to market phases
-- Expansion: 2020–21; contraction: 2021–23; recovery: 2023–25.
-- Combined regional rows overlap; totals use individual regions.

WITH RegionalMetrics AS (
    SELECT
        Region,
        COUNT_BIG(*) AS TotalVolume,
        SUM(CAST(Price AS DECIMAL(28,2))) AS TotalValue,
        COUNT_BIG(CASE WHEN TransactionYear = 2020 THEN 1 END) AS Volume2020,
        COUNT_BIG(CASE WHEN TransactionYear = 2021 THEN 1 END) AS Volume2021,
        COUNT_BIG(CASE WHEN TransactionYear = 2023 THEN 1 END) AS Volume2023,
        COUNT_BIG(CASE WHEN TransactionYear = 2025 THEN 1 END) AS Volume2025,
        SUM(CASE WHEN TransactionYear = 2021
            THEN CAST(Price AS DECIMAL(28,2))
            ELSE 0 END) AS Value2021,
        SUM(CASE WHEN TransactionYear = 2023
            THEN CAST(Price AS DECIMAL(28,2))
            ELSE 0 END) AS Value2023,
        COUNT_BIG(CASE WHEN TransactionYear = 2024
            AND TransactionMonth = 3
            THEN 1 END) AS March2024,
        COUNT_BIG(CASE WHEN TransactionYear = 2025
            AND TransactionMonth = 3
            THEN 1 END) AS March2025

    FROM dbo.vw_Excel_Reporting
    GROUP BY Region
),
Changes AS (
    SELECT
        Region,
        TotalVolume,
        TotalValue,
        Volume2021 - Volume2020 AS VolumeExpansion,
        Value2021 - Value2023 AS ValueContraction,
        Volume2025 - Volume2023 AS VolumeRecovery,
        March2024,
        March2025,
        March2025 - March2024 AS MarchGrowth
    FROM RegionalMetrics
),
MarketTotals AS (
    SELECT
        SUM(TotalVolume) AS MarketVolume,
        SUM(TotalValue) AS MarketValue,
        SUM(VolumeExpansion) AS MarketExpansion,
        SUM(ValueContraction) AS MarketContraction,
        SUM(VolumeRecovery) AS MarketRecovery,
        SUM(MarchGrowth) AS MarketMarchGrowth
    FROM Changes
),
Results AS (
    SELECT *
    FROM Changes

    UNION ALL

    SELECT
        'London and South East',
        SUM(TotalVolume),
        SUM(TotalValue),
        SUM(VolumeExpansion),
        SUM(ValueContraction),
        SUM(VolumeRecovery),
        SUM(March2024),
        SUM(March2025),
        SUM(MarchGrowth)
    FROM Changes
    WHERE Region IN ('London', 'South East')

    UNION ALL

    SELECT
        'South East and East of England',
        SUM(TotalVolume),
        SUM(TotalValue),
        SUM(VolumeExpansion),
        SUM(ValueContraction),
        SUM(VolumeRecovery),
        SUM(March2024),
        SUM(March2025),
        SUM(MarchGrowth)
    FROM Changes
    WHERE Region IN ('South East', 'East of England')
)
SELECT
    r.Region,
    CAST(100.0 * r.TotalVolume
        / NULLIF(m.MarketVolume, 0) AS DECIMAL(10,2)) AS VolumeSharePct,
    CAST(100.0 * r.TotalValue
        / NULLIF(m.MarketValue, 0) AS DECIMAL(10,2)) AS ValueSharePct,
    CAST(100.0 * r.VolumeExpansion
        / NULLIF(m.MarketExpansion, 0) AS DECIMAL(10,2)) AS ExpansionContributionPct,
    CAST(100.0 * r.ValueContraction
        / NULLIF(m.MarketContraction, 0) AS DECIMAL(10,2)) AS ContractionContributionPct,
    CAST(100.0 * r.VolumeRecovery
        / NULLIF(m.MarketRecovery, 0) AS DECIMAL(10,2)) AS RecoveryContributionPct,
    CAST(100.0 * r.MarchGrowth
        / NULLIF(r.March2024, 0) AS DECIMAL(10,2)) AS March2025YoYGrowthPct,
    CAST(100.0 * r.MarchGrowth
        / NULLIF(m.MarketMarchGrowth, 0) AS DECIMAL(10,2)) AS MarchGrowthContributionPct

FROM Results AS r
CROSS JOIN MarketTotals AS m
ORDER BY r.TotalValue DESC;
GO

-- 3. Regional seasonality and restricted-period comparison
-- Adjusted = 2022–2024 only, not formal seasonal adjustment.
-- Ties use the earlier month.

WITH MonthlyVolume AS (
    SELECT
        CASE WHEN GROUPING(Region) = 1
            THEN 'Overall Market'
            ELSE Region END AS Region,
        TransactionYear,
        TransactionMonth,
        COUNT_BIG(*) AS Volume

    FROM dbo.vw_Excel_Reporting

    GROUP BY GROUPING SETS (
        (Region, TransactionYear, TransactionMonth),
        (TransactionYear, TransactionMonth)
    )
),
SeasonalAverages AS (
    SELECT
        Region,
        TransactionMonth,
        AVG(CAST(Volume AS DECIMAL(19,2)))
            AS FullPeriodAverage,
        AVG(CASE WHEN TransactionYear BETWEEN 2022 AND 2024
            THEN CAST(Volume AS DECIMAL(19,2))
            END) AS AdjustedPeriodAverage

    FROM MonthlyVolume
    GROUP BY Region, TransactionMonth
),
RankedMonths AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY Region
            ORDER BY FullPeriodAverage DESC, TransactionMonth
        ) AS FullPeakRank,

        ROW_NUMBER() OVER (
            PARTITION BY Region
            ORDER BY FullPeriodAverage ASC, TransactionMonth
        ) AS FullLowRank,

        ROW_NUMBER() OVER (
            PARTITION BY Region
            ORDER BY AdjustedPeriodAverage DESC, TransactionMonth
        ) AS AdjustedPeakRank,

        ROW_NUMBER() OVER (
            PARTITION BY Region
            ORDER BY AdjustedPeriodAverage ASC, TransactionMonth
        ) AS AdjustedLowRank

    FROM SeasonalAverages
),
Summary AS (
    SELECT
        Region,
        AVG(FullPeriodAverage) AS AverageMonthlyVolume,
        MAX(CASE WHEN FullPeakRank = 1 THEN TransactionMonth END) AS FullPeakMonth,
        MAX(CASE WHEN FullLowRank = 1 THEN TransactionMonth END) AS FullLowestMonth,
        MAX(CASE WHEN FullPeakRank = 1 THEN FullPeriodAverage END) AS FullPeakVolume,
        MAX(CASE WHEN FullLowRank = 1 THEN FullPeriodAverage END) AS FullLowestVolume,
        MAX(CASE WHEN TransactionMonth = 3 THEN FullPeriodAverage END) AS MarchAverage,
        MAX(CASE WHEN TransactionMonth = 4 THEN FullPeriodAverage END) AS AprilAverage,
        MAX(CASE WHEN AdjustedPeakRank = 1 THEN TransactionMonth END) AS AdjustedPeakMonth,
        MAX(CASE WHEN AdjustedLowRank = 1 THEN TransactionMonth END) AS AdjustedLowestMonth,
        MAX(CASE WHEN TransactionMonth = 1 THEN AdjustedPeriodAverage END) AS JanuaryAverage,
        MAX(CASE WHEN TransactionMonth = 8 THEN AdjustedPeriodAverage END) AS AugustAverage

    FROM RankedMonths
    GROUP BY Region
)
SELECT
    Region,
    CAST(AverageMonthlyVolume AS DECIMAL(19,0))
        AS AverageMonthlyVolume,
    FullPeakMonth,
    FullLowestMonth,
    CAST(FullPeakVolume AS DECIMAL(19,0))
        AS FullPeakVolume,
    CAST(FullLowestVolume AS DECIMAL(19,0))
        AS FullLowestVolume,
    CAST(100.0 * (AprilAverage - MarchAverage)
        / NULLIF(MarchAverage, 0) AS DECIMAL(10,2)) AS MarchToAprilChangePct,
    AdjustedPeakMonth,
    AdjustedLowestMonth,
    CAST(JanuaryAverage AS DECIMAL(19,0))
        AS JanuaryAverage2022_2024,
    CAST(AugustAverage AS DECIMAL(19,0))
        AS AugustAverage2022_2024,
    CAST(100.0 * (AugustAverage - JanuaryAverage)
        / NULLIF(JanuaryAverage, 0) AS DECIMAL(10,2)) AS AugustVsJanuaryPct

FROM Summary
ORDER BY AverageMonthlyVolume DESC;
GO

-- 4. Quarterly price seasonality, 2020–2025
-- Quarterly values average monthly medians, not all quarterly transactions.

WITH MonthlyPrices AS (
    SELECT DISTINCT
        TransactionYear,
        TransactionQuarter,
        TransactionMonth,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (
                PARTITION BY TransactionYear, TransactionMonth
            ) AS MonthlyMedian

    FROM dbo.vw_Excel_Reporting
),
QuarterlyPrices AS (
    SELECT
        TransactionYear,
        TransactionQuarter,
        AVG(MonthlyMedian) AS AverageMonthlyMedian
    FROM MonthlyPrices
    GROUP BY TransactionYear, TransactionQuarter
)
SELECT
    TransactionYear,
    CAST(MAX(CASE WHEN TransactionQuarter = 1 THEN AverageMonthlyMedian END) AS DECIMAL(19,2)) AS Q1,
    CAST(MAX(CASE WHEN TransactionQuarter = 2 THEN AverageMonthlyMedian END) AS DECIMAL(19,2)) AS Q2,
    CAST(MAX(CASE WHEN TransactionQuarter = 3 THEN AverageMonthlyMedian END) AS DECIMAL(19,2)) AS Q3,
    CAST(MAX(CASE WHEN TransactionQuarter = 4 THEN AverageMonthlyMedian END) AS DECIMAL(19,2)) AS Q4

FROM QuarterlyPrices
GROUP BY TransactionYear
ORDER BY TransactionYear;
GO
