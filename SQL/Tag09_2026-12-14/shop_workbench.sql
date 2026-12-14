-- =====================================================================
-- Onlineshop (Auftrag: shop_auftrag.txt)
-- Schreibweise wie im Dozenten-Modell (idTabelle, Tabelle_idTabelle,
-- Zwischentabellen Tabelle_has_Tabelle)
-- Workbench-Import: File -> Import -> Reverse Engineer MySQL Create Script
--
-- Bewusst NICHT in der Datenbank:
--   * Warenkorb      -> liegt laut Auftrag in der Session
--   * Versandkosten  -> gibt es nicht
--   * Zahlungsart    -> nur Vorkasse, deshalb keine eigene Tabelle
--   * Land / Firma   -> nur Deutschland, nur Privatpersonen
-- =====================================================================

DROP SCHEMA IF EXISTS Shop;
CREATE SCHEMA Shop DEFAULT CHARACTER SET utf8mb4;
USE Shop;

-- ---------------------------------------------------------------------
-- Kategorie: wird auf der Startseite als Menü angezeigt
-- ---------------------------------------------------------------------
CREATE TABLE Kategorie (
  idKategorie INT NOT NULL AUTO_INCREMENT,
  Name        VARCHAR(45) NOT NULL,
  PRIMARY KEY (idKategorie),
  UNIQUE KEY uq_Kategorie_Name (Name)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Artikel: gehört zu genau einer Kategorie (1:n)
-- Preis = Nettopreis; die MwSt (19 %) wird bei Rechnung/Anzeige aufgeschlagen.
-- Bild = Dateiname/Pfad des Bildes, das Bild selbst liegt im Webordner.
-- ---------------------------------------------------------------------
CREATE TABLE Artikel (
  idArtikel             INT NOT NULL AUTO_INCREMENT,
  Artikelnummer         VARCHAR(20)  NOT NULL,
  Name                  VARCHAR(45)  NOT NULL,
  Beschreibung          TEXT         NULL,
  Bild                  VARCHAR(255) NULL,
  Preis                 DECIMAL(8,2) NOT NULL,
  Kategorie_idKategorie INT NOT NULL,
  PRIMARY KEY (idArtikel),
  UNIQUE KEY uq_Artikel_Artikelnummer (Artikelnummer),
  CONSTRAINT fk_Artikel_Kategorie FOREIGN KEY (Kategorie_idKategorie) REFERENCES Kategorie (idKategorie),
  CONSTRAINT chk_Artikel_Preis CHECK (Preis >= 0)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Kunde: Registrierung und Login (E-Mail + Passwort-Hash),
-- Rechnungsadresse, nur Privatpersonen in Deutschland (PLZ 5-stellig)
-- ---------------------------------------------------------------------
CREATE TABLE Kunde (
  idKunde        INT NOT NULL AUTO_INCREMENT,
  Anrede         VARCHAR(10)  NULL,
  Vorname        VARCHAR(45)  NOT NULL,
  Nachname       VARCHAR(45)  NOT NULL,
  Email          VARCHAR(100) NOT NULL,
  Passwort_Hash  VARCHAR(255) NOT NULL,
  Strasse        VARCHAR(45)  NOT NULL,
  Hausnummer     VARCHAR(10)  NOT NULL,
  PLZ            CHAR(5)      NOT NULL,
  Ort            VARCHAR(45)  NOT NULL,
  Telefon        VARCHAR(30)  NULL,
  Registriert_am DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (idKunde),
  UNIQUE KEY uq_Kunde_Email (Email)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Lieferadresse: der Kunde kann bei jeder Bestellung eine neue angeben
-- ---------------------------------------------------------------------
CREATE TABLE Lieferadresse (
  idLieferadresse INT NOT NULL AUTO_INCREMENT,
  Kunde_idKunde   INT NOT NULL,
  Vorname         VARCHAR(45) NOT NULL,
  Nachname        VARCHAR(45) NOT NULL,
  Strasse         VARCHAR(45) NOT NULL,
  Hausnummer      VARCHAR(10) NOT NULL,
  PLZ             CHAR(5)     NOT NULL,
  Ort             VARCHAR(45) NOT NULL,
  PRIMARY KEY (idLieferadresse),
  CONSTRAINT fk_Lieferadresse_Kunde FOREIGN KEY (Kunde_idKunde) REFERENCES Kunde (idKunde)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Bestellung: gehört zu einem Kunden; Lieferadresse NULL = an die
-- Kundenadresse liefern. Vorkasse: erst nach Zahlungseingang versenden.
-- ---------------------------------------------------------------------
CREATE TABLE Bestellung (
  idBestellung                  INT NOT NULL AUTO_INCREMENT,
  Kunde_idKunde                 INT NOT NULL,
  Lieferadresse_idLieferadresse INT NULL,
  Bestelldatum                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  Status                        ENUM('offen', 'bezahlt', 'versendet', 'storniert') NOT NULL DEFAULT 'offen',
  Zahlungseingang               DATE NULL,
  PRIMARY KEY (idBestellung),
  CONSTRAINT fk_Bestellung_Kunde         FOREIGN KEY (Kunde_idKunde)                 REFERENCES Kunde (idKunde),
  CONSTRAINT fk_Bestellung_Lieferadresse FOREIGN KEY (Lieferadresse_idLieferadresse) REFERENCES Lieferadresse (idLieferadresse)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Bestellpositionen (m:n zwischen Bestellung und Artikel).
-- Einzelpreis = Nettopreis zum Zeitpunkt der Bestellung, damit alte
-- Rechnungen stimmen, auch wenn sich der Artikelpreis später ändert.
-- ---------------------------------------------------------------------
CREATE TABLE Bestellung_has_Artikel (
  Bestellung_idBestellung INT NOT NULL,
  Artikel_idArtikel       INT NOT NULL,
  Menge                   SMALLINT UNSIGNED NOT NULL,
  Einzelpreis             DECIMAL(8,2) NOT NULL,
  PRIMARY KEY (Bestellung_idBestellung, Artikel_idArtikel),
  CONSTRAINT fk_Bestellung_has_Artikel_Bestellung FOREIGN KEY (Bestellung_idBestellung) REFERENCES Bestellung (idBestellung),
  CONSTRAINT fk_Bestellung_has_Artikel_Artikel    FOREIGN KEY (Artikel_idArtikel)       REFERENCES Artikel (idArtikel),
  CONSTRAINT chk_Menge CHECK (Menge > 0)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Rechnung: genau eine pro Bestellung (1:1 über UNIQUE).
-- Die Rechnungsadresse wird beim Erstellen festgehalten, weil der Kunde
-- seine Daten später ändern darf, die Rechnung aber gleich bleiben muss.
-- ---------------------------------------------------------------------
CREATE TABLE Rechnung (
  idRechnung              INT NOT NULL AUTO_INCREMENT,
  Bestellung_idBestellung INT NOT NULL,
  Rechnungsnummer         VARCHAR(20)  NOT NULL,
  Rechnungsdatum          DATE         NOT NULL,
  MwSt_Satz               DECIMAL(4,2) NOT NULL DEFAULT 19.00,
  Name                    VARCHAR(91)  NOT NULL,
  Strasse                 VARCHAR(45)  NOT NULL,
  Hausnummer              VARCHAR(10)  NOT NULL,
  PLZ                     CHAR(5)      NOT NULL,
  Ort                     VARCHAR(45)  NOT NULL,
  PRIMARY KEY (idRechnung),
  UNIQUE KEY uq_Rechnung_Bestellung (Bestellung_idBestellung),
  UNIQUE KEY uq_Rechnung_Nummer (Rechnungsnummer),
  CONSTRAINT fk_Rechnung_Bestellung FOREIGN KEY (Bestellung_idBestellung) REFERENCES Bestellung (idBestellung)
) ENGINE=InnoDB;

-- =====================================================================
-- Testdaten
-- =====================================================================
INSERT INTO Kategorie (Name) VALUES ('Tee'), ('Kaffee'), ('Zubehör');

INSERT INTO Artikel (Artikelnummer, Name, Beschreibung, Bild, Preis, Kategorie_idKategorie) VALUES
 ('T-1001', 'Grüner Tee Sencha',    'Japanischer Grüntee, 100 g',        'bilder/sencha.jpg',    5.00, 1),
 ('T-1002', 'Earl Grey',            'Schwarztee mit Bergamotte, 100 g',  'bilder/earlgrey.jpg',  4.20, 1),
 ('K-2001', 'Espresso Bohnen',      'Röstung dunkel, 500 g',              'bilder/espresso.jpg', 10.00, 2),
 ('Z-3001', 'Teekanne Glas 1 l',    'Hitzebeständiges Glas mit Sieb',     'bilder/kanne.jpg',    20.00, 3);

-- Passwörter nur als Hash speichern (hier Beispielwerte)
INSERT INTO Kunde (Anrede, Vorname, Nachname, Email, Passwort_Hash, Strasse, Hausnummer, PLZ, Ort) VALUES
 ('Frau', 'Anna', 'Schmidt', 'anna.schmidt@example.de', '$2y$10$beispielhashAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA', 'Lindenweg', '4', '50667', 'Köln'),
 ('Herr', 'Tom',  'Becker',  'tom.becker@example.de',   '$2y$10$beispielhashBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB', 'Ringstraße', '12a', '40210', 'Düsseldorf');

-- Anna lässt die zweite Bestellung an ihre Arbeitskollegin liefern
INSERT INTO Lieferadresse (Kunde_idKunde, Vorname, Nachname, Strasse, Hausnummer, PLZ, Ort) VALUES
 (1, 'Maria', 'Klein', 'Hauptstraße', '1', '53111', 'Bonn');

INSERT INTO Bestellung (Kunde_idKunde, Lieferadresse_idLieferadresse, Bestelldatum, Status, Zahlungseingang) VALUES
 (1, NULL, '2026-12-01 10:15:00', 'versendet', '2026-12-02'),
 (1, 1,    '2026-12-10 18:40:00', 'offen',     NULL),
 (2, NULL, '2026-12-11 09:05:00', 'bezahlt',   '2026-12-12');

INSERT INTO Bestellung_has_Artikel VALUES
 (1, 1, 2,  5.00),
 (1, 4, 1, 20.00),
 (2, 3, 3, 10.00),
 (3, 2, 1,  4.20),
 (3, 3, 1, 10.00);

INSERT INTO Rechnung (Bestellung_idBestellung, Rechnungsnummer, Rechnungsdatum, Name, Strasse, Hausnummer, PLZ, Ort) VALUES
 (1, 'RE-2026-0001', '2026-12-01', 'Anna Schmidt', 'Lindenweg',  '4',   '50667', 'Köln'),
 (2, 'RE-2026-0002', '2026-12-10', 'Anna Schmidt', 'Lindenweg',  '4',   '50667', 'Köln'),
 (3, 'RE-2026-0003', '2026-12-11', 'Tom Becker',   'Ringstraße', '12a', '40210', 'Düsseldorf');

-- =====================================================================
-- Beispielabfragen für die Webseiten
-- =====================================================================
-- Startseite: Menü mit allen Kategorien
SELECT idKategorie, Name FROM Kategorie ORDER BY Name;

-- Klick auf eine Kategorie: Artikel mit Bruttopreis (19 % MwSt)
SELECT a.Artikelnummer, a.Name, a.Beschreibung, a.Bild,
       a.Preis AS Netto, ROUND(a.Preis * 1.19, 2) AS Brutto
FROM Artikel a
JOIN Kategorie k ON k.idKategorie = a.Kategorie_idKategorie
WHERE k.Name = 'Tee'
ORDER BY a.Name;

-- Login: Kunde zur E-Mail holen (Passwort wird in PHP mit password_verify geprüft)
SELECT idKunde, Vorname, Passwort_Hash FROM Kunde WHERE Email = 'anna.schmidt@example.de';

-- Benutzerbereich: alle bisherigen Bestellungen von Kunde 1 inkl. Rechnung
SELECT b.idBestellung, b.Bestelldatum, b.Status, r.Rechnungsnummer,
       COALESCE(CONCAT(la.Vorname, ' ', la.Nachname, ', ', la.Ort), 'an Kundenadresse') AS Lieferung,
       SUM(p.Menge * p.Einzelpreis)                                    AS Netto,
       ROUND(SUM(p.Menge * p.Einzelpreis) * r.MwSt_Satz / 100, 2)      AS MwSt,
       ROUND(SUM(p.Menge * p.Einzelpreis) * (1 + r.MwSt_Satz / 100), 2) AS Brutto
FROM Bestellung b
JOIN Bestellung_has_Artikel p ON p.Bestellung_idBestellung = b.idBestellung
JOIN Rechnung r               ON r.Bestellung_idBestellung = b.idBestellung
LEFT JOIN Lieferadresse la    ON la.idLieferadresse = b.Lieferadresse_idLieferadresse
WHERE b.Kunde_idKunde = 1
GROUP BY b.idBestellung, b.Bestelldatum, b.Status, r.Rechnungsnummer, Lieferung, r.MwSt_Satz
ORDER BY b.Bestelldatum DESC;

-- Rechnungspositionen einer Rechnung
SELECT a.Artikelnummer, a.Name, p.Menge, p.Einzelpreis,
       p.Menge * p.Einzelpreis AS Gesamt_netto
FROM Bestellung_has_Artikel p
JOIN Artikel a  ON a.idArtikel = p.Artikel_idArtikel
JOIN Rechnung r ON r.Bestellung_idBestellung = p.Bestellung_idBestellung
WHERE r.Rechnungsnummer = 'RE-2026-0001';
