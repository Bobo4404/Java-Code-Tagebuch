# SQL Tag 8 – 11.12.2026

**Thema:** Fußball-Modell nach dem Vorbild des Dozenten (16 Tabellen, 21 Fremdschlüssel)

| Datei | Inhalt |
|---|---|
| [fussball_workbench.sql](fussball_workbench.sql) | Fußball-Meisterschaft wie im Dozenten-Modell, mit Testdaten und Abfragen |
| [schiri_aufgabe.mwb](schiri_aufgabe.mwb) | Workbench-Modell (EER-Diagramm) dazu |

## Unterschiede zu meiner ersten Fassung (Tag 7)

- `Ortschaft`, `Heimstadion` und `Position` als eigene Tabellen
- Schiedsrichter und Linienrichter getrennt, Linienrichter über `Linienrichter_has_Spiel`
- Spieler mit zusammengesetztem Primärschlüssel (`idSpieler`, Mannschaft, Ortschaft)
- `Spielzeit` als DATETIME, Mannschaften zusätzlich über `Mannschaft_has_Spiel`
- Spielverlauf über `Spielverlauf`, `Event` und drei Zwischentabellen

## Was ich heute gelernt habe

_Hier eigene Notizen ergänzen._
