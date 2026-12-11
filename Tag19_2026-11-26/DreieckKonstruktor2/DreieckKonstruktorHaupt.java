/*
 * Zweite Version,
 * die dem selbst definierten Konstruktor
 * so viele Parameter spendiert
 * wie die Klasse Attribute hat.
 * Dadurch Erzeugung u. Belegung eines Objektes
 * in nur einem Befehl möglich!
 */

public class DreieckKonstruktorHaupt {

	public static void main(String[] args) {
//			// Erzeugung mit selbst definiertem Konstruktor:
//		Dreieck d1 = new Dreieck();
//		
//			// Einzelne Belegung:
//		d1.a = 3;
//		d1.b = 4;
//		d1.c = 5;
//		d1.istSchraffiert = true;

			// Erzeugung mit Kon. mit 4 Parametern:
		Dreieck d2 = new Dreieck(3,4,5,true);
		
			// Ausgabe:
		d2.schreibe();
	}

}
