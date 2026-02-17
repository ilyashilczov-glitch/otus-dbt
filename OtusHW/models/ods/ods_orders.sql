{{
 config(
     materialized='incremental',
     unique_key='order_id',
     alias='ods_orders'
 )
}}
SELECT
    order_id,
    user_id,
    order_amount,
    order_status,
    order_date,
    CURRENT_TIMESTAMP AS load_dttm
FROM {{ ref('stg_orders') }}
