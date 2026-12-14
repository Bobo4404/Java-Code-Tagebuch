# SQL Tag 9 – 14.12.2026

**Thema:** Datenbank für einen Onlineshop (7 Tabellen, 7 Fremdschlüssel)

| Datei | Inhalt |
|---|---|
| [shop_auftrag.txt](shop_auftrag.txt) | Auftrag des Kunden |
| [shop_workbench.sql](shop_workbench.sql) | Schema `Shop` mit Testdaten und Abfragen für die Shopseiten |
| [shop.mwb](shop.mwb) | Workbench-Modell (EER-Diagramm) |

## Wichtige Entscheidungen

- Nicht in der Datenbank: Warenkorb (Session), Versandkosten, Zahlungsart (nur Vorkasse), Land/Firma (nur Deutschland, nur Privatpersonen)
- `Artikel.Preis` ist netto, die 19 % MwSt kommen bei Anzeige und Rechnung dazu
- `Bestellung_has_Artikel.Einzelpreis` hält den Preis zum Bestellzeitpunkt fest
- `Lieferadresse` pro Bestellung wählbar, leer = Lieferung an die Kundenadresse
- `Rechnung` (1:1 zur Bestellung) speichert die Rechnungsadresse, damit spätere Änderungen der Kundendaten alte Rechnungen nicht verändern
- Passwort nur als Hash (`password_hash()` in PHP)

## Was ich heute gelernt habe

_Hier eigene Notizen ergänzen._
