-- Alle nachfolgenden Aufgaben gelten für die world-Datenbank.

-- Aufgabe:
-- a) Alle Städte mit einer Einwohnerzahl von über 2 Mio.
SELECT * FROM city WHERE population > 2000000;
-- b) Die neun Länder mit der höchsten Lebenserwartung.
SELECT *
FROM country
ORDER BY LifeExpectancy DESC
LIMIT 9; 
-- c) Welche Länder wurden nach 1920 unabhängig? Sortiert nach dem Jahr der Unabhängigkeit absteigend.
SELECT * 
FROM Country
WHERE indepyear > 1920
ORDER BY indepyear DESC;
-- d) Alle Städte mit dem CountryCode NLD und einer Bevölkerungszahl von über 100.000
SELECT * 
FROM city
WHERE CountryCode = 'NLD' 
AND population > 100000;
-- e) Nur die Städtenamen, deren Städte eine Einwohnerzahl von 200.000 bis 300.000 besitzen
SELECT name 
FROM city
WHERE population BETWEEN 200000 AND 300000;
-- f) Welche Länder haben die Regierungsform "Republic" oder "Federal Republic" oder "Monarchy"?
SELECT name, governmentform
FROM country
WHERE GovernmentForm IN('Republic', 'Federal Republic', 'Monarchy');
-- g) In welchem afrikanischen Land ist die Lebenserwartung am höchsten?
SELECT * 
FROM country
WHERE Continent = 'Africa'
ORDER BY LifeExpectancy DESC
LIMIT 1;
-- h) Welche drei Länder in Süd-Amerika haben die höchste Einwohnerzahl?
SELECT * 
FROM country
WHERE continent = 'South America'
ORDER BY population DESC
LIMIT 3;
-- i) Welche Länder wurden von 1900 bis 1910 oder von 1960 bis 1970 unabhängig?
SELECT name, indepyear
FROM country
WHERE IndepYear BETWEEN 1900 AND 1910 
OR IndepYear BETWEEN 1960 AND 1970
ORDER BY IndepYear DESC;
-- j) Welche Länder aus Nord-Amerika und Süd-Amerika haben eine Bevölkerungszahl von über 8 Mio.
SELECT * 
FROM country
WHERE Continent IN ('North America', 'South America') 
AND Population > 80000000;
-- k) Welche Länder in Europa und welche Länder in Afrika haben eine durchschnittliche 
--    Lebenserwartung von 60 bis 70 Jahren?
SELECT * 
FROM country
WHERE continent IN('Europe', 'Africa')
AND lifeexpectancy BETWEEN 60 AND 70;
-- l) Wie viele Länder gibt es auf dem Kontinent Europa?
SELECT count(*) FROM country WHERE continent = "Europe";
-- m) Welche Ländernamen enden mit "an"?
SELECT name
FROM country
WHERE name LIKE '%an';