
public class Dreieck {
	int a,
		b,
		c;
	boolean istSchraffiert;

		// allgemeinster Konstruktor:
	public Dreieck
	(int a, int b, int c, boolean iS) {
		this.a = a;
		this.b = b;
		this.c = c;
		istSchraffiert = iS;
	}
	
		// Kon. ohne Parameter
		// erzeugt gleichseitiges D.
		// der Seitenlänge 1
	public Dreieck() {
		a = 1;
		b = 1;
		c = 1;
		istSchraffiert = false;
	}
	
 	public void schreibe() {
		System.out.println
		(a+", "+b+", "+c+", "+istSchraffiert);
	}
}
