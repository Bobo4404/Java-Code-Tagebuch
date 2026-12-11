
/*
 * Fehlerbehandlung in setter-Methode:
 * Es soll die Übergabe eines inkonsistenten Wertes
 * für den Radius, hier: ein negativer Wert,
 * vermieden werden.
 * Tritt der Fehlerfall ein,
 * dass der übergebene Radius echt kleiner als Null ist,
 * wird eine Fehlermeldung ausgegeben
 * u. das Attribut auf einen definierten
 * Fehlerwert gesetzt.
 * Hier bietet sich die Null an.
 * Nur anderfalls,
 * falls die Fehlerbedingung nicht erfüllt 
 * u. somit die Eingabe korrekt ist,
 * wird sie an das Attribut weitergereicht. 
 */

public class KreisFehlerHaupt {

	public static void main(String[] args) {
		System.out.println("Kreis k1:");
		Kreis k1 = new Kreis();
		
			// Aufruf der Setter-Methode
			// mit Fehlerbehandlung
		k1.setRadius(-1.0);
		
		System.out.println(k1.getRadius());
	}

}
