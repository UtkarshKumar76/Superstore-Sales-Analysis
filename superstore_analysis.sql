

CREATE TABLE sales (
    row_id INT PRIMARY KEY,
    order_id VARCHAR(30),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(30),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(15),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales DECIMAL(15,4),
    quantity INT,
    discount DECIMAL(5,4),
    profit DECIMAL(15,4)
);

DESCRIBE sales;


SELECT COUNT(*) AS total_records
FROM sales;

DESCRIBE sales;

SELECT COUNT(*) AS total_records
FROM superstore_db.sales;


SELECT COUNT(*) AS total_records
FROM superstore_db.sales;


SHOW GLOBAL VARIABLES LIKE 'local_infile';

SET GLOBAL local_infile = 1;

SHOW GLOBAL VARIABLES LIKE 'local_infile';

TRUNCATE TABLE superstore_db.sales;

SELECT COUNT(*) AS total_records
FROM superstore_db.sales;


LOAD DATA LOCAL INFILE
'D:/Maincrafts_Task_1/superstore_sales.csv'
INTO TABLE superstore_db.sales
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    row_id,
    order_id,
    order_date,
    ship_date,
    ship_mode,
    customer_id,
    customer_name,
    segment,
    country,
    city,
    state,
    postal_code,
    region,
    product_id,
    category,
    sub_category,
    product_name,
    sales,
    quantity,
    discount,
    profit
);
SHOW WARNINGS;
SELECT COUNT(*) AS total_records
FROM superstore_db.sales;

SELECT
    MIN(row_id) AS first_id,
    MAX(row_id) AS last_id,
    COUNT(row_id) AS total_ids,
    COUNT(DISTINCT row_id) AS unique_ids
FROM superstore_db.sales;

SELECT *
FROM superstore_db.sales
ORDER BY row_id
LIMIT 10;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2)
        AS average_order_value,
    ROUND(SUM(profit) / SUM(sales) * 100, 2)
        AS profit_margin
FROM superstore_db.sales;


-- Business Analysis 1: Sales by Region

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_db.sales
GROUP BY region
ORDER BY total_sales DESC;

/*
Business Insight:
The West region generates the highest sales,
followed by the East and Central regions.
The South region generates the lowest sales.
The company should investigate the reasons for
lower sales in the South and develop targeted
marketing strategies to improve performance.
*/


-- Business Analysis 2: Profit by Category

SELECT
    category,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_db.sales
GROUP BY category
ORDER BY total_profit DESC;

/*
Business Insight:
Technology is the most profitable product
category, followed by Office Supplies.

Furniture generates the lowest profit despite
having positive overall profitability.

The company should investigate furniture costs,
pricing strategies and discount policies to
improve its profitability.
*/

-- Business Analysis 3: Monthly Sales Trend

SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS sales_month,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_db.sales
GROUP BY
    YEAR(order_date),
    MONTH(order_date),
    MONTHNAME(order_date)
ORDER BY sales_year, month_number;

/*
Business Insight:
Monthly sales show fluctuations throughout
the period from 2014 to 2017.

Sales generally increase towards the end
of the year, particularly during September,
November and December.

November 2017 records the highest monthly
sales during the analysed period.

The company should focus on inventory planning,
marketing campaigns and promotional strategies
during high-demand months to maximise revenue.
*/

-- Business Analysis 4: Top 10 Customers by Sales

SELECT
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_db.sales
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 10;

/*
Business Insight:
Sean Miller is the highest revenue-generating
customer, followed by Tamara Chand and
Raymond Buch.

The top 10 customers contribute significantly
to the company's overall sales revenue.

The company should focus on retaining these
valuable customers through loyalty programmes,
personalised offers, exclusive discounts and
improved customer service.
*/

-- Business Analysis 5: Top 5 Products by Sales

SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_db.sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 5;

/*
Business Insight:
The Canon imageCLASS 2200 Advanced Copier
generates the highest sales revenue, followed
by the Fellowes PB500 Binding Machine and
Cisco TelePresence EX90.

The top five products contribute approximately
6.68% of the company's overall sales revenue.

The company should maintain sufficient stock
of high-performing products, evaluate their
profitability and develop targeted promotional
strategies to maximise sales revenue.
*/

SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS sales_month,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_db.sales
GROUP BY YEAR(order_date),
         MONTH(order_date),
         MONTHNAME(order_date)
ORDER BY sales_year, month_number;

SELECT
    category,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_db.sales
GROUP BY category
ORDER BY total_profit DESC;

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_db.sales
GROUP BY region
ORDER BY total_sales DESC;

