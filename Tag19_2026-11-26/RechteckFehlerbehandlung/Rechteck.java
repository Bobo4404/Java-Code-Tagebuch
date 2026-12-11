
public class Rechteck {
	private int laenge=0, breite=0;
	
	public int getLaenge() {
		return laenge;
	}
	
		// setter-Methode mit Fehlerbehandlung:
	public void setLaenge(int laenge) {
		if (laenge < 0) {		// Fehlerbedingung
			System.out.println	// Fehlermeldung
			("> Fehler! Negativer Wert für die Länge!");
			this.laenge = 0;	// Fehlerwert
		} else
			this.laenge = laenge;
	}
	
	public int getBreite() {
		return breite;
	}
	
	public void setBreite(int breite) {
		if (breite < 0) {
			System.out.println
			("> Fehler! Negativer Wert für die Breite!");
			breite = 0;
		} else
			 this.breite = breite;
	}
}
