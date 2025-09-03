
public class Driver {

	
	public static int fib(int n) {
		
		System.out.println("In fib, n = " + n);
		
		//if (n == 1 || n == 0) return 1;
		
		return fib(n-1) + fib(n-2);		
		
	}
	
	
	public static void main(String[] args) {
		
		System.out.println(fib(5));

	}

}
