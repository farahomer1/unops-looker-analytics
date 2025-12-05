-- Create UNOPS Analytics Unified View
-- This view joins projects, countries, and funding sources for comprehensive analysis
CREATE OR REPLACE VIEW `lookerdemo1.unopsdemo1.unops_analytics_view` AS
SELECT
  p.project_id,
  p.project_name,
  p.project_type,
  p.status,
  p.region,
  p.country,
  p.country_code,
  c.country_name,
  c.population AS country_population,
  c.gdp_usd AS country_gdp,
  c.hdi_score AS country_hdi,
  p.budget,
  p.expenditure,
  p.budget_utilization_pct,
  p.budget_status,
  p.start_date,
  p.end_date,
  p.project_year,
  p.beneficiaries,
  p.sdg_goals,
  p.funding_source,
  f.source_type AS funding_source_type,
  f.total_contribution_usd AS funding_source_total,
  p.infrastructure_type,
  DATE_DIFF(p.end_date, p.start_date, DAY) AS project_duration_days,
  CASE
    WHEN p.status = 'Completed' THEN DATE_DIFF(p.end_date, p.start_date, DAY)
    WHEN p.status = 'Active' THEN DATE_DIFF(CURRENT_DATE(), p.start_date, DAY)
    ELSE 0
  END AS days_elapsed,
  CASE
    WHEN p.beneficiaries > 0 AND p.expenditure > 0 
    THEN ROUND(p.expenditure / p.beneficiaries, 2)
    ELSE NULL
  END AS cost_per_beneficiary
FROM
  `lookerdemo1.unopsdemo1.projects` p
LEFT JOIN
  `lookerdemo1.unopsdemo1.countries` c
  ON p.country_code = c.country_code
LEFT JOIN
  `lookerdemo1.unopsdemo1.funding_sources` f
  ON p.funding_source = f.source_name;
