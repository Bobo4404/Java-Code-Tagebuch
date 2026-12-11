-- Alle SQL-Aufgaben gehören zur world-Datenbank

-- 1. Top-10 Städte Europas nach Einwohnerzahl (mit Ländernamen).
SELECT c.name as Stadt, c.population as Einwohnerzahl, co.continent as Kontinent, co.name AS Land
FROM city AS c
join country as co on c.CountryCode = co.code
WHERE co.continent = 'Europe'
ORDER BY c.population DESC
limit 10;
-- 2. Alle offiziellen Sprachen in Südamerika (ohne Duplikate), alphabetisch.
SELECT DISTINCT cl.language, co.continent
FROM country as co
join countrylanguage as cl on co.code = cl.CountryCode
WHERE co.continent = 'South America' and cl.isOfficial = 'T'
ORDER BY cl.language ASC;
-- 3. Die 20 bevölkerungsreichsten Länder in Asien mit Lebenserwartung.
SELECT name, continent, lifeexpectancy, population
FROM country
WHERE continent = 'Asia'
ORDER BY population DESC
limit 20;
-- 4. Städte in Deutschland (DEU) mit > 500.000 Einwohnern, nach Name sortiert.
SELECT Name, Population
FROM city
WHERE CountryCode = 'DEU' AND Population > 500000
ORDER BY Name ASC;
-- 5. Top-5 Länder mit größter Fläche in Afrika (Name, Region, Fläche).
SELECT name, region, surfacearea 
FROM country
WHERE continent = "Africa"
ORDER BY surfacearea DESC 
Limit 5;
-- 6. Hauptstädte Europas (Stadt + Land), nach Stadtname aufsteigend sortiert.
SELECT ci.name AS stadt, co.name AS land
FROM country AS co
JOIN city AS ci ON co.capital = ci.id
WHERE co.continent = 'Europe'
ORDER BY ci.name ASC;
-- 7. Top-10 Städte (Einwohner) und Land – Hier nur die 10 größten Städte weltweit (mit Land)
SELECT city.name AS City, country.name AS Country 
FROM city
JOIN country ON city.countrycode = country.code
ORDER BY city.population DESC 
LIMIT 10;
-- 8. Länder in der Region "Caribbean" mit GNP > 10.000 (absteigend nach GNP).
SELECT co.Region, co.GNP, co.name
FROM country AS co
WHERE co.Region = 'Caribbean' and co.GNP > 10000
ORDER BY co.GNP DESC;
-- 9. Städte in USA im District "California", nach Einwohnerzahl (Top-15).
SELECT Name, Population
FROM city
WHERE CountryCode = 'USA' AND District = 'California'
ORDER BY Population DESC
LIMIT 15;
-- 10. Länder, deren Hauptstadt > 1 Mio Einwohner hat (mit Hauptstadtname & -bevölkerung).
SELECT ci.name AS stadt,ci.population as Bevölkerung, co.name AS land
FROM country AS co
JOIN city AS ci ON co.capital = ci.id
WHERE ci.Population > 1000000
ORDER BY ci.Population desc;
-- 11. Städte die mit dem Namen "San" beginnen, mit zugehörigem Land, top-25 nach Bevölkerungzahl absteigend  sortiert.
SELECT ci.name as Stadt, co.name AS Land, ci.population AS Einwohnerzahl
FROM city AS ci
JOIN country AS co ON ci.CountryCode = co.code
WHERE ci.name LIKE 'San%'
ORDER BY ci.population DESC
LIMIT 25;
-- 12. Welche Sprachen werden in "Germany" gesprochen?
SELECT cl.language AS Sprache, cl.isOfficial as Offiziell, cl.percentage AS Anteil
FROM countrylanguage as cl
JOIN country AS co ON cl.CountryCode = co.code
WHERE co.name = 'Germany'
ORDER BY cl.percentage DESC;
