
public class PrimaHauptÜUndÜ {

	public static void main(String[] args) {
		System.out.println("Dreieck d1:");
		Dreieck d1 = new Dreieck();
		d1.a=3;	d1.b=4;	d1.c=5;
		d1.istSchraffiert=true;
		d1.schreibe();
		
		System.out.println
		("\nVervielfachen mit Einheitsfaktor 2:");
		d1.vervielfache(2);		// 1 Faktor
		d1.schreibe();
		
		System.out.println
		("\nJetzt mit drei einzelnen Faktoren: 1, 2 u. 3");
		d1.vervielfache(1,2,3);	// 3 Faktoren
		d1.schreibe();

		
		System.out.println("\n\nPrisma p1:");
		Prisma p1 = new Prisma();
		p1.a=1;	p1.b=2;	p1.c=3;	p1.hoehe=4;
		p1.istSchraffiert=false;
		p1.schreibe();
		
		System.out.println
		("\nVervielfachen mit Einheitsfaktor 2:");
		p1.vervielfache(2);		// 1 Faktor
		p1.schreibe();
		
		System.out.println
		("\nJetzt mit vier einzelnen Faktoren: 1, 2, 3 u. 4");
		p1.vervielfache(1,2,3,4);	// 3 Faktoren
		p1.schreibe();
	}

}
