-- England & Wales Residential Property Market Analysis (2020–2025)
-- 09: Build status performance

USE EW_Residential_Property_Market;
GO

-- 1. Annual new-build price premiums and activity
-- Premium compares new and existing medians.
-- Longer-term growth comparisons appear in 2025 only; recent registrations may be incomplete.

WITH PriceStatistics AS (
    SELECT
        TransactionYear,
        PropertyAge,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (
                PARTITION BY TransactionYear, PropertyAge
            ) AS MedianPrice
    FROM dbo.vw_Excel_Reporting
),
AnnualMetrics AS (
    SELECT
        TransactionYear,
        PropertyAge,
        MAX(MedianPrice) AS MedianPrice,
        COUNT_BIG(*) AS Volume
    FROM PriceStatistics
    GROUP BY TransactionYear, PropertyAge
),
AnnualComparison AS (
    SELECT
        TransactionYear,
        MAX(CASE WHEN PropertyAge = 'New Build' THEN MedianPrice END) AS NewMedian,
        MAX(CASE WHEN PropertyAge = 'Existing' THEN MedianPrice END) AS ExistingMedian,
        MAX(CASE WHEN PropertyAge = 'New Build' THEN Volume END) AS NewVolume,
        MAX(CASE WHEN PropertyAge = 'Existing' THEN Volume END) AS ExistingVolume

    FROM AnnualMetrics
    GROUP BY TransactionYear
),
HistoricalComparison AS (
    SELECT *,
        LAG(NewMedian) OVER (
            ORDER BY TransactionYear) AS PreviousNewMedian,
        LAG(ExistingMedian) OVER (
            ORDER BY TransactionYear) AS PreviousExistingMedian,
        FIRST_VALUE(NewMedian) OVER (
            ORDER BY TransactionYear) AS BaseNewMedian,
        FIRST_VALUE(ExistingMedian) OVER (
            ORDER BY TransactionYear) AS BaseExistingMedian,
        LAG(NewVolume, 2) OVER (
            ORDER BY TransactionYear) AS EarlierNewVolume,
        LAG(ExistingVolume, 2) OVER (
            ORDER BY TransactionYear) AS EarlierExistingVolume

    FROM AnnualComparison
)
SELECT
    TransactionYear,
    NewMedian,
    ExistingMedian,
    CAST(100.0 * (NewMedian - ExistingMedian)
        / NULLIF(ExistingMedian, 0) AS DECIMAL(10,2)) AS NewBuildPremiumPct,
    CAST(100.0 * (NewMedian - PreviousNewMedian)
        / NULLIF(PreviousNewMedian, 0) AS DECIMAL(10,2)) AS NewPriceYoYPct,
    CAST(100.0 * (ExistingMedian - PreviousExistingMedian)
        / NULLIF(PreviousExistingMedian, 0) AS DECIMAL(10,2)) AS ExistingPriceYoYPct,
    CAST(100.0 * NewVolume
        / NULLIF(NewVolume + ExistingVolume, 0) AS DECIMAL(10,2)) AS NewBuildVolumeSharePct,
    CASE WHEN TransactionYear = 2025 THEN
        CAST(100.0 * (NewMedian - BaseNewMedian)
            / NULLIF(BaseNewMedian, 0)
            AS DECIMAL(10,2))
    END AS NewPriceGrowth2020_2025Pct,
    CASE WHEN TransactionYear = 2025 THEN
        CAST(100.0 * (ExistingMedian - BaseExistingMedian)
            / NULLIF(BaseExistingMedian, 0)
            AS DECIMAL(10,2))
    END AS ExistingPriceGrowth2020_2025Pct,
    CASE WHEN TransactionYear = 2025 THEN
        CAST(100.0 * (NewVolume - EarlierNewVolume)
            / NULLIF(EarlierNewVolume, 0)
            AS DECIMAL(10,2))
    END AS NewVolumeGrowth2023_2025Pct,
    CASE WHEN TransactionYear = 2025 THEN
        CAST(100.0 * (ExistingVolume - EarlierExistingVolume)
            / NULLIF(EarlierExistingVolume, 0)
            AS DECIMAL(10,2))
    END AS ExistingVolumeGrowth2023_2025Pct

FROM HistoricalComparison
ORDER BY TransactionYear;
GO

-- 2. New-build premiums by property type and region
-- Segment perspectives overlap; full-period medians use individual transactions.

WITH Segments AS (
    SELECT
        v.Dimension,
        v.Segment,
        TransactionYear,
        PropertyAge,
        Price
    FROM dbo.vw_Excel_Reporting
    CROSS APPLY (
        VALUES
            ('Property Type', PropertyType),
            ('Region', Region)
    ) AS v(Dimension, Segment)
),
PriceStatistics AS (
    SELECT *,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (
                PARTITION BY Dimension, Segment,
                             PropertyAge, TransactionYear
            ) AS AnnualMedian,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (
                PARTITION BY Dimension, Segment, PropertyAge
            ) AS FullPeriodMedian

    FROM Segments
),
Comparison AS (
    SELECT
        Dimension,
        Segment,
        TransactionYear,
        MAX(CASE WHEN PropertyAge = 'New Build' THEN AnnualMedian END) AS NewAnnualMedian,
        MAX(CASE WHEN PropertyAge = 'Existing' THEN AnnualMedian END) AS ExistingAnnualMedian,
        MAX(CASE WHEN PropertyAge = 'New Build' THEN FullPeriodMedian END) AS NewFullMedian,
        MAX(CASE WHEN PropertyAge = 'Existing' THEN FullPeriodMedian END) AS ExistingFullMedian

    FROM PriceStatistics
    GROUP BY Dimension, Segment, TransactionYear
),
Premiums AS (
    SELECT
        Dimension,
        Segment,
        TransactionYear,
        CAST(100.0 * (NewAnnualMedian - ExistingAnnualMedian)
            / NULLIF(ExistingAnnualMedian, 0) AS DECIMAL(10,2)) AS AnnualPremiumPct,
        CAST(100.0 * (NewFullMedian - ExistingFullMedian)
            / NULLIF(ExistingFullMedian, 0) AS DECIMAL(10,2)) AS FullPeriodPremiumPct

    FROM Comparison
)
SELECT
    Dimension,
    Segment,
    MAX(FullPeriodPremiumPct) AS FullPeriodPremiumPct,
    MAX(CASE WHEN TransactionYear = 2020 THEN AnnualPremiumPct END) AS Premium2020,
    MAX(CASE WHEN TransactionYear = 2021 THEN AnnualPremiumPct END) AS Premium2021,
    MAX(CASE WHEN TransactionYear = 2022 THEN AnnualPremiumPct END) AS Premium2022,
    MAX(CASE WHEN TransactionYear = 2023 THEN AnnualPremiumPct END) AS Premium2023,
    MAX(CASE WHEN TransactionYear = 2024 THEN AnnualPremiumPct END) AS Premium2024,
    MAX(CASE WHEN TransactionYear = 2025 THEN AnnualPremiumPct END) AS Premium2025

FROM Premiums
GROUP BY Dimension, Segment
ORDER BY Dimension, FullPeriodPremiumPct DESC;
GO

-- 3. New-build premiums by region and property type
-- Premiums are unadjusted for specification and location; small samples may be volatile.

WITH PriceStatistics AS (
    SELECT
        Region,
        PropertyType,
        PropertyAge,
        TransactionYear,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (
                PARTITION BY Region, PropertyType,
                             PropertyAge, TransactionYear
            ) AS AnnualMedian,
        PERCENTILE_CONT(0.5)
            WITHIN GROUP (ORDER BY Price)
            OVER (
                PARTITION BY Region, PropertyType, PropertyAge
            ) AS FullPeriodMedian

    FROM dbo.vw_Excel_Reporting
),
Comparison AS (
    SELECT
        Region,
        PropertyType,
        TransactionYear,
        MAX(CASE WHEN PropertyAge = 'New Build' THEN AnnualMedian END) AS NewAnnualMedian,
        MAX(CASE WHEN PropertyAge = 'Existing' THEN AnnualMedian END) AS ExistingAnnualMedian,
        MAX(CASE WHEN PropertyAge = 'New Build' THEN FullPeriodMedian END) AS NewFullMedian,
        MAX(CASE WHEN PropertyAge = 'Existing' THEN FullPeriodMedian END) AS ExistingFullMedian

    FROM PriceStatistics
    GROUP BY Region, PropertyType, TransactionYear
),
Premiums AS (
    SELECT
        Region,
        PropertyType,
        TransactionYear,
        CAST(100.0 * (NewAnnualMedian - ExistingAnnualMedian)
            / NULLIF(ExistingAnnualMedian, 0) AS DECIMAL(10,2)) AS AnnualPremiumPct,
        CAST(100.0 * (NewFullMedian - ExistingFullMedian)
            / NULLIF(ExistingFullMedian, 0) AS DECIMAL(10,2)) AS FullPeriodPremiumPct

    FROM Comparison
)
SELECT
    Region,
    PropertyType,
    MAX(FullPeriodPremiumPct) AS FullPeriodPremiumPct,
    MAX(CASE WHEN TransactionYear = 2023 THEN AnnualPremiumPct END) AS Premium2023,
    MAX(CASE WHEN TransactionYear = 2024 THEN AnnualPremiumPct END) AS Premium2024,
    MAX(CASE WHEN TransactionYear = 2025 THEN AnnualPremiumPct END) AS Premium2025

FROM Premiums
GROUP BY Region, PropertyType
ORDER BY PropertyType, FullPeriodPremiumPct DESC;
GO

-- 4. Detached share by build status in 2025
-- Shares use the corresponding build-status total.

SELECT
    PropertyAge,
    COUNT_BIG(*) AS TotalTransactions,
    COUNT_BIG(CASE WHEN PropertyType = 'Detached' THEN 1 END) AS DetachedTransactions,
    CAST(
        100.0 * COUNT_BIG(
            CASE WHEN PropertyType = 'Detached' THEN 1 END
        ) / NULLIF(COUNT_BIG(*), 0)
        AS DECIMAL(10,2)
    ) AS DetachedSharePct

FROM dbo.vw_Excel_Reporting
WHERE TransactionYear = 2025
GROUP BY PropertyAge;
GO
