-- 2.2. If uslov
-- Napraviti model agg_dostave_po_zoni.sql.
-- Jedan red predstavlja jednu zonu.
-- Prikazati:
--      zona_key
--      broj_dostava
--      prosecna_vrednost_dostave
--      prosecno_trajanje_min
-- Na početku modela definisati Jinja promenljivu - samo_skupi_paketi.
--      Ako je true, prikazati samo dostave čiji je order_value veći od 1000.
--      Ako je false, prikazati sve dostave.
-- Koristiti if uslov za formiranje odgovarajućeg SQL upita.

{% set samo_skupi_paketi = true %}

SELECT
    dropoff_zona_key AS zona_key,
    COUNT(*) AS broj_dostava,
    AVG(order_value) AS prosecna_vrednost_dostave,
    AVG(trajanje_min) AS prosecno_trajanje_min
FROM {{ ref('fact_dostave') }}
{% if samo_skupi_paketi %}
WHERE order_value > 1000
{% endif %}
GROUP BY zona_key