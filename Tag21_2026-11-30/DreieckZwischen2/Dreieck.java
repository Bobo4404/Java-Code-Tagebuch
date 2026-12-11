
public class Dreieck {
	int a, b, c;
	boolean istSchraffiert;
	
		// a,b,c,iS
		// alle Werte werden weitergegeben
	public Dreieck
		(int a, int b, int c, boolean iS) {
		this.a = a;
		this.b = b;
		this.c = c;
		istSchraffiert = iS;
	}
	
		// a,b,c
		// Seiten werden weitergegeben
		// iS auf "false" gesetzt
	public Dreieck (int a, int b, int c) {
		this.a = a;
		this.b = b;
		this.c = c;
		istSchraffiert = false;
	}
	
		// seite1,seite1,seite2, iS
		// gleichschenkliges, nicht schraf. D.
	public Dreieck(int s1, int s2, boolean iS) {
		a = b = s1;
		c = s2;
		istSchraffiert = iS;
	}
	
		// seite1,seite1,seite2,false
		// gleichschenkliges, nicht schraf. D.
	public Dreieck(int s1, int s2) {
		a = b = s1;
		c = s2;
		istSchraffiert = false;
	}
		
		// seite, seite, seite, iS
		// gleichseitiges D. der übergebenen Seitenlänge
		// iS wird weitergegeben
	public Dreieck(int seite, boolean iS) {
		a = b = c = seite;
		istSchraffiert = iS;
	}
	
		// seite, seite, seite, false
		// gleichseitiges nicht schraf. D.
		// der übergebenen Seitenlänge
	public Dreieck(int seite) {
		a = b = c = seite;
		istSchraffiert = false;
	}
	
		// is: Einheitsdreieck, iS weitergeben
	public Dreieck(boolean iS) {
		a = b = c = 1;
		istSchraffiert = iS;
	}
	
		// 1,1,1,false
		// nicht schraf. Einheitsdreieck
		// mit Seitenlänge 1
	public Dreieck() {
		a = b = c = 1;
		istSchraffiert = false;
	}
	
	public void schreibe() {
		System.out.println
		(a+", "+b+", "+c+", "+istSchraffiert);
	}
}
