
public class DreieckZugriffHaupt {

	public static void main(String[] args) {
		System.out.println("Dreieck d1:");
		Dreieck d1 = new Dreieck();
		
//			// direkter schreibender Zugriff
//			// unterbunden wegen Kapselung der Attribute
//			// Fehlermeldung: "... is not visible"
//		d1.a = 3;
//		d1.b = 4;
//		d1.c = 5;
//		d1.istSchraffiert = true;
		
			// indirekter schreibender Zugriff
			// über setter-Methoden
		d1.setA(3);
		d1.setB(4);
		d1.setC(5);
		d1.setIstSchraffiert(true);
		
//			// direkter lesender Zugriff
//			// unterbunden wegen Kapselung der Attribute
//		System.out.println("a: "+d1.a);
//		System.out.println("b: "+d1.b);
//		System.out.println("c: "+d1.c);
//		System.out.println
//		("Ist es schraffiert? "+d1.istSchraffiert);

			// indirekter lesender Zugriff
			// über getter-Methoden:
		System.out.println("a: "+d1.getA());
		System.out.println("b: "+d1.getB());
		System.out.println("c: "+d1.getC());
		System.out.println
		("Ist es schraffiert? "+d1.getIstSchraffiert());
		
	}

}
