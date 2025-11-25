/*
PROJECT: Global COVID-19 Analysis
*/


-- Which countries recorded the highest cumulative number of deaths and cases during the entire pandemic period?
SELECT
	location AS Country,
	MAX(total_cases) AS TotalCases,
	MAX(total_deaths) AS TotalDeaths
FROM
	V_CovidDeaths_Countries
GROUP BY
	location
ORDER BY
	TotalDeaths DESC;


-- What is the mortality rate (percentage of deaths relative to confirmed cases) in individual countries?
SELECT
	location AS Country,
	ROUND((MAX(total_deaths) * 100.0 / NULLIF(MAX(total_cases), 0)), 2) AS DeathPercentage
FROM
	V_CovidDeaths_Countries
GROUP BY
	location
ORDER BY
	DeathPercentage DESC;


-- What is the global distribution of the total number of deaths at the continent level?
SELECT
	location AS Continent,
	MAX(total_deaths) AS TotalContinentDeaths
FROM
	CovidDeaths
WHERE
	continent IS NULL
	AND location NOT IN ('World', 'European Union', 'International')
	AND location NOT LIKE '%income%'
GROUP BY
	location
ORDER BY
	TotalContinentDeaths DESC;


-- What is the total number of recorded cases and deaths worldwide, and what is the total global mortality rate (Total World Death Percentage)?
SELECT
	SUM(new_cases) AS TotalCasesWorld,
	SUM(new_deaths) AS TotalDeathsWorld,
	ROUND(
		(SUM(new_deaths) * 100.0 / NULLIF(SUM(new_cases), 0)),
		2
	) AS GlobalDeathPercentage
FROM
	V_CovidDeaths_Countries
WHERE
	new_cases IS NOT NULL
	AND new_deaths IS NOT NULL;