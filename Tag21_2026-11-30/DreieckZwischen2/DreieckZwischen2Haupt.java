/*
 * Beispiel für Konstruktoren
 * mit allen möglichen Kombinationen von Parametern
 */

public class DreieckZwischen2Haupt {

	public static void main(String[] args) {
		System.out.println
		("d1 mit Konstruktor ohne Parameter:");
		Dreieck d1 = new Dreieck();
		d1.schreibe();

		System.out.println
		("\nd2 mit Konstruktor mit allen Par.:");
		Dreieck d2 = new Dreieck(3,4,5,true);
		d2.schreibe();
		
		System.out.println
		("\nd3 mit Konstruktor mit allen Par.:");
		Dreieck d3 = new Dreieck(2);
		d3.schreibe();
		
		System.out.println
		("\nd4 mit Konstruktor mit 2 int-Par.:");
		Dreieck d4 = new Dreieck(6,7);
		d4.schreibe();
		
		System.out.println
		("\nd5 mit Konstruktor mit 1 bool-Par.:");
		Dreieck d5 = new Dreieck(true);
		d5.schreibe();
		
		System.out.println
		("\nd6 mit Konstruktor mit 1 int u. 1 bool-Par.:");
		Dreieck d6 = new Dreieck(8, true);
		d6.schreibe();
		
		System.out.println
		("\nd7 mit Konstruktor mit 2 int u. 1 bool-Par.:");
		Dreieck d7 = new Dreieck(9, 10, true);
		d7.schreibe();
		
		System.out.println
		("\nd8 mit Konstruktor mit 3 int-Par.:");
		Dreieck d8 = new Dreieck(1,2,3);
		d8.schreibe();
		
		
	}

}
