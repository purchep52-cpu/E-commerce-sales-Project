/* Monthly Revenue Trend
How did revenue grow month by month */
USE ecommerce_db;
SELECT 
  DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
  ROUND(SUM(i.price),2) AS total_revenue,
  COUNT(DISTINCT o.order_id) AS total_orders,
  ROUND(AVG(i.price),2) AS avg_order_value
  FROM orders As o
  JOIN items i ON o.order_id = i.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY month
  ORDER BY month DESC;

/* Top 10 products by category
Which categories make the most money */

SELECT
  p.product_category_name AS category,
  ROUND(SUM(i.price),2) AS total_revenue,
  COUNT(DISTINCT i.order_id) AS num_orders,
  ROUND(AVG(i.price),2) AS avg_price
FROM items AS i
JOIN products AS p ON i.product_id = p.product_id
WHERE p.product_category_name IS NOT NULL
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;

/* Order status breakdown - window function
Out of all our orders — what % were delivered? What % were cancelled? What % are still processing?
%share of each status using SUM()OVER()
*/
SELECT
  order_status,
  COUNT(*) AS num_orders,
  ROUND(
   COUNT(*) *100.0/SUM(COUNT(*))OVER(),1 
  ) AS pcnt_of_total
FROM orders
GROUP BY order_status
ORDER BY num_orders DESC;
/* Average delivery time by state
Which state waits the longest
*/
SELECT
 c.customer_state AS state,
 ROUND( AVG(
  DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp)
 ),1
 ) AS avg_delivery_days,
 COUNT(*) AS num_orders
FROM orders AS o
JOIN customers AS c ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY state
ORDER BY avg_delivery_days DESC;


/*
Rolling 3-Month Revenue Average — CTE
What is the average revenue over the last 3 months — so we can see the smooth trend instead of bumpy month-to-month changes?
*/
WITH monthly AS (
SELECT 
  DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
  ROUND(SUM(i.price),2) AS total_revenue
FROM orders AS o
JOIN items AS I ON o.order_id = i.order_id
WHERE o.order_status= 'delivered'
GROUP BY month
 )

SELECT
 month,
 total_revenue,
 ROUND(
 AVG(total_revenue) OVER(
 ORDER BY month 
 ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
 ,2) AS rolling_3mon_avg
FROM monthly
ORDER BY month;
