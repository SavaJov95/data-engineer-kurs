-- Zadatak 2 – Jinja
-- Napraviti dva nova modela.
-- 2.1. For petlja

-- Napraviti model agg_vrednost_po_sluzbi.sql.
-- Jedan red predstavlja jednu kurirsku službu.
-- Prikazati:
--      naziv kurirske službe;
--      ukupan broj dostava;
--      ukupan iznos naplaćen za dostave;
--      broj dostava za svaku od tri zone: zona_1, zona_2, zona_3.
-- Kolone zona_1, zona_2 i zona_3 ne treba pisati ručno. Koristiti
-- Jinja listu i for petlju.
-- Model treba da čita iz fact_dostave i dim_kurirska_sluzba.

{% set zone = ['1', '2', '3'] %}

SELECT
    k.naziv,
    COUNT(*) AS broj_dostava,
    SUM(d.delivery_fee) AS ukupno_naplaceno
{% for zona in zone %}
    ,SUM(CASE WHEN d.dropoff_zona_key = '{{zona}}' THEN 1 ELSE 0 END) AS zona_{{zona}}
{% endfor %}
FROM
    {{ ref('fact_dostave') }} AS d
JOIN {{ ref('dim_kurirska_sluzba') }} AS k 
ON d.sluzba_key = k.sluzba_key
GROUP BY k.naziv