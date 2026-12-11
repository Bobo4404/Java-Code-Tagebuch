-- =====================================================================
-- Fußball-Meisterschaft (Schweizerischer Fußballverband)
-- Aufbau wie im Modell des Dozenten (Fussball_SL.mwb): 16 Tabellen, 21 Fremdschlüssel
-- Workbench-Import: File -> Import -> Reverse Engineer MySQL Create Script
-- Ältere eigene Fassung: fussball_workbench_alt.sql
-- =====================================================================

DROP SCHEMA IF EXISTS Fussball;
CREATE SCHEMA Fussball DEFAULT CHARACTER SET utf8mb4;
USE Fussball;

-- ---------------------------------------------------------------------
-- Stammdaten
-- ---------------------------------------------------------------------
CREATE TABLE Ortschaft (
  idOrtschaft INT NOT NULL AUTO_INCREMENT,
  Name        VARCHAR(45) NOT NULL,
  PRIMARY KEY (idOrtschaft)
) ENGINE=InnoDB;

CREATE TABLE Heimstadion (
  idHeimstadion INT NOT NULL AUTO_INCREMENT,
  Name          VARCHAR(45) NOT NULL,
  PRIMARY KEY (idHeimstadion)
) ENGINE=InnoDB;

CREATE TABLE Position (
  idPosition INT NOT NULL AUTO_INCREMENT,
  Position   VARCHAR(45) NOT NULL,
  PRIMARY KEY (idPosition)
) ENGINE=InnoDB;

CREATE TABLE Event (
  idEvent INT NOT NULL AUTO_INCREMENT,
  Event   VARCHAR(45) NOT NULL,
  PRIMARY KEY (idEvent)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Mannschaft (Kontaktadresse = PLZ, Straße, Hausnummer + Ortschaft)
-- ---------------------------------------------------------------------
CREATE TABLE Mannschaft (
  idMannschaft              INT NOT NULL AUTO_INCREMENT,
  Name                      VARCHAR(45) NOT NULL,
  PLZ                       VARCHAR(45) NOT NULL,
  Straße                    VARCHAR(45) NOT NULL,
  Ortschaft_idOrtschaft     INT NOT NULL,
  Heimstadion_idHeimstadion INT NOT NULL,
  Hausnummer                INT NOT NULL,
  PRIMARY KEY (idMannschaft),
  CONSTRAINT fk_Mannschaft_Ortschaft   FOREIGN KEY (Ortschaft_idOrtschaft)     REFERENCES Ortschaft (idOrtschaft),
  CONSTRAINT fk_Mannschaft_Heimstadion1 FOREIGN KEY (Heimstadion_idHeimstadion) REFERENCES Heimstadion (idHeimstadion)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Spieler: Primärschlüssel aus idSpieler, Mannschaft und Ortschaft
-- ---------------------------------------------------------------------
CREATE TABLE Spieler (
  idSpieler               INT NOT NULL AUTO_INCREMENT,
  Vorname                 VARCHAR(45) NOT NULL,
  Nachname                VARCHAR(45) NOT NULL,
  PLZ                     VARCHAR(45) NOT NULL,
  Straße                  VARCHAR(45) NOT NULL,
  Hausnummer              INT NOT NULL,
  Geburtsdatum            DATE NOT NULL,
  Mannschaft_idMannschaft INT NOT NULL,
  Eintrittsdatum          DATE NOT NULL,
  Position_idPosition     INT NOT NULL,
  Ortschaft_idOrtschaft   INT NOT NULL,
  PRIMARY KEY (idSpieler, Mannschaft_idMannschaft, Ortschaft_idOrtschaft),
  CONSTRAINT fk_Spieler_Mannschaft10 FOREIGN KEY (Mannschaft_idMannschaft) REFERENCES Mannschaft (idMannschaft),
  CONSTRAINT fk_Spieler_Position1    FOREIGN KEY (Position_idPosition)     REFERENCES Position (idPosition),
  CONSTRAINT fk_Spieler_Ortschaft1   FOREIGN KEY (Ortschaft_idOrtschaft)   REFERENCES Ortschaft (idOrtschaft)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Schiedsrichter und Linienrichter (gleiche Personendaten, keine Mannschaft)
-- ---------------------------------------------------------------------
CREATE TABLE Schiedsrichter (
  idSchiedsrichter      INT NOT NULL AUTO_INCREMENT,
  Vorname               VARCHAR(45) NOT NULL,
  Nachname              VARCHAR(45) NOT NULL,
  PLZ                   VARCHAR(45) NOT NULL,
  Straße                VARCHAR(45) NOT NULL,
  Hausnummer            INT NOT NULL,
  Geburtsdatum          DATE NOT NULL,
  Ortschaft_idOrtschaft INT NOT NULL,
  PRIMARY KEY (idSchiedsrichter),
  CONSTRAINT fk_Schiedsrichter_Ortschaft1 FOREIGN KEY (Ortschaft_idOrtschaft) REFERENCES Ortschaft (idOrtschaft)
) ENGINE=InnoDB;

CREATE TABLE Linienrichter (
  idLinienrichter       INT NOT NULL AUTO_INCREMENT,
  Vorname               VARCHAR(45) NOT NULL,
  Nachname              VARCHAR(45) NOT NULL,
  PLZ                   VARCHAR(45) NOT NULL,
  Straße                VARCHAR(45) NOT NULL,
  Hausnummer            INT NOT NULL,
  Geburtsdatum          DATE NOT NULL,
  Ortschaft_idOrtschaft INT NOT NULL,
  PRIMARY KEY (idLinienrichter),
  CONSTRAINT fk_Linienrichter_Ortschaft1 FOREIGN KEY (Ortschaft_idOrtschaft) REFERENCES Ortschaft (idOrtschaft)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Spielverlauf (Zeitpunkt) und Spiel
-- ---------------------------------------------------------------------
CREATE TABLE Spielverlauf (
  idSpielverlauf INT NOT NULL AUTO_INCREMENT,
  Minute         INT NOT NULL,
  Sekunde        INT NULL,
  PRIMARY KEY (idSpielverlauf)
) ENGINE=InnoDB;

CREATE TABLE Spiel (
  idSpiel                         INT NOT NULL AUTO_INCREMENT,
  Spielzeit                       DATETIME NOT NULL,
  Heimmannschaft                  VARCHAR(45) NOT NULL,
  Gastmannschaft                  VARCHAR(45) NOT NULL,
  Austragungsort                  INT NULL,
  Schiedsrichter_idSchiedsrichter INT NOT NULL,
  Spielverlauf_idSpielverlauf     INT NOT NULL,
  PRIMARY KEY (idSpiel),
  CONSTRAINT fk_Spiel_Schiedsrichter1 FOREIGN KEY (Schiedsrichter_idSchiedsrichter) REFERENCES Schiedsrichter (idSchiedsrichter),
  CONSTRAINT fk_Spiel_Spielverlauf1   FOREIGN KEY (Spielverlauf_idSpielverlauf)     REFERENCES Spielverlauf (idSpielverlauf)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Zwischentabellen (m:n)
-- ---------------------------------------------------------------------
CREATE TABLE Mannschaft_has_Spiel (
  Mannschaft_idMannschaft INT NOT NULL,
  Spiel_idSpiel           INT NOT NULL,
  PRIMARY KEY (Mannschaft_idMannschaft, Spiel_idSpiel),
  CONSTRAINT fk_Mannschaft_has_Spiel_Mannschaft1 FOREIGN KEY (Mannschaft_idMannschaft) REFERENCES Mannschaft (idMannschaft),
  CONSTRAINT fk_Mannschaft_has_Spiel_Spiel1      FOREIGN KEY (Spiel_idSpiel)           REFERENCES Spiel (idSpiel)
) ENGINE=InnoDB;

CREATE TABLE Spieler_has_Spiel (
  Spieler_idSpieler               INT NOT NULL,
  Spieler_Mannschaft_idMannschaft INT NOT NULL,
  Spiel_idSpiel                   INT NOT NULL,
  PRIMARY KEY (Spieler_idSpieler, Spieler_Mannschaft_idMannschaft, Spiel_idSpiel),
  CONSTRAINT fk_Spieler_has_Spiel_Spieler1 FOREIGN KEY (Spieler_idSpieler, Spieler_Mannschaft_idMannschaft)
    REFERENCES Spieler (idSpieler, Mannschaft_idMannschaft),
  CONSTRAINT fk_Spieler_has_Spiel_Spiel1   FOREIGN KEY (Spiel_idSpiel) REFERENCES Spiel (idSpiel)
) ENGINE=InnoDB;

CREATE TABLE Linienrichter_has_Spiel (
  Linienrichter_idLinienrichter INT NOT NULL,
  Spiel_idSpiel                 INT NOT NULL,
  PRIMARY KEY (Linienrichter_idLinienrichter, Spiel_idSpiel),
  CONSTRAINT fk_Linienrichter_has_Spiel_Linienrichter1 FOREIGN KEY (Linienrichter_idLinienrichter) REFERENCES Linienrichter (idLinienrichter),
  CONSTRAINT fk_Linienrichter_has_Spiel_Spiel1         FOREIGN KEY (Spiel_idSpiel)                 REFERENCES Spiel (idSpiel)
) ENGINE=InnoDB;

CREATE TABLE Spielverlauf_has_Event (
  Spielverlauf_idSpielverlauf INT NOT NULL,
  Event_idEvent               INT NOT NULL,
  PRIMARY KEY (Spielverlauf_idSpielverlauf, Event_idEvent),
  CONSTRAINT fk_Spielverlauf_has_Event_Spielverlauf1 FOREIGN KEY (Spielverlauf_idSpielverlauf) REFERENCES Spielverlauf (idSpielverlauf),
  CONSTRAINT fk_Spielverlauf_has_Event_Event1        FOREIGN KEY (Event_idEvent)               REFERENCES Event (idEvent)
) ENGINE=InnoDB;

CREATE TABLE Spieler_has_Spielverlauf (
  Spieler_idSpieler               INT NOT NULL,
  Spieler_Mannschaft_idMannschaft INT NOT NULL,
  Spielverlauf_idSpielverlauf     INT NOT NULL,
  PRIMARY KEY (Spieler_idSpieler, Spieler_Mannschaft_idMannschaft, Spielverlauf_idSpielverlauf),
  CONSTRAINT fk_Spieler_has_Spielverlauf_Spieler1 FOREIGN KEY (Spieler_idSpieler, Spieler_Mannschaft_idMannschaft)
    REFERENCES Spieler (idSpieler, Mannschaft_idMannschaft),
  CONSTRAINT fk_Spieler_has_Spielverlauf_Spielverlauf1 FOREIGN KEY (Spielverlauf_idSpielverlauf) REFERENCES Spielverlauf (idSpielverlauf)
) ENGINE=InnoDB;

CREATE TABLE Spieler_has_Event (
  Spieler_idSpieler               INT NOT NULL,
  Spieler_Mannschaft_idMannschaft INT NOT NULL,
  Spieler_Ortschaft_idOrtschaft   INT NOT NULL,
  Event_idEvent                   INT NOT NULL,
  PRIMARY KEY (Spieler_idSpieler, Spieler_Mannschaft_idMannschaft, Spieler_Ortschaft_idOrtschaft, Event_idEvent),
  CONSTRAINT fk_Spieler_has_Event_Spieler1 FOREIGN KEY (Spieler_idSpieler, Spieler_Mannschaft_idMannschaft, Spieler_Ortschaft_idOrtschaft)
    REFERENCES Spieler (idSpieler, Mannschaft_idMannschaft, Ortschaft_idOrtschaft),
  CONSTRAINT fk_Spieler_has_Event_Event1   FOREIGN KEY (Event_idEvent) REFERENCES Event (idEvent)
) ENGINE=InnoDB;

-- =====================================================================
-- Testdaten
-- =====================================================================
INSERT INTO Ortschaft (Name) VALUES ('Basel'), ('Bern'), ('Zürich'), ('Solothurn'), ('Luzern');
INSERT INTO Heimstadion (Name) VALUES ('St. Jakob-Park'), ('Wankdorf');
INSERT INTO Position (Position) VALUES ('Torwart'), ('Verteidiger'), ('Mittelfeld'), ('Stürmer');
INSERT INTO Event (Event) VALUES
 ('Tor'), ('Eckball'), ('Torchance'), ('Auswechslung'),
 ('Einwechslung'), ('Gelbe Karte'), ('Rote Karte');

INSERT INTO Mannschaft (Name, PLZ, Straße, Ortschaft_idOrtschaft, Heimstadion_idHeimstadion, Hausnummer) VALUES
 ('FC Basel',       '4052', 'Birsstrasse',        1, 1, 320),
 ('BSC Young Boys', '3014', 'Papiermühlestrasse', 2, 2, 71);

INSERT INTO Spieler (Vorname, Nachname, PLZ, Straße, Hausnummer, Geburtsdatum,
                     Mannschaft_idMannschaft, Eintrittsdatum, Position_idPosition, Ortschaft_idOrtschaft) VALUES
 ('Marc', 'Huber',   '4058', 'Rheinweg', 12, '1996-03-14', 1, '2021-07-01', 1, 1),
 ('Luca', 'Meier',   '4053', 'Gundeli',   5, '1999-11-02', 1, '2022-01-15', 4, 1),
 ('Nico', 'Keller',  '3013', 'Aareweg',   8, '1998-05-20', 2, '2020-07-01', 1, 2),
 ('Jan',  'Brunner', '3014', 'Lorraine', 21, '2000-08-09', 2, '2023-07-01', 4, 2);

INSERT INTO Schiedsrichter (Vorname, Nachname, PLZ, Straße, Hausnummer, Geburtsdatum, Ortschaft_idOrtschaft) VALUES
 ('Urs', 'Fischer', '8002', 'Seestrasse', 3, '1980-02-11', 3);
INSERT INTO Linienrichter (Vorname, Nachname, PLZ, Straße, Hausnummer, Geburtsdatum, Ortschaft_idOrtschaft) VALUES
 ('Beat', 'Graf', '4500', 'Hauptgasse',  17, '1985-06-30', 4),
 ('Reto', 'Kunz', '6003', 'Dorfstrasse',  2, '1983-12-24', 5);

-- Zeitpunkte im Spielverlauf
INSERT INTO Spielverlauf (Minute, Sekunde) VALUES (12, 30), (27, 5), (55, 41), (81, 10);

INSERT INTO Spiel (Spielzeit, Heimmannschaft, Gastmannschaft, Austragungsort,
                   Schiedsrichter_idSchiedsrichter, Spielverlauf_idSpielverlauf) VALUES
 ('2026-12-12 18:00:00', 'FC Basel', 'BSC Young Boys', 1, 1, 1);

INSERT INTO Mannschaft_has_Spiel VALUES (1, 1), (2, 1);
INSERT INTO Spieler_has_Spiel VALUES (1, 1, 1), (2, 1, 1), (3, 2, 1), (4, 2, 1);
INSERT INTO Linienrichter_has_Spiel VALUES (1, 1), (2, 1);
INSERT INTO Spielverlauf_has_Event VALUES (1, 3), (2, 1), (3, 6), (4, 1);
INSERT INTO Spieler_has_Spielverlauf VALUES (2, 1, 1), (2, 1, 2), (4, 2, 3), (4, 2, 4);
INSERT INTO Spieler_has_Event VALUES (2, 1, 1, 3), (2, 1, 1, 1), (4, 2, 2, 6), (4, 2, 2, 1);

-- =====================================================================
-- Beispielabfragen
-- =====================================================================
-- Spielverlauf: wer hat wann was gemacht?
SELECT sv.Minute, sv.Sekunde, e.Event,
       CONCAT(s.Vorname, ' ', s.Nachname) AS Spieler, m.Name AS Mannschaft
FROM Spielverlauf sv
JOIN Spielverlauf_has_Event sve    ON sve.Spielverlauf_idSpielverlauf = sv.idSpielverlauf
JOIN Event e                       ON e.idEvent = sve.Event_idEvent
JOIN Spieler_has_Spielverlauf ssv  ON ssv.Spielverlauf_idSpielverlauf = sv.idSpielverlauf
JOIN Spieler s                     ON s.idSpieler = ssv.Spieler_idSpieler
                                  AND s.Mannschaft_idMannschaft = ssv.Spieler_Mannschaft_idMannschaft
JOIN Mannschaft m                  ON m.idMannschaft = s.Mannschaft_idMannschaft
ORDER BY sv.Minute, sv.Sekunde;

-- Spielübersicht mit Stadion, Schiedsrichter und Linienrichtern
SELECT sp.Spielzeit, sp.Heimmannschaft, sp.Gastmannschaft, h.Name AS Stadion,
       sr.Nachname AS Schiedsrichter,
       GROUP_CONCAT(lr.Nachname ORDER BY lr.Nachname SEPARATOR ', ') AS Linienrichter
FROM Spiel sp
JOIN Mannschaft m          ON m.Name = sp.Heimmannschaft
JOIN Heimstadion h         ON h.idHeimstadion = m.Heimstadion_idHeimstadion
JOIN Schiedsrichter sr     ON sr.idSchiedsrichter = sp.Schiedsrichter_idSchiedsrichter
JOIN Linienrichter_has_Spiel ls ON ls.Spiel_idSpiel = sp.idSpiel
JOIN Linienrichter lr      ON lr.idLinienrichter = ls.Linienrichter_idLinienrichter
GROUP BY sp.idSpiel;
