-- Create UNOPS Countries Reference Table
CREATE OR REPLACE TABLE `lookerdemo1.unopsdemo1.countries` AS
SELECT
  country_code,
  country_name,
  region,
  population,
  gdp_usd,
  hdi_score
FROM (
  SELECT 'SO' AS country_code, 'Somalia' AS country_name, 'Africa' AS region, 17065000 AS population, 7400000000 AS gdp_usd, 0.361 AS hdi_score UNION ALL
  SELECT 'AF', 'Afghanistan', 'Asia', 40099000, 14780000000, 0.478 UNION ALL
  SELECT 'HT', 'Haiti', 'Americas', 11448000, 20250000000, 0.535 UNION ALL
  SELECT 'SS', 'South Sudan', 'Africa', 10748000, 3090000000, 0.385 UNION ALL
  SELECT 'YE', 'Yemen', 'Middle East', 33697000, 21606000000, 0.455 UNION ALL
  SELECT 'MM', 'Myanmar', 'Asia', 54180000, 65120000000, 0.585 UNION ALL
  SELECT 'CD', 'Democratic Republic of Congo', 'Africa', 99010000, 58070000000, 0.479 UNION ALL
  SELECT 'BD', 'Bangladesh', 'Asia', 169356000, 460200000000, 0.661 UNION ALL
  SELECT 'SY', 'Syria', 'Middle East', 21324000, 9000000000, 0.577 UNION ALL
  SELECT 'ML', 'Mali', 'Africa', 22593000, 19140000000, 0.434 UNION ALL
  SELECT 'CO', 'Colombia', 'Americas', 51516000, 314460000000, 0.767 UNION ALL
  SELECT 'IQ', 'Iraq', 'Middle East', 43534000, 207890000000, 0.686 UNION ALL
  SELECT 'ET', 'Ethiopia', 'Africa', 123380000, 156100000000, 0.498 UNION ALL
  SELECT 'PK', 'Pakistan', 'Asia', 231403000, 374710000000, 0.544 UNION ALL
  SELECT 'NG', 'Nigeria', 'Africa', 218541000, 477390000000, 0.535 UNION ALL
  SELECT 'UA', 'Ukraine', 'Europe', 38000000, 160500000000, 0.773 UNION ALL
  SELECT 'PS', 'Palestine', 'Middle East', 5250000, 18109000000, 0.715 UNION ALL
  SELECT 'PH', 'Philippines', 'Asia', 115559000, 440900000000, 0.710 UNION ALL
  SELECT 'UG', 'Uganda', 'Africa', 47250000, 45560000000, 0.544 UNION ALL
  SELECT 'JO', 'Jordan', 'Middle East', 11148000, 48710000000, 0.720
);
