/*
 * Fehlerbehandlung in setter-Methoden,
 * um inkonsistente Übergabewerte zurückzuweisen,
 * hier: negative Länge oder Breite des Rechtecks
 * In Setter-Methode wird Fehlerbedingung geprüft.
 * Ist der Fehlerfall gegeben wird:
 * 1. Eine Fehlermeldung ausgegeben
 * 2. Das Attribut auf einen definierten Fehlerwert gesetzt.
 *    Hier bietet sich die Null an.
 * Nur wenn die Fehlerbedingung nicht erfüllt ist,
 * wird der übergebene Parameter an das Attribut weitergereicht.
 */

public class RechteckFehlerbehandlungHaupt {

	public static void main(String[] args) {
		System.out.println("Rechteck r1:");
		Rechteck r1 = new Rechteck();
		
			// schreibender Zugriff über setter-Methoden
		r1.setLaenge(-3);
		r1.setBreite(-5);
		
			// lesender Zugriff über getter-Methode:
		System.out.println("Laenge: "+r1.getLaenge());
		System.out.println("Breite: "+r1.getBreite());
		
	}

}
