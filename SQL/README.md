# SQL-Tagebuch

SQL-Teil des Kurses Datenbanken: Abfragen auf den Beispieldatenbanken `world` und `sakila`, danach eigene Datenbanken (Zoo, DVD-Sammlung, Fußball).

| Tag | Datum | Thema | Dateien |
|---|---|---|---|
| [Tag 1](Tag01_2026-12-02/) | 02.12. | SELECT, WHERE, ORDER BY, LIMIT, BETWEEN, IN (world) | 2 |
| [Tag 2](Tag02_2026-12-03/) | 03.12. | LIKE, Aggregatfunktionen, erste JOINs (sakila) | 3 |
| [Tag 3](Tag03_2026-12-04/) | 04.12. | JOINs über mehrere Tabellen (world) | 2 |
| [Tag 4](Tag04_2026-12-07/) | 07.12. | GROUP BY, HAVING, COUNT/SUM/AVG, DATE() (sakila) | 2 |
| [Tag 5](Tag05_2026-12-08/) | 08.12. | Datenbank anlegen: CREATE TABLE, Primär- und Fremdschlüssel (Zoo) | 3 |
| [Tag 6](Tag06_2026-12-09/) | 09.12. | Abfragen, INSERT und DELETE mit Unterabfragen (Zoo) | 1 |
| [Tag 7](Tag07_2026-12-10/) | 10.12. | Datenmodellierung: m:n, Selbstbezug, Workbench-Modell (DVD, Fußball) | 6 |
| [Tag 8](Tag08_2026-12-11/) | 11.12. | Fußball-Modell nach Vorbild des Dozenten, Olympia-Modell | 5 |
| [Tag 9](Tag09_2026-12-14/) | 14.12. | Datenbank für einen Onlineshop | 3 |

**Nachschlagen:** [befehle_sammlung.sql](befehle_sammlung.sql) (SELECT bis JOIN, mit Kommentaren), [befehle_funktionen.sql](befehle_funktionen.sql).

## Ausführen

Getestet mit MariaDB aus XAMPP. Die Beispieldatenbanken `world` und `sakila` gibt es bei MySQL (dev.mysql.com/doc/index-other.html).

```powershell
C:\xampp\mysql\bin\mysql.exe -u root < SQL\Tag07_2026-12-10\fussball_workbench.sql
```

Die `.mwb`-Dateien öffnet MySQL Workbench (File → Open Model). Ein SQL-Skript wird dort über File → Import → Reverse Engineer MySQL Create Script zum Diagramm.
