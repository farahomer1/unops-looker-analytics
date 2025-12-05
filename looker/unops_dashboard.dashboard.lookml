- dashboard: unops_global_operations
  title: "UNOPS Global Operations Overview"
  layout: newspaper
  preferred_viewer: dashboards-next
  description: Comprehensive overview of UNOPS operations, projects, and impact metrics

  elements:
  - title: Total Projects
    name: Total Projects
    model: farah-unops-model
    explore: unops_analytics_view
    type: single_value
    fields: [unops_analytics_view.count]
    limit: 500
    custom_color_enabled: true
    show_single_value_title: true
    show_comparison: false
    comparison_type: value
    comparison_reverse_colors: false
    show_comparison_label: true
    enable_conditional_formatting: false
    conditional_formatting_include_totals: false
    conditional_formatting_include_nulls: false
    single_value_title: Total Projects
    value_format: "#,##0"
    row: 0
    col: 0
    width: 6
    height: 4

  - title: Total Budget (USD)
    name: Total Budget
    model: farah-unops-model
    explore: unops_analytics_view
    type: single_value
    fields: [unops_analytics_view.total_budget]
    limit: 500
    custom_color_enabled: true
    show_single_value_title: true
    show_comparison: false
    single_value_title: Total Budget
    value_format: "$#,##0"
    row: 0
    col: 6
    width: 6
    height: 4

  - title: Total Beneficiaries
    name: Total Beneficiaries
    model: farah-unops-model
    explore: unops_analytics_view
    type: single_value
    fields: [unops_analytics_view.total_beneficiaries]
    limit: 500
    custom_color_enabled: true
    show_single_value_title: true
    show_comparison: false
    single_value_title: Total Beneficiaries Reached
    value_format: "#,##0"
    row: 0
    col: 12
    width: 6
    height: 4

  - title: Budget Utilization
    name: Budget Utilization
    model: farah-unops-model
    explore: unops_analytics_view
    type: single_value
    fields: [unops_analytics_view.average_budget_utilization]
    limit: 500
    custom_color_enabled: true
    show_single_value_title: true
    show_comparison: false
    single_value_title: Avg Budget Utilization
    value_format: "0.0%"
    row: 0
    col: 18
    width: 6
    height: 4

  - title: Projects by Region
    name: Projects by Region
    model: farah-unops-model
    explore: unops_analytics_view
    type: looker_pie
    fields: [unops_analytics_view.region, unops_analytics_view.count]
    sorts: [unops_analytics_view.count desc]
    limit: 500
    value_labels: legend
    label_type: labPer
    inner_radius: 50
    series_colors:
      Africa: "#4285F4"
      Asia: "#EA4335"
      Middle East: "#FBBC04"
      Americas: "#34A853"
      Europe: "#FF6D01"
    row: 4
    col: 0
    width: 8
    height: 8

  - title: Budget vs Expenditure by Project Type
    name: Budget vs Expenditure
    model: farah-unops-model
    explore: unops_analytics_view
    type: looker_column
    fields: [unops_analytics_view.project_type, unops_analytics_view.total_budget,
      unops_analytics_view.total_expenditure]
    sorts: [unops_analytics_view.total_budget desc]
    limit: 500
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: true
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    limit_displayed_rows: false
    legend_position: center
    point_style: none
    show_value_labels: true
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    show_totals_labels: false
    show_silhouette: false
    totals_color: "#808080"
    y_axes: [{label: '', orientation: left, series: [{axisId: unops_analytics_view.total_budget,
            id: unops_analytics_view.total_budget, name: Total Budget}, {axisId: unops_analytics_view.total_expenditure,
            id: unops_analytics_view.total_expenditure, name: Total Expenditure}],
        showLabels: true, showValues: true, valueFormat: "$#,##0,\" K\"", unpinAxis: false,
        tickDensity: default, tickDensityCustom: 5, type: linear}]
    series_colors:
      unops_analytics_view.total_budget: "#4285F4"
      unops_analytics_view.total_expenditure: "#34A853"
    row: 4
    col: 8
    width: 16
    height: 8

  - title: Top 10 Countries by Beneficiaries
    name: Top Countries
    model: farah-unops-model
    explore: unops_analytics_view
    type: looker_bar
    fields: [unops_analytics_view.country_name, unops_analytics_view.total_beneficiaries]
    filters:
      unops_analytics_view.country_name: "-NULL"
    sorts: [unops_analytics_view.total_beneficiaries desc]
    limit: 10
    x_axis_gridlines: false
    y_axis_gridlines: true
    show_view_names: false
    show_y_axis_labels: true
    show_y_axis_ticks: true
    y_axis_tick_density: default
    y_axis_tick_density_custom: 5
    show_x_axis_label: true
    show_x_axis_ticks: true
    y_axis_scale_mode: linear
    x_axis_reversed: false
    y_axis_reversed: false
    plot_size_by_field: false
    trellis: ''
    stacking: ''
    limit_displayed_rows: false
    legend_position: center
    point_style: none
    show_value_labels: true
    label_density: 25
    x_axis_scale: auto
    y_axis_combined: true
    ordering: none
    show_null_labels: false
    series_colors:
      unops_analytics_view.total_beneficiaries: "#EA4335"
    row: 12
    col: 8
    width: 16
    height: 6

  filters:
  - name: Region
    title: Region
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: button_group
      display: inline
    model: farah-unops-model
    explore: unops_analytics_view
    listens_to_filters: []
    field: unops_analytics_view.region

  - name: Project Type
    title: Project Type
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: checkboxes
      display: popover
    model: farah-unops-model
    explore: unops_analytics_view
    listens_to_filters: []
    field: unops_analytics_view.project_type

  - name: Status
    title: Status
    type: field_filter
    default_value: ''
    allow_multiple_values: true
    required: false
    ui_config:
      type: button_group
      display: inline
    model: farah-unops-model
    explore: unops_analytics_view
    listens_to_filters: []
    field: unops_analytics_view.status
