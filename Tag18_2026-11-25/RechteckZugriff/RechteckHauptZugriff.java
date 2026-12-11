/*
 * Beispiel für Zugriffsmodifizierer: public u. private:
 * Durch "Kapselung" mit "private" vor dem Attribut
 * wird ein direkter lesender wie schreibender Zugriff
 * von außerhalb der Klasse unterbunden.
 * Es wird ein "Umweg" über getter- u. setter-Methoden erzwungen.
 * Getter-Methoden geben den Wert des entsprechenden Attributes
 * an die aufrufende Instanz außerhalb der Klasse zurück.
 * Setter-Methoden übergeben den Wert an das Attribut.
 * Zwei Varianten der setter-Methode.
 * Bei gleicher Benennung des Parameters wie des Attributes
 * tritt Effekt der "Verschattung" auf.
 * Das Attribut muss mit "this.*" referenziert werden.
 */

public class RechteckHauptZugriff {

	public static void main(String[] args) {
		System.out.println("Rechteck r1:");
		Rechteck r1 = new Rechteck();
		
			// direkter schreibender Zugriff:
			// r1.laenge = 3;
		
		// indirekter schreibender Zugriff über setter-Methode:
		r1.setLaenge(3);
		
			// direkter lesender Zugriff:
			// System.out.println("Laenge: "+r1.laenge);
		
		// indirekter lesender Zugriff über getter-Methode:
		System.out.println("Laenge: "+r1.getLaenge());
	}

}
