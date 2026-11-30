#WHich 10 states have the most customers 
SELECT customer_state,
          COUNT(DISTINCT customer_unique_id) AS customers
FROM customers
GROUP BY customer_state
ORDER BY  customers DESC
LIMIT 10;
#share of customers ordered more than once
WITH per_customer AS (
  SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS orders
  FROM customers c
  JOIN orders o ON o.customer_id = c.customer_id
  GROUP BY c.customer_unique_id
)
SELECT COUNT(*) AS customers,
       COUNT(*) FILTER (WHERE orders > 1) AS repeat_customers,
       ROUND(100.0 * COUNT(*) FILTER (WHERE orders > 1) / COUNT(*), 2) AS repeat_pct
FROM per_customer;

#Best-selling category in each customer state 
WITH state_cat AS (
  SELECT c.customer_state,
         COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category,
         SUM(oi.price) AS revenue
  FROM order_items oi
  JOIN orders o ON o.order_id = oi.order_id
  JOIN customers c ON c.customer_id = o.customer_id
  JOIN products p ON p.product_id = oi.product_id
  LEFT JOIN product_category_name_translation t
         ON t.product_category_name = p.product_category_name
  GROUP BY 1, 2
),
ranked AS (
  SELECT customer_state, category, revenue,
         ROW_NUMBER() OVER (PARTITION BY customer_state ORDER BY revenue DESC) AS rn
  FROM state_cat
)
SELECT customer_state, category, ROUND(revenue::numeric, 2) AS revenue
FROM ranked
WHERE rn = 1
ORDER BY revenue DESC;

#Top 10 customers by total amount paid   
SELECT c.customer_unique_id,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(p.payment_value)::numeric, 2) AS total_paid
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_payments p ON p.order_id = o.order_id
GROUP BY c.customer_unique_id
ORDER BY total_paid DESC
LIMIT 10;