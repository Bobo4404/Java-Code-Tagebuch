/*
 * Beispiel für zwei Konstruktoren nebeneinander:
 * Einer ohne-, einer mit so vielen Parametern
 * wie die Klasse Attribute hat.
 * Beide können parallel existieren
 * aufgrund der Aussage des Polymorphismus
 * Wahlweise kann bei der Erzeugung
 * einer der beiden verwendet werden:
 * Soll ein Objekt mit Standardwerten,
 * hier: gleichseitiges Dreieck der Seitenlänge 1
 * ohne Schraffur
 * erzeugt werden,
 * verwendet man den Konstruktor ohne Parameter
 * u. hat damit bei minimalstem Aufwand das Objekt,
 * das am häufigsten verwendet wird.
 * Bei "Sonderwünschen" benutzt man den,
 * bei dem alle Parameter angegeben werden können.
 * Somit:
 * - Kompfort durch Auswahlmöglichkeit
 * - Vereinfachte Erzeugung eines Standardobjektes 
 */

public class DreieckMehrereKonstruktorenHaupt {

	public static void main(String[] args) {
		System.out.println("Dreieck d1:");		
			// Konstruktor ohne Parameter
			// Erzeugt D. mit Standardwerte:
		Dreieck d1 = new Dreieck();			
		d1.schreibe();

		System.out.println("\nDreieck d2:");		
			// Konstruktor mit 4 Par.:
		Dreieck d2 = new Dreieck(1, 2, 3, true);		
		d2.schreibe();
	}

}
