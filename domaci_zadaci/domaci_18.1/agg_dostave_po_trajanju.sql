select {{ kategorija_trajanja('trajanje_min') }} as kategorija_trajanja,
count(*) as broj_dostava,
sum(order_value) as ukupna_vrednost,
round(avg(order_value),2) as prosecna_vrednost
from {{ ref('fact_dostave')}}
where order_value > {{ var('minimalna_vrednost')}}
group by kategorija_trajanja