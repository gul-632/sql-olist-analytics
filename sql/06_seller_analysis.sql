#10 sellers earn the most, and how many orders do they have
SELECT oi.seller_id,
       s.seller_state,
       COUNT(DISTINCT oi.order_id) AS orders,
       ROUND(SUM(oi.price)::numeric, 2) AS revenue
FROM order_items oi
JOIN sellers s ON s.seller_id = oi.seller_id
GROUP BY oi.seller_id, s.seller_state
ORDER BY revenue DESC
LIMIT 10;

#Top 3 sellers by revenue
WITH seller_rev AS (
  SELECT s.seller_state, s.seller_id, SUM(oi.price) AS revenue
  FROM order_items oi
  JOIN sellers s ON s.seller_id = oi.seller_id
  GROUP BY s.seller_state, s.seller_id
),
ranked AS (
  SELECT seller_state, seller_id, revenue,
         RANK() OVER (PARTITION BY seller_state ORDER BY revenue DESC) AS rnk
  FROM seller_rev
)
SELECT seller_state, seller_id, ROUND(revenue::numeric, 2) AS revenue, rnk
FROM ranked
WHERE rnk <= 3
ORDER BY seller_state, rnk;

#Pareto: how many sellers produce 80% of the revenue?
WITH seller_rev AS (
  SELECT seller_id, SUM(price) AS revenue
  FROM order_items
  GROUP BY seller_id
),
cum AS (
  SELECT seller_id, revenue,
         SUM(revenue) OVER (ORDER BY revenue DESC) AS cum_revenue,
         SUM(revenue) OVER () AS total_revenue,
         ROW_NUMBER() OVER (ORDER BY revenue DESC) AS rn,
         COUNT(*) OVER () AS n_sellers
  FROM seller_rev
)
SELECT MIN(rn) FILTER (WHERE cum_revenue >= 0.8 * total_revenue) AS sellers_for_80pct,
       MAX(n_sellers) AS total_sellers,
       ROUND((100.0 * MIN(rn) FILTER (WHERE cum_revenue >= 0.8 * total_revenue) / MAX(n_sellers))::numeric, 1) AS pct_of_sellers
FROM cum;