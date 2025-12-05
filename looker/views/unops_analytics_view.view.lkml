view: unops_analytics_view {
  sql_table_name: `lookerdemo1.unopsdemo1.unops_analytics_view` ;;

  # Primary Key
  dimension: project_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.project_id ;;
    link: {
      label: "View Project Details"
      url: "/dashboards/unops_project_detail?project_id={{ value }}"
    }
  }

  # Project Dimensions
  dimension: project_name {
    type: string
    sql: ${TABLE}.project_name ;;
    link: {
      label: "Explore Project"
      url: "/explore/unops_analytics_view?fields=unops_analytics_view.project_name,unops_analytics_view.total_budget,unops_analytics_view.total_expenditure&f[unops_analytics_view.project_name]={{ value | url_encode }}"
    }
  }

  dimension: project_type {
    type: string
    sql: ${TABLE}.project_type ;;
    drill_fields: [project_name, status, total_budget, total_expenditure]
  }

  dimension: status {
    type: string
    sql: ${TABLE}.status ;;
    html: 
      {% if value == 'Completed' %}
        <span style="color: green;">✓ {{ value }}</span>
      {% elsif value == 'Active' %}
        <span style="color: blue;">▶ {{ value }}</span>
      {% elsif value == 'Planning' %}
        <span style="color: orange;">⚙ {{ value }}</span>
      {% else %}
        {{ value }}
      {% endif %} ;;
  }

  dimension: budget_status {
    type: string
    sql: ${TABLE}.budget_status ;;
    html: 
      {% if value == 'On Budget' %}
        <span style="color: green;">✓ {{ value }}</span>
      {% else %}
        <span style="color: red;">⚠ {{ value }}</span>
      {% endif %} ;;
  }

  dimension: infrastructure_type {
    type: string
    sql: ${TABLE}.infrastructure_type ;;
  }

  # Geographic Dimensions
  dimension: region {
    type: string
    sql: ${TABLE}.region ;;
    drill_fields: [country_name, project_name, total_budget]
  }

  dimension: country {
    type: string
    sql: ${TABLE}.country ;;
    map_layer_name: countries
  }

  dimension: country_code {
    type: string
    sql: ${TABLE}.country_code ;;
  }

  dimension: country_name {
    type: string
    sql: ${TABLE}.country_name ;;
    drill_fields: [project_name, project_type, status]
  }

  # Financial Dimensions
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

  # Funding Dimensions
  dimension: funding_source {
    type: string
    sql: ${TABLE}.funding_source ;;
    drill_fields: [project_name, total_budget, funding_source_type]
  }

  dimension: funding_source_type {
    type: string
    sql: ${TABLE}.funding_source_type ;;
  }

  # Impact Dimensions
  dimension: beneficiaries {
    type: number
    sql: ${TABLE}.beneficiaries ;;
    value_format_name: decimal_0
  }

  dimension: sdg_goals {
    type: string
    sql: ${TABLE}.sdg_goals ;;
  }

  dimension: cost_per_beneficiary {
    type: number
    sql: ${TABLE}.cost_per_beneficiary ;;
    value_format_name: usd
  }

  # Date Dimensions
  dimension_group: start {
    type: time
    timeframes: [date, week, month, quarter, year]
    sql: ${TABLE}.start_date ;;
  }

  dimension_group: end {
    type: time
    timeframes: [date, week, month, quarter, year]
    sql: ${TABLE}.end_date ;;
  }

  dimension: project_year {
    type: number
    sql: ${TABLE}.project_year ;;
  }

  dimension: project_duration_days {
    type: number
    sql: ${TABLE}.project_duration_days ;;
  }

  dimension: days_elapsed {
    type: number
    sql: ${TABLE}.days_elapsed ;;
  }

  # Country Context Dimensions
  dimension: country_population {
    type: number
    sql: ${TABLE}.country_population ;;
    value_format_name: decimal_0
  }

  dimension: country_gdp {
    type: number
    sql: ${TABLE}.country_gdp ;;
    value_format_name: usd_0
  }

  dimension: country_hdi {
    type: number
    sql: ${TABLE}.country_hdi ;;
    value_format: "0.000"
  }

  # Measures
  measure: count {
    type: count
    drill_fields: [project_name, country_name, project_type, status]
  }

  measure: total_budget {
    type: sum
    sql: ${budget} ;;
    value_format_name: usd_0
    drill_fields: [project_name, region, budget, expenditure]
  }

  measure: total_expenditure {
    type: sum
    sql: ${expenditure} ;;
    value_format_name: usd_0
    drill_fields: [project_name, region, expenditure, budget_utilization_pct]
  }

  measure: average_budget_utilization {
    type: average
    sql: ${budget_utilization_pct} ;;
    value_format_name: percent_1
  }

  measure: total_beneficiaries {
    type: sum
    sql: ${beneficiaries} ;;
    value_format_name: decimal_0
    drill_fields: [project_name, country_name, beneficiaries]
  }

  measure: average_beneficiaries {
    type: average
    sql: ${beneficiaries} ;;
    value_format_name: decimal_0
  }

  measure: average_cost_per_beneficiary {
    type: average
    sql: ${cost_per_beneficiary} ;;
    value_format_name: usd
  }

  measure: project_count_by_status {
    type: count
    filters: [status: "Active,Completed,Planning"]
    drill_fields: [status, project_name, region]
  }

  measure: remaining_budget {
    type: number
    sql: ${total_budget} - ${total_expenditure} ;;
    value_format_name: usd_0
  }

  measure: budget_variance_pct {
    type: number
    sql: ((${total_expenditure} - ${total_budget}) / NULLIF(${total_budget}, 0)) * 100 ;;
    value_format_name: percent_1
  }

  measure: average_project_duration {
    type: average
    sql: ${project_duration_days} ;;
    value_format_name: decimal_0
  }
}
