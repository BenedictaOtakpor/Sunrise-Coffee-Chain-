# Sunrise-Coffee-Chain-
Analysis on Sunrise Coffee Chain
# Sunrise Coffee Chain – Business Performance Analysis

## Project Overview

This project analyzes the financial and operational performance of Sunrise Coffee Chain across 60 stores in the United Kingdom between 2023 and 2024.

The analysis focuses on store profitability, regional performance, rental costs, customer loyalty, and product revenue. SQL was used to explore and analyze the data, while Power BI was used to develop an interactive, three-page dashboard that presents key business findings and supports strategic decision-making.

## Project Objectives

- Evaluate overall revenue, profitability, and financial performance.
- Identify the best and worst-performing stores and regions.
- Assess the relationship between rental costs, revenue, and profitability.
- Evaluate customer loyalty adoption and its contribution to revenue.
- Analyze product performance across different store formats.
- Provide actionable recommendations to improve business performance.

## Tools and Technologies

- **SQL Server:** Data exploration, validation, aggregation, and analysis.
- **Power BI:** Interactive dashboards and data visualization.
- **DAX:** Calculated measures and key performance indicators.
- **Power Query:** Data transformation and preparation.
- **Data Modelling:** Relationships between fact and dimension tables.

## Dataset Description

The dataset consists of five tables:

| Table | Description |
|---|---|
| dim_date | Calendar dates, months, years, weekends, and bank holidays |
| dim_store | Store locations, regions, formats, and loyalty adoption rates |
| dim_product | Product categories and gross profit margins |
| fact_daily_sales | Sales revenue, transactions, and gross profit |
| fact_store_monthly_profitability | Monthly revenue, net profit, rental costs, profitability status, and customer spending |

## Data Preparation and Validation

Before conducting the analysis, the dataset was reviewed to ensure the accuracy and reliability of the findings.

The process included:

- Checking for missing values and duplicate records.
- Reviewing data types and table relationships.
- Validating primary and foreign keys.
- Reviewing date and store coverage across fact tables.
- Selecting appropriate aggregation methods for financial metrics and percentages.
- Identifying differences in data coverage between daily sales and monthly profitability records.

The differences in coverage informed the decision to compare total customer spending rather than report potentially misleading spending-per-transaction figures.

## Data Modelling

The Power BI data model uses fact and dimension tables connected through store, product, and date identifiers.

This structure supports analysis across multiple business dimensions, including store format, region, product category, and reporting period.

## Dashboard 1 – Executive Performance Overview

The first dashboard provides a high-level overview of the company's financial and operational performance.

### Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Revenue | £89.69M |
| Net Profit | £16.88M |
| Net Profit Margin | 18.82% |
| Profitable Stores | 98.33% |
| Loyalty Adoption Rate | 33.26% |
| Loyalty Revenue Share | 33.19% |

### Key Findings

- Net profit declined slightly from £8.47M in 2023 to £8.41M in 2024.
- Transport-Hub stores achieved a higher average profit margin of 22.53%, compared with 14.34% for High-Street stores.
- Espresso Drinks accounted for approximately 31% of product revenue.
- Several regions recorded loss-making months across all their stores, despite strong overall profitability across the chain.

## Dashboard 2 – Store Performance & Profitability Analysis

The second dashboard examines individual store performance, regional profitability, and the financial impact of rental costs.

### Business Questions

- Which stores experienced the highest profit growth between 2023 and 2024?
- Which stores experienced the largest decline in profit?
- How does profitability status vary across store formats?
- Which regions generate the highest net profit?
- What is the relationship between monthly rent and profit margin?
- What percentage of revenue is spent on rent across different rent bands?

### Key Findings

- Belfast Yard and Liverpool Collective recorded the highest net profit growth, increasing by approximately £116.79K and £116.50K, respectively.
- Bristol Station experienced the largest net profit decline of approximately £141.30K.
- Wales and East of England were the leading regions by total net profit, generating approximately £2M each.
- Transport-Hub stores recorded a higher proportion of highly profitable store-months (41.67%) than High-Street stores (22.05%).
- Higher rental costs do not consistently translate into higher profit margins.
- High-rent High-Street stores spend approximately 19.51% of their revenue on rent, compared with 6.60% for those in the low-rent band.

## Dashboard 3 – Customer Loyalty & Product Revenue Analysis

The third dashboard explores customer loyalty participation, revenue contribution, and product performance.

### Business Questions

- Which regions have the highest and lowest loyalty adoption rates?
- What is the relationship between loyalty adoption and loyalty revenue contribution?
- How does total spending compare between loyalty members and non-members?
- Which product categories generate the most revenue across store formats?
- How do product categories compare in revenue contribution and average gross profit margin?

### Key Findings

- West Midlands recorded the highest loyalty adoption rate at 44.60%, while Scotland recorded the lowest at 17.48%.
- There is a strong positive relationship between loyalty adoption and loyalty revenue share across stores.
- Loyalty members contributed £29.77M, representing 33.19% of total revenue.
- Non-members contributed £59.92M, representing 66.81% of total revenue.
- Espresso Drinks generated the highest product revenue, followed by Food and Retail Beans.
- Filter Coffee recorded the highest average product gross profit margin despite its relatively lower revenue contribution.
- Higher product revenue does not necessarily translate into higher gross profit margins.

## Business Recommendations

### 1. Evaluate Store Expansion Opportunities

Assess Transport-Hub locations for future expansion, considering their higher average profit margins alongside operating costs, customer demand, and location suitability.

### 2. Improve Underperforming Stores

Investigate the operational challenges affecting stores with significant profit declines, particularly Bristol Station and South London Corner.

### 3. Optimize Rental Costs

Review lease agreements for high-rent High-Street stores and assess whether their revenue and profitability justify their rental expenses.

### 4. Strengthen Customer Loyalty

Introduce targeted loyalty campaigns in regions with lower adoption rates, particularly Scotland, London, and East Midlands.

### 5. Optimize the Product Portfolio

Maintain strong-performing categories such as Espresso Drinks while exploring opportunities to increase sales of high-margin products such as Filter Coffee.

### 6. Improve Regional Performance

Investigate recurring loss-making months across affected regions to identify operational inefficiencies and opportunities for improvement.

## Conclusion

Sunrise Coffee Chain maintained strong overall profitability between 2023 and 2024, generating £89.69M in revenue and £16.88M in net profit.

However, the analysis identified opportunities to improve individual store performance, manage rental costs, strengthen customer loyalty, and optimize the product portfolio.

The interactive Power BI dashboards provide a consolidated view of business performance, enabling stakeholders to identify risks, monitor key metrics, and make informed strategic decisions.

## Skills Demonstrated

- SQL Joins, CTEs, Aggregations and Data Validation
- Data Cleaning and Transformation
- Relational Data Modelling
- DAX Calculations
- Financial and Operational Analysis
- Customer Loyalty Analysis
- Revenue and Profitability Analysis
- KPI Development
- Power BI Dashboard Design
- Data Storytelling
- Business Recommendations
[🔗 Live Dashboard (Power BI)](https://app.powerbi.com/view?r=eyJrIjoiZGE1YTVmN2YtZmE2ZC00ZjY2LTk3YWMtN2RhM2IwYmRmYmY5IiwidCI6IjNlYWRjZDE2LWViNGEtNDhjYi05OWU1LTFmYWUzMTNlMzZkYyJ9)
