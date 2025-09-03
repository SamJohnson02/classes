package Selection;

import java.util.Arrays;

public class selectionSortClass {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		long[] arr = new long[] {35,65,30,60,20};
		//System.out.println(Arrays.toString(arr));

		//selectionSort(arr);

		//System.out.println(Arrays.toString(arr));
		
		int output = f(0, 0);
		System.out.println(output);



	}

	public static void selectionSort(long[] array) {

		for (int j = 0; j < array.length; j++) {

			int indexOfSmallest = j;

			for (int i = j; i < array.length; i++) {	
				if (array[indexOfSmallest] > array[i]) {
					indexOfSmallest = i;
				}
			}

			long temp = array[j];
			array[j] = array[indexOfSmallest];
			array[indexOfSmallest] = temp;

		}
	}


	private static int f(int val, int n) {
		if (n == 2)
			return val;
		val++;
		f(val,n+1);
		val++;
		return val;
	}

}

