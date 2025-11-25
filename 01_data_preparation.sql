/*
PROJECT: Global COVID-19 Analysis
*/


CREATE VIEW V_CovidDeaths_Countries AS
SELECT *
FROM CovidDeaths
WHERE continent IS NOT NULL

CREATE VIEW V_CovidVaccinations_Countries AS
SELECT *
FROM CovidVaccinations
WHERE continent IS NOT NULL