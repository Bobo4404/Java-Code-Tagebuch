-- SQL-Übungen

-- Verwenden Sie die MySQL-Übungsdatenbank sakila. Geben Sie berechneten Spalten aussagekräftige Namen
-- Hinweis: Die Funktion DATE() gibt in MySQL nur das Datum eines Datums- und Zeitwerts zurück. 

-- 1) Filme je Altersfreigabe. Ermitteln Sie, wie viele Filme es je Altersfreigabe (rating) gibt. Geben Sie die Altersfreigabe und die Anzahl der Filme aus. Die häufigste Altersfreigabe soll zuerst erscheinen.

-- 2) Umsatz je Mitarbeiter. Berechnen Sie anhand der Tabelle payment, welchen Gesamtbetrag jeder Mitarbeiter entgegengenommen hat. Geben Sie die Mitarbeiter-ID und den Gesamtbetrag aus.

-- 3) Filmlänge je Leihgebühr. Berechnen Sie für jede Leihgebühr (rental_rate) die durchschnittliche Filmlänge in Minuten. Sortieren Sie nach aufsteigender Leihgebühr.

-- 4) Ausleihen je Filiale und Film? Die Filialleitung möchte zunächst den Bestand auswerten. Ermitteln Sie für jede in inventory vorhandene Kombination aus Filial-ID und Film-ID die Anzahl der Exemplare. Sortieren Sie zuerst nach Filial-ID und innerhalb jeder Filiale nach absteigender Exemplarzahl.

-- 5) Kunden mit vielen Ausleihen. Ermitteln Sie die Kunden, die mindestens 35 Ausleihen getätigt haben. Geben Sie Kunden-ID und Anzahl der Ausleihen aus. Beginnen Sie mit dem Kunden mit den meisten Ausleihen.

-- 6) Kunden mit hohem Gesamtumsatz. Welche Kunden haben insgesamt mehr als 150,00 bezahlt? Geben Sie Kunden-ID und Gesamtbetrag aus. Sortieren Sie nach absteigendem Gesamtbetrag.

-- 7) Häufig vertretene Nachnamen. Welche Nachnamen kommen bei mindestens drei Schauspielern vor? Geben Sie jeden dieser Nachnamen einmal zusammen mit der Anzahl der Schauspieler aus.

-- 8) Altersfreigaben mit langen Filmen. Bei welchen Altersfreigaben liegt die durchschnittliche Filmlänge über 115 Minuten? Verwenden Sie für die Auswahl den ungerundeten Durchschnitt. Runden Sie erst für die Ausgabe auf eine Nachkommastelle.

-- 9) Ausleihstarke Tage im Juli 2005. Ermitteln Sie für Juli 2005 alle Kalendertage mit mindestens 300 Ausleihen. Geben Sie Datum und Anzahl chronologisch aus. Beachten Sie, dass rental_date auch eine Uhrzeit enthält.

-- 10) Tage mit vielen unterschiedlichen Kunden. An welchen Kalendertagen haben mindestens 200 unterschiedliche Kunden etwas ausgeliehen? Ein Kunde, der am selben Tag drei Filme ausleiht, zählt für diesen Tag einmal. Geben Sie Datum und Kundenzahl aus.

-- 11) Filme mit großem Bestand. Welche Filme sind über alle Filialen hinweg mit mindestens sieben Exemplaren im Bestand? Geben Sie Film-ID, Filmtitel und Exemplarzahl aus. Verwenden Sie film und inventory.

-- 12) Kunden mit Namen und Gesamtumsatz. Die Buchhaltung benötigt eine Liste aller Kunden, die insgesamt mehr als 180,00 bezahlt haben. Geben Sie Kunden-ID, Vorname, Nachname und Gesamtbetrag aus. Der höchste Gesamtbetrag soll zuerst erscheinen. Verwenden Sie customer und payment.
