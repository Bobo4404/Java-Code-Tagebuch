-- DVD-Sammlung: Datenmodell (3. Normalform)
-- Reihenfolge: erst Tabellen ohne Fremdschlüssel, dann die abhängigen.

DROP DATABASE IF EXISTS dvd_sammlung;
CREATE DATABASE dvd_sammlung CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE dvd_sammlung;

-- Stammdaten ------------------------------------------------------------

CREATE TABLE land (
    LandID   INT AUTO_INCREMENT PRIMARY KEY,
    Landname VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE regisseur (
    RegisseurID INT AUTO_INCREMENT PRIMARY KEY,
    Vorname     VARCHAR(50),
    Nachname    VARCHAR(50) NOT NULL
);

CREATE TABLE schauspieler (
    SchauspielerID INT AUTO_INCREMENT PRIMARY KEY,
    Vorname        VARCHAR(50),
    Nachname       VARCHAR(50) NOT NULL
);

CREATE TABLE regal (
    RegalID     INT AUTO_INCREMENT PRIMARY KEY,
    Bezeichnung VARCHAR(30) NOT NULL UNIQUE
);

-- Film: Titel, Regisseur, Land, Jahrgang -------------------------------

CREATE TABLE film (
    FilmID      INT AUTO_INCREMENT PRIMARY KEY,
    Titel       VARCHAR(100) NOT NULL,
    Jahrgang    YEAR,
    RegisseurID INT,
    LandID      INT,
    CONSTRAINT fk_film_regisseur FOREIGN KEY (RegisseurID) REFERENCES regisseur (RegisseurID),
    CONSTRAINT fk_film_land      FOREIGN KEY (LandID)      REFERENCES land (LandID)
);

-- m:n  Film <-> Schauspieler ("beliebig viele Schauspieler je Film") ---

CREATE TABLE film_schauspieler (
    FilmID         INT NOT NULL,
    SchauspielerID INT NOT NULL,
    PRIMARY KEY (FilmID, SchauspielerID),
    CONSTRAINT fk_fs_film         FOREIGN KEY (FilmID)         REFERENCES film (FilmID),
    CONSTRAINT fk_fs_schauspieler FOREIGN KEY (SchauspielerID) REFERENCES schauspieler (SchauspielerID)
);

-- 1:n  Schauspieler -> Zusatztexte ------------------------------------

CREATE TABLE zusatztext (
    ZusatztextID   INT AUTO_INCREMENT PRIMARY KEY,
    SchauspielerID INT NOT NULL,
    Text           TEXT NOT NULL,
    CONSTRAINT fk_zusatz_schauspieler FOREIGN KEY (SchauspielerID) REFERENCES schauspieler (SchauspielerID)
);

-- DVD: eindeutige Nummer, genau ein Film, ein Regal.
-- Kopien sind eigene DVDs mit eigener Nummer und verweisen auf ihr Original.

CREATE TABLE dvd (
    DVDNr         INT PRIMARY KEY,          -- vom Sammler vergebene Nummer
    FilmID        INT NOT NULL,
    RegalID       INT NOT NULL,
    Fach          VARCHAR(10),              -- optional, genauere Ablage
    OriginalDVDNr INT NULL,                 -- NULL = Original, sonst Kopie von ...
    CONSTRAINT fk_dvd_film     FOREIGN KEY (FilmID)        REFERENCES film (FilmID),
    CONSTRAINT fk_dvd_regal    FOREIGN KEY (RegalID)       REFERENCES regal (RegalID),
    CONSTRAINT fk_dvd_original FOREIGN KEY (OriginalDVDNr) REFERENCES dvd (DVDNr)
);

-- Testdaten -------------------------------------------------------------

INSERT INTO land (Landname) VALUES ('USA'), ('Deutschland'), ('Neuseeland');
INSERT INTO regisseur (Vorname, Nachname) VALUES ('Christopher', 'Nolan'), ('Wolfgang', 'Petersen'), ('Peter', 'Jackson');
INSERT INTO schauspieler (Vorname, Nachname) VALUES
    ('Leonardo', 'DiCaprio'), ('Elliot', 'Page'), ('Jürgen', 'Prochnow'), ('Herbert', 'Grönemeyer'), ('Elijah', 'Wood');
INSERT INTO regal (Bezeichnung) VALUES ('Wohnzimmer links'), ('Wohnzimmer rechts'), ('Keller');

INSERT INTO film (Titel, Jahrgang, RegisseurID, LandID) VALUES
    ('Inception', 2010, 1, 1),
    ('Das Boot', 1981, 2, 2),
    ('Der Herr der Ringe: Die Gefährten', 2001, 3, 3);

INSERT INTO film_schauspieler (FilmID, SchauspielerID) VALUES
    (1, 1), (1, 2), (2, 3), (2, 4), (3, 5);

INSERT INTO zusatztext (SchauspielerID, Text) VALUES
    (4, 'Bekannt vor allem als Musiker.'),
    (1, 'Oscar 2016 als bester Hauptdarsteller.');

INSERT INTO dvd (DVDNr, FilmID, RegalID, Fach, OriginalDVDNr) VALUES
    (1, 1, 1, 'A1', NULL),
    (2, 2, 1, 'A2', NULL),
    (3, 3, 2, 'B1', NULL),
    (101, 2, 3, NULL, 2);     -- Kopie von DVD 2 (Das Boot), Original wird geschont

-- Beispielabfragen --------------------------------------------------------

-- Wo steht welcher Film, und ist es ein Original oder eine Kopie?
SELECT d.DVDNr, f.Titel, r.Bezeichnung AS Regal, d.Fach,
       IF(d.OriginalDVDNr IS NULL, 'Original', CONCAT('Kopie von ', d.OriginalDVDNr)) AS Art
FROM dvd AS d
JOIN film AS f  ON d.FilmID = f.FilmID
JOIN regal AS r ON d.RegalID = r.RegalID
ORDER BY d.DVDNr;

-- Besetzung je Film
SELECT f.Titel, s.Vorname, s.Nachname
FROM film AS f
JOIN film_schauspieler AS fs ON f.FilmID = fs.FilmID
JOIN schauspieler AS s       ON fs.SchauspielerID = s.SchauspielerID
ORDER BY f.Titel, s.Nachname;
