connection: "farah-sirk-bq-conn"

# Include all views in the views/ directory
include: "/views/unops_*.view.lkml"

# Include dashboards
include: "/*.dashboard.lookml"

# Datagroup for caching
datagroup: unops_default_datagroup {
  sql_trigger: SELECT MAX(project_id) FROM `lookerdemo1.unopsdemo1.projects` ;;
  max_cache_age: "1 hour"
}

persist_with: unops_default_datagroup

# Main Explore for UNOPS Analytics
explore: unops_analytics_view {
  label: "UNOPS Operations Analytics"
  description: "Comprehensive view of UNOPS projects, funding, and impact metrics"
  
  join: unops_projects {
    type: left_outer
    sql_on: ${unops_analytics_view.project_id} = ${unops_projects.project_id} ;;
    relationship: one_to_one
  }
  
  join: unops_countries {
    type: left_outer
    sql_on: ${unops_analytics_view.country_code} = ${unops_countries.country_code} ;;
    relationship: many_to_one
  }
  
  join: unops_funding_sources {
    type: left_outer
    sql_on: ${unops_analytics_view.funding_source} = ${unops_funding_sources.source_name} ;;
    relationship: many_to_one
  }
}

# Explore for direct project analysis
explore: unops_projects {
  label: "UNOPS Projects"
  description: "Direct access to UNOPS project data"
}
