-- SQL-Übungen

-- Verwenden Sie die MySQL-Übungsdatenbank sakila. Geben Sie berechneten Spalten aussagekräftige Namen
-- Hinweis: Die Funktion DATE() gibt in MySQL nur das Datum eines Datums- und Zeitwerts zurück. 

-- 1) Filme je Altersfreigabe. Ermitteln Sie, wie viele Filme es je Altersfreigabe (rating) gibt. Geben Sie die Altersfreigabe und die Anzahl der Filme aus. Die häufigste Altersfreigabe soll zuerst erscheinen.

SELECT film.rating, count(film.rating) 
FROM film
GROUP BY film.rating
ORDER BY count(film.rating) DESC;

SELECT rating as Altersfreigabe, count(*) as Anzahl_der_Filme
from Film
group by rating
ORDER BY Anzahl_der_Filme DESC;
 
-- 2) Umsatz je Mitarbeiter. Berechnen Sie anhand der Tabelle payment, welchen Gesamtbetrag jeder Mitarbeiter entgegengenommen hat. Geben Sie die Mitarbeiter-ID und den Gesamtbetrag aus.
SELECT staff_id, sum(amount) as Gesamtbetrag
from payment
GROUP BY staff_id;

-- 3) Filmlänge je Leihgebühr. Berechnen Sie für jede Leihgebühr (rental_rate) die durchschnittliche Filmlänge in Minuten. Sortieren Sie nach aufsteigender Leihgebühr.
SELECT rental_rate AS Ausleihgebühr, avg(length) AS durchschnitt_minuten 
FROM film
GROUP BY rental_rate
ORDER BY rental_rate;

-- 4) Ausleihen je Filiale und Film? Die Filialleitung möchte zunächst den Bestand auswerten. Ermitteln Sie für jede in inventory vorhandene Kombination aus Filial-ID und Film-ID die Anzahl der Exemplare. Sortieren Sie zuerst nach Filial-ID und innerhalb jeder Filiale nach absteigender Exemplarzahl.
SELECT store_id, film_id, count(*) as anzahl_exemplare
from inventory
GROUP BY store_id, film_id
ORDER BY store_id asc, anzahl_exemplare DESC;
-- 5) Kunden mit vielen Ausleihen. Ermitteln Sie die Kunden, die mindestens 35 Ausleihen getätigt haben. Geben Sie Kunden-ID und Anzahl der Ausleihen aus. Beginnen Sie mit dem Kunden mit den meisten Ausleihen.
SELECT customer.customer_id, customer.first_name AS Vorname, customer.last_name AS Nachname, count(*) 
FROM customer
JOIN rental ON rental.customer_id = customer.customer_id
GROUP BY customer.customer_id
HAVING count(customer.customer_id) > 34
ORDER BY count(customer.customer_id) DESC;

SELECT customer_id, count(*) as anzahl_ausleihen
from rental
GROUP BY customer_id
HAVING count(*) >= 35
ORDER BY anzahl_ausleihen DESC;

-- 6) Kunden mit hohem Gesamtumsatz. Welche Kunden haben insgesamt mehr als 150,00 bezahlt? Geben Sie Kunden-ID und Gesamtbetrag aus. Sortieren Sie nach absteigendem Gesamtbetrag.
SELECT customer_id, sum(amount) AS Gesamtbetrag 
FROM payment
GROUP BY customer_id
HAVING sum(amount) > 150
ORDER BY Gesamtbetrag DESC;

-- 7) Häufig vertretene Nachnamen. Welche Nachnamen kommen bei mindestens drei Schauspielern vor? Geben Sie jeden dieser Nachnamen einmal zusammen mit der Anzahl der Schauspieler aus.
SELECT last_name AS nachname, COUNT(*) AS anzahl_schauspieler
FROM actor
GROUP BY last_name
HAVING COUNT(*) >= 3;


-- ROUND(4.123,1)
-- 8) Altersfreigaben mit langen Filmen. Bei welchen Altersfreigaben liegt die durchschnittliche Filmlänge über 115 Minuten? Verwenden Sie für die Auswahl den ungerundeten Durchschnitt. Runden Sie erst für die Ausgabe auf eine Nachkommastelle.
SELECT rating, ROUND(avg(length), 1) as durchschnittlich_länge
from film
group by rating
HAVING avg(length) > 115
ORDER BY durchschnittliche_länge DESC;

-- 9) Ausleihstarke Tage im Juli 2005. Ermitteln Sie für Juli 2005 alle Kalendertage mit mindestens 300 Ausleihen. Geben Sie Datum und Anzahl chronologisch aus. Beachten Sie, dass rental_date auch eine Uhrzeit enthält.
SELECT date(rental_date) AS date, count(date(rental_date)) 
FROM rental
WHERE  date(rental_date) >= "2005-07-01" 
	&& date(rental_date) <  "2005-08-01"
GROUP BY date
HAVING count(date(rental_date)) >= 300
ORDER BY date;


-- 10) Tage mit vielen unterschiedlichen Kunden. An welchen Kalendertagen haben mindestens 200 unterschiedliche Kunden etwas ausgeliehen? Ein Kunde, der am selben Tag drei Filme ausleiht, zählt für diesen Tag einmal. Geben Sie Datum und Kundenzahl aus.
SELECT date(rental_date) as date, count(DISTINCT customer_id) 
FROM rental
GROUP BY date
HAVING count(DISTINCT customer_id) >= 200;

-- 11) Filme mit großem Bestand. Welche Filme sind über alle Filialen hinweg mit mindestens sieben Exemplaren im Bestand? Geben Sie Film-ID, Filmtitel und Exemplarzahl aus. Verwenden Sie film und inventory.
SELECT f.film_id,
       f.title,
       count(*) as anzahl_exemplare
from film AS f
join inventory AS i
  ON f.film_id = i.film_id
GROUP by f.film_id, f.title
HAVING COUNT(*) >= 7
ORDER BY anzahl_exemplare DESC, f.film_id asc;

-- 12) Kunden mit Namen und Gesamtumsatz. Die Buchhaltung benötigt eine Liste aller Kunden, die insgesamt mehr als 180,00 bezahlt haben. Geben Sie Kunden-ID, Vorname, Nachname und Gesamtbetrag aus. Der höchste Gesamtbetrag soll zuerst erscheinen. Verwenden Sie customer und payment.
SELECT customer.customer_id AS ID, customer.first_name AS Vorname, customer.last_name AS Nachname, sum(payment.amount) 
FROM customer
JOIN payment ON payment.customer_id = customer.customer_id
GROUP BY ID
HAVING sum(payment.amount) > 180
ORDER BY sum(payment.amount) DESC;

SELECT c.customer_id,
       c.first_name,
       c.last_name,
       sum(p.amount) as gesamtbetrag
from customer as c
join payment as p
  on c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING sum(p.amount) > 180
ORDER BY gesamtbetrag DESC;