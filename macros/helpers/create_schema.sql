{% macro create_schema(schema_name) %}
    {% set sql %}
        CREATE SCHEMA IF NOT EXISTS {{ target.database }}.{{ schema_name }}
    {% endset %}
    {% do run_query(sql) %}
    {{ log("Created schema (if not exists): " ~ target.database ~ "." ~ schema_name, info=true) }}
{% endmacro %}
