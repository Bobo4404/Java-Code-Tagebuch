
public class Dreieck {
	int a,
		b,
		c ;
	boolean istSchraffiert;
	
		// eigener Konstruktor:
	public Dreieck() {
		a = 0;
		b = 0;
		c = 0;
		istSchraffiert = false;
	}
	
	public void schreibe() {
		System.out.println
		(a+", "+b+", "+c+", "+istSchraffiert);
	}
}
