package a6;

import java.util.HashMap;

public class Driver {
	
	private static HashMap<Integer, Long> cache = new HashMap<>();
	
	public static long fib1(int n) {
		if (n == 0 || n == 1) return 1;
		return fib1(n-1) + fib1(n-2);
		
	}
	
	//memoizing
	public static long fib2(int n) {
		if (cache.containsKey(n))
			return cache.get(n);
		
		if (n == 0 || n == 1) {
			cache.put(n, 1l);
			return 1;
		}
		long out1 = fib2(n-1);
		long out2 = fib2(n-1);
		cache.put(n, out1 + out2);
		
		return out1 + out2;
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		System.out.println(fib1(45));
		System.out.println(fib2(45));
		

	}

}
