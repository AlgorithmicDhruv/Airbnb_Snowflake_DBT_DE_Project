{% macro classify_by_range(col, low_threshold=100, med_threshold=200) %}
    CASE 
        WHEN {{ col }} IS NULL THEN 'unknown'
        WHEN {{ col }} < {{ low_threshold }} THEN 'low'
        WHEN {{ col }} < {{ med_threshold }} THEN 'medium'
        ELSE 'high'
    END
{% endmacro %}