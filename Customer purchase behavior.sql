Create Database Customer_Analysis;
use Customer_Analysis;



#Import Dataset
#Using CSV Table Data import wizard 

 SELECT * FROM customer_purchase_behavior_;
 
 #Date Formatting Data Cleaning
 
 SELECT order_date
FROM customer_purchase_behavior_
WHERE STR_TO_DATE(order_date, '%d-%m-%Y') IS NULL
AND order_date IS NOT NULL;

UPDATE customer_purchase_behavior_
SET order_date = STR_TO_DATE(order_date, '%d-%m-%Y')
WHERE order_date REGEXP '^[0-9]{2}-[0-9]{2}-[0-9]{4}$';

 #Data Cleaning
#Remove NULL cities
DELETE FROM customer_purchase_behavior_
WHERE city IS NULL;

#Check
SELECT *
FROM customer_purchase_behavior_
WHERE city IS NULL;

#SALES & REVENUE ANALYSIS#

#Total Revenue Generated
SELECT SUM(total_amount) AS total_revenue
FROM customer_purchase_behavior_;

# Top 5 Product Categories by Revenue
SELECT category, SUM(total_amount) AS total_revenue
FROM customer_purchase_behavior_
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 5;

# City-wise Total Revenue
SELECT city, SUM(total_amount) AS city_revenue
FROM customer_purchase_behavior_
GROUP BY city
ORDER BY city_revenue DESC;

# Monthly Sales Trend
SELECT MONTH(order_date) AS month,
       SUM(total_amount) AS monthly_sales
FROM customer_purchase_behavior_
GROUP BY MONTH(order_date)
ORDER BY month;

#Average Order Value (AOV) per Month
SELECT MONTH(order_date) AS month,
       ROUND(AVG(total_amount),2) AS avg_order_value
FROM customer_purchase_behavior_
GROUP BY MONTH(order_date)
ORDER BY month;


#ORDER & QUANTITY ANALYSIS#

#Total Quantity Sold per Category
SELECT category, SUM(quantity) AS total_quantity
FROM customer_purchase_behavior_
GROUP BY category
ORDER BY total_quantity DESC;

#Top 10 Products by Quantity Sold
SELECT product_name, SUM(quantity) AS total_quantity
FROM customer_purchase_behavior_
GROUP BY product_name
ORDER BY total_quantity DESC
LIMIT 10;

##PAYMENT & CUSTOMER BEHAVIOUR ANALYSIS##

#Most Used Payment Method
SELECT payment_method, COUNT(order_id) AS total_orders
FROM customer_purchase_behavior_
GROUP BY payment_method
ORDER BY total_orders DESC;

#High-Value Customers
SELECT customer_id, SUM(total_amount) AS total_spent
FROM customer_purchase_behavior_
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

#Repeat Customers
SELECT customer_id, COUNT(order_id) AS total_orders
FROM customer_purchase_behavior_
GROUP BY customer_id
HAVING COUNT(order_id) > 3;

##BUSINESS INSIGHTS (ADVANCED)##
#Order Value Classification
SELECT order_id, total_amount,
CASE
    WHEN total_amount < 30000 THEN 'Low Value'
    WHEN total_amount BETWEEN 30000 AND 80000 THEN 'Medium Value'
    ELSE 'High Value'
END AS order_category
FROM customer_purchase_behavior_;

#Orders Above Average Value
SELECT *
FROM customer_purchase_behavior_
WHERE total_amount >
      (SELECT AVG(total_amount) FROM customer_purchase_behavior_);




 













