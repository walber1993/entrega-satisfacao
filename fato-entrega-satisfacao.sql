WITH  pedidos AS (
    SELECT
        o.order_id AS pedido,
        o.customer_id AS cliente,
        o.order_status AS status,
        DATE(o.order_purchase_timestamp) AS data_pedido,
        DATE(o.order_delivered_customer_date) AS data_entrega,
        DATE(o.order_estimated_delivery_date) AS entrega_estimada,
        CAST(julianday(o.order_delivered_customer_date) - julianday(o.order_estimated_delivery_date) AS INTEGER) AS dias_atraso,
        CAST(julianday(o.order_delivered_customer_date) - julianday(o.order_purchase_timestamp) AS INTEGER) AS tempo_entrega,
        CASE 
            WHEN o.order_delivered_customer_date IS NULL THEN 'Erro no dado'
            WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Atrasado'
            ELSE 'No prazo'
        END AS flag_atraso,
        ro.review_score AS score 
    FROM tb_orders o 
    JOIN tb_order_reviews ro 
        ON o.order_id = ro.order_id
    WHERE order_status = 'delivered'
),

vendas AS (
    SELECT
        order_id,
        seller_id,
        SUM(price) AS valor_venda,
        SUM(freight_value) AS valor_frete,
        SUM(price) + SUM(freight_value) AS total_pedido
    FROM tb_order_items
    GROUP BY seller_id, order_id
),
 clientes AS (
    SELECT
        customer_id,
        customer_state,
        customer_city
    FROM tb_customers
 )

SELECT
    p.pedido,
    p.status,
    p.data_pedido,
    p.data_entrega,
    p.entrega_estimada,
    p.dias_atraso,
    p.tempo_entrega,
    p.flag_atraso,
    p.score,
    p.cliente,
    v.seller_id,
    v.valor_venda,
    v.valor_frete,
    v.total_pedido,
    c.customer_state,
    c.customer_city
FROM pedidos p 
JOIN vendas v 
    ON p.pedido = v.order_id
JOIN clientes c 
    ON p.cliente = c.customer_id
ORDER BY p.score DESC
    