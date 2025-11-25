/*
PROJECT: Global COVID-19 Analysis
*/


-- What was the daily global trend of new infection cases and deaths during the pandemic?
SELECT
	date AS Date,
	SUM(new_cases) AS DailyNewCases,
	SUM(new_deaths) AS DailyNewDeaths
FROM
	V_CovidDeaths_Countries
GROUP BY
	date
ORDER BY
	date;


-- How did the cumulative number of vaccinated people in Poland grow over successive days?
SELECT
	location AS Country,
	date AS Date,
	new_vaccinations AS DailyVaccinations,
	SUM(new_vaccinations) OVER (PARTITION BY location ORDER BY date) AS CumulativeVaccinations
FROM
	V_CovidVaccinations_Countries
WHERE
	location = 'Poland'
	AND new_vaccinations IS NOT NULL
ORDER BY
	date;


-- How does the Case Fatality Rate (CFR) vary across different countries, and how can this metric be used to categorize these nations into defined risk levels?
WITH Country_CFR AS(
	SELECT
		location AS Country,
		ROUND(
			(MAX(total_deaths) * 100.0 / NULLIF(MAX(total_cases), 0)),
			2
		) AS DeathPercentage 
	FROM
		V_CovidDeaths_Countries
	GROUP BY
		location
)

SELECT
	Country,
	DeathPercentage,
	CASE
		WHEN DeathPercentage >= 5.00 THEN 'Very High Risk'
		WHEN DeathPercentage >= 3.00 THEN 'High Risk'
		WHEN DeathPercentage >= 1.00 THEN 'Medium Risk'
		ELSE 'Low Risk'
	END AS RiskCategoryCFR
FROM
	Country_CFR
ORDER BY
	DeathPercentage DESC; 