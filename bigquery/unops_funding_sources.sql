-- Create UNOPS Funding Sources Reference Table
CREATE OR REPLACE TABLE `lookerdemo1.unopsdemo1.funding_sources` AS
SELECT
  funding_id,
  source_name,
  source_type,
  total_contribution_usd,
  active_projects
FROM (
  SELECT 1 AS funding_id, 'UN Development Programme' AS source_name, 'UN Agency' AS source_type, 8500000 AS total_contribution_usd, 3 AS active_projects UNION ALL
  SELECT 2, 'World Health Organization', 'UN Agency', 8000000, 2 UNION ALL
  SELECT 3, 'UNHCR', 'UN Agency', 13900000, 3 UNION ALL
  SELECT 4, 'World Bank', 'International Finance', 10100000, 2 UNION ALL
  SELECT 5, 'UNICEF', 'UN Agency', 6250000, 3 UNION ALL
  SELECT 6, 'UN Disaster Relief', 'UN Agency', 5500000, 3 UNION ALL
  SELECT 7, 'Global Fund', 'International Fund', 2900000, 1 UNION ALL
  SELECT 8, 'UN Environment Programme', 'UN Agency', 3200000, 1 UNION ALL
  SELECT 9, 'UN Peacebuilding Fund', 'UN Agency', 2700000, 1 UNION ALL
  SELECT 10, 'FAO', 'UN Agency', 1100000, 1
);
