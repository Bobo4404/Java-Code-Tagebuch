
public class Quader extends Rechteck {
	int hoehe=0;
	
		// Methode überschreibe <und> ist überladen
	public void vervielfache(int einheitsfaktor) {
		super.vervielfache(einheitsfaktor);
		hoehe *= einheitsfaktor;
	}

	public void vervielfache
		(int faktorLaenge, int faktorBreite, int faktorHoehe) {
		super.vervielfache(faktorLaenge, faktorBreite);
		hoehe *= faktorHoehe;
	}
	
	public void schreibe() {
		super.schreibe();
		System.out.println("Hoehe:  "+hoehe);
	}
}
