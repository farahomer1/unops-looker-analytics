view: unops_projects {
  sql_table_name: `lookerdemo1.unopsdemo1.projects` ;;

  dimension: project_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.project_id ;;
  }

  dimension: project_name {
    type: string
    sql: ${TABLE}.project_name ;;
  }

  dimension: project_type {
    type: string
    sql: ${TABLE}.project_type ;;
  }

  dimension: status {
    type: string
    sql: ${TABLE}.status ;;
  }

  dimension: region {
    type: string
    sql: ${TABLE}.region ;;
  }

  dimension: country {
    type: string
    sql: ${TABLE}.country ;;
  }

  dimension: country_code {
    type: string
    sql: ${TABLE}.country_code ;;
  }

  dimension: budget {
    type: number
    sql: ${TABLE}.budget ;;
    value_format_name: usd_0
  }

  dimension: expenditure {
    type: number
    sql: ${TABLE}.expenditure ;;
    value_format_name: usd_0
  }

  dimension: budget_utilization_pct {
    type: number
    sql: ${TABLE}.budget_utilization_pct ;;
    value_format_name: percent_1
  }

  dimension_group: start {
    type: time
    timeframes: [date, month, year]
    sql: ${TABLE}.start_date ;;
  }

  dimension_group: end {
    type: time
    timeframes: [date, month, year]
    sql: ${TABLE}.end_date ;;
  }

  dimension: project_year {
    type: number
    sql: ${TABLE}.project_year ;;
  }

  dimension: beneficiaries {
    type: number
    sql: ${TABLE}.beneficiaries ;;
    value_format_name: decimal_0
  }

  dimension: sdg_goals {
    type: string
    sql: ${TABLE}.sdg_goals ;;
  }

  dimension: funding_source {
    type: string
    sql: ${TABLE}.funding_source ;;
  }

  dimension: infrastructure_type {
    type: string
    sql: ${TABLE}.infrastructure_type ;;
  }

  dimension: budget_status {
    type: string
    sql: ${TABLE}.budget_status ;;
  }

  measure: count {
    type: count
    drill_fields: [project_name, country, status]
  }

  measure: total_budget {
    type: sum
    sql: ${budget} ;;
    value_format_name: usd_0
  }

  measure: total_expenditure {
    type: sum
    sql: ${expenditure} ;;
    value_format_name: usd_0
  }

  measure: total_beneficiaries {
    type: sum
    sql: ${beneficiaries} ;;
    value_format_name: decimal_0
  }
}
