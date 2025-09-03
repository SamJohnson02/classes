package recursion1;

public class RecursionFeb13 {
	


	/* n! = n(n-1)(n-2)(n-3)*...*3*2*1
	 * 
	 * 0! = 1
	 * n! = n(n-1)! 
	 */

	public static long factorial(int n) {
		if (n == 0) return 1;

		long result = n*factorial(n-1); // recursive step

		return result;
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		
		String person = "none";

		person = xyz();
		
		System.out.println(person);

	}
	
	static String xyz() {
		String name = "john";
		return name;
	}


	public static void fun(int x) {
		if (x < 1) return;

		System.out.println(x);
		fun(x-1);

	}

	public static long fibinocci(int n) {
		if (n == 0 || n == 1) 
			return 1;

		long value = fibinocci(n-1) + fibinocci(n-2);

		return value;


	}

	static void puzzle(int counter)
	{
		if (counter == 0)
			return;
		else
		{
			System.out.print ("b" + counter);
			puzzle(--counter);
			return;
		}
	}



}
