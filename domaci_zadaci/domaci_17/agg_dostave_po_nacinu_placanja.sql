{{ config(materialized = 'view') }}

select payment_type,
count(*) as broj_dostava,
sum(order_value) as ukupna_vrednost,
round(avg(order_value),2) as prosecna_vrednost_dostave,
round(count(*) * 100.0 / (select count(*) from {{ ref('fact_dostave') }}), 2) as procenat_u_ukupnom_broju
from {{ ref('fact_dostave')}}
group by payment_type