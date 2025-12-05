CREATE OR REPLACE VIEW `lookerdemo1.global_health.unified_health_data` AS
WITH health_data_pivoted AS (
  SELECT
    country_code,
    year,
    MAX(IF(indicator_code = 'SP.POP.TOTL', value, NULL)) AS population,
    MAX(IF(indicator_code = 'NY.GDP.MKTP.CD', value, NULL)) AS gdp,
    MAX(IF(indicator_code = 'SP.DYN.LE00.IN', value, NULL)) AS life_expectancy,
    MAX(IF(indicator_code = 'SH.IMM.MEAS', value, NULL)) AS immunization_rate,
    MAX(IF(indicator_code = 'SP.DYN.AMRT.FE', value, NULL)) AS mortality_rate
  FROM
    `bigquery-public-data.world_bank_health_population.health_nutrition_population`
  WHERE
    indicator_code IN (
      'SP.POP.TOTL',
      'NY.GDP.MKTP.CD',
      'SP.DYN.LE00.IN',
      'SH.IMM.MEAS',
      'SP.DYN.AMRT.FE'
    )
  GROUP BY
    country_code,
    year
),
country_info AS (
  SELECT
    country_code,
    region,
    income_group
  FROM
    `bigquery-public-data.world_bank_health_population.country_summary`
  WHERE
    region IS NOT NULL
)
SELECT
  hd.year,
  hd.country_code,
  ci.region,
  ci.income_group,
  hd.population,
  hd.gdp,
  hd.life_expectancy,
  hd.immunization_rate,
  hd.mortality_rate
FROM
  health_data_pivoted hd
JOIN
  country_info ci
  ON hd.country_code = ci.country_code
ORDER BY
  hd.country_code,
  hd.year;
