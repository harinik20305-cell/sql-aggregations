- 1. COUNT
SELECT COUNT(*) AS total_sales FROM sales;

-- 2. SUM
SELECT SUM(amount) AS total_amount FROM sales;

-- 3. AVG
SELECT AVG(amount) AS avg_amount FROM sales;

-- 4. MAX
SELECT MAX(amount) AS max_amount FROM sales;

-- 5. MIN
SELECT MIN(amount) AS min_amount FROM sales;

-- 6. COUNT + SUM by category
SELECT category, COUNT(*) AS orders, SUM(amount) AS total_amount
FROM sales
GROUP BY category;

-- 7. AVG + MAX by region
SELECT region, AVG(amount) AS avg_amount, MAX(amount) AS max_amount
FROM sales
GROUP BY region;

-- 8. MIN + MAX by region
SELECT region, MIN(amount) AS min_amount, MAX(amount) AS max_amount
FROM sales
GROUP BY region;

2)grp a sales table by region,category,and month
SELECT
    region,
    category,
    DATE_TRUNC('month', sale_date) AS month,
    SUM(amount) AS monthly_revenue
FROM sales
GROUP BY region, category, DATE_TRUNC('month', sale_date);

3)filter aggregrated results using having 
SELECT
    region,
    category,
    DATE_TRUNC('month', sale_date) AS month,
    SUM(amount) AS monthly_revenue
FROM sales
GROUP BY region, category, DATE_TRUNC('month', sale_date)
HAVING SUM(amount) > 1000;

4)write one window function using SUM OVER()
SELECT
    sale_id,
    region,
    category,
    sale_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY region
        ORDER BY sale_date, sale_id
    ) AS running_total
FROM sales;
