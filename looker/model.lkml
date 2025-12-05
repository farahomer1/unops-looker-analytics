connection: "your_bigquery_connection_name" # Replace with your actual connection name in Looker

include: "/views/*.view.lkml"

explore: unified_health_data {
  label: "Global Health Insights"
  join: country_summary {
    type: left_outer
    sql_on: ${unified_health_data.country_code} = ${country_summary.country_code} ;;
    relationship: many_to_one
  }
}
