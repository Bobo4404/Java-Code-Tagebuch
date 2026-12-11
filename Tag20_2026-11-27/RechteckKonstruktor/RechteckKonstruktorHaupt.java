/*
 * Beispiel für eine Klasse 
 * mit einem selbst definierten Konstruktor,
 * der genauso viele Parameter hat
 * wie die Klasse Attribute.
 * Damit ist Erzeugung u. Belegung
 * eines Objektes einer Klasse
 * in nur einem Befehl möglich.
 */

public class RechteckKonstruktorHaupt {

	public static void main(String[] args) {
//		System.out.println("Rechteck r1:");
//		
//		Rechteck r1 = new Rechteck();
//		r1.laenge = 3;
//		r1.breite = 5;
//		
//		r1.schreibe();
		
		System.out.println("Rechteck r2:");
		
			// eigener Konstruktor mit 2 Par.
		Rechteck r2 = new Rechteck(2, 4);
		
		r2.schreibe();
	}

}
