import java.util.Arrays;

class UnorderedArray {

	private long[] array; // reference to array of data
	private int numElements; // number of data items

	
	public UnorderedArray(int max) // constructor
	{
		array = new long[max]; // create the array
		numElements = 0; // no items yet
	}

	
	public int size() {
		return numElements;
	}
	

	// search for "searchKey" using Linear Search (Sequential Search)
	// return index of value if found; otherwise, return numElements
	public int find(long searchKey) { // find specified value
		
		for (int j = 0; j < numElements; j++) // for each element,
			if (array[j] == searchKey) // found item?
				return j;
		
		return numElements; // not found
	} // end find()


	
	public void insert(long value) // put element into array
	{
		array[numElements] = value; // insert it
		numElements++; // increment size
	}

	
	// delete a value from the array
	// return true if a value is deleted; otherwise, return false.
	public boolean delete(long value) {
		int j;
		for (j = 0; j < numElements; j++) // look for it
			if (value == array[j])
				break;
		if (j == numElements) // can't find it
			return false;
		else // found it
		{
			/* Choice 1: move elements forward */
			//for (int k = j; k < numElements; k++) // move higher ones down
			//	array[k] = array[k + 1];

			/* Choice 2: put the last element to the gap */
			array[j] = array[numElements - 1];

			numElements--; // decrement size
			return true;
		}
	} // end delete()
	//-----------------------------------------------------------

	public void display() // displays array contents
	{
		for (int j = 0; j < numElements; j++) // for each element,
			System.out.print(array[j] + " "); // display it
		System.out.println("");
	}
	
	public String toString() // get array contents as String
	{
		return  "Capacity: " + array.length +
				"\nElements: " + numElements + 
				"\nContent:" + Arrays.toString(array);
	}
//-----------------------------------------------------------
	// Problem 2
	public void insert1(long value) { // put element into array
		// TODO your code here...
    boolean inserted = false;
    for (int i = 0; i < array.length; i++) {
      if (array[i] == 0 && numElements == i) {
        array[i] = value;
        inserted = true;
        numElements++;
        break;
      }
    }
    if ((!inserted)) {
      long[] arr = new long[array.length + 1];
      for (int j = 0; j < array.length; j++) {
        arr[j] = array[j]; 
      }
      arr[array.length] = value;
      array = arr;
      numElements = array.length;
    }
  }
	
	public void insert2(long value) { // put element into array
	// TODO your code here...
    boolean inserted = false;
    for (int i = 0; i < array.length; i++) {
      if (array[i] == 0 && numElements == i) {
        array[i] = value;
        inserted = true;
        numElements++;
        break;
      }
    }
    if ((!inserted)) {
      long[] arr = new long[array.length * 2];
      for (int j = 0; j < array.length; j++) {
        arr[j] = array[j]; 
      }
      arr[array.length] = value;
      array = arr;
      numElements = ((array.length / 2) + 1);
    }
  }
	
	/* TODO It would probably be best to write a single "resize" method 
	 * that can be used in insert1 and insert2. 
	 */
	
} // end class UnorderedArray
