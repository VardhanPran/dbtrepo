{{
    config(
        materialized='table',
        alias='emp_curated'
    )
}}
select * from sit_db.sit_sc.emp qualify row_number() over(partition by name,dept_id order by emp_id desc) = 1