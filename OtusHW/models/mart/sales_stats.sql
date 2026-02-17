{{
 config(
     materialized='view',
     alias='sales_stats'
 )
}}
SELECT
    users.user_id,
    users.first_name || users.last_name AS user_name,
    users.email,
    COUNT(orders.order_id)   AS total_orders,
    SUM(orders.order_amount) AS total_amount,
    AVG(orders.order_amount) AS avg_order_amount,
    COUNT(CASE 
              WHEN orders.order_status = 'paid' 
              THEN 1 
         END)   AS paid_orders,
    MAX(orders.order_date)   AS last_order_date
FROM {{ ref('ods_orders') }} AS orders
LEFT JOIN {{ ref('ods_users') }} AS users
    ON orders.user_id = users.user_id
GROUP BY
    users.user_id,
    users.first_name || users.last_name,
    users.email
    