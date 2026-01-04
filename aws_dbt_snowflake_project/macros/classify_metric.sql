{% macro classify_metric(column_name, threshold_dict, default_label='POOR') %}
    CASE 
        {% for threshold, label in threshold_dict.items() %}
        WHEN {{ column_name }} > {{ threshold }} THEN '{{ label }}'
        {% endfor %}
        ELSE '{{ default_label }}'
    END
{% endmacro %}