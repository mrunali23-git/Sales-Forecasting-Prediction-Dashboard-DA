CREATE TABLE sales_forecasting (
    order_id VARCHAR(20),
    order_date DATE,
    month VARCHAR(20),
    quarter VARCHAR(10),
    year INT,
    region VARCHAR(50),
    city VARCHAR(50),
    product_category VARCHAR(50),
    product_name VARCHAR(100),
    units_sold INT,
    unit_price DECIMAL(10,2),
    sales_amount DECIMAL(12,2),
    discount_percent DECIMAL(5,2),
    marketing_spend DECIMAL(12,2),
    stock_available INT,
    demand_level VARCHAR(20),
    previous_month_sales DECIMAL(12,2),
    forecasted_sales DECIMAL(12,2),
    actual_sales DECIMAL(12,2),
    forecast_error_percent DECIMAL(10,2),
    season VARCHAR(20)
);
SELECT *
FROM SALES_FORECASTING;

--TOTAL SALES
SELECT
SUM(sales_amount) AS total_sales
FROM sales_forecasting;

--TOTAL UNIT SOLD
SELECT
SUM(units_sold) AS total_units_sold
FROM sales_forecasting;

--AVG MONTHLY SALES
SELECT
month,
AVG(sales_amount) AS avg_monthly_sales
FROM sales_forecasting
GROUP BY month
ORDER BY avg_monthly_sales DESC;

--REGION SALES
SELECT
region,
SUM(sales_amount) AS total_sales
FROM sales_forecasting
GROUP BY region
ORDER BY total_sales DESC;

SELECT
city,
SUM(sales_amount) AS total_sales
FROM sales_forecasting
GROUP BY city
ORDER BY total_sales DESC;

--PRODUCT PERF
SELECT
product_category,
SUM(sales_amount) AS sales
FROM sales_forecasting
GROUP BY product_category
ORDER BY sales DESC;

--high demand product
SELECT
product_name,
SUM(units_sold) AS demand
FROM sales_forecasting
GROUP BY product_name
ORDER BY demand DESC;

--marketing demand
SELECT
product_category,
SUM(marketing_spend) AS marketing_cost,
SUM(sales_amount) AS revenue
FROM sales_forecasting
GROUP BY product_category;

--stockout rate
SELECT
product_name,
stock_available,
forecasted_sales
FROM sales_forecasting
WHERE stock_available < forecasted_sales;

--overstock
SELECT
product_name,
stock_available,
actual_sales
FROM sales_forecasting
WHERE stock_available > actual_sales*2;

SELECT
region,
product_category,
SUM(sales_amount) AS revenue,
SUM(units_sold) AS units,
SUM(forecasted_sales) AS future_demand
FROM sales_forecasting
GROUP BY region, product_category
ORDER BY revenue DESC;