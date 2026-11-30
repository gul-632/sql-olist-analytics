#How payment split by payment type
SELECT payment_type,
      COUNT(*) AS payments,
      ROUND(SUM(payment_value)::numeric, 2) AS total_value,
      ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2) AS pct_of_payments
FROM order_payments
GROUP BY payment_type 
ORDER BY payments DESC;

# Orders paid with more than one payment type
SELECT order_id,
       COUNT(DISTINCT payment_type) AS payment_types,
       ROUND(SUM(payment_value)::numeric, 2) AS total_paid
FROM order_payments
GROUP BY order_id
HAVING COUNT(DISTINCT payment_type) > 1
ORDER BY total_paid DESC
LIMIT 20; 

#Q18. Credit card payments by number of installments  
SELECT CASE WHEN payment_installments <= 1 THEN '1 (no installments)'
            WHEN payment_installments <= 6 THEN '2 to 6'
            ELSE '7 or more' END AS installments,
       COUNT(*) AS payments,
       ROUND(AVG(payment_value)::numeric, 2) AS avg_payment
FROM order_payments
WHERE payment_type = 'credit_card'
GROUP BY 1
ORDER BY 1;