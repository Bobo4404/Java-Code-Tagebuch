-- SELECT-BEFEHL

-- * steht fur alle Spalten der Tabelle "city".
SELECT * FROM city;

-- Nur die Spalten "name" und "population" auswählen.
SELECT name,population FROM city; 


--Where-Klausel
--Vergelichoperatoren:
-- > ist größer 
-- < ist kleiner 
-- >= ist größer oder gleich 
-- <= ist kleiner gleich 
-- = ist gleich 
-- != ist ungleich 
-- Nur die Spalten werden angezeigt die mind 1000000 Wert liegen.
SELECT * FROM city WHERE population > 1000000;

SELECT *FROM city Where CountryCode = "DEU";

-- Verknüpfungensoperatoren 
-- UND-Verknüpfung: AND oder && 
-- ODER-Verknüpfung_ OR oder ||

SELECT * FROM city WHERE population >= 500000 AND CountryCode = 'DEU';

-- Alle Länder auswählen, die auf dem Kontinent "Asia" oder auf dem Kontinent "Europa" liegen.
--mindestens 1 Mio. Einwohner besitzen 
SELECT * FROM country WHERE continent = "Europe" or continent = "Asia";
SELECT * FROM country WHERE (continent = 'Asia' OR continent = 'Europe') AND Population >= 1000000;
 
 -- ORDER BY (Sortierung) 
 -- Aufsteigende Sortierung 
SELECT * FROM city ORDER BY name;
SELECT * FROM city ORDER BY name ASC; 

-- Absteigende Sortierung (DESC)
SELECT * FROM city ORDER BY name DESC;

-- Sortieren nach mehreren Spalten (fiktive Tabellen)
SELECT * FROM kunde ORDER BY nachname,vorname;

-- LIMIT (Limitierung von Datensätze, gehört NICHT zum SQL-Standard) 
SELECT * FROM city LIMIT 10; 
-- Ab dem sechsten Datensatz, werden acht Datensätze ausgewählt 
SELECT * FROM city LIMIT 5,8;

-- SELECT ... FROM ... [WHERE ...] [ORDER BY ...] [LIMIT ...]

-- Zeigen SIE die 15 STädte mit der höchsten Einwohnerzahl an
SELECT * FROM city ORDER BY population DESC LIMIT 15;

-- Zeigen Sie alle Länder an mit einer durchschnittlichen Lebenserwartung
-- von min. 80 Jahren, sortier nach dem Ländernamen aufsteigend 
SELECT * FROM country WHERE LifeExpectancy >= 80 ORDER BY name;

--BETWEEN-OPERATOR
SELECT * FROM city WHERE Population BETWEEN 200000 AND 500000;
-- ohne BETWEEN-Operator 
SELECT * FROM city WHERE Population >= 200000 AND Population <= 500000

-- IN-Operator 
SELECT * FROM country WHERE continetnt IN ('Europe', 'Africa', 'Asia');
-- ohne In-Operator 
SELECT * FROM country WHERE continent = 'Europe' 
OR continent ='Africa' 
OR continent = 'Asia';

-- LIKE Operator 
-- % steht für beliebige Zeiche, beliebige Länge 
-- _ steht genau für ein Beliebiges Zeichen 
-- Ländernamen die mit "B" beginnen
SELECT * FROM country WHERE name LIKE 'b%';
-- Ländernamen die mit "da" enden
SELECT * FROM country WHERE name LIKE '%da';
-- Ländernamen ein "au" beinhalten
SELECT * FROM country WHERE name LIKE '%au%';
-- Ländernamen mit "E" an der zweiten Stelle
SELECT * FROM country WHERE name LIKE '_E%';

-- MySQL-Funktionen 
-- count () - zählt die ausgewählte Datensätze 
SELECT count(*) FROM country; -- 239
SELECT count(name) FROM country; -- 239
SELECT count(indepyear) FROM country; --192

-- max() liefert den größten Wert einer Spalte
SELECT max(population) FROM country;

-- min() liefert den kleinsten Wert einer Spalte
SELECT min(population) FROM country;

--sum () - liefert die Summe eine ausgewählten Spalte 
SELECT sum (population) FROM country;