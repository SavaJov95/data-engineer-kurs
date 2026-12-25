-- Zadatak 1 – Incremental model i view
-- 1.1. Incremental model

-- Napraviti model fact_mesecne_dostave_po_zoni.sql.
-- Jedan red predstavlja jednu kombinaciju meseca i zone.
-- Model treba da sadrži sledeće kolone:
--      mesec_key – mesec u formatu YYYY-MM
--      zona_key – identifikator zone
--      broj_dostava – ukupan broj dostava
--      ukupna_udaljenost_km – zbir pređenih kilometara
--      prosecna_udaljenost_km – prosečna udaljenost, zaokružena na dve decimale

-- Model čita podatke iz fact_dostave.
-- Zahtevi:
--      Materijalizacija treba da bude incremental.
--      Definisati odgovarajući unique_key.
--      Obezbediti da ponovno pokretanje modela ne pravi duplikate za već obrađene kombinacije meseca i zone.

{{ config(materialized='incremental', unique_key=['mesec_key', 'zona_key']) }}

SELECT
    DATE_FORMAT(datum_key, 'yyyy-MM') AS mesec_key,
    dropoff_zona_key AS zona_key,
    COUNT(*) AS broj_dostava,
    SUM(delivery_distance) AS ukupna_udaljenost_km,
    ROUND(AVG(delivery_distance), 2) AS prosecna_udaljenost_km
FROM
    {{ ref('fact_dostave') }}

{% if is_incremental() %}
WHERE DATE_FORMAT(datum_key, 'yyyy-MM') >= (SELECT max(mesec_key) FROM {{ this }})
{% endif %}

GROUP BY 
    mesec_key,
    dropoff_zona_key