USE coffee_co;

SELECT * from city;
SELECT * from customer;
SELECT * from products;
SELECT * from sales;

-- Sales performance overview
-- 1a find the total sales

SELECT SUM(TOTAL) from sales;

-- 1b find average rating

SELECT AVG(RATING) from sales;
 -- or 1b
 
 SELECT Round(AVG(RATING), 0) As average_rating from sales;
 
 -- Customer and City analysis
 -- 2) determine the top 3 cities with te highest number of customers
 
 SELECT ci.city_name, count(cu.customer_name) As customer_count
 from customers As cu
 INNER JOIN city As ci
 ON cu.city_id = ci.city_id
 Group by ci.city_name
 ORDER by customer_count DESC
 LIMIT 3;
 
 -- TOP 5 BEST SELLING PRODUCTS
 -- 3a
 SELECT p.product_name, sum(s.total) As total_sales
 FROM sales As s
 INNER JOIN products As p
 ON s.product_id = p.product_id
 GROUP BY product_name
 ORDER BY total_sales DESC
 LIMIT 5;
 
 -- 3b
 -- product(s) with an average rating below 3
 
 SELECT p.product_name, avg(s.rating) As average_rating
 FROM sales As s
 INNER JOIN products As p
 ON s.product_id = p.product_id
 GROUP BY p.product_name
 HAVING average_rating < 3;
 
 -- custmer segmentation and revenue
 -- 4a find the total revenue per city, showing only cities with revenue above INR200,000
 --  INTRODUCE A BRIDGE TABLE 
 
 SELECT* FROM city;
 SELECT* FROM customers;
 SELECT* FROM sales;
 
 SELECT ci.city_name, SUM(s.total) As total_sales
 FROM city As ci
 INNER JOIN customers As cu
 ON ci.city_id = cu.city_id
 INNER JOIN sales As s
 ON cu.customer_id = s.customer_id
 GROUP BY ci.city_name
 HAVING total_sales>200000
 order by total_sales DEsc;
 
	-- 4b
    SELECT c.customer_name, COUNT(s.sale_id) AS total_purchases
    FROM customers AS c
    INNER JOIN sales AS s
    ON c.customer_id = s.customer_id
    GROUP BY c.customer_name
    HAVING total_purchases >= 50
    ORDER BY total_purchases DESC;
    
    -- 5 to identify customer who has spent the most money overall
    
    SELECT c.customer_name,
    SUM(s.total) AS total_spent
    FROM sales AS s
    JOIN customers AS c
    ON s.customer_id = c.customer_id
    GROUP BY c.customer_name
    ORDER BY total_spent DESC
    LIMIT 1;
    
    
    
    
    
 
 
