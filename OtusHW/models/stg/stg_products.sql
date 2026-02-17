{{
 config(
 materialized='table',
 alias='stg_products'
 )
}}
    SELECT
    id::NUMERIC AS product_id,
    name::TEXT AS product_name,
    category::TEXT AS product_category,
    price::TEXT AS product_price,
    CURRENT_TIMESTAMP AS load_dttm
FROM {{ ref('raw_products') }}
