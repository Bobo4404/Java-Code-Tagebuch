# Code-Tagebuch: Java & SQL

Mein Lerntagebuch zu **prozeduraler & objektorientierter Programmierung** mit Java
und zu **Datenbanken mit SQL** (Teil [SQL/](SQL/)).
Jeder Ordner ist ein Unterrichtstag, darin liegt pro Projekt ein lauffähiges Programm.

| Tag | Datum | Thema | Programme |
|---|---|---|---|
| [Tag 1](Tag01_2026-10-30/) | 30.10. | Einführung, Eclipse, Hello World | 1 |
| [Tag 2](Tag02_2026-11-02/) | 02.11. | Programmrahmen, Datentypen, Variablen | 1 |
| [Tag 3](Tag03_2026-11-03/) | 03.11. | Ausgabe, Konkatenation, boolesche Variablen | 4 |
| [Tag 4](Tag04_2026-11-04/) | 04.11. | Kommentare, Escape-Sequenzen | 3 |
| [Tag 5](Tag05_2026-11-05/) | 05.11. | for-Schleife, Doppelschleife, Präfix/Postfix | 5 |
| [Tag 6](Tag06_2026-11-06/) | 06.11. | Endlosschleifen, if und if-else | 7 |
| [Tag 7](Tag07_2026-11-09/) | 09.11. | Kaskade, switch, MAX_INT | 5 |
| [Tag 8](Tag08_2026-11-10/) | 10.11. | Infixnotation, Fakultät, while, printf | 7 |
| [Tag 9](Tag09_2026-11-11/) | 11.11. | do-while, erste Methoden | 5 |
| [Tag 10](Tag10_2026-11-12/) | 12.11. | Parameter, Methodenverschachtelung, Rückgabewerte | 8 |
| [Tag 11](Tag11_2026-11-13/) | 13.11. | Polymorphismus, Method Overloading | 7 |
| [Tag 12](Tag12_2026-11-16/) | 16.11. | Felder (Arrays) | 7 |
| [Tag 13](Tag13_2026-11-17/) | 17.11. | feld.length, OOP-Einstieg | 7 |
| [Tag 14](Tag14_2026-11-19/) | 19.11. | Methoden in Klassen, Stack | 7 |
| [Tag 15](Tag15_2026-11-20/) | 20.11. | Stack: push, pop, Fehlerbehandlung | 4 |
| [Tag 16](Tag16_2026-11-23/) | 23.11. | Vererbung (extends) | 5 |
| [Tag 17](Tag17_2026-11-24/) | 24.11. | Methoden überschreiben, super | 5 |
| [Tag 18](Tag18_2026-11-25/) | 25.11. | Überladen und Überschreiben gleichzeitig, getter/setter, Zugriff (private) | 4 |
| [Tag 19](Tag19_2026-11-26/) | 26.11. | Konstruktoren, Fehlerbehandlung im Setter, Testen | 5 |
| [Tag 20](Tag20_2026-11-27/) | 27.11. | Mehrere Konstruktoren parallel, Zwischengrößen | 4 |
| [Tag 21](Tag21_2026-11-30/) | 30.11. | Klausurvorbereitung, Zwischengrößen im Konstruktor | 1 |

**Insgesamt:** 102 Programme

## SQL

Ab 02.12. Datenbanken. Details und Ausführen: [SQL/README.md](SQL/README.md)

| Tag | Datum | Thema | Dateien |
|---|---|---|---|
| [SQL Tag 1](SQL/Tag01_2026-12-02/) | 02.12. | SELECT, WHERE, ORDER BY, LIMIT, BETWEEN, IN (world) | 2 |
| [SQL Tag 2](SQL/Tag02_2026-12-03/) | 03.12. | LIKE, Aggregatfunktionen, erste JOINs (sakila) | 3 |
| [SQL Tag 3](SQL/Tag03_2026-12-04/) | 04.12. | JOINs über mehrere Tabellen (world) | 2 |
| [SQL Tag 4](SQL/Tag04_2026-12-07/) | 07.12. | GROUP BY, HAVING, COUNT/SUM/AVG, DATE() (sakila) | 2 |
| [SQL Tag 5](SQL/Tag05_2026-12-08/) | 08.12. | Datenbank anlegen: CREATE TABLE, Primär- und Fremdschlüssel (Zoo) | 3 |
| [SQL Tag 6](SQL/Tag06_2026-12-09/) | 09.12. | Abfragen, INSERT und DELETE mit Unterabfragen (Zoo) | 1 |
| [SQL Tag 7](SQL/Tag07_2026-12-10/) | 10.12. | Datenmodellierung: m:n, Selbstbezug, Workbench-Modell (DVD, Fußball) | 6 |
| [SQL Tag 8](SQL/Tag08_2026-12-11/) | 11.12. | Fußball-Modell nach Vorbild des Dozenten, Olympia-Modell | 5 |
| [SQL Tag 9](SQL/Tag09_2026-12-14/) | 14.12. | Datenbank für einen Onlineshop | 3 |

## Ausführen (Java)

Voraussetzung: ein JDK (z. B. Java 21 oder neuer).

```powershell
cd Tag05_2026-11-05\BierTrinken
javac -encoding UTF-8 *.java
java BierTrinken
```

Alle Dateien sind UTF-8-kodiert. Klassen mit Umlauten im Namen (z. B. `Hochzählen`) brauchen deshalb `-encoding UTF-8`.
