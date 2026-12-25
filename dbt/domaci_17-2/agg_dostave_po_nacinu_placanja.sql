-- 1.2. View model

-- Napraviti model agg_dostave_po_nacinu_placanja.sql.
-- Jedan red predstavlja jedan način plaćanja.
-- Prikazati:
--      payment_type
--      broj_dostava
--      ukupna_vrednost
--      prosecna_vrednost_dostave
--      procenat_u_ukupnom_broju
-- Model treba da čita iz fact_dostave i bude materijalizovan kao view.

{{ config(materialized='view') }}

SELECT
    payment_type,
    COUNT(*) AS broj_dostava,
    SUM(order_value) AS ukupna_vrednost,
    AVG(order_value) AS prosecna_vrednost_dostave,
    COUNT(*) / SUM(COUNT(*)) OVER() * 100.0 AS procenat_u_ukupnom_broju
FROM
    {{ ref('fact_dostave') }}
GROUP BY payment_type