public class SortableArray {

	private long[] array;    // ref to array theArray
	private int numElements; // number of data items

	public SortableArray(int max) // constructor
	{
		array = new long[max]; // create array
		numElements = 0;
	}

	public void insert(long value) // put element into array
	{
		array[numElements] = value; // insert it
		numElements++; // increment size
	}

	public void display() // displays array contents
	{
		for (int j = 0; j < numElements; j++) // for each element,
			System.out.print(array[j] + " "); // display it
		System.out.println("");
	}

	public void displayRange(int low, int high) // displays array contents
	{
		for (int j = low; j <= high; j++) // for each element,
			System.out.print(array[j] + " "); // display it
		System.out.println("");
	}
	
	public void mergeSort() // called by main()
	{ // provides workspace
		long[] workSpace = new long[numElements];
		recMergeSort(workSpace, 0, numElements - 1);
	}

	private void recMergeSort(long[] workSpace, int lowerBound, int upperBound) {
		displayRange(lowerBound, upperBound);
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

	private void merge(long[] workSpace, int lowPtr, int highPtr, int upperBound) {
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
	} // end merge()
		// -----------------------------------------------------------

}
