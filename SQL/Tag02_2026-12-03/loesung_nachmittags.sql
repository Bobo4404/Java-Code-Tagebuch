-- Alle nachfolgenden SQL-Aufgaben beziehen sich auf die sakila-Datenbank, Tabelle film

-- a) Alle Filme auswählen, die eine Ausleihgebühr (rental_rate) von 0.99 - 2.99 haben und 
-- mit dem Buchstaben B beginnen.
SELECT title, rental_rate
FROM Film
WHERE title LIKE ('b%') 
AND rental_rate BETWEEN 0.99 AND 2.99
ORDER BY rental_rate ASC;

-- b) Alle Filme mit einer Länge von 40 bis 60 Minuten. Sortiert nach der Filmlänge (length) aufsteigend.
SELECT title, length
FROM Film
WHERE length between 40 and 60
ORDER BY length ASC;
-- c) Welche Filme besitzen das Special Feature "Trailers"?
SELECT title, special_features
FROM Film
WHERE special_features 
LIKE ('%Trailers%');
-- d) Welche Filme haben eine Länge von 20 bis 50 Minuten und haben eine Ausleihgebühr von genau 4.99? 
-- Sortieren Sie die Ausgabe nach der Filmlänge aufsteigend
SELECT title, length, rental_rate
FROM film
WHERE length BETWEEN 20 AND 50
  AND rental_rate = 4.99
ORDER BY length;
-- e) Welche 15 Filme haben die höchste Ausleihgebühr (rental_rate)?
SELECT rental_rate, title
FROM Film
ORDER BY rental_rate DESC
limit 15;
-- f) Wie hoch ist die durchschnittliche Leihgebühr (rental_rate) aller Filme?
SELECT AVG(rental_rate) as avg_rental_rate
FROM Film;
-- g) Einen zufälligen Filmtitel auswählen.
SELECT title
From Film
ORDER BY rand()
limit 1;

-- Sakila-Aufgaben mit Join (unterschiedliche Tabellen)
-- a) Welche Schauspieler haben mitgespielt in dem Film "ACE GOLDFINGER"?
SELECT a.first_name, a.last_name, f.title
FROM Film as f
Join film_actor as fa on f.film_id = fa.film_id
Join actor as a on a.actor_id = fa.actor_id
where f.title = 'ACE GOLDFINGER';
-- b) Welche Filme befinden sich in der Kategorie "Sci-Fi"? Nutzen Sie die Alias-Schreibweise!
SELECT f.title AS Filmtitel, c.name AS Kategorie
FROM category AS c
Join film_category as fc on c.category_id = fc.category_id
Join film as f on f.film_id = fc.film_id
WHERE c.name = 'Sci-Fi';
-- c) Welche Filme befinden sich merkwürdigerweise in der Kategorie Children,
--    obwohl Sie keine Altersfreigabe (rating = "NC-17") besitzen 
SELECT f.title
FROM film AS f
JOIN film_category AS fc ON f.film_id = fc.film_id
JOIN category AS c ON fc.category_id = c.category_id
WHERE c.name = 'Children'
AND f.rating = 'NC-17';
-- d) Wie viele Schauspieler haben mitgespielt in dem Film 'ALABAMA DEVIL'?
SELECT count(a.actor_id) AS Anzahl_Schauspieler, f.title
From Film as f
Join film_actor as fa on f.film_id = fa.film_id
Join actor AS a on a.actor_id = fa.actor_id
WHERE f.title = 'ALABAMA DEVIL';

SELECT count(fa.actor_id) AS Anzahl_Schauspieler
From Film as f
Join film_actor as fa on f.film_id = fa.film_id
WHERE f.title = 'ALABAMA DEVIL';
-- e) Welche Kunden (customer) aus Germany gibt es in der Datenbank?
SELECT cu.customer_id, cu.first_name, cu.last_name 
FROM customer AS cu
JOIN address AS a ON cu.address_id = a.address_id
JOIN city AS ci ON a.city_id = ci.city_id
JOIN country AS co ON ci.country_id = co.country_id
WHERE co.country = 'Germany';
-- f) Welche Schauspieler haben mitgespielt in einem Film der Kategorie "DRAMA"?
-- DISTINCT filtert doppelte Ergebniszeilen
SELECT DISTINCT a.actor_id, a.first_name, a.last_name
FROM actor AS a
JOIN film_actor AS fa ON a.actor_id = fa.actor_id
JOIN film AS f ON fa.film_id = f.film_id
JOIN film_category AS fc ON f.film_id = fc.film_id
JOIN category AS c ON fc.category_id = c.category_id
WHERE c.name = 'Drama';

