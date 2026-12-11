
public class Prisma extends Dreieck {
	int hoehe=0;
	
		// überschreibt geerbte Methode
		// u. vervielfacht auch die Höhe
	public void vervielfache(int einheitsfaktor) {
		super.vervielfache(einheitsfaktor);
		hoehe *= einheitsfaktor;
	}

		// vervielfacht mit 4 einzelnen Faktoren:
	public void vervielfache
		(int faktorA, int faktorB, int faktorC, int faktorHoehe) {
		super.vervielfache
			(faktorA, faktorB, faktorC);
		hoehe *= faktorHoehe;
	}

	public void schreibe() {
		super.schreibe();
		System.out.println("Hoehe: "+hoehe);
	}
}
