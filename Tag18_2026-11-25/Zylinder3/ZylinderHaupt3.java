/*
 * Weiteres Beispiel zum Überschreiben von Methoden:
 * In Subklasse wird geerbte Methode "schreibe()"
 * überschrieben.
 */

public class ZylinderHaupt3 {

	public static void main(String[] args) {
		System.out.println
		("Objekt der Superklasse Kreis: k1");
		Kreis k1 = new Kreis();
		k1.radius = 1.0;
		k1.istGefuellt = true;
		k1.schreibe();

		System.out.println
		("\nObjekt der Subklasse Zylinder: z1");
		Zylinder z1 = new Zylinder();
		z1.radius = 2.0;
		z1.istGefuellt = false;
		z1.hoehe = 3.0;
		z1.schreibe();
	}

}
