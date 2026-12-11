# SQL Tag 8 – 11.12.2026

**Thema:** Fußball-Modell nach dem Vorbild des Dozenten (16 Tabellen, 21 Fremdschlüssel), Olympia-Modell

| Datei | Inhalt |
|---|---|
| [fussball_workbench.sql](fussball_workbench.sql) | Fußball-Meisterschaft wie im Dozenten-Modell, mit Testdaten und Abfragen |
| [schiri_aufgabe.mwb](schiri_aufgabe.mwb) | Workbench-Modell (EER-Diagramm) dazu |
| [olympia_aufgabe.txt](olympia_aufgabe.txt) | Aufgabenstellung Olympische Spiele |
| [olympia_workbench.sql](olympia_workbench.sql) | Olympia: Spiele, Wettkämpfe, Teilnehmer, Ergebnisse (9 Tabellen, 10 Fremdschlüssel) |
| [olympia.mwb](olympia.mwb) | Workbench-Modell (EER-Diagramm) dazu |

## Unterschiede zu meiner ersten Fassung (Tag 7)

- `Ortschaft`, `Heimstadion` und `Position` als eigene Tabellen
- Schiedsrichter und Linienrichter getrennt, Linienrichter über `Linienrichter_has_Spiel`
- Spieler mit zusammengesetztem Primärschlüssel (`idSpieler`, Mannschaft, Ortschaft)
- `Spielzeit` als DATETIME, Mannschaften zusätzlich über `Mannschaft_has_Spiel`
- Spielverlauf über `Spielverlauf`, `Event` und drei Zwischentabellen

## Olympia: wichtige Entscheidungen

- `Spiele` eindeutig über Jahr + Art + Ort: Sommer- und Winterspiele im selben Jahr am selben Ort sind erlaubt
- Wettbewerb (z. B. Weitsprung Männer) getrennt vom Wettkampf (Wettbewerb bei bestimmten Spielen, Haupt/Demonstration)
- `Nation` zweimal genutzt: Geburtsnation am Teilnehmer, Startnation und Alter in `Teilnehmer_has_Spiele`
- Platz und Ergebnis in `Teilnehmer_has_Wettkampf`

## Was ich heute gelernt habe

_Hier eigene Notizen ergänzen._
