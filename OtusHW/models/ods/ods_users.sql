{{
 config(
     materialized='incremental',
     unique_key='user_id',
     alias='ods_users'
 )
}}
SELECT
    user_id,
    first_name,
    last_name,
    email,
    status,
    CURRENT_TIMESTAMP AS load_dttm
FROM {{ ref('stg_users') }}