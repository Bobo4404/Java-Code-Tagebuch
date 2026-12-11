
public class Dreieck {
	int a=0, b=0, c=0;
	boolean istSchraffiert=false;

		// vervielfacht alle Seiten mit Einheitsfaktor
	public void vervielfache(int einheitsfaktor) {
		a*=einheitsfaktor;	b*=einheitsfaktor;
		c*=einheitsfaktor;
	}
	
		// vervielfachen mit drei einzelnen Faktoren
	public void vervielfache
		(int faktorA, int faktorB, int faktorC) {
		a*=faktorA;	b*=faktorB; c*=faktorC;
	}

	public void schreibe() {
		System.out.println("a:"+a+", b:"+b+", c:"+c);
		System.out.println
		("Ist es schraffiert? "+istSchraffiert);
	}
}
