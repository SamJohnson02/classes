package mergeSort;

import java.util.Arrays;

public class Merge {

	static int numElements = 8;

	static long[] array = {43,67,22,5,22,67,13,56};

	public static void main(String[] args) {
		mergeSort();
		System.out.println(Arrays.toString(array));

	}


	public static void mergeSort() // called by main()
	{ // provides workspace
		long[] workSpace = new long[numElements];
		recMergeSort(workSpace, 0, numElements - 1);
	}
	private static void recMergeSort(long[] workSpace, int lowerBound, int upperBound) {
		//displayRange(lowerBound, upperBound);
		if (lowerBound == upperBound) // if range is 1,
			return; // no use sorting
		else { // find midpoint
			int mid = (lowerBound + upperBound) / 2;
			// sort low half
			recMergeSort(workSpace, lowerBound, mid);
			// sort high half
			recMergeSort(workSpace, mid + 1, upperBound);
			// merge them
			merge(workSpace, lowerBound, mid + 1, upperBound);
		} // end else
	}

	private static void merge(long[] workSpace, int lowPtr, int highPtr, int upperBound) {
		int j = 0; // workspace index
		int lowerBound = lowPtr;
		int mid = highPtr - 1;
		int n = upperBound - lowerBound + 1; // # of items
		while (lowPtr <= mid && highPtr <= upperBound)
			if (array[lowPtr] < array[highPtr])
				workSpace[j++] = array[lowPtr++];
			else
				workSpace[j++] = array[highPtr++];
		while (lowPtr <= mid)
			workSpace[j++] = array[lowPtr++];
		while (highPtr <= upperBound)
			workSpace[j++] = array[highPtr++];
		for (j = 0; j < n; j++)
			array[lowerBound + j] = workSpace[j];
	}

}
