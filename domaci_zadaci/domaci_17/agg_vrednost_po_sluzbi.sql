{% set zone = [1,2,3] %}

select d.naziv,
count(*) as broj_dostava,
sum(f.delivery_fee) as ukupno_naplaceno

{% for zona in zone %}
, sum(case when f.pickup_zona_key = {{zona}}
then 1 else 0 end) as zona_{{zona}}
{% endfor %}

from {{ ref('fact_dostave')}} f 
join {{ ref('dim_kurirska_sluzba')}} d 
on f.sluzba_key = d.sluzba_key 
group by d.sluzba_key, d.naziv