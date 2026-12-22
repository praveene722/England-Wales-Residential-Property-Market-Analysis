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

<p align="justify">This analysis uses HM Land Registry Price Paid Data (2020–2025) to help the Executive Team and stakeholders in investment, property development and estate agency operations assess residential property prices, sales activity and transaction value across England and Wales.</p>

### Business Objectives

<ul>
<li><div align="justify"><strong>Evaluate market performance:</strong> Benchmark median sale price, transaction volume and value through expansion, contraction and recovery.</div></li>
<li><div align="justify"><strong>Identify opportunities and risks:</strong> Identify stronger regions and segments, concentration and underperformance to guide investment and market priorities.</div></li>
<li><div align="justify"><strong>Inform pricing and development:</strong> Benchmark prices by region, property type and build status; identify development opportunities.</div></li>
<li><div align="justify"><strong>Support operational planning:</strong> Use recurring seasonality and exceptional fluctuations to inform targets, campaigns and resources.</div></li>
</ul>

### Project Resources

<ul>
<li><div align="justify">Download and view the interactive dashboard along with associated pivot tables: <a href="03_Dashboard/E%26W_Residential_Property_Market_Dashboard.xlsx">Excel dashboard</a>.</div></li>
<li><div align="justify">See the raw data: <a href="01_Raw_Data/Data_Source.md">Data Source</a>.</div></li>
<li><div align="justify">See the SQL queries for data preparation, cleaning, validation and modelling: <a href="02_Data_Preparation/">Data preparation</a>.</div></li>
<li><div align="justify">See the SQL queries for the supporting analysis and calculations: <a href="04_Supporting_Analysis_and_Documentation/">Supporting analysis</a>.</div></li>
</ul>

## North Star Metrics

<ul>
<li><div align="justify"><strong>Median Sale Price (£):</strong> Median transaction price, limiting the influence of outliers.</div></li>
<li><div align="justify"><strong>Transaction Volume:</strong> Number of residential sales, measuring market activity.</div></li>
<li><div align="justify"><strong>Transaction Value (£):</strong> Combined sale value, measuring the market&#x27;s financial scale.</div></li>
</ul>

## Executive Summary

<p align="justify">Between 2020 and 2025, England and Wales recorded 4,999,352 standard residential property transactions worth £1.79 trillion, with a median sale price of £282,500. The market experienced three distinct phases: expansion (2020–2021), contraction (2021–2023) and partial recovery (2023–2025). Despite rising prices, transaction volumes remained below their 2021 peak, with recovery varying considerably across property types, build statuses and regions. Exceptional fluctuations coinciding with tax deadlines in 2021 and 2025, alongside recurring seasonal patterns observed during 2022–2024, also have implications for commercial and operational planning.</p>

### Key Findings

<ul>
<li><div align="justify"><strong>Incomplete market recovery:</strong> Median prices rose by 14.56% between 2020 and 2025, but 2025 volume remained 28.31% below its 2021 peak. Excluding March from both years changes 2025 annual volume growth from +2.17% to −6.85%.</div></li>
<li><div align="justify"><strong>Uneven property type recovery:</strong> Semi-detached and terraced homes contributed 74.48% of net volume recovery in 2023–2025. Flat/maisonette volume fell 4.74% and value fell 9.74%; London accounted for 63.20% of the net flat/maisonette value decline.</div></li>
<li><div align="justify"><strong>New-build premiums varied:</strong> New builds commanded a 24.83% median price premium in 2025, but full-period differences ranged from a 5.52% detached discount to a 51.56% flat/maisonette premium. Recorded new-build volume fell by 49.95% in 2023–2025, potentially affected by registration delays.</div></li>
<li><div align="justify"><strong>Regional concentration and growth:</strong> Wales (+25.43%) and North West (+25.00%) median price growth exceeded the market (+14.56%). London and the South East represented 42.14% of total transaction value and 43.99% of the 2021–2023 value decline; in 2025 London was the only region with declining value (−3.75%).</div></li>
<li><div align="justify"><strong>Recurring seasonal patterns:</strong> In 2022–2024, August led average volume in eight regions; January was weakest in all ten. August averaged 41.26% more transactions than January.</div></li>
</ul>

### Key Recommendations

<ul>
<li><div align="justify"><strong>Strategy and capital planning — Executive Team and Investment Team:</strong> Assess growth targets and capital commitments against price, volume and value; review portfolio risks quarterly.</div></li>
<li><div align="justify"><strong>Market recovery — Sales and Operations Teams:</strong> Use full-year and March-excluded growth as market scenarios; set local targets using comparable seasonal baselines and internal sales pipelines.</div></li>
<li><div align="justify"><strong>Property type performance — Acquisitions and Pricing Teams:</strong> Screen stronger house segments for local feasibility and investigate flat/maisonette underperformance using internal sales and pricing evidence.</div></li>
<li><div align="justify"><strong>Development and pricing — Development and Pricing Teams:</strong> Set segment-specific new-build benchmarks and reconcile recorded sales with internal reservations and completions before expanding development.</div></li>
<li><div align="justify"><strong>Regional exposure — Portfolio Management and Acquisitions Teams:</strong> Assess diversification opportunities and review exposure to London and the South East against local sales activity and risk limits.</div></li>
<li><div align="justify"><strong>Operational planning — Sales, Marketing and Operations Teams:</strong> Align staffing and campaigns with recurring seasonality, allowing for enquiry-to-completion lead times; evaluate interventions using conversion and completed sales.</div></li>
</ul>

## Dataset Structure and ERD

<p align="justify">HM Land Registry’s six annual Price Paid Data files are imported, cleaned and mapped to regions in SQL Server; the consolidated reporting view feeds the Excel Data Model at transaction level. The Excel Data Model has an active one-to-many, single-direction relationship from Dim_Date to vw_Excel_Reporting and three disconnected reporting selectors. Dashed arrows indicate data lineage and the county lookup, which is not an enforced foreign key.</p>

<p align="center"><a href="assets/erd.png"><img src="assets/erd.png" alt="Simplified data pipeline and logical ERD from annual source files through SQL Server to Excel Data Model" width="900"></a></p>

## Insights Deep-Dive

<p align="justify"><em>Figures are rounded; pp denotes percentage points. Supporting SQL analysis contains the underlying comparisons and calculations. Tables show selected rows and columns from the SQL query results, retaining the returned column names and values.</em></p>

### 1. Market Trends and Growth Rates

<p align="center"><a href="assets/north-star-metrics.png"><img src="assets/north-star-metrics.png" alt="Median sale price, transaction volume and transaction value KPIs" width="1200"></a></p>

<p align="justify">Monthly averages were 69,435 transactions and £24.92 billion. The full-period mean price (£358,851.96) exceeded the median (£282,500), consistent with a right-skewed price distribution. By 2025, median prices exceeded their 2021 level while recorded sales remained below their 2021 peak; exceptional months partly explain the recent recovery.</p>

#### Median Sale Price — growth moderates after 2022

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/median-sale-price.webp"><img src="assets/median-sale-price.webp" alt="Median sale price by month, 2020–2025." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="justify"><strong>Growth and stabilisation:</strong> Annual median prices rose 14.56% (£257,500 in 2020 to £295,000 in 2025). Growth peaked in 2021 (7.18%) and 2022 (5.07%). After a 1.21% decline in 2023, growth stayed below 2% in 2024–2025. The ONS cites pent-up demand, temporary tax relief and changing housing preferences during post-lockdown recovery, contextualising the expansion. (<a href="https://www.ons.gov.uk/economy/inflationandpriceindices/articles/priceseconomicanalysisquarterly/january2021">ONS, January 2021 housing market analysis</a>).</div></li>
<li><div align="justify"><strong>Seasonality:</strong> Average monthly medians were higher in Q3 than Q1 in each year of 2022–2024, a period less affected by major pandemic and tax-deadline disruption.</div></li>
<li><div align="justify"><strong>Exceptional movements:</strong> The six-year monthly high (£335,000, June 2021) fell 37.31% to the low (£210,000, July 2021). Detached share fell from 31.54% to 19.94%, alongside lower medians in all four types.</div></li>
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

<p align="justify">Similarly, March–April 2025 medians fell from £325,000 to £251,000 and detached share from 27.65% to 23.14%. The simultaneous changes in within-type medians and sales mix help contextualise the overall median; this comparison does not quantify either effect.</p>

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
<li><div align="justify">Activity expanded in 2021, contracted through 2023 and partly recovered in 2024–2025. Across six years, March (86,036) and June (80,369) averaged the most sales; April (52,011) the fewest.</div></li>
<li><div align="justify"><strong>Pandemic disruption and expansion:</strong> April 2020 hit the monthly low of 25,311 (−58.90% from March) amid COVID-19 restrictions. Volume peaked at 1.09 million in 2021 (+44.31%); the South East and East of England contributed 32.17% of growth. (<a href="https://www.gov.uk/government/statistics/monthly-property-transactions-completed-in-the-uk-with-value-40000-or-above/uk-monthly-property-transactions-commentary--2">HMRC monthly transaction commentary</a>).</div></li>
<li><div align="justify">June 2021 peaked at 166,669 sales; July fell 67.19%. March, June and September peaks coincided with England&#x27;s original and extended Stamp Duty Land Tax relief deadlines. Welsh Land Transaction Tax relief ended in June 2021. (<a href="https://www.gov.uk/guidance/stamp-duty-land-tax-temporary-reduced-rates">HMRC temporary rates</a>). <a href="https://www.gov.wales/land-transaction-tax-update-summer-2021">Welsh Government tax update</a></div></li>
</ul>

</td>
</tr>
</table>

<ul>
<li><div align="justify"><strong>Incomplete recovery:</strong> Volume fell 34.85% to 708,010 in 2023, recovering 10.05% by 2025 but remaining 28.31% below 2021. Semi-detached and terraced homes led recovery; the South East and East of England contributed 35.45% of net growth. The Bank of England linked higher borrowing costs to lower housing demand and transactions in 2023. (<a href="https://www.bankofengland.co.uk/-/media/boe/files/monetary-policy-report/2023/november/monetary-policy-report-november-2023.pdf#page=96">November 2023 Monetary Policy Report, p. 95</a>).</div></li>
</ul>

<p align="justify">Anomaly screening ranked all 72 months and compared MoM and YoY growth. March 2025 ranked fourth (123,129; +88.60% from February), followed by April&#x27;s 72.55% fall. Excluding matching calendar months from 2021–2025 annual comparisons, only March 2025 reversed annual growth direction.</p>

<ul>
<li><div align="justify"><strong>2025 growth sensitivity:</strong> March added 64,723 transactions YoY against annual net growth of 16,512 (391.98% of net annual growth, as declines in other months offset the increase). March volume rose 110.82%, consistent with purchases being brought forward before April Stamp Duty changes in England. London rose 168.66%; London and the South East contributed 35.17% of March growth. (<a href="https://www.gov.uk/government/statistics/uk-house-price-index-for-march-2025/uk-house-price-index-summary-march-2025">UK House Price Index, March 2025</a>).</div></li>
</ul>

<table width="100%">
<tr>
<td width="57%" valign="top">

<p><strong>March 2025 sensitivity</strong></p>
<a href="assets/tables/march-2025-sensitivity.png"><img src="assets/tables/march-2025-sensitivity.png" width="437" alt="Selected SQL result rows and columns: Comparison | Volume2024 | Volume2025 | YoYGrowthPct; All months | 762619 | 779131 | 2.17; March only | 58406 | 123129 | 110.82; Excluding March | 704213 | 656002 | -6.85"></a>

</td>
<td width="43%" valign="top">

<p align="justify">Excluding March from both years changes growth from +2.17% to −6.85% (9.02 percentage points). This tests sensitivity, not performance without the tax change.</p>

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
<li><div align="justify"><strong>Volume-linked fluctuations:</strong> Monthly value followed volume, ranging from approximately £8 billion (April 2020) to £68 billion (June 2021). Value reflects sales count and mean price.</div></li>
<li><div align="justify"><strong>Contraction:</strong> Annual value rose 54.23% (£246.37 billion in 2020 to £379.99 billion in 2021), then fell 31.44% to £260.50 billion in 2023. Detached properties accounted for 43.91% of the decline; London and the South East, 43.99%.</div></li>
<li><div align="justify"><strong>Volume-led recovery:</strong> Value rose 11.09% to £289.40 billion in 2025, still 23.84% below 2021. Volume grew 10.05% versus mean price growth of 0.95%. Value equals volume × mean price, so recovery was predominantly volume-led.</div></li>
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

<p align="justify">In 2022, median prices rose 5.07% while volume fell 16.29%. In 2023, prices fell 1.21% versus a further 22.17% volume decline. Both recovered in 2024–2025, but volume growth slowed.</p>
<p align="justify">By 2025, median prices exceeded 2021 by 6.88%, but volume was 28.31% lower. Price growth alone does not establish stronger market activity.</p>

</td>
</tr>
</table>

### 2. Property Type Performance

<p align="justify">Uneven 2023–2025 volume recovery (+10.05%) reflects stronger house sales offsetting continued flat/maisonette weakness.</p>

#### Median Sale Price by Property Type — houses outpace flats

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/property-type-median-price.webp"><img src="assets/property-type-median-price.webp" alt="Market Performance by Property Type — median sale price (saved dashboard chart data)." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="justify"><strong>Price leaders:</strong> Detached medians remained highest (£360,000 in 2020; £421,000 in 2025), stabilising after 2022. Terraced (+21.83%) and semi-detached (+20.61%) growth outpaced detached (+16.94%).</div></li>
<li><div align="justify"><strong>Flat underperformance:</strong> Flats/maisonettes grew 4.35%; their 16.75% premium over terraced homes in 2020 disappeared by 2025 (both £240,000). Research on pandemic-era demand for more space provides context, not proof of the six-year relationship. (<a href="https://www.bankofengland.co.uk/bank-overground/2021/how-much-of-the-recent-house-price-growth-can-be-explained-by-the-race-for-space">Bank of England race-for-space analysis</a>).</div></li>
<li><div align="justify"><strong>Regional differences:</strong> North West and Wales led terraced (32.00%, 30.95%) and semi-detached (30.56%, 30.30%) growth. Flats lagged houses everywhere; only London declined (−1.40%).</div></li>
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
<li><div align="justify"><strong>Concentration:</strong> Detached homes led annual value, generating approximately £656 billion (36.55% of value, 26.53% of volume).</div></li>
<li><div align="justify"><strong>Market contraction:</strong> House types peaked in 2021; flats in 2022 (approximately £58 billion). Detached contributed 43.91% of the 2021–2023 value decline, including £15.45 billion in the South East.</div></li>
<li><div align="justify"><strong>Uneven recovery:</strong> In 2023–2025, semi-detached (+17.54%), terraced (+16.98%) and detached (+13.13%) value recovered; flat/maisonette value fell 9.74% nationally and declined in all ten regions. London contributed 63.20% of flat value losses despite volume rising 0.54%, concentrating value weakness despite slightly higher activity.</div></li>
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
<li><div align="justify"><strong>Changing mix:</strong> Semi-detached led annual volume (29.13% overall); flats/maisonettes were lowest (17.44%). Terraced overtook detached in 2022 and remained ahead. All types grew over 40% in 2021; detached contributed 32.93% of the 2021–2023 volume decline.</div></li>
<li><div align="justify"><strong>Recovery leaders:</strong> In 2023–2025, semi-detached (+14.17%), detached (+13.73%) and terraced (+12.46%) volumes rose. Semi-detached and terraced added 52,974 combined, or 74.48% of net recovery (71,121). Largest combined increases: South East (+10,578), East of England (+7,826) and North West (+7,270).</div></li>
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

<p align="justify"><strong>Continuing weakness:</strong> Only flats/maisonettes declined (−4.74%), across nine regions. Weak prices, volume and value warrant segment review, especially London, but do not establish causes of company underperformance.</p>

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

<p align="justify">Despite wider flat-market weakness, new builds generally sold at higher medians. Segment comparisons test price premiums and whether higher prices accompany stronger activity.</p>
<ul>
<li><div align="justify"><strong>Persistent premium:</strong> New-build and existing median growth was similar in 2020–2025 (16.77% vs 16.47%). The consistently positive premium fell from 24.50% in 2020 to 18.52% in 2021, peaking at 26.35% in 2023 (new prices +2.94%; existing −1.07%). Both reached record medians in 2025 (£362,000; £290,000): a 24.83% (£72,000) premium.</div></li>
<li><div align="justify"><strong>Property type variation:</strong> Full-period premiums: flats/maisonettes 51.56%, terraced 20.18%, semi-detached 7.45%; detached recorded a 5.52% discount.</div></li>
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

<p align="justify"><strong>Historical changes:</strong> Flat premiums rose from 59.01% in 2020 to 70.11% in 2025; terraced and semi-detached narrowed to 15.63% and 5.75%. Detached discounts persisted (8.62% in 2022; 2.82% in 2025).</p>

</td>
</tr>
</table>

<ul>
<li><div align="justify"><strong>Transaction composition:</strong> Detached made up 47.32% of new-build versus 24.84% of existing sales in 2025. This mix may explain the overall premium despite the detached new-build discount.</div></li>
<li><div align="justify"><strong>Regional variation:</strong> Full-period premiums were highest in North East (63.33%), Wales (47.34%) and North West (40.28%); lowest in London (7.77%). North East led annually (60.05%–66.77%); London varied from 0.80% in 2022 to 18.10% in 2024 and 8.76% in 2025.</div></li>
<li><div align="justify">Premiums widened in six regions in 2020–2025, led by South West (14.23% to 20.55%), followed by South East and East of England.</div></li>
<li><div align="justify"><strong>Development opportunities:</strong> Terraced new-build premiums in Wales and North West were 60.96% and 44.82% overall. Annual premiums narrowed in 2023–2025 but remained substantial (53.37%, 38.76% in 2025). Stronger terraced price growth also supports local feasibility assessment.</div></li>
<li><div align="justify"><strong>Development risks:</strong> North West and West Midlands flat premiums were 65.96% and 61.83% overall, reaching 88.86% and 84.89% in 2025. High relative prices coexist with weakness in the wider flat market and do not establish demand or margins.</div></li>
<li><div align="justify"><strong>Recorded activity:</strong> In 2023–2025, existing sales grew 17.70%; new-build volume fell 49.95% and share dropped from 11.32% to 5.15%. Longer new-build registration delays may disproportionately affect recent volumes. (<a href="https://www.gov.uk/government/statistics/quality-assurance-of-administrative-data-in-the-uk-house-price-index/hm-land-registry-data">HM Land Registry data quality assessment</a>).</div></li>
</ul>

<p><strong>Build status and recorded activity</strong></p>
<a href="assets/tables/build-status-and-recorded-activity.png"><img src="assets/tables/build-status-and-recorded-activity.png" width="644" alt="Selected SQL result rows and columns: TransactionYear | NewMedian | ExistingMedian | NewBuildPremiumPct | NewVolumeGrowth2023_2025Pct | ExistingVolumeGrowth2023_2025Pct; 2025 | 362000 | 290000 | 24.83 | -49.95 | 17.70"></a>

### 4. Regional Market Performance

<p align="justify">National benchmarks conceal local differences. Regional analysis compares market size, growth, recovery drivers and recurring sales patterns.</p>

#### Median Sale Price by Region — growth leaders differ from price leaders

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/regional-median-price.webp"><img src="assets/regional-median-price.webp" alt="Market Performance by Region — median sale price (saved dashboard chart data)." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="justify">All ten regions rose in price in 2020–2025. London consistently led (£530,000 in 2025), North East was lowest (£175,000); their price ratio fell from 3.32 to 3.03.</div></li>
<li><div align="justify">Wales (+25.43%), North West (+25.00%) and Yorkshire and the Humber (+22.86%) outpaced the market (+14.56%). London grew least (+6.43%); South West remained £310,000 in 2022–2025.</div></li>
<li><div align="justify">Historical price momentum does not establish stronger activity; assess value and volume alongside prices.</div></li>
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
<li><div align="justify">London and South East comprised 42.14% of value versus 27.63% of volume. All regions peaked in 2021 and contracted through 2023; these two contributed 43.99% of decline. South East led absolute 2023–2025 recovery (£6.64 billion); North West (+16.95%) and East of England (+16.71%) led percentage growth.</div></li>
<li><div align="justify"><strong>Recovery drivers, 2023–2025:</strong> South East and East of England growth was volume-led (volume +11.88%, +14.65%; mean price +0.53%, +1.79%). North West combined volume (+9.32%) and mean price (+6.98%) growth.</div></li>
<li><div align="justify"><strong>London&#x27;s weaker recovery:</strong> Value grew 3.06% in 2023–2025 despite volume +8.96%, as mean price fell 5.41%. Only London lost value in 2025 (−3.75%), despite an unchanged £530,000 median. Divergent mean and median prices suggest sales value/mix changes; investigate locally rather than assume all prices fell.</div></li>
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

<p align="justify">All regions regained volume in 2023–2025, but none reached 2021 levels. North West price and volume recovery supports further diversification assessment; London and South East value concentration makes it important to assess actual portfolio exposure.</p>

</td>
</tr>
</table>

<p align="justify">For operational planning, distinguish exceptional transaction peaks from recurring regional patterns, as illustrated by March 2025.</p>

#### Average Monthly Transaction Volume by Region — exceptional peaks obscure recurring seasonality

<table width="100%">
<tr>
<td width="60%" valign="middle">

<a href="assets/regional-monthly-volume.webp"><img src="assets/regional-monthly-volume.webp" alt="Average transaction volume by region and calendar month, 2020–2025." width="100%"></a>

</td>
<td width="40%" valign="middle">

<ul>
<li><div align="justify"><strong>Regional rankings:</strong> South East led monthly averages (11,735), followed by North West (8,811) and East of England (7,968); North East was lowest (3,236).</div></li>
<li><div align="justify"><strong>Monthly peaks and dips:</strong> Eight regions peaked in March; the full-period chart shows a second local peak in June for several regions, followed by stronger late-summer/autumn activity. March led eight regions; April was weakest in all nine English regions. Largest March–April declines: London (46.88%) and South East (43.05%). Wales peaked in October (4,030), bottomed in January (2,876); North East peaked in September.</div></li>
</ul>

</td>
</tr>
</table>

<ul>
<li><div align="justify"><strong>Seasonality sensitivity:</strong> March/June peaks partly reflect <a href="https://www.gov.uk/government/statistics/monthly-property-transactions-completed-in-the-uk-with-value-40000-or-above/uk-monthly-property-transactions-commentary--2">tax deadlines</a>; Wales has separate Land Transaction Tax rules. The 2022–2024 comparison excludes the 2020 pandemic disruption and the major 2021/2025 tax-deadline spikes; it is not a formal adjustment for other market conditions.</div></li>
</ul>

<p><strong>Recurring seasonality, 2022–2024</strong></p>
<a href="assets/tables/recurring-seasonality-20222024.png"><img src="assets/tables/recurring-seasonality-20222024.png" width="680" alt="Selected SQL result rows and columns: Region | AdjustedPeakMonth | AdjustedLowestMonth | JanuaryAverage2022_2024 | AugustAverage2022_2024 | AugustVsJanuaryPct; Overall Market | 8 | 1 | 52999 | 74868 | 41.26; South East | 8 | 1 | 8967 | 12660 | 41.18; North West | 8 | 1 | 6762 | 9420 | 39.30; East of England | 8 | 1 | 6000 | 8508 | 41.80; South West | 10 | 1 | 5816 | 8229 | 41.50; London | 8 | 1 | 5905 | 8466 | 43.38; Yorkshire and The Humber | 8 | 1 | 5076 | 6968 | 37.26; West Midlands | 8 | 1 | 4735 | 6692 | 41.32; East Midlands | 8 | 1 | 4492 | 6537 | 45.52; Wales | 10 | 1 | 2692 | 3797 | 41.02; North East | 8 | 1 | 2552 | 3591 | 40.71"></a>

<p align="justify"><em>Month values use calendar month numbers (1 = January, 8 = August, 10 = October). Adjusted refers to the 2022–2024 restricted period, not formal seasonal adjustment.</em></p>

<p align="justify">August then led eight regions; October led Wales and South West; January was weakest everywhere. Overall August averaged 74,868 versus January&#x27;s 52,999 (+41.26%). Prepare capacity ahead of stronger periods and test engagement in quieter periods, allowing for enquiry-to-completion lags.</p>

## Recommendations

### 1. Align growth and capital plans with market activity

<ul>
<li><div align="justify">Executive Team: Set base-case and downside assumptions using all three market metrics. Stress-test revenue, sales rates and holding periods: 2025 volume was 28.31% below 2021 despite median prices rising 6.88%.</div></li>
<li><div align="justify">Executive Team and Investment Team: Agree return thresholds, exposure limits and development approval criteria. Compare actual sales, portfolio exposure, returns and development pipeline with market benchmarks; account for tax spikes and registration delays before approving, deferring or revising commitments.</div></li>
</ul>

### 2. Set realistic benchmarks for market recovery

<ul>
<li><div align="justify">Sales and Operations Teams: Use full-year (+2.17%) and March-excluded (−6.85%) growth as alternative market scenarios, not monthly target rates. Set monthly targets against local seasonal baselines and the internal pipeline; investigate listing availability, enquiries and conversion where performance lags, before changing targets or capacity.</div></li>
<li><div align="justify">Acquisitions and Development Teams: Combine local price and volume benchmarks; test slower sales, longer holding periods and delayed completions against capital approval criteria.</div></li>
</ul>

### 3. Prioritise stronger house segments and investigate flat underperformance

<ul>
<li><div align="justify">Acquisitions and Development Teams: Shortlist semi-detached and terraced homes in Wales and North West. Both types exceeded 30% median price growth in these two regions in 2020–2025 and together accounted for 74.48% of net national volume recovery in 2023–2025. Test local sales rates, acquisition costs, achievable prices and returns against approval thresholds.</div></li>
<li><div align="justify">Sales and Pricing Teams: Flat/maisonette volume and value fell 4.74% and 9.74% in 2023–2025, with London accounting for 63.20% of the net value decline. Benchmark listing-to-sale conversion, achieved prices and time-on-market. If gaps are confirmed, pilot revised pricing or buyer campaigns; monitor all three. Portfolio managers should assess yields, ownership costs and resale prospects before increasing exposure.</div></li>
</ul>

### 4. Differentiate new-build pricing and assess development feasibility

<ul>
<li><div align="justify">Pricing and Development Teams: Benchmark comparable new and existing homes by type, location and specification. Full-period prices ranged from a 5.52% detached discount to a 51.56% flat premium. Test segment-specific prices against reservations, achieved prices and margins; avoid uniform premiums, especially for detached schemes and weaker flat markets.</div></li>
<li><div align="justify">Development Team: Assess semi-detached and terraced schemes in Wales and North West for local feasibility, using evidence of stronger national house-segment recovery and full-period terraced new-build premiums of 60.96% and 44.82% respectively as screening criteria, not proof of scheme-level returns. Test land/construction costs, comparable local prices and sales rates; advance only proposals meeting margin and sales-rate requirements.</div></li>
<li><div align="justify">Development and Sales Teams: Reconcile the 49.95% decline in recorded new-build volume with internal reservations, cancellations, completions and registration status, working with data or registration teams where needed. If conversion is weaker, identify affected developments and pilot targeted incentives or price changes. Track reservation-to-completion conversion, cancellation rates and net margin before scaling.</div></li>
</ul>

### 5. Evaluate regional opportunities and concentration risk

<ul>
<li><div align="justify">Acquisitions Team: Shortlist Wales, North West and Yorkshire and the Humber for local due diligence; 2020–2025 median growth (25.43%, 25.00%, 22.86%) exceeded the market (14.56%). North West value recovery combined volume +9.32% and mean price +6.98%. Assess costs, yields, local sales rates and portfolio fit before reallocating; avoid relying on price growth alone.</div></li>
<li><div align="justify">Asset and Portfolio Management Teams: Benchmark actual portfolio exposure by region and property type against market concentration (London and South East contributed 42.14% of market value; detached homes contributed 36.55%). Market shares are not the organisation’s own exposure. Stress-test lower prices, slower disposals and longer holding periods; revise priorities when risk limits are exceeded.</div></li>
</ul>

### 6. Align sales and operational planning with recurring seasonality

<ul>
<li><div align="justify">Sales and Marketing Teams: Evaluate local listing and buyer acquisition campaigns for semi-detached and terraced homes in South East, East of England and North West, where combined semi-detached and terraced volume rose by 10,578, 7,826 and 7,270 transactions respectively in 2023–2025. Confirm local segment-level appetite before committing spend. In London (2025 value −3.75%), benchmark comparable internal performance before testing revised listings or shifting budgets.</div></li>
<li><div align="justify">Sales, Marketing and Operations Teams: Plan staff ahead of late-summer/autumn completions. In 2022–2024, August led eight regions and January was weakest in all ten; August averaged 41.26% more sales. Use local enquiry-to-completion lead times to schedule listing and lead-generation campaigns ahead of expected completion peaks and test quieter-period campaigns; track qualified leads, cost per lead, conversion and completions.</div></li>
<li><div align="justify">Sales, Marketing and Operations Teams: Review campaigns monthly against seasonal baselines or comparison groups; track qualified leads, cost per lead, conversion and completed sales. Pricing and Development Teams should track achieved prices and margins; Investment and Portfolio Management Teams should track expected returns and exposure. Scale successful pilots, revise inconclusive trials and stop ineffective initiatives; feed outcomes into quarterly leadership reviews.</div></li>
</ul>

## Clarifying Questions, Assumptions and Caveats

### Questions for Stakeholders Prior to Further Analysis

<table width="100%">
<tr>
<td width="50%" valign="top">

<ul>
<li><div align="justify"><strong>Executive Team:</strong> What growth targets, capital budgets, return requirements and risk tolerances guide priorities? Which internal performance and portfolio exposure metrics support quarterly review?</div></li>
<li><div align="justify"><strong>Investment Team:</strong> Are rental income, ownership costs, holding periods and actual portfolio exposure available? Which return thresholds and concentration limits guide screening?</div></li>
</ul>

</td>
<td width="50%" valign="top">

<ul>
<li><div align="justify"><strong>Development Team:</strong> Are costs, comparable specifications, reservations, cancellations, completions and margin targets available to assess pricing, conversion and registration delays?</div></li>
<li><div align="justify"><strong>Sales and Operations Teams:</strong> Are listing prices, time-on-market, enquiries, lead sources, campaign costs and conversion available by region/type? What enquiry-to-completion lead times and baselines support campaign evaluation?</div></li>
</ul>

</td>
</tr>
</table>

### Assumptions and Caveats

<table width="100%">
<tr>
<td width="50%" valign="top">

<ul>
<li><div align="justify"><strong>Scope and coverage:</strong> England and Wales (nine English regions and Wales), 1 January 2020–31 December 2025; 4,999,352 transaction-level observations in the cleaned dataset. Category A standard price-paid sales cover detached, semi-detached, terraced and flat/maisonette properties. Adding Category B within these types raised volume 12.83% and value 9.77%, reducing median price 3.36%. Including all property types (including Other) raised volume 19.60% and value 31.85%, reducing median price 3.01%, relative to Category A. Category A preserves a consistent standard residential scope; Category B includes additional transaction circumstances and Other is not limited to standard residential property. IDs were not explicitly deduplicated. Registration delays may leave recent data, particularly new builds and 2025, incomplete or revised. (<a href="https://www.gov.uk/guidance/about-the-price-paid-data">HM Land Registry Price Paid Data definitions</a>).</div></li>
<li><div align="justify"><strong>Pricing and samples:</strong> Nominal medians and unadjusted premiums do not control for inflation, size, condition, specification or precise location. Sales mix and small samples affect comparisons. Prices range from £1 to £74,933,000. The 1.5× IQR rule flags 282,510 transactions (5.65%) above £782,000; the flags identify statistical outliers for review rather than prove errors. Extreme positive prices remain in scope; medians limit their influence, while totals remain sensitive to unusually high prices.</div></li>
<li><div align="justify"><strong>Seasonality:</strong> Pandemic restrictions and tax deadlines affect monthly averages. March-excluded and 2022–2024 comparisons test sensitivity, not formal seasonal adjustment or definitive demand.</div></li>
</ul>

</td>
<td width="50%" valign="top">

<ul>
<li><div align="justify"><strong>Metric relationships:</strong> Value equals volume × mean price. Their association is partly mechanical, not independent causal evidence. Property type, build status and regional contributions overlap; do not sum across dimensions.</div></li>
<li><div align="justify"><strong>Interpretation and implementation:</strong> Recorded transactions measure registered completed sales, not company revenue, enquiries, available stock, conversion, liquidity or demand. Sector weakness does not establish company underperformance. Interventions require internal evidence and evaluation before wider implementation. External factors provide context, not quantified causal effects; historical prices/premiums do not establish future returns or development profitability.</div></li>
</ul>

</td>
</tr>
</table>
