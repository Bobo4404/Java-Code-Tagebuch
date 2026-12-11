-- SELECT-BEFEHL 

-- * steht für alle Spalten
SELECT * FROM city;

-- Nur die Spalten "name" und "population" auswählen
SELECT name,population FROM city;

-- WHERE-Klausel
-- Vergleichsoperatoren
-- > 	Ist größer 
-- < 	Ist kleiner 
-- >= 	Ist größer oder gleich 
-- <= 	Ist kleiner oder gleich 
-- = 	Ist gleich 
-- != 	Ist ungleich

SELECT * FROM city WHERE population > 1000000;

-- Alle Datensätze anzeigen mit dem Countrycode "DEU" aus der city-Tabelle
SELECT * FROM city WHERE countrycode = "DEU";
SELECT * FROM city WHERE countrycode = 'DEU';

-- Verknüpfungsoperatoren
-- UND-Verknüpfung: AND oder &&
-- ODER-Verknüpfung: OR oder ||

-- Alle Städte aus Deutschland mit mindestens 500.000 Einwohnern
SELECT * FROM city WHERE population >= 500000 AND countrycode = 'DEU';
 
-- Alle Länder auswählen, die auf dem Kontinent "Asia" oder auf dem Kontinent "Europe" liegen.
SELECT * FROM country WHERE continent = "Europe" OR continent = "Asia";

-- Alle Länder auswählen, die auf dem Kontinent "Asia" oder auf dem Kontinent "Europe" liegen und 
-- mindestens 1 Mio. Einwohner besitzen.
SELECT *
FROM country
WHERE (continent = 'Asia' OR continent = 'Europe') AND Population >= 1000000;

-- ORDER BY (Sortierung) 
-- Aufsteigende Sortierung (ASC)
SELECT * FROM city ORDER BY name;
SELECT * FROM city ORDER BY name ASC;
-- Absteigende Sortierung (DESC)
SELECT * FROM city ORDER BY name DESC;
-- Sortieren nach mehreren Spalten (fiktive Tabelle!)
SELECT * FROM kunde ORDER BY nachname,vorname;

-- LIMIT (Limitierung von Datensätzen, gehört NICHT zum SQL-Standard)
-- Die ersten zehn Datensätze
SELECT * FROM city LIMIT 10;
-- Ab dem sechsten Datensatz, werden acht Datensätze ausgewählt 
SELECT * FROM city LIMIT 5,8;

-- SELECT ... FROM ... [WHERE ...] [ORDER BY ...] [LIMIT ...]

-- Zeigen Sie die 15 Städte mit der höchsten Einwohnerzahl an
SELECT * FROM city ORDER BY population DESC LIMIT 15;

-- Zeigen Sie alle Länder an mit einer durchschnittlichen Lebenserwartung von min. 80 Jahren, sortiert nach dem Ländernamen aufsteigend. 
SELECT * FROM country WHERE lifeexpectancy >= 80 ORDER BY name;

-- BETWEEN-Operator 
SELECT * FROM city WHERE population BETWEEN 200000 AND 500000;
-- ohne BETWEEN-Operator 
SELECT * FROM city WHERE population >= 200000 AND population <= 500000;

-- IN-Operator 
SELECT * FROM country WHERE continent IN('Europe', 'Africa', 'Asia');
-- ohne IN-Operator 
SELECT * 
FROM country 
WHERE continent = 'Europe' 
OR continent = 'Africa' 
OR continent = 'Asia';

-- LIKE-Operator
-- % steht für beliebige Zeichen, beliebiger Länge 
-- _ steht für genau ein beliebiges Zeichen 

-- Ländernamen die mit "B" beginnen
SELECT * FROM country WHERE name LIKE 'b%';
-- Ländernamen die mit "da" enden
SELECT * FROM country WHERE name LIKE '%da';
-- Ländernamen ein "au" beinhalten
SELECT * FROM country WHERE name LIKE '%au%';
-- Ländernamen mit E an der zweiten Stelle
SELECT * FROM country WHERE name LIKE '_E%';

-- MySQL-Funktionen 
-- count() - zählt die ausgewählten Datensätze 
SELECT count(*) FROM country; -- 239
SELECT count(name) FROM country; -- 239 
SELECT count(indepyear) FROM country; -- 192
-- max() - liefert den größten Wert einer Spalte 
SELECT max(population) FROM country;
SELECT * FROM country ORDER BY population DESC LIMIT 1;
-- min() - liefert den kleinsten Wert einer Spalte 
SELECT min(population) FROM country;
-- sum() - liefert die Summe einer ausgewählten Spalte 
SELECT sum(population) FROM country;
-- avg() - liefert den Durchschnittswert eine Spalte 
SELECT avg(lifeexpectancy) FROM country;
-- rand() - liefert einen Zufallswert im Bereich von 0 bis kleiner 1
SELECT rand();
-- Liefert einen zufälligen Datensatz zurück
SELECT * FROM country ORDER BY rand() LIMIT 1;

-- Weitere MySQL-Funktionen:
-- https://dev.mysql.com/doc/refman/8.4/en/functions.htm

-- GROUP BY 
SELECT countrycode, count(*) AS Anzahl_Staedte
FROM city
GROUP BY countrycode;

-- Einschränkung mit Having
SELECT countrycode, count(*) AS Anzahl_Staedte
FROM city
GROUP BY countrycode
HAVING count(*) >= 10;

-- Durchschnittliche Bevölkerkungsgröße nach Kontinent 
SELECT continent, avg(population)
from country
group by continent;

-- Anzahl der Länder je Regierungsrefom, mit mindestens 10 Ländern
SELECT governmentform as Regierungsform, COUNT(*) AS Länder
FROM country
GROUP BY governmentform
HAVING COUNT(*) >= 10
ORDER BY Länder DESC;

-- Tabelle Kunden (in Datenbank kunden)
-- KundenID INT AUTO_INCREMENT PRIMARY KEY 
-- Name VARCHAR(100)

CREATE TABLE Kunden (
	KundenID INT(11) AUTO_INCREMENT,
	Name VARCHAR(100),
	PRIMARY KEY (KundenID)
);

-- Tabelle Bestellungen (in Datenbank kunden)
-- BestellungID INT AUTO_INCREMENT PRIMARY KEY 
-- KundenID INT (FOREIGN KEY)
-- Artikel VARCHAR(100)

CREATE TABLE Bestellungen (
	BestellungID INT(11) AUTO_INCREMENT,
	KundenID INT(11),
	Artikel VARCHAR(100),
	FOREIGN KEY (KundenID) REFERENCES Kunden(KundenID),
	PRIMARY KEY (BestellungID)
); 

-- Datensätze für Tabelle Kunden 
-- 1 - Anna
-- 2 - Ben 
-- 3 - Peter
INSERT INTO Kunden VALUES (1, 'Anna');
INSERT INTO Kunden VALUES (2, 'Ben');
INSERT INTO Kunden VALUES (3, 'Peter');

INSERT INTO Kunden VALUES (NULL, 'Anna');
INSERT INTO Kunden VALUES (NULL, 'Ben');
INSERT INTO Kunden VALUES (NULL, 'Peter');

INSERT INTO Kunden (name) VALUES ('Anna');
INSERT INTO Kunden (name) VALUES ('Ben');
INSERT INTO Kunden (name) VALUES ('Peter');

INSERT INTO Kunden VALUES (1, 'Anna'),(2, 'Ben'),(3, 'Peter'); 	

-- Datensätze für Tabelle Bestellungen
-- 1 - 2 - Buch 
-- 2 - 1 - Tasche 
-- 3 - 2 - Stift 


-- ################ SAKILA ######################

-- INNER JOIN
-- In welchen Filmen hat der Schauspieler "ED CHASE" mitgespielt?
-- Benötigte Tabellen: actor, film_actor, film 

SELECT film.title
FROM actor
JOIN film_actor ON actor.actor_id = film_actor.actor_id
JOIN film ON film_actor.film_id = film.film_id
WHERE actor.first_name = "ED"
AND actor.last_name = "CHASE";

-- Welche Schauspieler haben mitgespielt im Film "AGENT TRUMAN"?
-- Benötigte Tabellen: film, film_actor, actor

SELECT actor.first_name, actor.last_name, film.title 
FROM film 
JOIN film_actor ON film.film_id = film_actor.film_id
JOIN actor ON film_actor.actor_id = actor.actor_id
WHERE film.title = 'AGENT TRUMAN';

-- In welcher Kategorie findet sich der Film "ALICE FANTASIA"?
-- Benötigte Tabellen: film, film_category, category 
SELECT category.name 
FROM film 
JOIN film_category ON film.film_id = film_category.film_id 
JOIN category ON film_category.category_id = category.category_id
WHERE film.title = 'ALICE FANTASIA';

-- Welche Filme befinden sich in der Kategorie "Drama"?
-- Benötigte Tabellen: category, film_category, film 
SELECT film.title 
FROM category 
JOIN film_category ON category.category_id = film_category.category_id 
JOIN film ON film_category.film_id = film.film_id 
WHERE category.name = 'DRAMA';

-- Spalten-Alias 
SELECT film.title AS Filmtitel
FROM category 
JOIN film_category ON category.category_id = film_category.category_id 
JOIN film ON film_category.film_id = film.film_id 
WHERE category.name = 'DRAMA';

-- Tabellen-Alias 
SELECT f.title 
FROM category AS c 
JOIN film_category AS fc ON c.category_id = fc.category_id 
JOIN film AS f ON fc.film_id = f.film_id 
WHERE c.name = 'DRAMA';

-- Welche Schauspieler haben mitgespielt im Film "CHILL LUCK"?
-- Nutzen Sie den Tabellen-Alias und den Spalten-Alias
SELECT actor.first_name, actor.last_name, film.title 
FROM film 
JOIN film_actor ON film.film_id = film_actor.film_id
JOIN actor ON film_actor.actor_id = actor.actor_id
WHERE film.title = 'CHILL LUCK';

SELECT actor.first_name AS Vorname, actor.last_name AS Nachname, film.title  AS Filmtitel
FROM film 
JOIN film_actor ON film.film_id = film_actor.film_id
JOIN actor ON film_actor.actor_id = actor.actor_id
WHERE film.title = 'CHILL LUCK';

SELECT a.first_name AS Vorname, a.last_name AS Nachname, f.title  AS Filmtitel
FROM film AS f 
JOIN film_actor AS fa ON f.film_id = fa.film_id
JOIN actor AS a ON fa.actor_id = a.actor_id
WHERE f.title = 'CHILL LUCK';

-- ################# kunden #########################

-- Datensatz einfügen 
INSERT INTO login (benutzer,passwort) VALUES ('susi', 'bekannt');
INSERT INTO login VALUES (NULL, 'peter', 'geheim');

-- Datensatz aktualisieren 
UPDATE login SET passwort='neu' WHERE benutzer='peter';
UPDATE login SET passwort='neu', benutzer='peter2' WHERE benutzer='peter';

-- Datensatz löschen 
DELETE FROM login WHERE benutzer='peter';

-- ########## TRANSAKTION ################
-- Eine Transaktion ist in Datenbanken eine logische Einheit, die aus einer 
-- oder mehreren Operationen bestehen kann und als untrennbares Ganzes ausgeführt wird. 

-- ACID
-- A -> Atomicity (Atomarität) 
-- C -> Consistency (Konsistenz)
-- I -> Isolation (Isolation)
-- D -> Durability (Dauerhaftigkeit)

BEGIN; 
COMMIT;
ROLLBACK;


-- Prepared Statement 
PREPARE stmt1 FROM 'INSERT INTO login VALUES (null,?,?)';
SET @benutzer = 'anton';
SET @passwort = 'pwd';
EXECUTE stmt1 USING @benutzer, @passwort;

-- Ein Prepared Stament (vorbereitest SQL-Statement) ist ein Konzept in 
-- Datenbanksystemen, bei dem eine SQL-Anweisung mit Platzhaltern einmal 
-- an die Datenbank gesendet, dort vorbereitet und anschließend mehrfach 
-- mit unterschiedlichen Werten ausgeführt werden kann.

-- Vorteile:
-- Wirksamer Schutz gegen SQL-Injections 
-- Erhöhte Perfomance möglich
  