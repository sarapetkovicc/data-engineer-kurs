{{ config( materialized = 'incremental', unique_key = ['mesec_key', 'zona_key'], incremental_strategy = 'merge')}}

select date_format(datum_key, 'yyyy-MM') as mesec_key,
pickup_zona_key as zona_key,
count(*) as broj_dostava,
sum(delivery_distance) as ukupna_udaljenost_km,
round(avg(delivery_distance), 2) as prosecna_udaljenost_km
from {{ ref('fact_dostave')}}

{% if is_incremental() %}
where date_format(datum_key, 'yyyy-MM') >= (select max(mesec_key) from {{this}})
{% endif %}

group by date_format(datum_key, 'yyyy-MM'), pickup_zona_key