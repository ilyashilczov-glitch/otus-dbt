{{
 config(
     materialized='incremental',
     unique_key='product_id',
     alias='ods_product'
 )
}}
SELECT
    product_id,
    product_name,
    product_category,
    product_price,
    CURRENT_TIMESTAMP AS load_dttm
FROM {{ ref('stg_products') }}