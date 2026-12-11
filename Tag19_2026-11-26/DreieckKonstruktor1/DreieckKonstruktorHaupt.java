/*
 * Herleitung von Konstruktoren:
 * Eigener Konstruktor,
 * der genauso heißt wie die Klasse,
 * keine Rückgabewert hat -auch kein void-
 * (vorerst ohne Parameter).
 * In dieser Version noch keine Ersparniss
 * gegenüber der Verwendung des Standardkonstruktors,
 * sogar umgekehrt mehr Aufwand
 * durch die Definition des eigenen Konstuktors!
 */

public class DreieckKonstruktorHaupt {

	public static void main(String[] args) {
			// Erzeugung mit selbst definiertem Konstruktor:
		Dreieck d1 = new Dreieck();
		
			// Einzelne Belegung:
		d1.a = 3;
		d1.b = 4;
		d1.c = 5;
		d1.istSchraffiert = true;

			// Ausgabe:
		d1.schreibe();
	}

}
