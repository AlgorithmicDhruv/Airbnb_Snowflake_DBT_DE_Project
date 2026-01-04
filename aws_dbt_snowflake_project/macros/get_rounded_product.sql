{% macro get_rounded_product(x,y,precision)%}
    round({{x}} * {{y}},{{precision}})
{% endmacro %}  