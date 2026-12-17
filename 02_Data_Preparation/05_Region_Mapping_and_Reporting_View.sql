-- England & Wales Residential Property Market Analysis (2020–2025)
-- 05: Regional mapping and reporting view

-- Uses the cleaned table and historical county labels, not adjusted boundaries.
USE EW_Residential_Property_Market;
GO

-- 1. Unique county key prevents multiple regional matches.
IF OBJECT_ID('dbo.Dim_County_Region', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Dim_County_Region (
        County NVARCHAR(150) NOT NULL PRIMARY KEY,
        Region NVARCHAR(80) NOT NULL
    );
END;
GO

-- 2. County-to-region mapping (MERGE can update existing assignments)
WITH Mapped AS (
    SELECT v.County, v.Region
    FROM (VALUES
        (N'BATH AND NORTH EAST SOMERSET', N'South West'),
        (N'BEDFORD', N'East of England'),
        (N'BLACKBURN WITH DARWEN', N'North West'),
        (N'BLACKPOOL', N'North West'),
        (N'BLAENAU GWENT', N'Wales'),
        (N'BOURNEMOUTH, CHRISTCHURCH AND POOLE', N'South West'),
        (N'BRACKNELL FOREST', N'South East'),
        (N'BRIDGEND', N'Wales'),
        (N'BRIGHTON AND HOVE', N'South East'),
        (N'BUCKINGHAMSHIRE', N'South East'),
        (N'CAERPHILLY', N'Wales'),
        (N'CAMBRIDGESHIRE', N'East of England'),
        (N'CARDIFF', N'Wales'),
        (N'CARMARTHENSHIRE', N'Wales'),
        (N'CENTRAL BEDFORDSHIRE', N'East of England'),
        (N'CEREDIGION', N'Wales'),
        (N'CHESHIRE EAST', N'North West'),
        (N'CHESHIRE WEST AND CHESTER', N'North West'),
        (N'CITY OF BRISTOL', N'South West'),
        (N'CITY OF DERBY', N'East Midlands'),
        (N'CITY OF KINGSTON UPON HULL', N'Yorkshire and The Humber'),
        (N'CITY OF NOTTINGHAM', N'East Midlands'),
        (N'CITY OF PETERBOROUGH', N'East of England'),
        (N'CITY OF PLYMOUTH', N'South West'),
        (N'CONWY', N'Wales'),
        (N'CORNWALL', N'South West'),
        (N'COUNTY DURHAM', N'North East'),
        (N'CUMBERLAND', N'North West'),
        (N'CUMBRIA', N'North West'),
        (N'DARLINGTON', N'North East'),
        (N'DENBIGHSHIRE', N'Wales'),
        (N'DERBYSHIRE', N'East Midlands'),
        (N'DEVON', N'South West'),
        (N'DORSET', N'South West'),
        (N'EAST RIDING OF YORKSHIRE', N'Yorkshire and The Humber'),
        (N'EAST SUSSEX', N'South East'),
        (N'ESSEX', N'East of England'),
        (N'FLINTSHIRE', N'Wales'),
        (N'GLOUCESTERSHIRE', N'South West'),
        (N'GREATER LONDON', N'London'),
        (N'GREATER MANCHESTER', N'North West'),
        (N'GWYNEDD', N'Wales'),
        (N'HALTON', N'North West'),
        (N'HAMPSHIRE', N'South East'),
        (N'HARTLEPOOL', N'North East'),
        (N'HEREFORDSHIRE', N'West Midlands'),
        (N'HERTFORDSHIRE', N'East of England'),
        (N'ISLE OF ANGLESEY', N'Wales'),
        (N'ISLE OF WIGHT', N'South East'),
        (N'ISLES OF SCILLY', N'South West'),
        (N'KENT', N'South East'),
        (N'LANCASHIRE', N'North West'),
        (N'LEICESTER', N'East Midlands'),
        (N'LEICESTERSHIRE', N'East Midlands'),
        (N'LINCOLNSHIRE', N'East Midlands'),
        (N'LUTON', N'East of England'),
        (N'MEDWAY', N'South East'),
        (N'MERSEYSIDE', N'North West'),
        (N'MERTHYR TYDFIL', N'Wales'),
        (N'MIDDLESBROUGH', N'North East'),
        (N'MILTON KEYNES', N'South East'),
        (N'MONMOUTHSHIRE', N'Wales'),
        (N'NEATH PORT TALBOT', N'Wales'),
        (N'NEWPORT', N'Wales'),
        (N'NORFOLK', N'East of England'),
        (N'NORTH EAST LINCOLNSHIRE', N'Yorkshire and The Humber'),
        (N'NORTH LINCOLNSHIRE', N'Yorkshire and The Humber'),
        (N'NORTH NORTHAMPTONSHIRE', N'East Midlands'),
        (N'NORTH SOMERSET', N'South West'),
        (N'NORTH YORKSHIRE', N'Yorkshire and The Humber'),
        (N'NORTHAMPTONSHIRE', N'East Midlands'),
        (N'NORTHUMBERLAND', N'North East'),
        (N'NOTTINGHAMSHIRE', N'East Midlands'),
        (N'OXFORDSHIRE', N'South East'),
        (N'PEMBROKESHIRE', N'Wales'),
        (N'PORTSMOUTH', N'South East'),
        (N'POWYS', N'Wales'),
        (N'READING', N'South East'),
        (N'REDCAR AND CLEVELAND', N'North East'),
        (N'RHONDDA CYNON TAFF', N'Wales'),
        (N'RUTLAND', N'East Midlands'),
        (N'SHROPSHIRE', N'West Midlands'),
        (N'SLOUGH', N'South East'),
        (N'SOMERSET', N'South West'),
        (N'SOUTH GLOUCESTERSHIRE', N'South West'),
        (N'SOUTH YORKSHIRE', N'Yorkshire and The Humber'),
        (N'SOUTHAMPTON', N'South East'),
        (N'SOUTHEND-ON-SEA', N'East of England'),
        (N'STAFFORDSHIRE', N'West Midlands'),
        (N'STOCKTON-ON-TEES', N'North East'),
        (N'STOKE-ON-TRENT', N'West Midlands'),
        (N'SUFFOLK', N'East of England'),
        (N'SURREY', N'South East'),
        (N'SWANSEA', N'Wales'),
        (N'SWINDON', N'South West'),
        (N'THE VALE OF GLAMORGAN', N'Wales'),
        (N'THURROCK', N'East of England'),
        (N'TORBAY', N'South West'),
        (N'TORFAEN', N'Wales'),
        (N'TYNE AND WEAR', N'North East'),
        (N'WARRINGTON', N'North West'),
        (N'WARWICKSHIRE', N'West Midlands'),
        (N'WEST BERKSHIRE', N'South East'),
        (N'WEST MIDLANDS', N'West Midlands'),
        (N'WEST NORTHAMPTONSHIRE', N'East Midlands'),
        (N'WEST SUSSEX', N'South East'),
        (N'WEST YORKSHIRE', N'Yorkshire and The Humber'),
        (N'WESTMORLAND AND FURNESS', N'North West'),
        (N'WILTSHIRE', N'South West'),
        (N'WINDSOR AND MAIDENHEAD', N'South East'),
        (N'WOKINGHAM', N'South East'),
        (N'WORCESTERSHIRE', N'West Midlands'),
        (N'WREKIN', N'West Midlands'),
        (N'WREXHAM', N'Wales'),
        (N'YORK', N'Yorkshire and The Humber')
    ) AS v(County, Region)
)
MERGE dbo.Dim_County_Region AS target
USING Mapped AS source
    ON target.County = source.County
WHEN MATCHED AND target.Region <> source.Region THEN
    UPDATE SET Region = source.Region
WHEN NOT MATCHED BY TARGET THEN
    INSERT (County, Region) VALUES (source.County, source.Region);
GO

-- 3. Unmapped counties; expected zero rows.
SELECT c.County, COUNT_BIG(*) AS Transactions
FROM dbo.PropertyTransactions_Clean AS c
LEFT JOIN dbo.Dim_County_Region AS r ON c.County = r.County
WHERE r.County IS NULL
GROUP BY c.County
ORDER BY c.County;
GO

-- 4. Reporting view created only when all counties are mapped.
-- Dynamic SQL keeps view creation in a separate batch.
IF EXISTS (
    SELECT 1
    FROM dbo.PropertyTransactions_Clean AS c
    LEFT JOIN dbo.Dim_County_Region AS r ON c.County = r.County
    WHERE r.County IS NULL
)
BEGIN
    THROW 50001, 'County-to-region mapping incomplete: resolve unmapped County values before updating Excel view.', 1;
END
ELSE
BEGIN
    EXEC(N'CREATE OR ALTER VIEW dbo.vw_Excel_Reporting
        AS
        SELECT
            c.TransactionID,
            c.Price,
            c.TransferDate,
            c.TransactionYear,
            c.TransactionQuarter,
            c.TransactionMonth,
            c.PropertyType,
            c.Tenure,
            c.PropertyAge,
            c.County,
            r.Region
        FROM dbo.PropertyTransactions_Clean AS c
        LEFT JOIN dbo.Dim_County_Region AS r ON c.County = r.County');
END;
GO

-- 5. Regional volume for matched counties
SELECT r.Region, COUNT_BIG(*) AS TransactionVolume
FROM dbo.PropertyTransactions_Clean AS c
INNER JOIN dbo.Dim_County_Region AS r ON c.County = r.County
GROUP BY r.Region
ORDER BY r.Region;

-- 6. View coverage and row count check
-- Expected output: 4,999,352 rows, 10 regions, no missing regions or row difference.
WITH Reporting AS (
    SELECT COUNT_BIG(*) AS ReportingTransactions,
           COUNT_BIG(CASE WHEN Region IS NULL THEN 1 END) AS MissingRegionRows,
           COUNT(DISTINCT Region) AS DistinctRegions
    FROM dbo.vw_Excel_Reporting
),
Cleaned AS (
    SELECT COUNT_BIG(*) AS CleanedTransactions
    FROM dbo.PropertyTransactions_Clean
)
SELECT ReportingTransactions, MissingRegionRows, DistinctRegions, CleanedTransactions,
       ReportingTransactions - CleanedTransactions AS RowDifference
FROM Reporting CROSS JOIN Cleaned;
GO
