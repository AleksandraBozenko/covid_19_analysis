/*
PROJECT: Global COVID-19 Analysis
*/


-- What deaths and vaccination data occurred on a given day for a selected country?
SELECT
	cd.location AS Country,
	cd.date AS Date,
	cd.total_deaths AS TotalDeaths,
	cv.total_vaccinations AS TotalVaccinations,
	cv.people_fully_vaccinated AS FullyVaccinated
FROM
	V_CovidDeaths_Countries AS cd
INNER JOIN
	V_CovidVaccinations_Countries AS cv
ON cd.location = cv.location
AND cd.date = cv.date
WHERE
	cd.location = 'Poland'
ORDER BY
	cd.date;


--  Which countries recorded more than 5 million fully vaccinated people and their total number of deaths did not exceed 50 thousand?
SELECT
	cd.location AS Country,
	MAX(cv.people_fully_vaccinated) AS FullyVaccinatedCount, 
	MAX(cd.total_deaths) AS TotalDeaths
FROM
	V_CovidDeaths_Countries AS cd
INNER JOIN
	V_CovidVaccinations_Countries AS cv
ON cd.location = cv.location
AND cd.date = cv.date
GROUP BY
	cd.location
HAVING
	MAX(cv.people_fully_vaccinated) > 5000000
	AND MAX(cd.total_deaths) < 50000
ORDER BY
	FullyVaccinatedCount DESC;