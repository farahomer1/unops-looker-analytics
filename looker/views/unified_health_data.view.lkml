view: unified_health_data {
  sql_table_name: `lookerdemo1.global_health.unified_health_data` ;;

  dimension: year {
    type: number
    sql: ${TABLE}.year ;;
  }

  dimension: country_code {
    type: string
    sql: ${TABLE}.country_code ;;
    primary_key: yes
    hidden: yes
  }

  dimension: country_name {
    type: string
    # You would typically join to a country name mapping table
    sql: ${TABLE}.country_code ;;
    drill_fields: [drill_by_health_outcomes*]
  }

  dimension: region {
    type: string
    sql: ${TABLE}.region ;;
  }

  dimension: income_group {
    type: string
    sql: ${TABLE}.income_group ;;
  }

  measure: average_life_expectancy {
    type: average
    sql: ${TABLE}.life_expectancy ;;
    value_format_name: decimal_2
  }

  measure: total_mortality_rate {
    type: sum
    sql: ${TABLE}.mortality_rate ;;
  }

  measure: average_immunization_rate {
    type: average
    sql: ${TABLE}.immunization_rate ;;
    value_format_name: percent_2
  }

  measure: gdp_yoy_growth {
    type: number
    sql: (${TABLE}.gdp - LAG(${TABLE}.gdp, 1) OVER (PARTITION BY ${country_code} ORDER BY ${year})) / LAG(${TABLE}.gdp, 1) OVER (PARTITION BY ${country_code} ORDER BY ${year}) ;;
    value_format_name: percent_2
    label: "GDP Year-over-Year Growth"
  }

  measure: count {
    type: count
    drill_fields: [country_name, year]
  }

  set: drill_by_health_outcomes {
    fields: [
      year,
      average_life_expectancy,
      total_mortality_rate,
      average_immunization_rate
    ]
  }
}
