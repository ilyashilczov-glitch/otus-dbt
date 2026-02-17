{{
 config(
 materialized='table',
 alias='stg_orders'
 )
}}
SELECT
    order_id::NUMERIC AS order_id,
    user_id::NUMERIC AS user_id,
    amount::NUMERIC AS order_amount,
    status::TEXT AS order_status,
    order_date::DATE AS order_date,
    CURRENT_TIMESTAMP AS load_dttm
FROM {{ ref('raw_orders') }}
