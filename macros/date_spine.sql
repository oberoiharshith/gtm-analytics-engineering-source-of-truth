{% macro date_spine(start_date, end_date) %}
  -- DuckDB: generate_series returns a table
  select *
  from generate_series(
      cast({{ start_date }} as date),
      cast({{ end_date }} as date),
      interval 1 day
  ) as t(date_day)
{% endmacro %}
