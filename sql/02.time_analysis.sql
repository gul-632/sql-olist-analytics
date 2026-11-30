#How many orders per month
SELECT DATE_TRUNC('month', order_purchase_timestamp) AS month,
            COUNT(*) AS orders 
FROM orders 
GROUP BY 1
ORDER BY 1;

#monthly revenue of delivered orders
SELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
       ROUND(SUM(oi.price)::numeric, 2) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY 1;
# Monthly revenue with running total and month-over-month growth
WITH monthly AS (
  SELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
         SUM(oi.price) AS revenue
  FROM orders o
  JOIN order_items oi ON oi.order_id = o.order_id
  WHERE o.order_status = 'delivered'
  GROUP BY 1
)
SELECT month,
       ROUND(revenue::numeric, 2) AS revenue,
       ROUND(SUM(revenue) OVER (ORDER BY month)::numeric, 2) AS running_total,
       ROUND((100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
              / NULLIF(LAG(revenue) OVER (ORDER BY month), 0))::numeric, 1) AS growth_pct
FROM monthly
ORDER BY month;
