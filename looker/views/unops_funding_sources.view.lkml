view: unops_funding_sources {
  sql_table_name: `lookerdemo1.unopsdemo1.funding_sources` ;;

  dimension: funding_id {
    primary_key: yes
    type: number
    sql: ${TABLE}.funding_id ;;
  }

  dimension: source_name {
    type: string
    sql: ${TABLE}.source_name ;;
  }

  dimension: source_type {
    type: string
    sql: ${TABLE}.source_type ;;
  }

  dimension: total_contribution_usd {
    type: number
    sql: ${TABLE}.total_contribution_usd ;;
    value_format_name: usd_0
    label: "Total Contribution (USD)"
  }

  dimension: active_projects {
    type: number
    sql: ${TABLE}.active_projects ;;
  }

  measure: count {
    type: count
    drill_fields: [source_name, source_type, total_contribution_usd]
  }

  measure: total_contributions {
    type: sum
    sql: ${total_contribution_usd} ;;
    value_format_name: usd_0
  }

  measure: total_active_projects {
    type: sum
    sql: ${active_projects} ;;
  }

  measure: average_contribution {
    type: average
    sql: ${total_contribution_usd} ;;
    value_format_name: usd_0
  }
}
