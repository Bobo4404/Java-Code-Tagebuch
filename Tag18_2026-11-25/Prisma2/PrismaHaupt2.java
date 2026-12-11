
/*
 * Beispiel für das Überschreiben von Methoden:
 * In Superklasse "Dreieck" wird Methode "schreibe()" definiert,
 * die die Attribute ausgibt.
 * In Subklasse soll auch eine Methode zur Ausgabe
 * der Objekte definert werden.
 * Sie soll auf Basis der geerbten arbeiten,
 * die Funktionalität jedoch um die Ausgabe
 * des dazugekommenen Attributs "hoehe" erweitern.
 * Deshalb wird dort eine Methode
 * gleichen Namens und gleicher Parameterliste definiert.
 * Sie <überschreibt> die geerbte,
 * hier: erweitert die Funktionalität
 */

public class PrismaHaupt2 {

	public static void main(String[] args) {
		System.out.println
		("Objekt der Superklasse Dreieck: d1:");
		Dreieck d1 = new Dreieck();
		d1.a=3;		d1.b=4;		d1.c=5;
		d1.istSchraffiert=true;
		d1.schreibe();

		System.out.println
		("\nObjekt der Subklasse Prisma: p1:");
		Prisma p1 = new Prisma();
		p1.schreibe();
	}
}
