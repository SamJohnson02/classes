package blah;

import java.util.Arrays;

public class mainA {

	public static void main(String[] args) {

		int[] arr = {1,2,3,4,5,0};

		//System.out.println(factorial(6, 2));
		//System.out.println(doubleCap(arr));
		
		f(2);
	}

	public static int factorial(int n, int m) {
		if (n == m)
			return m;

		return n + factorial(n -1, m);
	}

	public static int doubleCap(int[] arr) {

		int[] newArr = new int[arr.length * 2];

		for (int i =0; i < arr.length; i++) {
			newArr[i] = arr[i];
		}

		return newArr.length;
	}

	private static void ff(int val, int n) {
		if (n < 0)
			return;
		System.out.println(val);
		ff(val + 1,n-1);
		System.out.println(val);
	}
	
	private static void f(int n) {
		if (n <= 0) {
		System.out.println(n);
		return;
		}
		System.out.println(n);
		f(n-1);
		System.out.println(n);
		f(n-1);
		System.out.println(n);
		}





}

