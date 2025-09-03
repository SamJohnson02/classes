package insertion;

import java.util.Arrays;

public class InsertionSort {
	public static void insertionSort(long[] array) {
		
		for (int i = 0; i < array.length; i++) {
			long item = array[i];

			for (int j = 0; j < i; j++) {
				if (item < array[j]) {
					for ( int k = i - 1; k >= j; k--) {
						array[k+1] = array[k];
					}
					array[j] = item;
					break;
				}
			}
		}
	}
	
	public static void insertionSort2(long[] array) {
		
		for (int i = 0; i < array.length; i++) {
			long item = array[i];
			
			// find where the item goes
			int j = 0;
			for (; j < i; j++) {
				if (item < array[j]) {
					break;
				}
			}
			// j is now the index of where the item should go
			
			// make room for item
			for ( int k = i - 1; k >= j; k--) {
				array[k+1] = array[k];
			}
			// insert item at j
			array[j] = item;
		}
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		long[] arr = new long[] {2,5,2,8,5,19,1};
		
		System.out.println(Arrays.toString(arr));
		insertionSort2(arr);
		System.out.println(Arrays.toString(arr));

	}

}
