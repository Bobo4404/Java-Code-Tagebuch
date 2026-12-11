-- 1. Ausgabe einer Telefonliste aller Mitarbeiter, die im Freigehege arbeiten, mit TierpflegerID, Anrede, Vorname, Name und Telefon geordnet nach Name.
SELECT tp.TierpflegerID, tp.Anrede, tp.Vorname, tp.Name, tp.Telefon
FROM tierpfleger tp 
JOIN gehegebetreuung gb ON tp.TierpflegerID = gb.MitarbeiterID
JOIN gehege g ON gb.GehegeID = g.GehegeID
WHERE g.gehegename = 'Freigehege'
ORDER BY tp.Name;
 
-- 2. Die Tabelle Tierpfleger soll um die Emailadresse (email) erweitert werden.
ALTER TABLE tierpfleger 
DROP COLUMN email;

ALTER TABLE tierpfleger 
ADD COLUMN email VARCHAR(30);

-- 3. Der Zoo hat Neuzugänge: die Schimpansen Toto (männlich geb. 2000-11-27) und
-- Lola (Weiblich geb. 2001-03-11). Bringen Sie diese Tiere im Affenhaus unter
-- und sorgen Sie dafür, dass die Tiere um 9.00 Uhr und um 15.00 je ein kg Banane(n) bekommen.

-- Gattungsid (6)
SELECT gattungsid FROM gattung WHERE gattungsname = 'Schimpanse'; 
-- Gehegeid (1)
SELECT gehegeid FROM gehege WHERE gehegename = 'Affenhaus';

INSERT INTO tier (tierid, name, geschlecht, geburtsdatum, gattungsid, gehegeid) 
VALUES (NULL, 'Toto', 'm', '2000-11-27', 
	(SELECT gattungsid FROM gattung WHERE gattungsname = 'Schimpanse'), 
	(SELECT gehegeid FROM gehege WHERE gehegename = 'Affenhaus'));
INSERT INTO tier (tierid, name, geschlecht, geburtsdatum, gattungsid, gehegeid) 
VALUES (NULL, 'Lola', 'w', '2001-03-11', 
	(SELECT gattungsid FROM gattung WHERE gattungsname = 'Schimpanse'), 
	(SELECT gehegeid FROM gehege WHERE gehegename = 'Affenhaus'));
	
-- tierid 
SELECT tierid FROM tier WHERE name = 'Toto';
SELECT tierid FROM tier WHERE name = 'Lola';
-- futterid 
SELECT futterid FROM futter WHERE futtername = 'Banane';
	
INSERT INTO futterration (futterrationsid, tierid, futterid, menge, fuetterungszeit)
VALUES (NULL, 
	(SELECT tierid FROM tier WHERE name = 'Toto'), 
	(SELECT futterid FROM futter WHERE futtername = 'Banane'),
	 '1 kg', '09:00:00');
INSERT INTO futterration (futterrationsid, tierid, futterid, menge, fuetterungszeit)
VALUES (NULL, 
	(SELECT tierid FROM tier WHERE name = 'Toto'), 
	(SELECT futterid FROM futter WHERE futtername = 'Banane'),
	 '1 kg', '15:00:00');
INSERT INTO futterration (futterrationsid, tierid, futterid, menge, fuetterungszeit)
VALUES (NULL, 
	(SELECT tierid FROM tier WHERE name = 'Lola'), 
	(SELECT futterid FROM futter WHERE futtername = 'Banane'),
	 '1 kg', '09:00:00');
INSERT INTO futterration (futterrationsid, tierid, futterid, menge, fuetterungszeit)
VALUES (NULL, 
	(SELECT tierid FROM tier WHERE name = 'Lola'), 
	(SELECT futterid FROM futter WHERE futtername = 'Banane'),
	 '1 kg', '15:00:00');	 
	 

INSERT INTO TABLE Tier VALUES (null, "Toto", "m", "2000-11-27", (SELECT GattungsID FROM Gattung WHERE Gattungsname = "Schimpanse") , (SELECT GehegeID FROM gehege WHERE Gehegename = "Affenhaus"));
INSERT INTO TABLE Tier VALUES (null, "Lola", "w", "2001-03-11",(SELECT GattungsID FROM Gattung WHERE Gattungsname = "Schimpanse"), 
(SELECT GehegeID FROM gehege WHERE Gehegename = "Affenhaus"));

INSERT INTO TABLE futterration VALUES (null, (SELECT TierID FROM Tier WHERE Name ="Toto"), (SELECT FutterID FROM Futter WHERE Futtername = "Banane"),"1KG", "09:00:00" );
INSERT INTO TABLE futterration VALUES (null, (SELECT TierID FROM Tier WHERE Name ="Lola"), (SELECT FutterID FROM Futter WHERE Futtername = "Banane"),"1KG", "09:00:00" );
INSERT INTO TABLE futterration VALUES (null, (SELECT TierID FROM Tier WHERE Name ="Toto"), (SELECT FutterID FROM Futter WHERE Futtername = "Banane"),"1KG", "15:00:00" );
INSERT INTO TABLE futterration VALUES (null, (SELECT TierID FROM Tier WHERE Name ="Lola"), (SELECT FutterID FROM Futter WHERE Futtername = "Banane"),"1KG", "15:00:00" );

-- 4. Bestimmen Sie die Gehegenamen und die Anzahl der Tierpfleger, die in den einzelnen Gehegen arbeiten, geordnet nach Gehegename.
SELECT g.gehegename AS Gehege, count(gb.mitarbeiterid) AS Anzahl_Tierpfleger
FROM gehege AS g 
LEFT JOIN gehegebetreuung AS gb ON g.gehegeid = gb.gehegeid 
GROUP BY g.gehegename
ORDER BY g.gehegename;

-- 5. Bestimmen Sie alle Schimpansen mit TierID, Name, Geschlecht und Geburtsdatum, die im Affenhaus untergebracht sind.

SELECT t.TierID,
	   t.Name,
	   t.Geschlecht,
	   t.Geburtsdatum
from tier as t 
join gattung as ga 
  on t.gattungsID = ga.GattungsID
join gehege as ge 
  on t.gehegeID = ge.GehegeID
WHERE ga.Gattungsname = 'Schimpanse'
  AND ge.Gehegename = 'Affenhaus';

-- 6. Richten Sie ein Elefantenhaus ein.
INSERT INTO gehege (Gehegename)
VALUES ('Elefantenhaus');

INSERT INTO gehege (gehegeid, gehegename)
VALUES (NULL, 'Elefantenhaus');

INSERT INTO gehege
VALUES (NULL, 'Elefantenhaus');

-- 7. Welche Tiere sind im Affenhaus untergebracht (geordnet nach Gattung)?
Select tier.name, gattung.gattungsname 
FROM tier
JOIN gehege ON gehege.GehegeID = tier.GehegeID
JOIN gattung ON tier.GattungsID = gattung. GattungsID
WHERE gehege.gehegename = "Affenhaus"
ORDER BY gattung.gattungsname;

-- 8. Erstellen Sie einen Fütterungsplan für Toto den Schimpansen geordnet nach der Fütterungszeit. 
SELECT tier.name,
    futter.futtername,
    futterration.menge,
    futterration.fuetterungszeit
From tier
    JOIN futterration ON tier.tierid = futterration.tierid
    JOIN futter ON futterration.FutterID = futter.FutterID
WHERE tier.name = "Toto"
ORDER BY futterration.fuetterungszeit;

SELECT t.name as Tiername,
	   ga.gattungsname as Gattung,
	   fr.Fuetterungszeit,
	   f.Futtername as Futter,
	   fr.Menge
from tier as t 
join gattung as ga 
on t.gattungsID = ga.gattungsID
join futterration as fr 
on t.tierid = fr.TierID
join futter as f 
on fr.FutterID = f.FutterID
WHERE t.name = 'Toto'
and ga.gattungsname = 'Schimpanse'
order by fr.Fuetterungszeit asc;


SELECT tier.name, futter.futtername, futterration.Menge, futterration.Fuetterungszeit
FROM tier
JOIN Futterration ON futterration.tierid = tier.tierid
JOIN futter ON futterration.futterid = futter.FutterID
Where tier.name = 'Toto'
ORDER BY fuetterungszeit ASC;

-- 9. Welche Tiere im Zoo bekommen um 9 Uhr Bananen (mit TierID, Name und Gattungsname)?
SELECT futter.futtername, futterration.Fuetterungszeit, tier.tierid, tier.name, gattung.Gattungsname
From Futter
JOIN Futterration ON futterration.FutterID = futter.FutterID
JOIN Tier ON tier.tierID = futterration.tierID 
JOIN Gattung ON gattung.gattungsID = tier.GattungsID
Where futter.futtername = 'Banane' AND Futterration.fuetterungszeit = '09:00:00';

-- 10. Die Fortpflanzungsversuche mit Toto waren erfolglos. Deshalb wird Lola in den Nachbarzoo gebracht. Ändern Sie die Datenbank entsprechend (auch Fütterungsdaten entfernen)!
DELETE FROM futterration 
WHERE tierid = (SELECT tierid FROM tier WHERE name = 'Lola');

DELETE FROM tier 
WHERE name = 'Lola';

-- 11. Welche Tiere im Zoo werden mehr als einmal am Tag gefüttert?
SELECT t.TierID, t.Name, COUNT(DISTINCT fr.Fuetterungszeit) AS Anzahl_Fuetterungen
FROM tier AS t
JOIN futterration AS fr ON t.TierID = fr.TierID
GROUP BY t.TierID, t.Name
HAVING COUNT(DISTINCT fr.Fuetterungszeit) > 1
ORDER BY t.Name;

-- 12. Neuer Mitarbeiter Karl Zeller (45430 Bergheim, Oststrasse 10, Tel. 0290-4711)
--     für Affenhaus und Freigehege.
INSERT INTO tierpfleger (Anrede, Name, Vorname, Strasse, PLZ, Ort, Telefon)
VALUES ('Herr', 'Zeller', 'Karl', 'Oststrasse 10', '45430', 'Bergheim', '0290-4711');
-- In zoo-data.sql stehen die Zeilen MitarbeiterID 5 -> Affenhaus und 5 -> Freigehege
-- schon drin; Karl Zeller bekommt per AUTO_INCREMENT die ID 5. Fehlen sie, zusätzlich:
-- INSERT INTO gehegebetreuung (MitarbeiterID, GehegeID)
-- VALUES ((SELECT TierpflegerID FROM tierpfleger WHERE Name = 'Zeller' AND Vorname = 'Karl'),
--         (SELECT GehegeID FROM gehege WHERE Gehegename = 'Affenhaus')),
--        ((SELECT TierpflegerID FROM tierpfleger WHERE Name = 'Zeller' AND Vorname = 'Karl'),
--         (SELECT GehegeID FROM gehege WHERE Gehegename = 'Freigehege'));

-- 13. Eselbaby Eisbein (weiblich), geboren am 28.11.2007 im Streichelzoo.
INSERT INTO tier (Name, Geschlecht, Geburtsdatum, GattungsID, GehegeID)
VALUES ('Eisbein', 'w', '2007-11-28',
        (SELECT GattungsID FROM gattung WHERE Gattungsname = 'Esel'),
        (SELECT GehegeID FROM gehege WHERE Gehegename = 'Streichelzoo'));
