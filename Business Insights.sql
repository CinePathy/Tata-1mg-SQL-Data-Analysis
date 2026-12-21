SELECT VERSION();
SHOW DATABASES;

use tata1mg_db;

# Q1
# For October 2026, find total orders, delivered orders, revenue and average order value (AOV).

SELECT * FROM orders;

SELECT count(order_id) AS total_orders FROM orders
WHERE YEAR(order_datetime) = 2026 AND MONTH(order_datetime) = 10;

SELECT count(order_id) AS delivered_orders FROM orders 
WHERE order_status = "Delivered" AND YEAR(order_datetime) = 2026 AND MONTH(order_datetime) = 10;

SELECT sum(order_value) AS total_revenue FROM orders 
WHERE order_status = "Delivered" AND YEAR(order_datetime) = 2026 AND MONTH(order_datetime) = 10;

SELECT round(sum(order_value)/count(order_id),2) FROM orders 
WHERE YEAR(order_datetime) = 2026 AND MONTH(order_datetime) = 10;

# Q2
# List the top 10 cities by number of orders, with each city’s % share of all orders.

SELECT cities.city_name,
COUNT(orders.order_id) total_orders,
CONCAT(ROUND((COUNT(orders.order_id) / (SELECT COUNT(order_id) FROM orders)) * 100, 2), "%") percent_of_total
FROM cities
JOIN customers
ON cities.city_id = customers.city_id
JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY cities.city_name
ORDER BY total_orders DESC
LIMIT 10;


# Q3
# For each express city, find the % of express orders delivered after 60 minutes.

WITH cte1 AS (
    SELECT cities.city_name,
    TIMESTAMPDIFF(MINUTE, orders.order_datetime, orders.delivered_datetime) minutes_taken
    FROM cities
    JOIN customers
    USING(city_id)
    JOIN orders
    USING(customer_id)
    WHERE orders.delivery_type = "Express"
)

SELECT city_name,
COUNT(minutes_taken) express_orders,
ROUND((SUM(minutes_taken > 60) / COUNT(minutes_taken)) * 100, 2) percent_of_late_express_orders
FROM cte1
GROUP BY city_name
ORDER BY percent_of_late_express_orders DESC;


# Q4
# Compare Fever & Cold sales in Sep–Oct 2026 with Sep–Oct 2025, by region, with YoY growth %.

WITH cte1 AS (
    SELECT cities.region,
    orders.order_datetime,
    order_items.quantity * order_items.unit_price AS sales
    FROM cities
    JOIN customers
    USING(city_id)
    JOIN orders
    USING(customer_id)
    JOIN order_items
    USING(order_id)
    JOIN products
    USING(product_id)
    WHERE products.category = "Fever & Cold"
    AND order_items.item_status = "fulfilled"
),

cte2025 AS (
    SELECT region, SUM(sales) AS sales_25
    FROM cte1
    WHERE order_datetime >= "2025-09-01"
    AND order_datetime <= "2025-10-31"
    GROUP BY region
),

cte2026 AS (
    SELECT region, SUM(sales) AS sales_26
    FROM cte1
    WHERE order_datetime >= "2026-09-01"
    AND order_datetime <= "2026-10-31"
    GROUP BY region
)

SELECT cte2025.region, cte2025.sales_25, cte2026.sales_26,
ROUND(((cte2026.sales_26 - cte2025.sales_25) / cte2025.sales_25) * 100,2) YOY
FROM cte2025
JOIN cte2026
USING(region)
ORDER BY YOY DESC;

# Q5
# Count fever-panel test bookings per city per week since Aug 2026. Flag weeks that jumped more than 50% over the previous week.

WITH cte1 AS (
    SELECT city_name,
           YEARWEEK(booking_datetime, 3) AS week_no,
           COUNT(*) AS bookings
    FROM lab_bookings
    JOIN lab_tests
    USING(test_id)
    JOIN phlebotomists
    USING(phlebotomist_id)
    JOIN cities
    USING(city_id)
    WHERE test_category = 'Fever Panel'
    AND booking_datetime >= '2026-08-01'
    GROUP BY city_name, week_no
),

cte2 AS (
    SELECT *,
           LAG(bookings) OVER(
               PARTITION BY city_name
               ORDER BY week_no
           ) AS previous_bookings
    FROM cte1
)

SELECT city_name,
       week_no,
       previous_bookings,
       bookings,
       ROUND(((bookings - previous_bookings)
       / previous_bookings) * 100, 1) AS growth_pct
FROM cte2
WHERE bookings >= 15
AND bookings > previous_bookings * 1.5
ORDER BY week_no, city_name;

# Q6
# For Sep–Oct 2026, list Fever & Cold products marked Out of Stock, with orders affected and units lost, by city.

SELECT city_name,
       product_name,
       COUNT(DISTINCT order_id) AS orders_affected,
       SUM(quantity) AS units_lost
FROM order_items
JOIN orders
USING(order_id)
JOIN customers
USING(customer_id)
JOIN cities
USING(city_id)
JOIN products
USING(product_id)
WHERE item_status = 'Out of Stock'
AND category = 'Fever & Cold'
AND order_datetime >= '2026-09-01'
AND order_datetime < '2026-11-01'
GROUP BY city_name, product_name
HAVING COUNT(DISTINCT order_id) >= 5
ORDER BY orders_affected DESC;

# Q7
# Rank phlebotomists within each city by completed collections. Return ranks 1 to 3, including ties.

WITH cte1 AS (
    SELECT city_name,
           phlebotomist_name,
           SUM(collection_status = 'Collected') AS collected,
           SUM(collection_status = 'Missed') AS missed
    FROM lab_bookings
    JOIN phlebotomists
    USING(phlebotomist_id)
    JOIN cities
    USING(city_id)
    GROUP BY city_name,
             phlebotomist_id,
             phlebotomist_name
),

cte2 AS (
    SELECT *,
           DENSE_RANK() OVER(
               PARTITION BY city_name
               ORDER BY collected DESC
           ) AS city_rank
    FROM cte1
)

SELECT city_name,
       city_rank,
       phlebotomist_name,
       collected,
       missed
FROM cte2
WHERE city_rank <= 3
ORDER BY city_name, city_rank;

# Q8
# By category, find items switched to a cheaper generic, the % switched, and total customer savings.

SELECT bought.category,

       COUNT(*) AS total_items,

       COUNT(i.substituted_from_product_id)
       AS switched_items,

       ROUND(
           COUNT(i.substituted_from_product_id)
           / COUNT(*) * 100, 2
       ) AS switched_pct,

       ROUND(COALESCE(
           SUM((brand.selling_price - i.unit_price)
           * i.quantity), 0
       ), 2) AS customer_savings

FROM order_items AS i

JOIN products AS bought
ON i.product_id = bought.product_id

LEFT JOIN products AS brand
ON i.substituted_from_product_id = brand.product_id

WHERE i.item_status = 'Fulfilled'

GROUP BY bought.category
ORDER BY customer_savings DESC;