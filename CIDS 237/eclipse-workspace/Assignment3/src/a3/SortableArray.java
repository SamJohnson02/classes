package a3;

import java.util.Arrays;

/*
 * simple version of quick sort
 * pivot is selected as the rightmost element in the subarray
 * */
public class SortableArray {

	private long[] array; // ref to array theArray
	private int nElems; // number of data items
	// --------------------------------------------------------------

	public SortableArray(int max) // constructor
	{
		array = new long[max]; // create the array
		nElems = 0; // no items yet
	}

	// --------------------------------------------------------------
	public void insert(long value) // put element into array
	{
		array[nElems] = value; // insert it
		nElems++; // increment size
	}

	public long get(int index) {
		return array[index];
	}

	public int size() {
		return nElems;
	}

	public float quickMedian() {
		return getMiddleValue(0, nElems - 1, array[nElems - 1]);
	}

	public float getMiddleValue(int left, int right, long pivot) {

		if (right - left <= 0) // if size <= 1,
			return 0; // already sorted

		else { // size is 2 or larger
			int targetIndex = nElems / 2;
			int index = partitionIt(left, right, pivot);

			if (nElems % 2 == 1) { // odd
				return getIndex(index, targetIndex);
			} else { // even
				return ((getIndex(index, targetIndex -1)
						+ getIndex(index, targetIndex)) / 2.0f);
			}
		}
	}

	public float getIndex(int index, int targetIndex) {
		while (index != targetIndex) {

			if (index > targetIndex) {
				index = partitionIt(0, index - 1, array[index - 1]);

			} else if (index < targetIndex) {
				index = partitionIt(index + 1, nElems -1, array[nElems -1]);
			}
		}
		return array[index];
	} // needs to only partition indecies not checked yet

	public String toString() // displays array contents
	{
		return  "Capacity: " + array.length +
				"\nElements: " + nElems + 
				"\nContent:" + Arrays.toString(array);
	}

	// --------------------------------------------------------------
	public void display() // displays array contents
	{
		System.out.print("A=");
		for (int j = 0; j < nElems; j++) // for each element,
			System.out.print(array[j] + " "); // display it
		System.out.println("");
	}

	// --------------------------------------------------------------
	public void quickSort() {
		recQuickSort(0, nElems - 1);
	}

	// --------------------------------------------------------------
	public void recQuickSort(int left, int right) {
		if (right - left <= 0) // if size <= 1,
			return; // already sorted
		else // size is 2 or larger
		{
			long pivot = array[right]; // rightmost item
			// partition range
			int partition = partitionIt(left, right, pivot);
			recQuickSort(left, partition - 1); // sort left side
			recQuickSort(partition + 1, right); // sort right side
		}
	} // end recQuickSort()
	// --------------------------------------------------------------

	public int partitionIt(int left, int right, long pivot) {
		int leftPtr = left; // left 
		int rightPtr = right - 1; // skip the pivot (rightmost value)

		while (true) { // find bigger item
			while (array[leftPtr] < pivot)
				leftPtr++; // (nop)
			// find smaller item
			while (rightPtr > 0 && array[rightPtr] >= pivot)
				rightPtr--; // (nop)

			if (leftPtr >= rightPtr) // if pointers cross,
				break; // partition done
			else // not crossed, so
				swap(leftPtr, rightPtr); // swap elements
		} // end while(true)
		swap(leftPtr, right); // restore pivot
		return leftPtr; // return pivot location
	} // end partitionIt()
	// --------------------------------------------------------------

	public void swap(int dex1, int dex2) // swap two elements
	{
		long temp = array[dex1]; // A into temp
		array[dex1] = array[dex2]; // B into A
		array[dex2] = temp; // temp into B
	} // end swap(
	// --------------------------------------------------------------

	public long quickSelect(int targetIndex) {
		return 0;
	}


} 
