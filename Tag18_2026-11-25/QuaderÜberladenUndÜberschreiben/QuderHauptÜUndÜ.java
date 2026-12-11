/*
 * Beispiel für gleichzeitiges Überladen
 * u. Überschreiben von Methoden:
 * In Superklasse werden zwei überladene Methoden definiert:
 * Beide heißen sie "vervielfache()".
 * Eine hat einen Parameter u. vervielfacht damit
 * sowohl die breite als auch die laenge,
 * die zweite hat zwei einzelne Faktoren,
 * den ersten "faktorLaenge" für die laenge,
 * den zweiten "faktorBreite" für die breite.
 * 
 * Beide Methoden werden vererbt in die Subklasse.
 * Dort soll die Methode mit einem Parameter
 * auch das hinzugekommene Attribut vervielfachen.
 * Diese erreiche ich durch Überschreiben der Methode:
 * Zuerst rufe ich die Methode der Superklasse auf,
 * um laenge u. breite zu vervielfachen.
 * Danach multipliziere ich auch noch die hoehe.
 * Diese Methode ist überladen u. überschreibt!
 * 
 * Es soll eine weiter Methode geben,
 * die für jedes der Attribute einen extra Faktor vorsieht,
 * wie auch in der Superklasse.
 * Nur sind es dieses Mal drei Attribute
 * u. damit auch drei benötigte Faktoren.
 * Die Methode mit drei Attributen
 * überlädt die zwei schon vorhandenen weiter.
 */

public class QuderHauptÜUndÜ {

	public static void main(String[] args) {
		System.out.println
		("Objekt der Superklasse: Rechteck r1:");
		Rechteck r1 = new Rechteck();
		r1.laenge=3;		r1.breite=5;
		r1.schreibe();
		
		System.out.println
		("\nJetzt vervielfache ich mit Einheitsfaktor 2:");
		r1.vervielfache(2);		// 1 Parameter
		r1.schreibe();
		
		System.out.println ("\nJetzt vervielfache ich");
		System.out.println ("mit der Version mit 2 Faktoren: ");
		System.out.println ("Die Länge mit 3, die Breite mit 4: ");
		r1.vervielfache(3,4);	// 2 Parameter
		r1.schreibe();

		
		System.out.println
		("\n\nObjekt der Subklasse: Quader q1:");
		Quader q1 = new Quader();
		q1.laenge=1;		q1.breite=2;		q1.hoehe=3;
		q1.schreibe();
		
		System.out.println
		("\nJetzt vervielfache ich mit Einheitsfaktor 2:");
		q1.vervielfache(2);		// 1 Parameter
		q1.schreibe();
		
		System.out.println
		("\nJetzt mit drei einzelnen Faktoren: 2, 3 u. 4:");
		q1.vervielfache(2, 3, 4);
		q1.schreibe();
	}

}
