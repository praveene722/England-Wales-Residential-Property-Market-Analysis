# England & Wales Residential Property Market Analysis (2020–2025)

## Contents

- [Project Background](#project-background)
  - [Business Objectives](#business-objectives)
  - [Project Resources](#project-resources)
- [North Star Metrics](#north-star-metrics)
- [Executive Summary](#executive-summary)
- [Dataset Structure and ERD](#dataset-structure-and-erd)
- [Insights Deep-Dive](#insights-deep-dive)
  - [Market Trends and Growth Rates](#1-market-trends-and-growth-rates)
  - [Property Type Performance](#2-property-type-performance)
  - [Build Status Performance](#3-build-status-performance)
  - [Regional Market Performance](#4-regional-market-performance)
- [Recommendations](#recommendations)
  - [Strategic Direction and Capital Allocation](#1-align-growth-and-capital-plans-with-market-activity)
  - [Market Performance and Recovery](#2-set-realistic-benchmarks-for-market-recovery)
  - [Property Type Strategies](#3-prioritise-stronger-house-segments-and-investigate-flat-underperformance)
  - [Development and Pricing Strategies](#4-differentiate-new-build-pricing-and-assess-development-feasibility)
  - [Regional Growth and Diversification](#5-evaluate-regional-opportunities-and-concentration-risk)
  - [Sales and Operational Planning](#6-align-sales-and-operational-planning-with-recurring-seasonality)
- [Clarifying Questions, Assumptions and Caveats](#clarifying-questions-assumptions-and-caveats)
  - [Questions for Stakeholders Prior to Further Analysis](#questions-for-stakeholders-prior-to-further-analysis)
  - [Assumptions and Caveats](#assumptions-and-caveats)

## Project Background

<p align="left">This analysis uses HM Land Registry Price Paid Data (2020–2025) to help senior leadership at housebuilders, residential property investment and asset managers, land and development managers, and residential estate agency and new homes sales professionals assess residential property prices, sales activity and transaction value across England and Wales.</p>

### Business Objectives

<ul>
<li><div align="left"><strong>Evaluate market performance:</strong> Benchmark median sale price, transaction volume and value through expansion, contraction and recovery.</div></li>
<li><div align="left"><strong>Identify opportunities and risks:</strong> Compare regional and segment performance and market concentration to guide further commercial and investment assessment.</div></li>
<li><div align="left"><strong>Inform pricing and development:</strong> Benchmark prices by region, property type and build status; screen potential development opportunities for feasibility.</div></li>
<li><div align="left"><strong>Support operational planning:</strong> Use recurring seasonality and exceptional fluctuations to inform targets, campaigns and resources.</div></li>
</ul>

### Project Resources

<ul>
<li><div align="left">Download and view the interactive dashboard along with associated pivot tables: <a href="03_Dashboard/E%26W_Residential_Property_Market_Dashboard.xlsx">Excel dashboard</a>.</div></li>
<li><div align="left">See the raw data: <a href="01_Raw_Data/Data_Source.md">Data Source</a>.</div></li>
<li><div align="left">See the SQL queries for data preparation, cleaning, validation and modelling: <a href="02_Data_Preparation/">Data preparation</a>.</div></li>
<li><div align="left">See the SQL queries for the supporting analysis and calculations: <a href="04_Supporting_Analysis/">Supporting analysis</a>.</div></li>
<li><div align="left">See the project setup and methodology, data quality checks, insights and recommendations: <a href="05_Documentation/E%26W_Residential_Property_Project_Documentation.xlsx">Project documentation</a>.</div></li>
</ul>

## North Star Metrics

<ul>
<li><div align="left"><strong>Median Sale Price (£):</strong> Median transaction price, limiting the influence of outliers.</div></li>
<li><div align="left"><strong>Transaction Volume:</strong> Number of recorded residential sales, measuring completed transaction activity.</div></li>
<li><div align="left"><strong>Transaction Value (£):</strong> Combined sale value, measuring the market’s financial scale.</div></li>
</ul>

## Executive Summary

<p align="left">Between 2020 and 2025, England and Wales recorded 4,999,352 standard residential property transactions, with a combined transaction value of £1.79 trillion and a median sale price of £282,500. The market experienced three distinct phases: expansion (2020–2021), contraction (2021–2023) and partial recovery (2023–2025). Despite rising prices, transaction volumes remained below their 2021 peak, with recovery varying considerably across property types, build statuses and regions. Exceptional fluctuations coinciding with tax deadlines in 2021 and 2025, alongside recurring seasonal patterns observed during 2022–2024, also have implications for commercial and operational planning.</p>

### Key Findings

<ul>
<li><div align="left"><strong>Incomplete market recovery:</strong> Median prices rose by 14.56% between 2020 and 2025, but 2025 volume remained 28.31% below its 2021 peak. Excluding March from both 2024 and 2025 changes annual transaction volume growth from +2.17% to −6.85%.</div></li>
<li><div align="left"><strong>Uneven property type recovery:</strong> Semi-detached and terraced homes contributed 74.48% of net volume recovery in 2023–2025. Flat/maisonette volume fell 4.74% and value fell 9.74%; London accounted for 63.20% of the net flat/maisonette value decline.</div></li>
<li><div align="left"><strong>New-build premiums varied:</strong> New builds had a 24.83% median price premium in 2025, but full-period differences ranged from a 5.52% detached discount to a 51.56% flat/maisonette premium. Recorded new-build volume fell by 49.95% in 2023–2025, potentially affected by registration delays.</div></li>
<li><div align="left"><strong>Regional concentration and growth:</strong> Between 2020 and 2025, median price growth in Wales (+25.43%) and the North West (+25.00%) exceeded the market (+14.56%). London and the South East represented 42.14% of total transaction value and 43.99% of the 2021–2023 value decline; in 2025 London was the only region with declining value (−3.75%).</div></li>
<li><div align="left"><strong>Recurring seasonal patterns:</strong> In 2022–2024, August led average volume in eight regions; January was weakest in all ten. August averaged 41.26% more transactions than January.</div></li>
</ul>

### Key Recommendations

<ul>
<li><div align="left"><strong>Strategy and capital planning — Managing Directors, Finance Directors and Property Investment Managers:</strong> Assess growth targets and capital commitments against price, volume and value; review portfolio risks quarterly.</div></li>
<li><div align="left"><strong>Market recovery — Estate Agency Branch Managers and Residential Sales Managers:</strong> Use full-year and March-excluded growth as market scenarios; set local targets using comparable seasonal baselines and internal sales pipelines.</div></li>
<li><div align="left"><strong>Property type performance — Land and Development Managers, Estate Agency Branch Managers and Residential Valuers:</strong> Screen stronger house segments for local feasibility and investigate flat/maisonette underperformance using internal sales and pricing evidence.</div></li>
<li><div align="left"><strong>Development and pricing — Development Managers, Commercial Managers and New Homes Sales Managers:</strong> Set segment-specific new-build benchmarks and reconcile recorded sales with internal reservations and completions before expanding development.</div></li>
<li><div align="left"><strong>Regional exposure — Property Investment and Asset Managers:</strong> Assess diversification opportunities and review exposure to London and the South East against local sales activity and risk limits.</div></li>
<li><div align="left"><strong>Operational planning — Estate Agency Branch Managers, Sales and Marketing Managers, and Sales Progression Managers:</strong> Align staffing and campaigns with recurring seasonality, allowing for enquiry-to-completion lead times; evaluate interventions using conversion and completed sales.</div></li>
</ul>

## Dataset Structure and ERD

<p align="left">The HM Land Registry Price Paid Data files were imported, cleaned and validated in SQL Server, producing a reporting dataset of 4,999,352 transaction-level observations (2020–2025). The consolidated reporting view was imported into Excel, where it was connected to a shared date dimension through an active one-to-many relationship alongside three disconnected support tables.</p>

<p align="center"><a href="assets/erd.png"><img src="assets/erd.png" alt="End-to-end data lineage and Excel entity relationship diagram" width="780"></a></p>

## Insights Deep-Dive

<p align="left"><em>Figures are rounded; pp denotes percentage points. Supporting SQL analysis contains the underlying comparisons and calculations. Tables show selected rows and columns from the SQL query results, retaining the returned column names and values.</em></p>

### 1. Market Trends and Growth Rates

<p align="center"><a href="assets/north-star-metrics.png"><img src="assets/north-star-metrics.png" alt="Median sale price, transaction volume and transaction value KPIs" width="1200"></a></p>

<p align="left">Monthly averages were 69,435 transactions and £24.92 billion. The full-period mean price (£358,851.96) exceeded the median (£282,500), consistent with a right-skewed price distribution. By 2025, median prices exceeded their 2021 level while recorded sales remained below their 2021 peak; exceptional months partly explain the recent recovery.</p>

#### Median Sale Price — growth moderates after 2022

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/median-sale-price.webp"><img src="assets/median-sale-price.webp" alt="Median sale price by month, 2020–2025." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="left"><strong>Growth and stabilisation:</strong> Annual median prices rose 14.56% (£257,500 in 2020 to £295,000 in 2025). Annual price growth peaked in 2021 (7.18%) before moderating to 5.07% in 2022. After a 1.21% decline in 2023, growth stayed below 2% in 2024–2025. Pent-up demand, temporary tax relief and changing housing preferences may have contributed to the recovery (ONS, 2021).</div></li>
<li><div align="left"><strong>Seasonality:</strong> Average monthly medians were higher in Q3 than Q1 in each year of 2022–2024, a period less affected by major pandemic and tax-deadline disruption.</div></li>
<li><div align="left"><strong>Exceptional movements:</strong> The monthly median fell 37.31% from the six-year high (£335,000, June 2021) to the six-year low (£210,000, July 2021). Detached share fell from 31.54% to 19.94%, alongside lower medians in all four types.</div></li>
</ul>

</td>
</tr>
</table>

<table width="100%">
<tr>
<td width="57%" valign="top">

<p><strong>Exceptional price movements</strong></p>
<a href="assets/tables/exceptional-price-movements.png"><img src="assets/tables/exceptional-price-movements.png" width="488" alt="Selected SQL result rows and columns: TransactionYear | TransactionMonth | MarketMedianPrice | DetachedSharePct; 2021 | 6 | 335000.00 | 31.54; 2021 | 7 | 210000.00 | 19.94; 2025 | 3 | 325000.00 | 27.65; 2025 | 4 | 251000.00 | 23.14"></a>

</td>
<td width="43%" valign="top">

<p align="left">Similarly, March–April 2025 medians fell from £325,000 to £251,000 and detached share from 27.65% to 23.14%. Changes in both within-type medians and the mix of completed sales are consistent with the movement in the overall median; their individual effects are not quantified.</p>

</td>
</tr>
</table>

#### Transaction Volume — exceptional activity masks weaker recovery

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/transaction-volume.webp"><img src="assets/transaction-volume.webp" alt="Transaction volume by month, 2020–2025." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="left">Recorded sales expanded in 2021, contracted through 2023 and partly recovered in 2024–2025. Across six years, March (86,036) and June (80,369) averaged the most sales; April (52,011) the fewest.</div></li>
<li><div align="left"><strong>Pandemic disruption and expansion:</strong> April 2020 hit the monthly low of 25,311 (−58.90% from March) amid COVID-19 restrictions. Volume peaked at 1.09 million in 2021 (+44.31%); the South East and East of England contributed 32.17% of growth.</div></li>
<li><div align="left">June 2021 peaked at 166,669 sales; July fell 67.19%. March, June and September peaks coincided with England’s originally scheduled and extended Stamp Duty Land Tax relief deadlines (HMRC). Wales’s temporary Land Transaction Tax relief ended in June 2021 (Welsh Government).</div></li>
</ul>

</td>
</tr>
</table>

<ul>
<li><div align="left"><strong>Incomplete recovery:</strong> Volume fell 34.85% to 708,010 in 2023, recovering 10.05% by 2025 but remaining 28.31% below 2021. Semi-detached and terraced homes led recovery; the South East and East of England contributed 35.45% of net growth. Higher borrowing costs may have contributed to weaker housing activity (Bank of England, November 2023).</div></li>
</ul>

<p align="left">Anomaly screening ranked all 72 months and compared MoM and YoY growth. March 2025 ranked fourth (123,129; +88.60% from February), followed by April’s 72.55% fall. In the 2021–2025 year-on-year comparisons, March 2025 was the only month whose exclusion from both comparison years reversed the direction of annual growth.</p>

<ul>
<li><div align="left"><strong>2025 growth sensitivity:</strong> March added 64,723 transactions YoY against annual net growth of 16,512 (391.98% of net annual growth, as the other 11 months together offset much of the increase). March volume rose 110.82%, potentially reflecting purchases brought forward ahead of England’s April Stamp Duty changes (UK HPI, March 2025). London’s volume rose 168.66%; London and the South East contributed 35.17% of March growth.</div></li>
</ul>

<table width="100%">
<tr>
<td width="57%" valign="top">

<p><strong>March 2025 sensitivity</strong></p>
<a href="assets/tables/march-2025-sensitivity.png"><img src="assets/tables/march-2025-sensitivity.png" width="437" alt="Selected SQL result rows and columns: Comparison | Volume2024 | Volume2025 | YoYGrowthPct; All months | 762619 | 779131 | 2.17; March only | 58406 | 123129 | 110.82; Excluding March | 704213 | 656002 | -6.85"></a>

</td>
<td width="43%" valign="top">

<p align="left">Excluding March from both years changes growth from +2.17% to −6.85% (9.02 percentage points). This tests sensitivity, not performance without the tax change.</p>

</td>
</tr>
</table>

#### Transaction Value — recovery is predominantly volume-led

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/transaction-value.png"><img src="assets/transaction-value.png" alt="Transaction value by month, 2020–2025." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="left"><strong>Volume-linked fluctuations:</strong> Monthly value followed volume, ranging from approximately £8 billion (April 2020) to £68 billion (June 2021). Value reflects sales count and mean price.</div></li>
<li><div align="left"><strong>Contraction:</strong> Annual value rose 54.23% (£246.37 billion in 2020 to £379.99 billion in 2021), then fell 31.44% to £260.50 billion in 2023. Detached properties accounted for 43.91% of the decline; London and the South East, 43.99%.</div></li>
<li><div align="left"><strong>Volume-led recovery:</strong> Value rose 11.09% to £289.40 billion in 2025, still 23.84% below 2021. Volume grew 10.05% versus mean price growth of 0.95%. Value equals volume × mean price, so recovery was predominantly volume-led.</div></li>
</ul>

</td>
</tr>
</table>

<p><strong>Recovery in market value, 2023–2025</strong></p>
<a href="assets/tables/recovery-in-market-value-20232025.png"><img src="assets/tables/recovery-in-market-value-20232025.png" width="684" alt="Selected SQL result rows and columns: StartYear | EndYear | VolumeGrowthPct | ValueGrowthPct | StartMeanPrice | EndMeanPrice | MeanPriceGrowthPct; 2023 | 2025 | 10.05 | 11.09 | 367937.89 | 371439.27 | 0.95"></a>

#### Price Growth vs Transaction Volume Growth — prices recover while sales remain below peak

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/price-vs-volume-growth.png"><img src="assets/price-vs-volume-growth.png" alt="Annual median price versus transaction volume growth, 2021–2025." width="100%"></a>

</td>
<td width="40%" valign="middle">

<p align="left">In 2022, median prices rose 5.07% while volume fell 16.29%. In 2023, prices fell 1.21% versus a further 22.17% volume decline. Both recovered in 2024–2025, but volume growth slowed.</p>
<p align="left">By 2025, median prices exceeded 2021 by 6.88%, but volume was 28.31% lower. Price growth alone does not establish stronger market activity.</p>

</td>
</tr>
</table>

### 2. Property Type Performance

<p align="left">Uneven 2023–2025 volume recovery (+10.05%) reflects stronger house sales offsetting continued flat/maisonette weakness.</p>

#### Median Sale Price by Property Type — houses outpace flats

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/property-type-median-price.webp"><img src="assets/property-type-median-price.webp" alt="Market Performance by Property Type — median sale price (saved dashboard chart data)." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="left"><strong>Price leaders:</strong> Detached medians remained highest (£360,000 in 2020; £421,000 in 2025), stabilising after 2022. Terraced (+21.83%) and semi-detached (+20.61%) growth outpaced detached (+16.94%).</div></li>
<li><div align="left"><strong>Flat underperformance:</strong> Flats/maisonettes grew 4.35%; their 16.75% premium over terraced homes in 2020 disappeared by 2025 (both £240,000). Pandemic-era demand for more space may help explain the early divergence (Bank of England, 2021), not the entire six-year trend.</div></li>
<li><div align="left"><strong>Regional differences:</strong> North West and Wales led terraced (32.00%, 30.95%) and semi-detached (30.56%, 30.30%) growth. Flats lagged houses everywhere; only London declined (−1.40%).</div></li>
</ul>

</td>
</tr>
</table>

#### Transaction Value by Property Type — detached properties dominate value

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/property-type-value.webp"><img src="assets/property-type-value.webp" alt="Market performance by property type — total transaction value." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="left"><strong>Concentration:</strong> Detached homes led annual value, generating approximately £656 billion (36.55% of value, 26.53% of volume).</div></li>
<li><div align="left"><strong>Market contraction:</strong> House types peaked in 2021; flats in 2022 (approximately £58 billion). Detached contributed 43.91% of the 2021–2023 value decline, including £15.45 billion in the South East.</div></li>
<li><div align="left"><strong>Uneven recovery:</strong> In 2023–2025, semi-detached (+17.54%), terraced (+16.98%) and detached (+13.13%) value recovered; flat/maisonette value fell 9.74% nationally and declined in all ten regions. London accounted for 63.20% of the net national flat value decline; its flat value fell 10.62% despite a 0.54% increase in volume, implying a lower mean sale price.</div></li>
</ul>

</td>
</tr>
</table>

#### Annual Transaction Volume by Property Type — recovery centres on houses

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/property-type-volume.webp"><img src="assets/property-type-volume.webp" alt="Annual transaction volume by property type." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="left"><strong>Changing mix:</strong> Semi-detached led annual volume (29.13% overall); flats/maisonettes were lowest (17.44%). Terraced overtook detached in 2022 and remained ahead. All types grew over 40% in 2021; detached contributed 32.93% of the 2021–2023 volume decline.</div></li>
<li><div align="left"><strong>Recovery leaders:</strong> In 2023–2025, semi-detached (+14.17%), detached (+13.73%) and terraced (+12.46%) volumes rose. Semi-detached and terraced added 52,974 combined, or 74.48% of net recovery (71,121). Largest combined increases: South East (+10,578), East of England (+7,826) and North West (+7,270).</div></li>
</ul>

</td>
</tr>
</table>

<table width="100%">
<tr>
<td width="57%" valign="top">

<p><strong>Property type performance</strong></p>
<a href="assets/tables/property-type-performance.png"><img src="assets/tables/property-type-performance.png" width="480" alt="Selected SQL result rows and columns: PropertyType | MedianGrowth_2020_2025_Pct | VolumeGrowth_2023_2025_Pct | ValueGrowth_2023_2025_Pct; Semi-detached | 20.61 | 14.17 | 17.54; Terraced | 21.83 | 12.46 | 16.98; Detached | 16.94 | 13.73 | 13.13; Flat/Maisonette | 4.35 | -4.74 | -9.74"></a>

</td>
<td width="43%" valign="top">

<p align="left"><strong>Continuing weakness:</strong> Only flats/maisonettes recorded a national volume decline (−4.74%), with decreases in nine regions. Slower long-term price growth and falling national volume and value warrant a segment review, particularly London’s value decline; they do not establish company underperformance.</p>

</td>
</tr>
</table>

### 3. Build Status Performance

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/build-status-median-price.webp"><img src="assets/build-status-median-price.webp" alt="Median sale price by build status." width="100%"></a>

</td>
<td width="40%" valign="middle">

<p align="left">New builds had higher overall medians than existing homes in every year. Segment comparisons examine how premiums vary and whether higher prices coincide with stronger recorded activity.</p>
<ul>
<li><div align="left"><strong>Persistent premium:</strong> New-build and existing median growth was similar in 2020–2025 (16.77% vs 16.47%). The consistently positive premium fell from 24.50% in 2020 to 18.52% in 2021, peaking at 26.35% in 2023 (new prices +2.94%; existing −1.07%). Both reached their highest medians within the study period in 2025 (£362,000; £290,000): a 24.83% (£72,000) premium.</div></li>
<li><div align="left"><strong>Property type variation:</strong> Full-period premiums: flats/maisonettes 51.56%, terraced 20.18%, semi-detached 7.45%; detached recorded a 5.52% discount.</div></li>
</ul>

</td>
</tr>
</table>

<table width="100%">
<tr>
<td width="57%" valign="top">

<p><strong>New-build premium by property type, 2020–2025</strong></p>
<a href="assets/tables/new-build-premium-by-property-type-20202025.png"><img src="assets/tables/new-build-premium-by-property-type-20202025.png" width="438" alt="Selected SQL result rows and columns: Segment | FullPeriodPremiumPct | Premium2020 | Premium2025; Flat/Maisonette | 51.56 | 59.01 | 70.11; Terraced | 20.18 | 30.91 | 15.63; Semi-detached | 7.45 | 11.11 | 5.75; Detached | -5.52 | -3.05 | -2.82"></a>

</td>
<td width="43%" valign="top">

<p align="left"><strong>Historical changes:</strong> Flat premiums rose from 59.01% in 2020 to 70.11% in 2025; terraced and semi-detached narrowed to 15.63% and 5.75%. Detached discounts persisted (8.62% in 2022; 2.82% in 2025).</p>

</td>
</tr>
</table>

<ul>
<li><div align="left"><strong>Transaction composition:</strong> Detached made up 47.32% of new-build versus 24.84% of existing sales in 2025. The larger detached share may partly explain the overall premium despite the detached new-build discount; its effect is not isolated.</div></li>
<li><div align="left"><strong>Regional variation:</strong> Full-period premiums were highest in North East (63.33%), Wales (47.34%) and North West (40.28%); lowest in London (7.77%). North East led annually (60.05%–66.77%); London varied from 0.80% in 2022 to 18.10% in 2024 and 8.76% in 2025.</div></li>
<li><div align="left">Premiums widened in six regions in 2020–2025, led by South West (14.23% to 20.55%), followed by South East and East of England.</div></li>
<li><div align="left"><strong>Development screening:</strong> Terraced new-build premiums in Wales and North West were 60.96% and 44.82% overall. Annual premiums narrowed in 2023–2025 but remained substantial (53.37%, 38.76% in 2025). Stronger terraced price growth also supports local feasibility assessment.</div></li>
<li><div align="left"><strong>Pricing feasibility risks:</strong> North West and West Midlands flat premiums were 65.96% and 61.83% overall, reaching 88.86% and 84.89% in 2025. High relative prices coexist with weakness in the wider flat market and do not establish demand or margins.</div></li>
<li><div align="left"><strong>Recorded activity:</strong> In 2023–2025, existing sales grew 17.70%; new-build volume fell 49.95% and share dropped from 11.32% to 5.15%. Recent new-build volumes may be understated due to longer registration delays for new titles (HM Land Registry); the size of this effect is unknown.</div></li>
</ul>

<p><strong>Build status and recorded activity</strong></p>
<a href="assets/tables/build-status-and-recorded-activity.png"><img src="assets/tables/build-status-and-recorded-activity.png" width="644" alt="Selected SQL result rows and columns: TransactionYear | NewMedian | ExistingMedian | NewBuildPremiumPct | NewVolumeGrowth2023_2025Pct | ExistingVolumeGrowth2023_2025Pct; 2025 | 362000 | 290000 | 24.83 | -49.95 | 17.70"></a>

### 4. Regional Market Performance

<p align="left">National benchmarks conceal local differences. Regional analysis compares market size, growth, recovery drivers and recurring sales patterns.</p>

#### Median Sale Price by Region — growth leaders differ from price leaders

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/regional-median-price.webp"><img src="assets/regional-median-price.webp" alt="Market Performance by Region — median sale price (saved dashboard chart data)." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="left">All ten regions rose in price in 2020–2025. London consistently led (£530,000 in 2025), North East was lowest (£175,000); their price ratio fell from 3.32 to 3.03.</div></li>
<li><div align="left">Wales (+25.43%), North West (+25.00%) and Yorkshire and the Humber (+22.86%) outpaced the market (+14.56%). London grew least (+6.43%); South West remained £310,000 in 2022–2025.</div></li>
<li><div align="left">Historical median price growth does not establish stronger activity; assess value and volume alongside prices.</div></li>
</ul>

</td>
</tr>
</table>

#### Transaction Value by Region — recovery has different drivers

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/regional-value.webp"><img src="assets/regional-value.webp" alt="Market performance by region — total transaction value." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="left">London and South East comprised 42.14% of value versus 27.63% of volume. All regions peaked in 2021 and contracted through 2023; these two contributed 43.99% of decline. South East led absolute 2023–2025 recovery (£6.64 billion); North West (+16.95%) and East of England (+16.71%) led percentage growth.</div></li>
<li><div align="left"><strong>Recovery drivers, 2023–2025:</strong> South East and East of England growth was volume-led (volume +11.88%, +14.65%; mean price +0.53%, +1.79%). North West combined volume (+9.32%) and mean price (+6.98%) growth.</div></li>
<li><div align="left"><strong>London’s weaker recovery:</strong> Value grew 3.06% in 2023–2025 despite volume +8.96%, as mean price fell 5.41%. Only London lost value in 2025 (−3.75%), despite an unchanged £530,000 median. The divergence between mean and median prices warrants a closer review of the sales mix and within-segment prices; it does not establish that all prices fell.</div></li>
</ul>

</td>
</tr>
</table>

<table width="100%">
<tr>
<td width="57%" valign="top">

<p><strong>Regional recovery drivers, 2023–2025</strong></p>
<a href="assets/tables/regional-recovery-drivers-20232025.png"><img src="assets/tables/regional-recovery-drivers-20232025.png" width="506" alt="Selected SQL result rows and columns: Region | VolumeGrowth2023_2025Pct | MeanPriceGrowth2023_2025Pct | ValueGrowth2023_2025Pct; North West | 9.32 | 6.98 | 16.95; East of England | 14.65 | 1.79 | 16.71; South East | 11.88 | 0.53 | 12.47; London | 8.96 | -5.41 | 3.06"></a>

</td>
<td width="43%" valign="top">

<p align="left">All regions regained volume in 2023–2025, but none reached 2021 levels. North West price and volume recovery supports further diversification assessment; London and South East value concentration makes it important to assess actual portfolio exposure.</p>

</td>
</tr>
</table>

<p align="left">For operational planning, distinguish exceptional transaction peaks from recurring regional patterns, as illustrated by March 2025.</p>

#### Average Monthly Transaction Volume by Region — exceptional peaks obscure recurring seasonality

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/regional-monthly-volume.webp"><img src="assets/regional-monthly-volume.webp" alt="Average transaction volume by region and calendar month, 2020–2025." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="left"><strong>Regional rankings:</strong> South East led monthly averages (11,735), followed by North West (8,811) and East of England (7,968); North East was lowest (3,236).</div></li>
<li><div align="left"><strong>Monthly peaks and dips:</strong> Average monthly volume peaked in March in eight regions, with a second local peak in June in several regions and stronger late-summer/autumn activity. April was weakest in all nine English regions. Largest March–April declines: London (46.88%) and South East (43.05%). Wales peaked in October (4,030), bottomed in January (2,876); North East peaked in September.</div></li>
</ul>

</td>
</tr>
</table>

<ul>
<li><div align="left"><strong>Seasonality sensitivity:</strong> March and June peaks coincide with exceptional tax-deadline activity; Wales has separate Land Transaction Tax rules. The 2022–2024 comparison excludes the 2020 pandemic disruption and the major 2021/2025 tax-deadline spikes; it is not a formal adjustment for other market conditions.</div></li>
</ul>

<p><strong>Recurring seasonality, 2022–2024</strong></p>
<a href="assets/tables/recurring-seasonality-20222024.png"><img src="assets/tables/recurring-seasonality-20222024.png" width="680" alt="Selected SQL result rows and columns: Region | AdjustedPeakMonth | AdjustedLowestMonth | JanuaryAverage2022_2024 | AugustAverage2022_2024 | AugustVsJanuaryPct; Overall Market | 8 | 1 | 52999 | 74868 | 41.26; South East | 8 | 1 | 8967 | 12660 | 41.18; North West | 8 | 1 | 6762 | 9420 | 39.30; East of England | 8 | 1 | 6000 | 8508 | 41.80; South West | 10 | 1 | 5816 | 8229 | 41.50; London | 8 | 1 | 5905 | 8466 | 43.38; Yorkshire and The Humber | 8 | 1 | 5076 | 6968 | 37.26; West Midlands | 8 | 1 | 4735 | 6692 | 41.32; East Midlands | 8 | 1 | 4492 | 6537 | 45.52; Wales | 10 | 1 | 2692 | 3797 | 41.02; North East | 8 | 1 | 2552 | 3591 | 40.71"></a>

<p align="left"><em>Month values use calendar month numbers (1 = January, 8 = August, 10 = October). Adjusted refers to the 2022–2024 restricted period, not formal seasonal adjustment.</em></p>

<p align="left">In 2022–2024, August led eight regions; October led Wales and the South West; January was weakest everywhere. Overall August averaged 74,868 versus January’s 52,999 (+41.26%). These historical completion patterns can inform capacity and campaign planning when combined with internal enquiry-to-completion lead times.</p>

## Recommendations

### 1. Align growth and capital plans with market activity

<ul>
<li><div align="left">Managing Directors and Finance Directors: Set base-case and downside assumptions using all three market metrics. Stress-test revenue, sales rates and holding periods: 2025 volume was 28.31% below 2021 despite median prices rising 6.88%.</div></li>
<li><div align="left">Managing Directors, Finance Directors and Property Investment Managers: Agree return thresholds, exposure limits and development approval criteria. Compare actual sales, portfolio exposure, returns and development pipeline with market benchmarks; account for tax spikes and registration delays before approving, deferring or revising commitments.</div></li>
</ul>

### 2. Set realistic benchmarks for market recovery

<ul>
<li><div align="left">Estate Agency Branch Managers and Residential Sales Managers: Use full-year (+2.17%) and March-excluded (−6.85%) growth as alternative market scenarios, not monthly target rates. Set monthly targets against local seasonal baselines and the internal pipeline; investigate listing availability, enquiries and conversion where performance lags, before changing targets or capacity.</div></li>
<li><div align="left">Land and Development Managers: Combine local price and volume benchmarks; test slower sales, longer holding periods and delayed completions against capital approval criteria.</div></li>
</ul>

### 3. Prioritise stronger house segments and investigate flat underperformance

<ul>
<li><div align="left">Land and Development Managers: Screen semi-detached and terraced opportunities in Wales and the North West for local feasibility. Both types exceeded 30% median price growth in these two regions in 2020–2025 and together accounted for 74.48% of net national volume recovery in 2023–2025. Test local sales rates, acquisition costs, achievable prices and returns against approval thresholds.</div></li>
<li><div align="left">Estate Agency Branch Managers and Residential Valuers: Flat/maisonette volume and value fell nationally by 4.74% and 9.74% in 2023–2025, with London accounting for 63.20% of the net value decline. Benchmark listing-to-sale conversion, achieved prices and time on market against local comparables. If gaps are confirmed, test revised pricing or work with Marketing Managers to trial buyer campaigns; track the same measures.</div></li>
</ul>

### 4. Differentiate new-build pricing and assess development feasibility

<ul>
<li><div align="left">New Homes Sales Managers and Development Managers: Benchmark comparable new and existing homes by type, location and specification. Full-period new-build price premiums varied from a 5.52% discount for detached homes to a 51.56% premium for flats/maisonettes. Test segment-specific prices against reservations, achieved prices and margins; avoid uniform premiums, especially for detached schemes and weaker flat markets.</div></li>
<li><div align="left">Development Managers and Commercial Managers: Assess terraced schemes in Wales and the North West, where full-period new-build premiums were 60.96% and 44.82% respectively. Assess semi-detached schemes separately using type-specific comparables. Test land and construction costs, achievable local prices, sales rates and margins; advance only proposals meeting approval criteria.</div></li>
<li><div align="left">Development Managers and New Homes Sales Managers: Reconcile the 49.95% decline in recorded new-build volume with internal reservations, cancellations, completions and registration status. Compare periods at similar registration maturity where possible, working with conveyancing teams and sales progression staff to distinguish delayed registrations from weaker completed sales. If conversion is weaker, test targeted incentives with Commercial Managers and Finance Directors; track conversion, cancellation rates and net margin before scaling.</div></li>
</ul>

### 5. Evaluate regional opportunities and concentration risk

<ul>
<li><div align="left">Property Investment Managers and Acquisitions Managers: Screen Wales, the North West and Yorkshire and the Humber for local due diligence; 2020–2025 median growth (25.43%, 25.00%, 22.86%) exceeded the market (14.56%). North West value recovery combined volume +9.32% and mean price +6.98%. Assess costs, yields, local sales rates and portfolio fit before reallocating; avoid relying on price growth alone.</div></li>
<li><div align="left">Property Asset and Portfolio Managers: Benchmark actual portfolio exposure by region and property type against market concentration (London and South East contributed 42.14% of market value; detached homes contributed 36.55%). Market shares are not the organisation’s own exposure. Stress-test lower prices, slower disposals and longer holding periods; assess flat yields, ownership costs and resale prospects before increasing exposure. Revise priorities where actual portfolio risks exceed agreed limits.</div></li>
</ul>

### 6. Align sales and operational planning with recurring seasonality

<ul>
<li><div align="left">Residential Sales and Marketing Managers: Evaluate local listing and buyer acquisition campaigns for semi-detached and terraced homes in South East, East of England and North West, where combined semi-detached and terraced volume rose by 10,578, 7,826 and 7,270 transactions respectively in 2023–2025. Confirm local enquiries, stock and conversion before committing spend. In London (2025 value −3.75%), benchmark comparable internal performance before testing revised listings or shifting budgets.</div></li>
<li><div align="left">Estate Agency Branch Managers and Sales Progression Managers: Plan branch and sales progression capacity ahead of late-summer/autumn completions. In 2022–2024, August led eight regions and January was weakest in all ten; August averaged 41.26% more transactions than January. Work with Sales and Marketing Managers to use local enquiry-to-completion lead times when scheduling listing and lead-generation campaigns ahead of expected completion peaks; test quieter-period campaigns and track qualified leads, cost per lead, conversion and completions.</div></li>
<li><div align="left">Estate Agency Branch Managers and Sales and Marketing Managers: Review campaigns monthly against seasonal baselines or comparison groups; track qualified leads, cost per lead, conversion and completed sales. New Homes Sales Managers and Commercial Managers should track achieved prices and margins; Property Investment and Asset Managers should track expected returns and exposure. Scale successful pilots, revise inconclusive trials and stop ineffective initiatives; feed outcomes into quarterly leadership reviews.</div></li>
</ul>

## Clarifying Questions, Assumptions and Caveats

### Questions for Stakeholders Prior to Further Analysis

<table width="100%">
<tr>
<td width="50%" valign="top">

<ul>
<li><div align="left"><strong>Managing Directors and Finance Directors:</strong> What growth targets, capital budgets, return requirements and risk tolerances guide priorities? Which internal performance and portfolio exposure metrics support quarterly review?</div></li>
<li><div align="left"><strong>Property Investment and Asset Managers:</strong> Are rental income, ownership costs, holding periods and actual portfolio exposure available? Which return thresholds and concentration limits guide screening?</div></li>
</ul>

</td>
<td width="50%" valign="top">

<ul>
<li><div align="left"><strong>Development Managers, Commercial Managers and New Homes Sales Managers:</strong> Are costs, comparable specifications, reservations, cancellations, completions and margin targets available to assess pricing, conversion and registration delays?</div></li>
<li><div align="left"><strong>Estate Agency Branch Managers, Sales and Marketing Managers, and Sales Progression Managers:</strong> Are listing prices, time-on-market, enquiries, lead sources, campaign costs and conversion available by region/type? What enquiry-to-completion lead times and baselines support campaign evaluation?</div></li>
</ul>

</td>
</tr>
</table>

### Assumptions and Caveats

<table width="100%">
<tr>
<td width="50%" valign="top">

<ul>
<li><div align="left"><strong>Scope:</strong> Category A standard price-paid sales cover detached, semi-detached, terraced and flat/maisonette properties. Adding Category B within these types raised volume 12.83% and value 9.77%, reducing median price 3.36%. Including all property types (including Other) raised volume 19.60% and value 31.85%, reducing median price 3.01%, relative to Category A. Category A covers standard price-paid transactions; Category B covers additional transaction circumstances, and Other is not limited to standard residential property (HM Land Registry). Category A therefore preserves a consistent analytical scope.</div></li>
<li><div align="left"><strong>Coverage:</strong> England and Wales (nine English regions and Wales), 1 January 2020–31 December 2025; 4,999,352 transaction-level observations in the cleaned dataset. No duplicate transaction identifiers were identified in the raw or cleaned datasets; therefore, explicit deduplication was unnecessary. About 880 transactions with missing postcodes were retained because postcode was not used as an analytical dimension and county-to-region mapping was complete. The local source files are dated 27 August 2026; subsequent registrations and revisions may alter published figures. Registration delays may leave recent data, particularly new builds and 2025, incomplete or subject to revision.</div></li>
<li><div align="left"><strong>Pricing and samples:</strong> Nominal medians and unadjusted premiums do not control for inflation, size, condition, specification or precise location. Sales mix and small samples affect comparisons. Prices range from £1 to £74,933,000. The 1.5× IQR rule flags 282,510 transactions (5.65%) above £782,000; the flags identify statistical outliers for review rather than prove errors. Extreme positive prices remain in scope; medians limit their influence, while totals remain sensitive to unusually high prices.</div></li>
<li><div align="left"><strong>Seasonality:</strong> Pandemic restrictions and tax deadlines affect monthly averages. March-excluded and 2022–2024 comparisons test sensitivity, not formal seasonal adjustment or definitive demand.</div></li>
</ul>

</td>
<td width="50%" valign="top">

<ul>
<li><div align="left"><strong>Metric relationships:</strong> Value equals volume × mean price. Their association is partly mechanical, not independent causal evidence. Property type, build status and regional contributions overlap; do not sum across dimensions.</div></li>
<li><div align="left"><strong>Interpretation and implementation:</strong> Recorded transactions measure completed sales captured in the dataset, not company revenue, enquiries, available stock, conversion, liquidity or underlying demand. Sector weakness does not establish company underperformance. Interventions require internal evidence and evaluation before wider implementation. External factors provide context, not quantified causal effects; historical prices/premiums do not establish future returns or development profitability.</div></li>
</ul>

</td>
</tr>
</table>
