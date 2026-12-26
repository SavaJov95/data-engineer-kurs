SELECT 
    {{ kategorija_trajanja('trajanje_min') }} AS kategorija_trajanja,
    COUNT(*) AS broj_dostava,
    SUM(order_value) AS ukupna_vrednost,
    AVG(order_value) AS prosecna_vrednost
FROM
    {{ ref('fact_dostave') }}
GROUP BY kategorija_trajanja