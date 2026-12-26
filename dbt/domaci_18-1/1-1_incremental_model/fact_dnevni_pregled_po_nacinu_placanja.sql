{{ 
    config(
        materialized = 'incremental', 
        incremental_strategy = 'merge',
        unique_key = ['datum_key', 'payment_type']
        ) 

}}

SELECT 
    datum_key,
    payment_type,
    COUNT(*) AS broj_dostava,
    SUM(order_value) AS ukupna_vrednost,
    AVG(order_value) AS prosecna_vrednost
FROM
    {{ ref('fact_dostave') }}
{% if is_incremental %}
WHERE datum_key >= DATEADD(datum_key, -2)
{% endif %}
GROUP BY
    datum_key,
    payment_type