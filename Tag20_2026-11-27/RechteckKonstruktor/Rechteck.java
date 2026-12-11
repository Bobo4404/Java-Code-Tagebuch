
public class Rechteck {
	int laenge,
		breite;
	
		// allgemeinster eigener Konstruktor
		// mit so vielen Parametern 
		// wie die Klasse Attribute hat:
	public Rechteck(int laenge, int breite) {
		this.laenge = laenge;
		this.breite = breite;
	}
	
//		// eigener Konstruktor ohne Parameter:
//	public Rechteck() {
//		System.out.println
//		("Hier ist der Konstruktor!");
//		laenge = 0;
//		breite = 0;
//	}
	
	public void schreibe() {
		System.out.println("Laenge: "+laenge);
		System.out.println("Breite: "+breite);
	}
}
