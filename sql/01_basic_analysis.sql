#The size of Data
SELECT
(SELECT COUNT(*)FROM orders) AS orders,
(SELECT COUNT(DISTINCT customer_unique_id)FROM customers)AS unique_customers,
(SELECT COUNT(*) FROM sellers) AS sellers,
(SELECT COUNT(*) FROM products) AS products;

#How many order have each status and  what share is that
SELECT order_status,
        COUNT(*) AS orders,
        ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),2) AS pct 
FROM orders 
GROUP BY order_status
ORDER BY orders DESC;
        
#10 product categories earn the most (English names)
SELECT COALESCE(t.product_category_name_english, p.product_category_name,
'unknown') AS category,
        ROUND(SUM(oi.price)::numeric, 2) AS revenue,
        COUNT(*) AS items_sold
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
LEFT JOIN product_category_name_translation t             
                  ON t.product_category_name= p.product_category_name
GROUP BY  1
ORDER BY revenue DESC 
LIMIT 10;

#10 categories have the lowest average review score (at least 100 reviews)
SELECT COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category,
       ROUND(AVG(r.review_score)::numeric, 2) AS avg_score,
       COUNT(*) AS reviews
FROM order_reviews r
JOIN order_items oi ON oi.order_id = r.order_id
JOIN products p ON p.product_id = oi.product_id
LEFT JOIN product_category_name_translation t
       ON t.product_category_name = p.product_category_name
GROUP BY 1
HAVING COUNT(*) >= 100
ORDER BY avg_score ASC
LIMIT 10;



    
