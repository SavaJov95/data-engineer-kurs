SELECT 
    {{ kategorija_trajanja('trajanje_min') }} AS kategorija_trajanja,
    COUNT(*) AS broj_dostava,
    SUM(order_value) AS ukupna_vrednost,
    AVG(order_value) AS prosecna_vrednost
FROM
    {{ ref('fact_dostave') }}
WHERE order_value > {{ var('minimalna_vrednost') }}
GROUP BY kategorija_trajanja

-- dbt run --select agg_dostave_po_trajanju --vars '{minimalna_vrednost: 1000}' 
-- ovo pozivanje u komandnoj liniji menja samo to izvrsenje modela, vrednost varijable ostaje ista u dbt_project.yml fajlu i svako naredno klasicno izvrsavanje modela ce izvrsiti koristeci vrednost varijable iz dbt_project.yml fajla