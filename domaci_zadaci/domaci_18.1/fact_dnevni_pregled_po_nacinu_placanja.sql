{{ config( materialized = 'incremental', unique_key = ['datum_key', 'payment_type'], incremental_strategy = 'merge')}}

select datum_key,
payment_type,
count(*) as broj_dostava,
sum(order_value) as ukupna_vrednost,
round(avg(order_value)) as prosecna_vrednost
from {{ ref('fact_dostave')}}

{% if is_incremental() %}
where datum_key >= (select date_sub(max(datum_key), 1) from {{this}})
{% endif %}

group by datum_key, payment_type