SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'product_category_name_translation', COUNT(*) FROM product_category_name_translation
UNION ALL SELECT 'geolocation', COUNT(*) FROM geolocation
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews;        



SELECT * FROM customers LIMIT 10;
SELECT * FROM orders LIMIT 10; 
SELECT * FROM order_items LIMIT 10;
SELECT * FROM order_payments LIMIT 10;
SELECT * FROM order_reviews LIMIT 10;
SELECT * FROM products LIMIT 10;
SELECT * FROM sellers LIMIT 10;
SELECT * FROM geolocation LIMIT 10;
SELECT * FROM product_category_name_translation LIMIT 10;


SELECT order_status, COUNT(*) FROM orders GROUP BY order_status ORDER BY 2 DESC;
SELECT MIN (order_purchase_timestamp) AS first_order, MAX(order_purchase_timestamp)AS last_order FROM orders;
SELECT COUNT(*) FROM orders WHERE order_delivered_customer_date IS NULL;  

#---------------Check duplicates in the columns ----------
SELECT customer_id FROM customers GROUP BY 1 HAVING COUNT(*)>1;
SELECT order_id FROM orders GROUP BY 1 HAVING COUNT(*) >1;
SELECT product_id FROM products GROUP BY 1 HAVING COUNT(*) >1;
SELECT seller_id FROM sellers GROUP BY 1 HAVING COUNT(*) >1;
SELECT product_category_name FROM product_category_name_translation GROUP BY 1 HAVING COUNT(*) >1;
SELECT order_id, order_item_id FROM order_items GROUP BY 1, 2 HAVING COUNT(*) > 1;
SELECT order_id, payment_sequential FROM order_payments GROUP BY 1, 2 HAVING COUNT(*) > 1;


#----------------rows that point to a parent that does not exist (orphans)----------------
SELECT COUNT(*) FROM orders o LEFT JOIN customers c ON c.customer_id = o.customer_id WHERE c.customer_id IS NULL;
SELECT COUNT(*) FROM order_items i LEFT JOIN orders o ON o.order_id = i.order_id WHERE o.order_id IS NULL;
SELECT COUNT(*) FROM order_items i LEFT JOIN products p ON p.product_id = i.product_id WHERE p.product_id IS NULL;
SELECT COUNT(*) FROM order_items i LEFT JOIN sellers s ON s.seller_id = i.seller_id WHERE s.seller_id IS NULL;
SELECT COUNT(*) FROM order_payments y LEFT JOIN orders o ON o.order_id = y.order_id WHERE o.order_id IS NULL;
SELECT COUNT(*) FROM order_reviews r LEFT JOIN orders o ON o.order_id = r.order_id WHERE o.order_id IS NULL;

#---------------------three known quirks of this dataset (these are expected, not errors)--------------
SELECT COUNT(*) - COUNT(DISTINCT review_id) AS repeated_review_ids FROM order_reviews;
SELECT COUNT(*) FROM products WHERE product_category_name IS NULL;

SELECT DISTINCT p.product_category_name
FROM products p
LEFT JOIN product_category_name_translation t ON t.product_category_name = p.product_category_name
WHERE t.product_category_name IS NULL AND p.product_category_name IS NOT NULL;

