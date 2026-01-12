{% macro calculate_vat(column_name, rate=0.20) %}
    -- Calcule la TVA sur un montant HT
    CAST({{ column_name }} * {{ rate }} AS DECIMAL(10,2))
{% endmacro %}