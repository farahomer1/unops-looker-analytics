-- Create UNOPS Projects Table with realistic mockup data
CREATE OR REPLACE TABLE `lookerdemo1.unopsdemo1.projects` AS
SELECT
  project_id,
  project_name,
  project_type,
  status,
  region,
  country,
  country_code,
  budget,
  expenditure,
  ROUND(expenditure / budget * 100, 2) AS budget_utilization_pct,
  start_date,
  end_date,
  EXTRACT(YEAR FROM start_date) AS project_year,
  beneficiaries,
  sdg_goals,
  funding_source,
  infrastructure_type,
  CASE 
    WHEN expenditure <= budget THEN 'On Budget'
    ELSE 'Over Budget'
  END AS budget_status
FROM (
  SELECT 'PRJ-001' AS project_id, 'Somalia Water Infrastructure Rehabilitation' AS project_name, 'Infrastructure' AS project_type, 'Completed' AS status, 'Africa' AS region, 'Somalia' AS country, 'SO' AS country_code, 2500000 AS budget, 2450000 AS expenditure, DATE '2022-01-15' AS start_date, DATE '2023-12-20' AS end_date, 45000 AS beneficiaries, 'SDG 6: Clean Water' AS sdg_goals, 'UN Development Programme' AS funding_source, 'Water & Sanitation' AS infrastructure_type UNION ALL
  SELECT 'PRJ-002', 'Afghanistan Healthcare Facility Construction', 'Health', 'Active', 'Asia', 'Afghanistan', 'AF', 3800000, 2900000, DATE '2023-03-01', DATE '2025-02-28', 125000, 'SDG 3: Good Health', 'World Health Organization', 'Healthcare Facilities' UNION ALL
  SELECT 'PRJ-003', 'Haiti Emergency Shelter Program', 'Humanitarian', 'Completed', 'Americas', 'Haiti', 'HT', 1200000, 1180000, DATE '2023-06-10', DATE '2024-01-15', 8500, 'SDG 11: Sustainable Cities', 'UNHCR', 'Emergency Shelter' UNION ALL
  SELECT 'PRJ-004', 'South Sudan Road Network Development', 'Infrastructure', 'Active', 'Africa', 'South Sudan', 'SS', 5600000, 4200000, DATE '2023-09-01', DATE '2026-08-31', 78000, 'SDG 9: Infrastructure', 'World Bank', 'Transportation' UNION ALL
  SELECT 'PRJ-005', 'Yemen Medical Equipment Procurement', 'Procurement', 'Completed', 'Middle East', 'Yemen', 'YE', 950000, 945000, DATE '2023-01-20', DATE '2023-11-30', 95000, 'SDG 3: Good Health', 'UNICEF', 'Medical Supplies' UNION ALL
  SELECT 'PRJ-006', 'Myanmar Education Infrastructure', 'Infrastructure', 'Active', 'Asia', 'Myanmar', 'MM', 2800000, 1900000, DATE '2023-05-15', DATE '2025-05-14', 32000, 'SDG 4: Quality Education', 'UN Development Programme', 'Education Facilities' UNION ALL
  SELECT 'PRJ-007', 'Democratic Republic of Congo Healthcare Support', 'Health', 'Planning', 'Africa', 'Democratic Republic of Congo', 'CD', 4200000, 500000, DATE '2024-01-01', DATE '2026-12-31', 156000, 'SDG 3: Good Health', 'World Health Organization', 'Healthcare Facilities' UNION ALL
  SELECT 'PRJ-008', 'Bangladesh Flood Relief Infrastructure', 'Humanitarian', 'Active', 'Asia', 'Bangladesh', 'BD', 2100000, 1650000, DATE '2023-07-01', DATE '2024-12-31', 67000, 'SDG 11: Sustainable Cities', 'UN Disaster Relief', 'Emergency Infrastructure' UNION ALL
  SELECT 'PRJ-009', 'Syria School Rehabilitation', 'Infrastructure', 'Completed', 'Middle East', 'Syria', 'SY', 1800000, 1750000, DATE '2022-09-01', DATE '2023-12-15', 15000, 'SDG 4: Quality Education', 'UNICEF', 'Education Facilities' UNION ALL
  SELECT 'PRJ-010', 'Mali Solar Energy Installation', 'Infrastructure', 'Active', 'Africa', 'Mali', 'ML', 3200000, 2400000, DATE '2023-10-01', DATE '2025-09-30', 52000, 'SDG 7: Clean Energy', 'UN Environment Programme', 'Energy' UNION ALL
  SELECT 'PRJ-011', 'Colombia Peace Building Infrastructure', 'Infrastructure', 'Completed', 'Americas', 'Colombia', 'CO', 2700000, 2650000, DATE '2022-06-01', DATE '2024-05-31', 38000, 'SDG 16: Peace and Justice', 'UN Peacebuilding Fund', 'Community Infrastructure' UNION ALL
  SELECT 'PRJ-012', 'Iraq Water Treatment Plant', 'Infrastructure', 'Active', 'Middle East', 'Iraq', 'IQ', 4500000, 3200000, DATE '2023-04-01', DATE '2025-12-31', 89000, 'SDG 6: Clean Water', 'World Bank', 'Water & Sanitation' UNION ALL
  SELECT 'PRJ-013', 'Ethiopia Agricultural Equipment Procurement', 'Procurement', 'Completed', 'Africa', 'Ethiopia', 'ET', 1100000, 1095000, DATE '2023-02-01', DATE '2023-10-31', 25000, 'SDG 2: Zero Hunger', 'FAO', 'Agricultural Equipment' UNION ALL
  SELECT 'PRJ-014', 'Pakistan Disaster Response Equipment', 'Humanitarian', 'Completed', 'Asia', 'Pakistan', 'PK', 1600000, 1580000, DATE '2023-08-01', DATE '2024-03-31', 42000, 'SDG 11: Sustainable Cities', 'UN Disaster Relief', 'Emergency Equipment' UNION ALL
  SELECT 'PRJ-015', 'Nigeria Healthcare Supply Chain', 'Procurement', 'Active', 'Africa', 'Nigeria', 'NG', 2900000, 2100000, DATE '2023-11-01', DATE '2025-10-31', 178000, 'SDG 3: Good Health', 'Global Fund', 'Medical Supplies' UNION ALL
  SELECT 'PRJ-016', 'Ukraine Emergency Housing', 'Humanitarian', 'Active', 'Europe', 'Ukraine', 'UA', 6700000, 5200000, DATE '2023-03-15', DATE '2025-03-14', 95000, 'SDG 11: Sustainable Cities', 'UNHCR', 'Emergency Shelter' UNION ALL
  SELECT 'PRJ-017', 'Palestine Water Infrastructure', 'Infrastructure', 'Planning', 'Middle East', 'Palestine', 'PS', 3300000, 400000, DATE '2024-02-01', DATE '2026-01-31', 62000, 'SDG 6: Clean Water', 'UN Development Programme', 'Water & Sanitation' UNION ALL
  SELECT 'PRJ-018', 'Philippines Typhoon Recovery', 'Humanitarian', 'Completed', 'Asia', 'Philippines', 'PH', 1900000, 1870000, DATE '2023-01-10', DATE '2023-12-20', 51000, 'SDG 11: Sustainable Cities', 'UN Disaster Relief', 'Emergency Infrastructure' UNION ALL
  SELECT 'PRJ-019', 'Uganda Education Technology', 'Procurement', 'Active', 'Africa', 'Uganda', 'UG', 1350000, 980000, DATE '2023-09-15', DATE '2024-12-31', 28000, 'SDG 4: Quality Education', 'UNICEF', 'Education Equipment' UNION ALL
  SELECT 'PRJ-020', 'Jordan Refugee Camp Infrastructure', 'Infrastructure', 'Active', 'Middle East', 'Jordan', 'JO', 5100000, 3800000, DATE '2023-06-01', DATE '2025-11-30', 112000, 'SDG 11: Sustainable Cities', 'UNHCR', 'Community Infrastructure'
);
