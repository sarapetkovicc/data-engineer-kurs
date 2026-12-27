{% macro kategorija_trajanja(kolona) %}

case
    when {{kolona}} <= 30 then 'Kratka'
    when {{kolona}} <= 60 then 'Srednja'
    when {{kolona}} > 60 then 'Duga'
end 

{% endmacro %}