-- =====================================================================
-- Olympische Spiele: Wettkämpfe, Teilnehmer und Ergebnisse
-- Schreibweise wie im Dozenten-Modell (idTabelle, Tabelle_idTabelle,
-- Zwischentabellen Tabelle_has_Tabelle)
-- Workbench-Import: File -> Import -> Reverse Engineer MySQL Create Script
-- =====================================================================

DROP SCHEMA IF EXISTS Olympia;
CREATE SCHEMA Olympia DEFAULT CHARACTER SET utf8mb4;
USE Olympia;

-- ---------------------------------------------------------------------
-- Stammdaten
-- ---------------------------------------------------------------------
CREATE TABLE Ort (
  idOrt INT NOT NULL AUTO_INCREMENT,
  Name  VARCHAR(45) NOT NULL,
  PRIMARY KEY (idOrt)
) ENGINE=InnoDB;

-- Nation: für die Startnation UND die Nationalität von Geburt an
CREATE TABLE Nation (
  idNation INT NOT NULL AUTO_INCREMENT,
  Name     VARCHAR(45) NOT NULL,
  PRIMARY KEY (idNation),
  UNIQUE KEY uq_Nation_Name (Name)
) ENGINE=InnoDB;

CREATE TABLE Sportart (
  idSportart INT NOT NULL AUTO_INCREMENT,
  Name       VARCHAR(45) NOT NULL,
  PRIMARY KEY (idSportart)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Spiele: Jahr + Art (Sommer/Winter) + Ort.
-- Der UNIQUE-Schlüssel über alle drei erlaubt Sommer- UND Winterspiele
-- im selben Jahr am selben Ort, verhindert aber doppelte Einträge.
-- ---------------------------------------------------------------------
CREATE TABLE Spiele (
  idSpiele  INT NOT NULL AUTO_INCREMENT,
  Jahr      YEAR NOT NULL,
  Art       ENUM('Sommer', 'Winter') NOT NULL,
  Ort_idOrt INT NOT NULL,
  PRIMARY KEY (idSpiele),
  UNIQUE KEY uq_Spiele (Jahr, Art, Ort_idOrt),
  CONSTRAINT fk_Spiele_Ort FOREIGN KEY (Ort_idOrt) REFERENCES Ort (idOrt)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Wettbewerb: z. B. "Weitsprung Männer" in der Sportart Leichtathletik
-- ---------------------------------------------------------------------
CREATE TABLE Wettbewerb (
  idWettbewerb        INT NOT NULL AUTO_INCREMENT,
  Name                VARCHAR(45) NOT NULL,
  Sportart_idSportart INT NOT NULL,
  PRIMARY KEY (idWettbewerb),
  CONSTRAINT fk_Wettbewerb_Sportart FOREIGN KEY (Sportart_idSportart) REFERENCES Sportart (idSportart)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Wettkampf: ein Wettbewerb bei bestimmten Spielen,
-- Haupt- oder Demonstrationswettbewerb, für Frauen/Männer/gemischt
-- ---------------------------------------------------------------------
CREATE TABLE Wettkampf (
  idWettkampf             INT NOT NULL AUTO_INCREMENT,
  Spiele_idSpiele         INT NOT NULL,
  Wettbewerb_idWettbewerb INT NOT NULL,
  Status                  ENUM('Haupt', 'Demonstration') NOT NULL DEFAULT 'Haupt',
  Ausschreibung           ENUM('Frauen', 'Männer', 'gemischt') NOT NULL,
  PRIMARY KEY (idWettkampf),
  UNIQUE KEY uq_Wettkampf (Spiele_idSpiele, Wettbewerb_idWettbewerb),
  CONSTRAINT fk_Wettkampf_Spiele     FOREIGN KEY (Spiele_idSpiele)         REFERENCES Spiele (idSpiele),
  CONSTRAINT fk_Wettkampf_Wettbewerb FOREIGN KEY (Wettbewerb_idWettbewerb) REFERENCES Wettbewerb (idWettbewerb)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Teilnehmer: Geschlecht und Nationalität von Geburt an
-- ---------------------------------------------------------------------
CREATE TABLE Teilnehmer (
  idTeilnehmer          INT NOT NULL AUTO_INCREMENT,
  Vorname               VARCHAR(45) NOT NULL,
  Nachname              VARCHAR(45) NOT NULL,
  Geschlecht            ENUM('w', 'm', 'd') NOT NULL,
  Geburtsdatum          DATE NULL,
  Geburtsnation_idNation INT NOT NULL,
  PRIMARY KEY (idTeilnehmer),
  CONSTRAINT fk_Teilnehmer_Geburtsnation FOREIGN KEY (Geburtsnation_idNation) REFERENCES Nation (idNation)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Teilnahme an Spielen (m:n): in welchem Alter für welche Nation gestartet
-- ---------------------------------------------------------------------
CREATE TABLE Teilnehmer_has_Spiele (
  Teilnehmer_idTeilnehmer INT NOT NULL,
  Spiele_idSpiele         INT NOT NULL,
  Alter_Jahre             TINYINT UNSIGNED NOT NULL,
  Startnation_idNation    INT NOT NULL,
  PRIMARY KEY (Teilnehmer_idTeilnehmer, Spiele_idSpiele),
  CONSTRAINT fk_Teilnehmer_has_Spiele_Teilnehmer  FOREIGN KEY (Teilnehmer_idTeilnehmer) REFERENCES Teilnehmer (idTeilnehmer),
  CONSTRAINT fk_Teilnehmer_has_Spiele_Spiele      FOREIGN KEY (Spiele_idSpiele)         REFERENCES Spiele (idSpiele),
  CONSTRAINT fk_Teilnehmer_has_Spiele_Startnation FOREIGN KEY (Startnation_idNation)    REFERENCES Nation (idNation)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Teilnahme an Wettkämpfen (m:n): Platz und Ergebnis (Zeit, Weite, Punkte)
-- ---------------------------------------------------------------------
CREATE TABLE Teilnehmer_has_Wettkampf (
  Teilnehmer_idTeilnehmer INT NOT NULL,
  Wettkampf_idWettkampf   INT NOT NULL,
  Platz                   SMALLINT UNSIGNED NULL,
  Ergebnis                VARCHAR(45) NULL,
  Einheit                 VARCHAR(20) NULL,
  PRIMARY KEY (Teilnehmer_idTeilnehmer, Wettkampf_idWettkampf),
  CONSTRAINT fk_Teilnehmer_has_Wettkampf_Teilnehmer FOREIGN KEY (Teilnehmer_idTeilnehmer) REFERENCES Teilnehmer (idTeilnehmer),
  CONSTRAINT fk_Teilnehmer_has_Wettkampf_Wettkampf  FOREIGN KEY (Wettkampf_idWettkampf)   REFERENCES Wettkampf (idWettkampf)
) ENGINE=InnoDB;

-- =====================================================================
-- Testdaten (Personen erfunden)
-- =====================================================================
INSERT INTO Ort (Name) VALUES ('Paris'), ('Mailand-Cortina'), ('Musterstadt');
INSERT INTO Nation (Name) VALUES ('Deutschland'), ('Frankreich'), ('Italien'), ('Kenia');
INSERT INTO Sportart (Name) VALUES ('Leichtathletik'), ('Schwimmen'), ('Ski-Alpin'), ('Reiten');

INSERT INTO Spiele (Jahr, Art, Ort_idOrt) VALUES
 (2024, 'Sommer', 1),
 (2026, 'Winter', 2),
 (2040, 'Sommer', 3),   -- Sommer- und Winterspiele im selben Jahr
 (2040, 'Winter', 3);   -- am selben Ort sind erlaubt

INSERT INTO Wettbewerb (Name, Sportart_idSportart) VALUES
 ('Weitsprung Männer', 1),
 ('4x100m Freistilstaffel Frauen', 2),
 ('Abfahrt Frauen', 3),
 ('Dressur Mannschaft', 4);

INSERT INTO Wettkampf (Spiele_idSpiele, Wettbewerb_idWettbewerb, Status, Ausschreibung) VALUES
 (1, 1, 'Haupt', 'Männer'),
 (1, 2, 'Haupt', 'Frauen'),
 (1, 4, 'Haupt', 'gemischt'),
 (2, 3, 'Haupt', 'Frauen'),
 (3, 1, 'Demonstration', 'Männer');

-- Teilnehmer 2 ist in Kenia geboren und startet für Deutschland
INSERT INTO Teilnehmer (Vorname, Nachname, Geschlecht, Geburtsdatum, Geburtsnation_idNation) VALUES
 ('Lena',  'Berger',  'w', '2001-04-12', 1),
 ('David', 'Otieno',  'm', '1999-09-03', 4),
 ('Chiara','Rossi',   'w', '2000-01-25', 3),
 ('Paul',  'Lefèvre', 'm', '1998-06-17', 2);

INSERT INTO Teilnehmer_has_Spiele VALUES
 (1, 1, 23, 1),
 (2, 1, 24, 1),
 (4, 1, 26, 2),
 (3, 2, 26, 3),
 (1, 2, 24, 1);

INSERT INTO Teilnehmer_has_Wettkampf VALUES
 (2, 1, 3, '8.21', 'm'),
 (4, 1, 5, '8.05', 'm'),
 (1, 2, 2, '3:31.40', 'min'),
 (4, 3, 1, '78.50', 'Punkte'),
 (3, 4, 1, '1:42.18', 'min'),
 (1, 4, 7, '1:43.90', 'min');

-- =====================================================================
-- Beispielabfragen
-- =====================================================================
-- Wer hat bei welchen Spielen in welchem Alter für welche Nation teilgenommen
-- (und welche Nationalität hat er/sie von Geburt an)?
SELECT CONCAT(t.Vorname, ' ', t.Nachname) AS Teilnehmer, t.Geschlecht,
       CONCAT(sp.Art, ' ', sp.Jahr, ' ', o.Name) AS Spiele,
       ts.Alter_Jahre AS Alter_bei_Start, st.Name AS Startnation, gb.Name AS Geburtsnation
FROM Teilnehmer_has_Spiele ts
JOIN Teilnehmer t ON t.idTeilnehmer = ts.Teilnehmer_idTeilnehmer
JOIN Spiele sp    ON sp.idSpiele    = ts.Spiele_idSpiele
JOIN Ort o        ON o.idOrt        = sp.Ort_idOrt
JOIN Nation st    ON st.idNation    = ts.Startnation_idNation
JOIN Nation gb    ON gb.idNation    = t.Geburtsnation_idNation
ORDER BY sp.Jahr, Teilnehmer;

-- Ergebnisliste je Wettkampf
SELECT CONCAT(sp.Art, ' ', sp.Jahr) AS Spiele, sa.Name AS Sportart, wb.Name AS Wettbewerb,
       wk.Status, wk.Ausschreibung, tw.Platz,
       CONCAT(t.Vorname, ' ', t.Nachname) AS Teilnehmer, CONCAT(tw.Ergebnis, ' ', tw.Einheit) AS Ergebnis
FROM Teilnehmer_has_Wettkampf tw
JOIN Wettkampf wk  ON wk.idWettkampf  = tw.Wettkampf_idWettkampf
JOIN Wettbewerb wb ON wb.idWettbewerb = wk.Wettbewerb_idWettbewerb
JOIN Sportart sa   ON sa.idSportart   = wb.Sportart_idSportart
JOIN Spiele sp     ON sp.idSpiele     = wk.Spiele_idSpiele
JOIN Teilnehmer t  ON t.idTeilnehmer  = tw.Teilnehmer_idTeilnehmer
ORDER BY sp.Jahr, wb.Name, tw.Platz;
