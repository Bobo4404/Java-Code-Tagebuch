-- =====================================================================
-- Fußball-Meisterschaft (Schweizerischer Fußballverband)
-- Datenbank-Diagramm als SQL-Skript (Workbench-Import:
-- File -> Import -> Reverse Engineer MySQL Create Script)
-- =====================================================================

DROP SCHEMA IF EXISTS Fussball;
CREATE SCHEMA Fussball DEFAULT CHARACTER SET utf8mb4;
USE Fussball;

-- ---------------------------------------------------------------------
-- Mannschaft: eindeutiger Name, Ort, Heimstadion, Kontaktadresse
-- ---------------------------------------------------------------------
CREATE TABLE Mannschaft (
  Mannschaft_id   INT NOT NULL AUTO_INCREMENT,
  name            VARCHAR(60)  NOT NULL,
  ort             VARCHAR(60)  NOT NULL,
  stadion         VARCHAR(80)  NOT NULL,
  kontaktadresse  VARCHAR(150) NOT NULL,
  PRIMARY KEY (Mannschaft_id),
  UNIQUE KEY uq_mannschaft_name (name)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Aufgabe (Torwart, Verteidiger, Mittelfeld, Stürmer ...)
-- ---------------------------------------------------------------------
CREATE TABLE Aufgabe (
  Aufgabe_id  INT NOT NULL AUTO_INCREMENT,
  bezeichnung VARCHAR(30) NOT NULL,
  PRIMARY KEY (Aufgabe_id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Spieler: spielt in genau EINER Mannschaft (1:n), seit wann, welche Aufgabe
-- ---------------------------------------------------------------------
CREATE TABLE Spieler (
  Spieler_id     INT NOT NULL AUTO_INCREMENT,
  vorname        VARCHAR(40) NOT NULL,
  nachname       VARCHAR(40) NOT NULL,
  strasse        VARCHAR(60),
  hausnr         VARCHAR(10),
  plz            VARCHAR(10),
  wohnort        VARCHAR(60),
  geburtsdatum   DATE,
  Mannschaft_id  INT NOT NULL,
  seit           DATE NOT NULL,
  Aufgabe_id     INT NOT NULL,
  PRIMARY KEY (Spieler_id),
  CONSTRAINT fk_spieler_mannschaft FOREIGN KEY (Mannschaft_id) REFERENCES Mannschaft (Mannschaft_id),
  CONSTRAINT fk_spieler_aufgabe    FOREIGN KEY (Aufgabe_id)    REFERENCES Aufgabe (Aufgabe_id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Schiedsrichter / Linienrichter: gleiche Personendaten, keine Mannschaft
-- ---------------------------------------------------------------------
CREATE TABLE Unparteiischer (
  Unparteiischer_id INT NOT NULL AUTO_INCREMENT,
  vorname        VARCHAR(40) NOT NULL,
  nachname       VARCHAR(40) NOT NULL,
  strasse        VARCHAR(60),
  hausnr         VARCHAR(10),
  plz            VARCHAR(10),
  wohnort        VARCHAR(60),
  geburtsdatum   DATE,
  PRIMARY KEY (Unparteiischer_id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Spiel: Datum, Anfangszeit, Heim- und Gastmannschaft,
-- 1 Schiedsrichter + 2 Linienrichter (Austragungsort = Stadion der Heimmannschaft)
-- ---------------------------------------------------------------------
CREATE TABLE Spiel (
  Spiel_id            INT NOT NULL AUTO_INCREMENT,
  datum               DATE NOT NULL,
  anfangszeit         TIME NOT NULL,
  Heim_Mannschaft_id  INT NOT NULL,
  Gast_Mannschaft_id  INT NOT NULL,
  Schiedsrichter_id   INT NOT NULL,
  Linienrichter1_id   INT NOT NULL,
  Linienrichter2_id   INT NOT NULL,
  PRIMARY KEY (Spiel_id),
  CONSTRAINT fk_spiel_heim   FOREIGN KEY (Heim_Mannschaft_id) REFERENCES Mannschaft (Mannschaft_id),
  CONSTRAINT fk_spiel_gast   FOREIGN KEY (Gast_Mannschaft_id) REFERENCES Mannschaft (Mannschaft_id),
  CONSTRAINT fk_spiel_schiri FOREIGN KEY (Schiedsrichter_id)  REFERENCES Unparteiischer (Unparteiischer_id),
  CONSTRAINT fk_spiel_linie1 FOREIGN KEY (Linienrichter1_id)  REFERENCES Unparteiischer (Unparteiischer_id),
  CONSTRAINT fk_spiel_linie2 FOREIGN KEY (Linienrichter2_id)  REFERENCES Unparteiischer (Unparteiischer_id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Welche Spieler nehmen (aktiv) an welchem Spiel teil?  m:n
-- ---------------------------------------------------------------------
CREATE TABLE Spiel_has_Spieler (
  Spiel_id   INT NOT NULL,
  Spieler_id INT NOT NULL,
  PRIMARY KEY (Spiel_id, Spieler_id),
  CONSTRAINT fk_shs_spiel   FOREIGN KEY (Spiel_id)   REFERENCES Spiel (Spiel_id),
  CONSTRAINT fk_shs_spieler FOREIGN KEY (Spieler_id) REFERENCES Spieler (Spieler_id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Ereignistyp (Tor, Eckball, Torchance, Auswechslung, Einwechslung,
-- Gelbe Karte, Rote Karte ...)
-- ---------------------------------------------------------------------
CREATE TABLE Ereignistyp (
  Ereignistyp_id INT NOT NULL AUTO_INCREMENT,
  bezeichnung    VARCHAR(40) NOT NULL,
  PRIMARY KEY (Ereignistyp_id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Spielverlauf: Ereignisse pro Spiel fortlaufend nummeriert,
-- Zeitpunkt (Minute, Sekunde), Spieler, Ereignistyp
-- ---------------------------------------------------------------------
CREATE TABLE Ereignis (
  Spiel_id        INT NOT NULL,
  ereignis_nr     INT NOT NULL,
  minute          SMALLINT NOT NULL,
  sekunde         TINYINT  NOT NULL,
  Ereignistyp_id  INT NOT NULL,
  Spieler_id      INT NOT NULL,
  PRIMARY KEY (Spiel_id, ereignis_nr),
  CONSTRAINT fk_ereignis_spiel   FOREIGN KEY (Spiel_id)       REFERENCES Spiel (Spiel_id),
  CONSTRAINT fk_ereignis_typ     FOREIGN KEY (Ereignistyp_id) REFERENCES Ereignistyp (Ereignistyp_id),
  CONSTRAINT fk_ereignis_spieler FOREIGN KEY (Spieler_id)     REFERENCES Spieler (Spieler_id)
) ENGINE=InnoDB;

-- =====================================================================
-- Testdaten
-- =====================================================================
INSERT INTO Mannschaft (name, ort, stadion, kontaktadresse) VALUES
 ('FC Basel', 'Basel', 'St. Jakob-Park', 'Birsstrasse 320A, 4052 Basel'),
 ('BSC Young Boys', 'Bern', 'Wankdorf', 'Papiermühlestrasse 71, 3014 Bern');

INSERT INTO Aufgabe (bezeichnung) VALUES
 ('Torwart'), ('Verteidiger'), ('Mittelfeld'), ('Stürmer');

INSERT INTO Spieler (vorname, nachname, strasse, hausnr, plz, wohnort, geburtsdatum, Mannschaft_id, seit, Aufgabe_id) VALUES
 ('Marc',  'Huber',   'Rheinweg',   '12', '4058', 'Basel', '1996-03-14', 1, '2021-07-01', 1),
 ('Luca',  'Meier',   'Gundeli',    '5',  '4053', 'Basel', '1999-11-02', 1, '2022-01-15', 4),
 ('Nico',  'Keller',  'Aareweg',    '8',  '3013', 'Bern',  '1998-05-20', 2, '2020-07-01', 1),
 ('Jan',   'Brunner', 'Lorraine',   '21', '3014', 'Bern',  '2000-08-09', 2, '2023-07-01', 4);

INSERT INTO Unparteiischer (vorname, nachname, strasse, hausnr, plz, wohnort, geburtsdatum) VALUES
 ('Urs',   'Fischer', 'Seestrasse', '3',  '8002', 'Zürich',  '1980-02-11'),
 ('Beat',  'Graf',    'Hauptgasse', '17', '4500', 'Solothurn','1985-06-30'),
 ('Reto',  'Kunz',    'Dorfstrasse','2',  '6003', 'Luzern',  '1983-12-24');

INSERT INTO Spiel (datum, anfangszeit, Heim_Mannschaft_id, Gast_Mannschaft_id, Schiedsrichter_id, Linienrichter1_id, Linienrichter2_id) VALUES
 ('2026-12-12', '18:00', 1, 2, 1, 2, 3);

INSERT INTO Spiel_has_Spieler (Spiel_id, Spieler_id) VALUES (1,1), (1,2), (1,3), (1,4);

INSERT INTO Ereignistyp (bezeichnung) VALUES
 ('Tor'), ('Eckball'), ('Torchance'), ('Auswechslung'),
 ('Einwechslung'), ('Gelbe Karte'), ('Rote Karte');

INSERT INTO Ereignis (Spiel_id, ereignis_nr, minute, sekunde, Ereignistyp_id, Spieler_id) VALUES
 (1, 1, 12, 30, 3, 2),
 (1, 2, 27,  5, 1, 2),
 (1, 3, 55, 41, 6, 4),
 (1, 4, 81, 10, 1, 4);

-- =====================================================================
-- Beispielabfragen
-- =====================================================================
-- Spielverlauf von Spiel 1
SELECT e.ereignis_nr, e.minute, e.sekunde, t.bezeichnung AS ereignis,
       CONCAT(s.vorname, ' ', s.nachname) AS spieler, m.name AS mannschaft
FROM Ereignis e
JOIN Ereignistyp t ON t.Ereignistyp_id = e.Ereignistyp_id
JOIN Spieler s     ON s.Spieler_id     = e.Spieler_id
JOIN Mannschaft m  ON m.Mannschaft_id  = s.Mannschaft_id
WHERE e.Spiel_id = 1
ORDER BY e.ereignis_nr;

-- Spielübersicht mit Austragungsort und Unparteiischen
SELECT sp.datum, sp.anfangszeit, h.name AS heim, g.name AS gast, h.stadion AS austragungsort,
       sr.nachname AS schiedsrichter, l1.nachname AS linienrichter1, l2.nachname AS linienrichter2
FROM Spiel sp
JOIN Mannschaft h      ON h.Mannschaft_id      = sp.Heim_Mannschaft_id
JOIN Mannschaft g      ON g.Mannschaft_id      = sp.Gast_Mannschaft_id
JOIN Unparteiischer sr ON sr.Unparteiischer_id = sp.Schiedsrichter_id
JOIN Unparteiischer l1 ON l1.Unparteiischer_id = sp.Linienrichter1_id
JOIN Unparteiischer l2 ON l2.Unparteiischer_id = sp.Linienrichter2_id;
