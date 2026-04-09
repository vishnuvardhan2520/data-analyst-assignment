-- 1. Revenue from each sales channel for 2021 [cite: 17]
SELECT sales_channel, SUM(amount) AS total_revenue 
FROM clinic_sales 
WHERE YEAR(datetime) = 2021 
GROUP BY sales_channel; -- [cite: 27]

-- 2. Top 10 most valuable customers for 2021 [cite: 18]
SELECT uid, SUM(amount) AS total_spent 
FROM clinic_sales 
WHERE YEAR(datetime) = 2021 
GROUP BY uid 
ORDER BY total_spent DESC 
FETCH FIRST 10 ROWS ONLY; -- [cite: 27]

-- 3. Month-wise revenue, expense, profit, and status for 2021 [cite: 19]
SELECT 
    MONTH(s.datetime) AS month,
    SUM(s.amount) AS revenue,
    COALESCE(SUM(e.amount), 0) AS expense,
    (SUM(s.amount) - COALESCE(SUM(e.amount), 0)) AS profit,
    CASE 
        WHEN (SUM(s.amount) - COALESCE(SUM(e.amount), 0)) > 0 THEN 'profitable' 
        ELSE 'not-profitable' 
    END AS status
FROM clinic_sales s
LEFT JOIN expenses e ON MONTH(s.datetime) = MONTH(e.datetime) AND YEAR(s.datetime) = YEAR(e.datetime)
WHERE YEAR(s.datetime) = 2021
GROUP BY 1; -- [cite: 27, 29]

-- 4. Most profitable clinic per city for a given month (e.g., Sept) [cite: 20]
SELECT city, clinic_name, MAX(profit) AS max_profit
FROM (
    SELECT c.city, c.clinic_name, SUM(s.amount) AS profit
    FROM clinics c
    JOIN clinic_sales s ON c.cid = s.cid
    WHERE MONTH(s.datetime) = 9 AND YEAR(s.datetime) = 2021
    GROUP BY c.city, c.clinic_name
) city_profits
GROUP BY city, clinic_name; -- [cite: 23, 27]

-- 5. Second least profitable clinic per state for a given month [cite: 21]
WITH StateProfits AS (
    SELECT c.state, c.clinic_name, SUM(s.amount) AS profit,
           ROW_NUMBER() OVER(PARTITION BY c.state ORDER BY SUM(s.amount) ASC) as rnk
    FROM clinics c
    JOIN clinic_sales s ON c.cid = s.cid
    WHERE MONTH(s.datetime) = 9 AND YEAR(s.datetime) = 2021
    GROUP BY c.state, c.clinic_name
)
SELECT state, clinic_name, profit
FROM StateProfits
WHERE rnk = 2; -- [cite: 23, 27]