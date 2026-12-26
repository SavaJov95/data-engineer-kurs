{% macro kategorija_trajanja(kolona) %}
    CASE WHEN {{ kolona }} <= 30 THEN 'kratka'
         WHEN {{ kolona }} <= 60 THEN 'srednja'
         else 'duga'
    END
{% endmacro %}