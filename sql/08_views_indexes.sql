CREATE VIEW v_order_revenue AS
SELECT o.order_id, o.customer_id, o.order_status, o.order_purchase_timestamp,
       SUM(oi.price) AS items_value,
       SUM(oi.freight_value) AS freight_value
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, o.customer_id, o.order_status, o.order_purchase_timestamp;

CREATE VIEW v_monthly_revenue AS
SELECT DATE_TRUNC('month', order_purchase_timestamp) AS month,
       ROUND(SUM(items_value)::numeric, 2) AS revenue,
       COUNT(*) AS orders
FROM v_order_revenue
WHERE order_status = 'delivered'
GROUP BY 1;

CREATE VIEW v_seller_performance AS
SELECT s.seller_id, s.seller_state,
       COUNT(DISTINCT oi.order_id) AS orders,
       ROUND(SUM(oi.price)::numeric, 2) AS revenue
FROM sellers s
JOIN order_items oi ON oi.seller_id = s.seller_id
GROUP BY s.seller_id, s.seller_state;

#1 index analyse 
EXPLAIN ANALYZE
SELECT * FROM order_items WHERE seller_id = (SELECT seller_id FROM order_items LIMIT 1);
#2.   the indexes:
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_purchase ON orders(order_purchase_timestamp);
CREATE INDEX idx_items_product ON order_items(product_id);
CREATE INDEX idx_items_seller ON order_items(seller_id);
CREATE INDEX idx_payments_order ON order_payments(order_id);
CREATE INDEX idx_reviews_order ON order_reviews(order_id);
ANALYZE;