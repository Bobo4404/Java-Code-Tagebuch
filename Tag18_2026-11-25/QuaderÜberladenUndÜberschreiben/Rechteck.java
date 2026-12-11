
public class Rechteck {
	int laenge=0, breite=0;
	
		// Version mit <einem> Parameter:
		// vervielfacht sowohl laenge als auch breite
		// mit dem einheitsfaktor
	public void vervielfache(int einheitsfaktor) {
		laenge *= einheitsfaktor;
		breite *= einheitsfaktor;
	}
	
		// Version mit <zwei> Parametern:
		// vervielfacht die lange mit "faktorLaenge",
		// die breite mit "faktorBreite"
	public void vervielfache
		(int faktorLaenge, int faktorBreite) {
		laenge *= faktorLaenge;
		breite *= faktorBreite;
	}
	
	public void schreibe() {
		System.out.println("Laenge: "+laenge);
		System.out.println("Breite: "+breite);
	}
}
