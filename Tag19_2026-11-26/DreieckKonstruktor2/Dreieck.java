
public class Dreieck {
	int a,
		b,
		c ;
	boolean istSchraffiert;
	
		// eigener Konstruktor
		// mit so vielen Parametern
		// wie die Klasse Attribut hat:
	public Dreieck(int a, int b, int c, boolean iS) {
		this.a = a;
		this.b = b;
		this.c = c;
		istSchraffiert = iS;
	}
	
	public void schreibe() {
		System.out.println
		(a+", "+b+", "+c+", "+istSchraffiert);
	}
}
