USE CoffeeShopDB;
GO

-- 1 total net profit by year
SELECT
d.Year,
SUM(f.[net_profit_gbp]) AS Total_net_profit_gbp

FROM[dbo].[fact_store_monthly_profitability] AS f
LEFT JOIN[dbo].[dim_date] AS d 
ON d.[date_id] = f.[date_id]
GROUP BY d.year;

 --total net profit
SELECT
SUM([net_profit_gbp]) AS Total_net_profit_gbp

FROM[dbo].[fact_store_monthly_profitability] 

-- 2 total net profit margin by year
SELECT
d.Year,
SUM(f.[net_profit_margin_pct]) AS Total_net_profit_margin

FROM[dbo].[fact_store_monthly_profitability] AS f
LEFT JOIN[dbo].[dim_date] AS d 
ON d.[date_id] = f.[date_id]
GROUP BY d.year;

 --total net profit margin 
SELECT
SUM([net_profit_margin_pct]) AS Total_net_profit_gbp
FROM[dbo].[fact_store_monthly_profitability] 


-- 3 total revenue by year
SELECT
d.Year,
SUM(f.[total_monthly_revenue_gbp]) AS Total_revenue

FROM[dbo].[fact_store_monthly_profitability] AS f
LEFT JOIN[dbo].[dim_date] AS d 
ON d.[date_id] = f.[date_id]
GROUP BY d.year;

 --total revenue 
SELECT
SUM([total_monthly_revenue_gbp]) AS Total_revenue
FROM[dbo].[fact_store_monthly_profitability] 

 -- 4 Average store adoption rate
 SELECT
AVG([loyalty_adoption_rate]) AS Avg_adoption_rate
FROM [dbo].[dim_store]

-- 5 Loyalty member revenue
SELECT
d.Year,
SUM(f.[loyalty_member_spend_gbp]) /
SUM (f.[total_monthly_revenue_gbp]) * 100 AS Weighted_revenue

FROM[dbo].[fact_store_monthly_profitability] AS f
LEFT JOIN[dbo].[dim_date] AS d 
ON d.[date_id] = f.[date_id]

WHERE f.[loyalty_member_spend_gbp] IS NOT NULL
AND f.[total_monthly_revenue_gbp] IS NOT NULL
GROUP BY d.year;

--  total loyalty revenue
SELECT
SUM([loyalty_member_spend_gbp]) /
SUM ([total_monthly_revenue_gbp]) * 100 AS Weighted_revenue

FROM[dbo].[fact_store_monthly_profitability] 

WHERE [loyalty_member_spend_gbp] IS NOT NULL
AND [total_monthly_revenue_gbp] IS NOT NULL;

-- 6 total loyalty redmption cost
SELECT
SUM([loyalty_redemption_cost_gbp]) AS Total_redemption_Cost 
FROM[dbo].[fact_store_monthly_profitability]

-- 7 daily gross profit
SELECT
SUM([daily_gross_profit_gbp]) AS Daily_gross_profit
FROM[dbo].[fact_daily_sales]

-- 8 revenue_per_sqft_gbp
SELECT
AVG([revenue_per_sqft_gbp]) AS Avg_revenue_per_square_foot
FROM[dbo].[fact_store_monthly_profitability]

-- 1 Store Format and Regional Performance
/* - Which store format (High-Street, Retail-Park, Transport-Hub) 
delivers the highest average net_profit_margin_pct?*/

SELECT
s.[store_format],
AVG(fm.[net_profit_margin_pct]) AS Avg_net_profit_margin

FROM[dbo].[fact_store_monthly_profitability] AS fm
LEFT JOIN [dbo].[dim_store] AS s
ON fm.store_id = s.store_id
GROUP BY s.[store_format]
ORDER BY AVG(fm.[net_profit_margin_pct])  DESC;

/*- Which UK regions show the highest concentration 
of profitability_status = Loss-Making or Structural-Loss?*/
SELECT
s.[region],
COUNT (DISTINCT(s.[store_id])) AS Loss_making_store,
SUM(fm.[net_profit_gbp]) AS Total_net_profit

FROM[dbo].[fact_store_monthly_profitability] AS fm
LEFT JOIN [dbo].[dim_store] AS s
ON fm.store_id = s.store_id
WHERE fm.profitability_status IN ('Loss-Making', 'Structural-Loss')
GROUP BY s.[region]
ORDER BY Loss_making_store DESC;

-- EXTRA; % of affected stores = number of stores divided by 
--the total number of stores in that region
WITH  Stores_with_loss AS(
SELECT
s.[region],
COUNT (DISTINCT(s.[store_id])) AS Loss_making_store

FROM[dbo].[fact_store_monthly_profitability] AS fm
LEFT JOIN [dbo].[dim_store] AS s
ON fm.store_id = s.store_id

WHERE fm.profitability_status IN ('Loss-Making', 'Structural-Loss')
GROUP BY s.[region]),

Total_store AS(
SELECT
[region],
COUNT (DISTINCT([store_id])) AS Total_Store
FROM [dbo].[dim_store]
GROUP BY [region])

SELECT
    t.region,
    COALESCE(l.Loss_making_store, 0) AS Loss_making_stores,
    t.Total_store,
    COALESCE(l.Loss_making_store, 0) * 100.0 /
        NULLIF(t.Total_store, 0) AS Percentage_of_affected_stores
FROM Total_store AS t
LEFT JOIN Stores_with_loss AS l
    ON t.region = l.region
ORDER BY Percentage_of_affected_stores DESC;

/*- - Do stores with higher monthly_rent_gbp necessarily generate 
higher total_monthly_revenue_gbp, or does rent erode profit disproportionately in some formats? */

SELECT
fm.[rent_band],
AVG(fm.[monthly_rent_gbp]) AS Avg_monthly_rent,
AVG(fm.[total_monthly_revenue_gbp]) AS Avg_monthly_revenue,
AVG(fm.[net_profit_margin_pct]* 100) AS Avg_proft_margin
FROM[dbo].[fact_store_monthly_profitability] AS fm
GROUP BY fm.[rent_band]

SELECT
s. [store_format],
fm.[rent_band],
AVG(fm.[monthly_rent_gbp]) AS Avg_monthly_rent,
AVG(fm.[total_monthly_revenue_gbp]) AS Avg_monthly_revenue,
AVG(fm.[net_profit_margin_pct]* 100) AS Avg_proft_margin

FROM[dbo].[fact_store_monthly_profitability] AS fm
JOIN [dbo].[dim_store] AS s
ON fm.store_id = s.store_id

GROUP BY s. [store_format], fm.[rent_band]
ORDER BY s. [store_format];

/* Which individual stores improved their 
net_profit_gbp most from 2023 to 2024, and which have deteriorated?*/
WITH Summary AS( 
SELECT
s.[store_name],
d.[year],
SUM(fm.[net_profit_gbp]) AS Total_net_profit

FROM[dbo].[fact_store_monthly_profitability] AS fm
LEFT JOIN[dbo].[dim_date] AS d 
ON d.[date_id] = fm.[date_id]

JOIN [dbo].[dim_store]  AS s
ON fm.store_id = s.store_id
GROUP BY s.[store_name], d.[year]),

Agg AS (
SELECT
[store_name],
SUM(CASE WHEN  [year] = 2023 THEN Total_net_profit ELSE 0 END  ) as [2023],
SUM(CASE WHEN  [year] = 2024 THEN Total_net_profit ELSE 0 END  ) as [2024]

FROM Summary
GROUP BY [store_name])

SELECT 
[store_name],
[2023],
[2024],
[2024] - [2023] AS Difference
FROM Agg
ORDER BY Difference DESC


-- 2 Loyalty Programme Effectiveness
/* - - Is there a positive correlation between 
loyalty_adoption_rate and loyalty_member_revenue_pct at a store level?*/

SELECT
s.[store_name],
AVG(s.[loyalty_adoption_rate]) Avg_adoption_rate,
AVG(fm.[loyalty_member_revenue_pct]) AS Avg_loyalty_member_revenue_pct

FROM[dbo].[fact_store_monthly_profitability] AS fm
LEFT JOIN[dbo].[dim_store] AS s 
ON s.[store_id] = fm.[store_id]

GROUP BY s.[store_name]

--/* Do loyalty members spend more per transaction than non-members,
based on avg_transaction_value_gbp relative to loyalty_transactions*/

WITH spend AS (
SELECT
SUM([loyalty_member_spend_gbp]) AS loyalty_spend, 
SUM([non_member_spend_gbp]) AS non_member_spend
FROM [dbo].[fact_store_monthly_profitability]),


Trans AS (
SELECT
SUM([loyalty_transactions]) AS loyalty_count,
SUM([total_transactions])- SUM([loyalty_transactions]) AS non_loyalty_count
FROM [dbo].[fact_daily_sales])

SELECT
loyalty_spend / NULLIF(loyalty_count,0) AS Loyal_spent_per_transaction,
non_member_spend / NULLIF(non_loyalty_count,0) AS non_loyal_spent_per_transaction
FROM spend
CROSS JOIN Trans;


/*What is the net value of the loyalty programme per store: 
loyalty member revenue contribution minus loyalty_redemption_cost_gbp?*/
SELECT 
s.[store_name],
SUM(fm.[loyalty_member_spend_gbp]) - SUM(fm.[loyalty_redemption_cost_gbp]) AS Value_of_loyalty_program


FROM[dbo].[fact_store_monthly_profitability] AS fm
JOIN [dbo].[dim_store] AS s 
ON fm.store_id = s.store_id

GROUP BY s.[store_name];

/*Does loyalty_adoption_rate vary 
significantly by store format or region?*/
 vary significantly by store format or region*/
SELECT 
[store_format],
[region],
AVG([loyalty_adoption_rate]) AS AVG_Loyalty_rate

FROM [dbo].[dim_store]
GROUP BY [store_format],[region];

--3 /* Revenue Mix and Product Category Trends */ 

/* - What proportion of daily revenue comes from espresso drinks vs food vs filter 
coffee vs retail beans, and how does this split differ by store format?*/

WITH CAT AS (
SELECT 
p.[product_category],
s.[store_format],
SUM([total_revenue_gbp]) AS Daily_revenue

FROM [dbo].[fact_daily_sales] AS fd
LEFT JOIN [dbo].[dim_product] AS p
ON p.product_id = fd.product_id

JOIN [dbo].[dim_store] AS s   
ON s.store_id = fd.store_id

GROUP BY
p.[product_category],
s.[store_format])

SELECT
    product_category,
    store_format,
    Daily_revenue,
    Daily_revenue * 100.0 /
        NULLIF(SUM(Daily_revenue) OVER (PARTITION BY store_format), 0)
        AS Revenue_percentage
FROM CAT
ORDER BY store_format, Revenue_percentage DESC;

/*- Which product categories in dim_product carry the 
highest gross_margin_pct, and are those products growing as a share of daily revenue?*/


WITH Agg AS( 
SELECT 
p.[product_category],
d.[year],
AVG(p.[gross_margin_pct]) AS Avg_gross_profit,
SUM (fd.[total_revenue_gbp]) AS category_revenue


FROM [dbo].[fact_daily_sales] AS fd
LEFT JOIN [dbo].[dim_product] AS p
ON p.product_id = fd.product_id

JOIN [dbo].[dim_date] AS d 
ON fd.date_id = d.date_id

GROUP BY 
p.[product_category],
d.[year])

SELECT 
[year],
[product_category],
Avg_gross_profit,
category_revenue * 100.0 /
NULLIF(SUM(category_revenue) OVER (PARTITION BY [year]), 0)
AS Revenue_share_pct
FROM Agg
ORDER BY Avg_gross_profit DESC;

