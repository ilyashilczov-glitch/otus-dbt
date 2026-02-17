{{
 config(
 materialized='table',
 alias='stg_users'
 )
}}
SELECT
    id::NUMERIC AS user_id,
    first_name::TEXT AS first_name,
    last_name::TEXT AS last_name,
    email::TEXT AS email,
    status::TEXT AS status,
    CURRENT_TIMESTAMP AS load_dttm
FROM {{ ref('raw_users') }}
