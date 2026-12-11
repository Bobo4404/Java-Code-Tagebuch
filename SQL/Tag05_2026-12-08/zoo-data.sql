INSERT INTO `futter` (`FutterID`, `Futtername`, `Futterbeschreibung`) VALUES (1, 'Brot', ''), 
(2, 'Obst', ''), 
(3, 'Fischfutter trocken', ''), 
(4, 'Fleisch', ''), 
(5, 'Gemuese', ''), 
(6, 'Fisch', ''), 
(7, 'Hafer', ''), 
(8, 'Heu', ''), 
(9, 'Maus', ''), 
(10, 'Banane', ''); 

INSERT INTO `futterration` (`FutterrationsID`, `TierID`, `FutterID`, `Menge`, `Fuetterungszeit`) VALUES (1, 2, 3, 'klein', '11:00:00'), 
(2, 1, 3, 'klein', '11:00:00'), 
(3, 3, 2, '0.5 kg', '09:00:00'), 
(4, 4, 2, '0.5 kg', '09:00:00'), 
(5, 3, 5, '1 kg', '14:00:00'), 
(6, 4, 5, '1kg', '14:00:00'), 
(7, 5, 7, '1 Fuder', '11:00:00'), 
(8, 6, 7, '1 Fuder', '11:00:00'), 
(9, 5, 8, '1 Gabel', '16:00:00'), 
(10, 6, 8, '1 Gabel', '16:00:00'), 
(11, 7, 6, '0.5 kg', '09:00:00'), 
(12, 8, 6, '0.5 kg', '09:00:00'), 
(13, 7, 9, '2', '13:00:00'), 
(14, 8, 9, '2', '13:00:00'); 


INSERT INTO `gattung` (`GattungsID`, `Gattungsname`, `Beschreibung`) VALUES (1, 'Loewe', ''), 
(2, 'Goldfisch', ''), 
(3, 'Elefant', ''), 
(4, 'Weissstorch', ''), 
(5, 'Orang-Utan', ''), 
(6, 'Schimpanse', ''), 
(7, 'Haengebauchschwein', ''), 
(9, 'Hausgans', ''), 
(10, 'Esel', ''); 


INSERT INTO `gehege` (`GehegeID`, `Gehegename`) VALUES (1, 'Affenhaus'), 
(2, 'Streichelzoo'), 
(3, 'Aquarium'), 
(4, 'Freigehege'); 

INSERT INTO `gehegebetreuung` (`BetreuungsID`, `MitarbeiterID`, `GehegeID`) VALUES (1, 1, 1), 
(2, 2, 2), 
(3, 3, 3), 
(4, 4, 4), 
(5, 2, 1), 
(6, 5, 1), 
(7, 5, 4); 

INSERT INTO `tier` (`TierID`, `Name`, `Geschlecht`, `Geburtsdatum`, `GattungsID`, `GehegeID`) VALUES (1, 'Nemo', 'm', '2006-11-20', 2, 3), 
(2, 'Eva', 'w', '2005-05-12', 2, 3), 
(3, 'Hugo', 'm', '2004-01-01', 5, 1), 
(4, 'Elise', 'w', '2004-03-03', 5, 1), 
(5, 'Hansi', 'm', '2000-01-02', 10, 2), 
(6, 'Wilhelmine', 'w', '0000-00-00', 10, 2), 
(7, 'Omo', 'm', '1999-01-01', 3, 4), 
(8, 'Uli', 'm', '2000-01-01', 4, 4), 
(12, 'Horst', 'w', '2007-12-06', 2, 0); 


INSERT INTO `tierpfleger` (`TierpflegerID`, `Anrede`, `Name`, `Vorname`, `Strasse`, `PLZ`, `Ort`, `Telefon`, `email`) VALUES (1, 'Herr', 'Meier', 'Otto', 'Otto-Strasse 10', '47259', 'Duisburg', '0203-889911', NULL), 
(2, 'Frau', 'Werter', 'Iris', 'Werter Platz 5', '47045', 'Duisburg', '0203-778822', NULL), 
(3, 'Frau', 'Heizmann', 'Eva', 'Heizstr. 6', '47200', 'Duisburg', '0203-60889', NULL), 
(4, 'Herr', 'Mieser', 'Gerd', 'Mieser Weg 1', '57300', 'Duisburg', '0203-456789', NULL);