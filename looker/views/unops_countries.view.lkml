view: unops_countries {
  sql_table_name: `lookerdemo1.unopsdemo1.countries` ;;

  dimension: country_code {
    primary_key: yes
    type: string
    sql: ${TABLE}.country_code ;;
  }

  dimension: country_name {
    type: string
    sql: ${TABLE}.country_name ;;
  }

  dimension: region {
    type: string
    sql: ${TABLE}.region ;;
  }

  dimension: population {
    type: number
    sql: ${TABLE}.population ;;
    value_format_name: decimal_0
  }

  dimension: gdp_usd {
    type: number
    sql: ${TABLE}.gdp_usd ;;
    value_format_name: usd_0
    label: "GDP (USD)"
  }

  dimension: hdi_score {
    type: number
    sql: ${TABLE}.hdi_score ;;
    value_format: "0.000"
    label: "Human Development Index"
  }

  measure: count {
    type: count
    drill_fields: [country_name, region, population]
  }

  measure: total_population {
    type: sum
    sql: ${population} ;;
    value_format_name: decimal_0
  }

  measure: average_hdi {
    type: average
    sql: ${hdi_score} ;;
    value_format: "0.000"
  }
}
