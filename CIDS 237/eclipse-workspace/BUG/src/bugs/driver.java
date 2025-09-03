package bugs;

public class driver {

	public static void main(String[] args) {
		
		int x = 13;
		int y = 17;
		
		while (x != y) {
			if (x > y) {
				y += 17;
			}
			if (x < y) {
				x += 13;
			}
		}	
		
		System.out.println(x);
		
		
		
		
		
		
		


	}

}
