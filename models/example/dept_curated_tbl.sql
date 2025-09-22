{{
    config(
        materialized= 'view',
        alias='dept_dup_tbl'
    )
}}
select * from sit_db.sit_sc.dept qualify row_number() over(partition by loc_id order by dept_id desc) =1