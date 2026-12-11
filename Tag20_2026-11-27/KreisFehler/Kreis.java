
public class Kreis {
	private double radius = 0.0;
	boolean istGefuellt = false;
	
	public double getRadius() {
		return radius;
	}
	
		// setter-Methode mit Fehlerbehandlung
	public void setRadius(double radius) {
		if (radius<0.0) {		// Fehlerbedingung
			System.out.println	// Fehlermeldung
				(">Fehler! Negativer Radius!");
			this.radius = 0.0;	// Fehlerwert
		} else
			this.radius = radius;
	}
}
