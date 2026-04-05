SELECT
	order_id,
    order_estimated_,
    order_delivered__6
FROM olist_orders_dataset
WHERE order_delivered__6 > order_estimated_;

SELECT
    customer_id,
    COUNT(*) AS total_pedidos
FROM olist_orders_dataset
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT 
    c.customer_state,
    COUNT(o.order_id) AS total_pedidos
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_pedidos DESC;

SELECT
    AVG(review_score) AS media_avaliacao
FROM olist_order_reviews_dataset;

SELECT 
    c.customer_state,
    SUM(p.payment_value) AS receita_total
FROM olist_order_payments_dataset p
INNER JOIN olist_orders_dataset o
    ON p.order_id = o.order_id
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY receita_total DESC;

SELECT
    o.order_status,
    AVG(r.review_score) AS media_avaliacao
FROM olist_order_reviews_dataset r
INNER JOIN olist_orders_dataset o
    ON r.order_id = o.order_id
GROUP BY o.order_status
ORDER BY media_avaliacao DESC;

SELECT
    p.product_category,
    COUNT(oi.order_id) AS total_vendas
FROM olist_order_items_dataset oi
INNER JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY p.product_category
ORDER BY total_vendas DESC;

SELECT
    p.product_category,
    AVG(oi.freight_value) AS frete_medio
FROM olist_order_items_dataset oi
INNER JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY p.product_category
ORDER BY frete_medio DESC;
    